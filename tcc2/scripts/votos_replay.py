"""Votos individuais dos comitês da v2 e da v3 do Replay Contínuo.

Uso, na raiz do repositório (requer os pacotes exportados, que ficam fora do Git):
    PYTHONIOENCODING=utf-8 .venv/Scripts/python.exe tcc2/scripts/votos_replay.py

Lê data/replays/april-november-2026-flash-v{2,3}/exports/explorer.json e grava
tcc2/evidence/04-replay-abril-novembro/dados/auditoria-v{2,3}/votos_individuais.csv,
no mesmo formato do arquivo da v1 (data, ativo, analista, voto, confiança). Entram só
os pregões COMPLETED, que são os denominadores do texto (760 pareceres na v2, 745 na v3).
Os asserts conferem os números citados no Cap. 6; se algum falhar, nada é gravado.
"""
import collections
import csv
import json
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
DADOS = RAIZ / "tcc2" / "evidence" / "04-replay-abril-novembro" / "dados"
CAMPOS = ["date", "ticker", "analyst_id", "signal", "confidence"]


def votos(versao):
    caminho = RAIZ / "data" / "replays" / f"april-november-2026-flash-{versao}" / "exports" / "explorer.json"
    d = json.loads(caminho.read_text(encoding="utf-8"))
    concluidos = sorted(x["day"] for x in d["days"] if x["status"] == "COMPLETED")
    linhas = []
    for dia in concluidos:
        for ticker, a in sorted(d["analyses"][dia].items()):
            vs = sorted(a["votes"], key=lambda v: v["analyst_id"])
            assert [v["analyst_id"] for v in vs] == [1, 2, 3, 4, 5], (versao, dia, ticker)
            linhas += [{"date": dia, "ticker": ticker, "analyst_id": v["analyst_id"],
                        "signal": v["signal"]["signal"], "confidence": v["signal"]["confidence"]}
                       for v in vs]
    return linhas


def pareceres(linhas):
    por = collections.defaultdict(dict)
    for r in linhas:
        por[(r["date"], r["ticker"])][r["analyst_id"]] = r["signal"]
    return por


def forma(voto):
    """Placar como votos por sinal, em ordem decrescente: (3, 2) é 3-2-0, (3, 1, 1) é 3-1-1."""
    return tuple(sorted(collections.Counter(voto.values()).values(), reverse=True))


v2, v3 = votos("v2"), votos("v3")
p2, p3 = pareceres(v2), pareceres(v3)
c2 = collections.Counter(forma(v) for v in p2.values())
c3 = collections.Counter(forma(v) for v in p3.values())

assert (len(p2), len(p3)) == (760, 745)
# Tabela 6.5: unanimidade de 15,13% (v2) e 4,03% (v3); consenso mínimo, de três votos,
# de 65,66% (v2) e 45,10% (v3).
assert (c2[(5,)], c3[(5,)]) == (115, 30)
assert (c2[(3, 2)] + c2[(3, 1, 1)], c3[(3, 2)] + c3[(3, 1, 1)]) == (499, 336)
# Seção da v3: 24,56% no placar 3-2 e 20,54% no 3-1-1.
assert (round(100 * c3[(3, 2)] / 745, 2), round(100 * c3[(3, 1, 1)] / 745, 2)) == (24.56, 20.54)
# Seção da v2: nos placares 3-2, as lentes duplicadas (analistas 1-2, tendência; 3-4,
# reversão) votam em bloco e o quinto decide entre elas.
blocos = sum(v[1] == v[2] and v[3] == v[4] for v in p2.values() if forma(v) == (3, 2))
assert (c2[(3, 2)], blocos) == (497, 482)

for versao, linhas in (("v2", v2), ("v3", v3)):
    with open(DADOS / f"auditoria-{versao}" / "votos_individuais.csv", "w",
              encoding="utf-8-sig", newline="\n") as f:
        w = csv.DictWriter(f, CAMPOS, lineterminator="\n")
        w.writeheader()
        w.writerows(linhas)
    print(f"{versao}: {len(linhas)} votos em {len(linhas) // 5} pareceres")
print("OK: todos os asserts passaram")
