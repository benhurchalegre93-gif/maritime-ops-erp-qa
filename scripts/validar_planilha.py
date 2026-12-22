import csv
import sys
from pathlib import Path


def validar_csv(caminho_arquivo: str) -> list[str]:
    erros = []
    vistas = set()

    with open(caminho_arquivo, mode="r", encoding="utf-8", newline="") as f:
        leitor = csv.DictReader(f)
        for linha_num, linha in enumerate(leitor, start=2):
            chave = (linha.get("imo", "").strip(), linha.get("data_chegada", "").strip())
            if not chave[0]:
                erros.append(f"Linha {linha_num}: IMO vazio.")
            if chave in vistas:
                erros.append(f"Linha {linha_num}: registro duplicado para {chave}.")
            vistas.add(chave)

            chegada = linha.get("data_chegada", "").strip()
            saida = linha.get("data_saida", "").strip()
            if chegada and saida and saida < chegada:
                erros.append(
                    f"Linha {linha_num}: data_saida ({saida}) anterior a data_chegada ({chegada})."
                )

    return erros


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Uso: python scripts/validar_planilha.py <arquivo.csv>")
        sys.exit(1)

    caminho = Path(sys.argv[1])
    problemas = validar_csv(str(caminho))
    if problemas:
        print("Inconsistências encontradas:")
        for p in problemas:
            print(f"- {p}")
    else:
        print("Arquivo validado sem inconsistências.")
