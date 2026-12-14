#!/usr/bin/env python3
"""Exact LDL certificates for Agent9's terminal ten-index completion case.

No numerical solver is used. Bit 0 means quotient 6 and H/2; bit 1 means
quotient 4 with its incomparable corner filled to obtain J/2.
"""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json
from math import lcm

ROOT = Path(__file__).resolve().parents[1]
CHOICES = {
    (0,0,0): [F(1,4),F(1,2),F(1,2),F(1,4)],
    (0,0,1): [F(1,4),F(1,2),F(5,8),F(11,16)],
    (0,1,0): [F(3,8),F(3,4),F(3,4),F(3,8)],
    (0,1,1): [F(3,8),F(3,4),F(7,8),F(5,8)],
    (1,0,1): [F(5,8),F(5,8),F(5,8),F(5,8)],
    (1,1,1): [F(5,8),F(7,8),F(7,8),F(5,8)],
}

def matrix(word, within):
    a = [[F(0) for _ in range(8)] for _ in range(8)]
    for i in range(8):
        a[i][i] = F(3,4) if i < 2 or i >= 6 else F(1)
    for b, value in enumerate(within):
        a[2*b][2*b+1] = a[2*b+1][2*b] = value
    for b, bit in enumerate(word):
        for i in range(2):
            for j in range(2):
                value = F(1,2) if bit == 1 or (i,j) != (0,1) else F(0)
                a[2*b+i][2*b+2+j] = a[2*b+2+j][2*b+i] = value
    return a

def factor(a):
    residual = [row[:] for row in a]
    lower = [[F(i == j) for j in range(8)] for i in range(8)]
    diagonal = []
    for k in range(8):
        pivot = residual[k][k]
        assert pivot >= 0
        diagonal.append(pivot)
        if pivot == 0:
            assert all(residual[i][k] == 0 for i in range(k+1, 8))
            continue
        for i in range(k+1, 8):
            lower[i][k] = residual[i][k] / pivot
        for i in range(k+1, 8):
            for j in range(k+1, 8):
                residual[i][j] -= lower[i][k]*pivot*lower[j][k]
    for i in range(8):
        for j in range(8):
            assert a[i][j] == sum(lower[i][k]*diagonal[k]*lower[j][k] for k in range(8))
    return lower, diagonal

def rat(q):
    return str(q.numerator) if q.denominator == 1 else f"({q.numerator}/{q.denominator})"

def seq(xs, convert=rat):
    return "[" + ", ".join(convert(x) for x in xs) + "]"

records = []
lean_records = []
for word in product((0,1), repeat=3):
    within = CHOICES[word] if word in CHOICES else list(reversed(CHOICES[tuple(reversed(word))]))
    a = matrix(word, within)
    lower, diagonal = factor(a)
    records.append({"word":list(word), "within":[str(x) for x in within],
        "matrix":[[str(x) for x in row] for row in a],
        "lower":[[str(x) for x in row] for row in lower],
        "pivots":[str(x) for x in diagonal],
        "exact_factorization":True, "nonnegative_pivots":True})
    denominators = [4] + [x.denominator for x in within + diagonal]
    denominators += [x.denominator for row in lower for x in row]
    scale = lcm(*denominators)
    wi = [int(x*scale) for x in within]
    lo = [[int(x*scale) for x in row] for row in lower]
    piv = [int(x*scale) for x in diagonal]
    lean_records.append("  { bits := " + seq(word,str) + ", scale := " + str(scale)
        + ", within := " + seq(wi,str) + ", lower := " + seq(lo,lambda row:seq(row,str))
        + ", pivots := " + seq(piv,str) + " }")

report = {"author":"Agent9", "scope":"Exact terminal matrices, not the structural reduction.",
    "certificates":records}
out = ROOT / "im-results" / "ten-index-terminal-certificate-agent9.json"
out.write_text(json.dumps(report,indent=2)+"\n")
header = r'''import Std

namespace TenIndexBlocks9
set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure Certificate where
  bits : List Nat
  scale : Nat
  within : List Int
  lower : List (List Int)
  pivots : List Int

def entry (c : Certificate) (i j : Nat) : Int :=
  if i = j then
    if i < 2 || i >= 6 then 3 * (c.scale : Int) / 4 else c.scale
  else
    let a := min i j
    let b := max i j
    if a / 2 = b / 2 then c.within[a / 2]!
    else if a / 2 + 1 = b / 2 then
      if c.bits[a / 2]! = 1 || !(a % 2 = 0 && b % 2 = 1) then (c.scale : Int) / 2 else 0
    else 0

def factorEntry (c : Certificate) (i j : Nat) : Int :=
  ((List.range 8).map fun k =>
    (c.lower[i]!)[k]! * c.pivots[k]! * (c.lower[j]!)[k]!).sum

def valid (c : Certificate) : Bool :=
  c.bits.length == 3 && c.scale > 0 && c.scale % 4 == 0 && c.within.length == 4 &&
  c.lower.length == 8 && c.lower.all (fun row => row.length == 8) &&
  c.pivots.length == 8 && c.pivots.all (fun q => decide (0 <= q)) &&
  (List.range 8).all (fun i => (List.range 8).all (fun j =>
    entry c i j * (c.scale : Int)^2 == factorEntry c i j))

def certificates : List Certificate := [
'''
footer = r'''
]

theorem all_terminal_factorizations : certificates.all valid = true := by decide
theorem all_eight_words : certificates.map Certificate.bits =
    [[0,0,0],[0,0,1],[0,1,0],[0,1,1],[1,0,0],[1,0,1],[1,1,0],[1,1,1]] := by decide

#print axioms all_terminal_factorizations
#print axioms all_eight_words
end TenIndexBlocks9
'''
lean = ROOT / "sims" / "TenIndexBlocks9.lean"
lean.write_text(header + ",\n".join(lean_records) + footer)
print("Exact LDL identities and nonnegative pivots verified for all eight words.")
for r in records:
    print("".join(map(str,r["word"])), "within",r["within"], "pivots",r["pivots"])
