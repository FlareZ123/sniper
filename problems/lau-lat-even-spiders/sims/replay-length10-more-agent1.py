#!/usr/bin/env python3
"""Literal positive certificates for Lau Problem 3.5, leg length ten.
No optimization solver is needed for checking.
"""
from pathlib import Path
ALPHABET = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_"
ROOT = Path(__file__).resolve().parent

def check(line):
    k, H, O, h, encoded = line.split()
    k, H, O, h = map(int, (k, H, O, h))
    assert k >= 3 and H != O and len(encoded) == 20*k
    edges = [64*ALPHABET.index(encoded[i])+ALPHABET.index(encoded[i+1])
             for i in range(0,len(encoded),2)]
    labels = [h] + edges
    hub = h
    for i in range(k):
        row = edges[10*i:10*i+10]
        hub += row[0]
        for j in range(10):
            labels.append((H if j%2 else O)-row[j]-(row[j+1] if j<9 else 0))
    assert hub == H
    assert sorted(labels) == list(range(1,20*k+2))
    return k

if __name__ == "__main__":
    cases = []
    for path in sorted(ROOT.glob("length10-witnesses-*.txt")):
        cases += [check(line) for line in path.read_text().splitlines() if line.strip()]
    assert len(set(cases)) == len(cases)
    print("Verified positive k:", sorted(cases))
