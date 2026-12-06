#!/usr/bin/env python3
"""Emit Lean integer identities for the S3 certificate (optionally in batches)."""
import math,sys
from fractions import Fraction as F
from pathlib import Path
from verify_s3_agent35 import basis, target_matrix, eval_orbit, decode, solve_columns, dot

def lean(x):
    if isinstance(x,(list,tuple)): return "["+", ".join(lean(y) for y in x)+"]"
    return str(x)

def main():
    B6=basis(6);T=target_matrix(B6)
    print("""import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace S3Sextic35

def evalMon : List Nat → List Int → Int
  | e::es, x::xs => x^e * evalMon es xs
  | [], [] => 1
  | _, _ => 0

def evalOrb (orb : List (List Nat)) (p : List Int) : Int :=
  (orb.map (fun e => evalMon e p)).sum

def orbits : List (List (List Nat)) := """+lean(B6)+"""

def deriv : List (List Int) := """+lean(T)+"""

def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum

def lhs (q : List Int) (den : Int) : List Int :=
  deriv.map (fun d => den * dot d q)

def rhs (atoms : List (Int × List Int)) : List Int :=
  orbits.map (fun o => (atoms.map (fun (w,p) => w * evalOrb o p)).sum)
""")
    data=Path(__file__).with_name("s3_agent35_supports.txt").read_text().splitlines()
    lo,hi=(map(int,sys.argv[1:]) if len(sys.argv)==3 else (0,len(data)))
    for i in range(lo,hi):
        left,right=data[i].split(":")
        v=tuple(F(x) for x in left.split())
        p=[decode(x) for x in right.split()]
        A=[[eval_orbit(o,x) for x in p] for o in B6]
        w=solve_columns(A,[dot(t,(1,*v)) for t in T])
        d=math.lcm(*(x.denominator for x in v))
        q=[d,*[int(d*x) for x in v]]
        k=math.lcm(*(x.denominator for x in w))
        at="["+", ".join(f"({int(x*k*d)}, {lean(y)})" for x,y in zip(w,p))+"]"
        print(f"theorem vertex{i} : lhs {lean(q)} {k} = rhs {at} := by decide")
    for i in range(lo,hi): print(f"#print axioms vertex{i}")
    print("end S3Sextic35")

if __name__=="__main__": main()
