#!/usr/bin/env python3
"""Emit independent Std-only Lean arithmetic checks from the exact C4 certificate.
Run: python c4_centered_lean_agent61.py > C4CenteredAgent61.lean
Then: lean C4CenteredAgent61.lean
The rational geometry enumeration remains in the source verifier.
"""
from c4_centered_agent61 import check,target
from contextlib import redirect_stdout
from math import lcm
from sys import stderr

HEADER='''import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace C4CenteredAgent61
abbrev ZI := Int × Int
abbrev Q := Rat
abbrev Encoded := List (List Int)
def cmul (a b : ZI) : ZI := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def cadd (a b : ZI) : ZI := (a.1+b.1,a.2+b.2)
def cconj (a : ZI) : ZI := (a.1,-a.2)
def cpow (a : ZI) : Nat → ZI
  | 0 => (1,0)
  | n+1 => cmul a (cpow a n)
def ps (xs : List ZI) (a b : Nat) : ZI :=
  (xs.map (fun z => cmul (cpow z a) (cpow (cconj z) b))).foldl cadd (0,0)
def abs2 (a : ZI) : Int := a.1^2+a.2^2

def raw (xs : List ZI) : List Int :=
  let t := (ps xs 1 1).1
  let w := ps xs 2 0
  let v := cmul w (ps xs 1 3)
  let cs := [ps xs 5 1,cmul (ps xs 4 0) (t,0),cmul (ps xs 3 1) w,
             cmul (cmul w w) (t,0),cmul (ps xs 3 0) (ps xs 2 1)]
  [t^3,t*abs2 w,t*(ps xs 2 2).1,v.1,abs2 (ps xs 3 0),abs2 (ps xs 2 1),(ps xs 3 3).1,v.2]
  ++ cs.map Prod.fst ++ cs.map Prod.snd

def tgt (v : List Q) : List Q :=
  let a := v[0]!
  let s := v[1]!
  let r := v[2]!
  let i := v[3]!
  [72,16+32*s,64/5+32*a,24*a+48*s/5,36*a-36*s/5,
   20*a-16/5-4*s/5,144*a/5,0,16*r,32*r,48*s/5+8*r,32*s,12*r-12*s/5,
   16*i,32*i,8*i,0,12*i]

def pairs : List Int → List ZI
  | a::b::xs => (a,b)::pairs xs
  | _ => []
def rats : List Int → List Q
  | a::b::xs => ((a : Q)/(b : Q))::rats xs
  | _ => []
def sumV (vs : List (List Int)) : List Int :=
  (List.range 18).map fun i => (vs.map fun v => v[i]!).foldl (· + ·) 0

def valid (row : Encoded) : Bool :=
  let h := row.head!
  let m := h.head!
  let vs := rats h.tail!
  let atoms := row.tail!.map fun x => (x.head!, pairs x.tail!)
  m > 0 && vs.length == 4 && atoms.all (fun (c,xs) =>
    c > 0 && xs.length == 5 && ps xs 1 0 == (0,0) && (ps xs 1 1).1 > 0) &&
  (sumV (atoms.map fun (c,xs) => (raw xs).map (c * ·))).map
     (fun (x : Int) => (x : Q)/(m : Q)) == tgt vs
'''


def main():
    with redirect_stdout(stderr): rows=check()
    print(HEADER)
    names=[]
    for i in range(0,len(rows),9):
        name='rows'+str(i//9);names.append(name)
        print('def '+name+' : List Encoded := [')
        encoded=[]
        for v,atoms in rows[i:i+9]:
            c=[w/sum(x*x+y*y for x,y in zs)**3 for zs,w in atoms]
            m=lcm(*(x.denominator for x in c))
            h=[m]+[q for z in v for q in (z.numerator,z.denominator)]
            a=[[int(m*w)]+[q for xy in z for q in xy] for (z,_),w in zip(atoms,c)]
            assert all((m*w).denominator==1 and w>0 for w in c)
            encoded.append(str([h]+a))
        print(',\n'.join(encoded)+']')
        print('theorem '+name+'Pass : '+name+'.all valid = true := by decide +kernel')
    for name in names:print('#print axioms '+name+'Pass')
    print('end C4CenteredAgent61')

if __name__=='__main__': main()
