"""Generate and optionally check the exact central-product Lean certificate.

Usage: python3 generate_central_product47_lean.py OUTDIR --check --lean /path/to/lean
The generated modules contain only explicit integer/rational calculations and
proof-producing decide_cbv; they do not use native_decide or sorry.
"""
import argparse
import os
import subprocess
from math import comb, factorial
from pathlib import Path

NUMS = (6933502552,5937728634,7136376541,1758127658,
        7923722665,-46327560096,101007837954,-161228350504,
        146660348751,-64919712584,10839616875)
SCALE = 10**10
L = factorial(21)
DEN = 2*L*SCALE**3


def arr(x):
    return '#['+','.join(map(str,x))+']'


def inner_part(i):
    p=[0]*22
    for j in range(11):
        a=NUMS[i]*NUMS[j]
        p[i+j+1]+=a*factorial(i)*factorial(j)*(L//factorial(i+j+1))
        for k in range(j+1):
            b=2*a*comb(j,k)*(L//(i+k+1))
            for l in range(i+k+2):
                p[j-k+l]+=b*comb(i+k+1,l)*(-1)**l
    return p


def bern(p):
    d=len(p)-1
    return [sum(p[j]*comb(i,j)*(factorial(d)//comb(d,j))
                for j in range(i+1)) for i in range(d+1)]


def half(p):
    d=len(p)-1; left=[]; right=[]
    for k in range(d+1):
        left.append(p[0]*2**(d-k)); right.append(p[-1]*2**(d-k))
        p=[a+b for a,b in zip(p,p[1:])]
    return left,right[::-1]


OPTIONS = '''set_option cbv.maxSteps 2000000
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace CentralProduct47
'''
BASE = '''import Std
set_option cbv.maxSteps 2000000
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CentralProduct47

-- All polynomial arithmetic is exact integer arithmetic with common positive
-- denominators. No native_decide, externally asserted facts or floating point.
def nums : Array Int := #[6933502552,5937728634,7136376541,1758127658,
  7923722665,-46327560096,101007837954,-161228350504,146660348751,
  -64919712584,10839616875]

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k≤n then fact n/(fact k*fact (n-k)) else 0

def scale : Nat := 10000000000
def L : Nat := fact 21
def denom : Nat := 2*L*scale^3

def addAt (p : Array Int) (k : Nat) (v : Int) : Array Int := p.set! k (p[k]!+v)

def innerPart (i : Nat) : Array Int := Id.run do
  let mut p := Array.replicate 22 (0 : Int)
  for j in [:11] do
    let a := nums[i]! * nums[j]!
    p := addAt p (i+j+1) (a * Int.ofNat (fact i * fact j * (L/fact (i+j+1))))
    for k in [:j+1] do
      let b := 2*a*Int.ofNat (choose j k * (L/(i+k+1)))
      for l in [:i+k+2] do
        p := addAt p (j-k+l) (b * Int.ofNat (choose (i+k+1) l) * (if l%2=0 then 1 else -1))
  return p

def plus (p q : Array Int) : Array Int := Id.run do
  let mut out := p
  for i in [:p.size] do
    out := out.set! i (out[i]!+q[i]!)
  return out

'''
MARGINAL = '''def marginalOf (p : Array Int) : Array Int := Id.run do
  let mut out := Array.replicate 32 (0 : Int)
  for i in [:11] do
    for j in [:22] do
      out := addAt out (i+j) (nums[i]! * p[j]!)
  return out

def marginalNum : Array Int := marginalOf inner
'''
BERN = '''-- Common-denominator Bernstein coefficients of fixed degree d.
def bernNum (p : Array Int) (d : Nat) : Array Int := Id.run do
  let mut out := #[]
  for i in [:d+1] do
    let mut b : Int := 0
    for j in [:i+1] do
      b := b + p[j]! * Int.ofNat (choose i j * (fact d / choose d j))
    out := out.push b
  return out

-- Split in half, with both output denominators multiplied by 2^d.
def half (p : Array Int) : Array Int × Array Int := Id.run do
  let d := p.size-1
  let mut row := p
  let mut left := #[]
  let mut right := #[]
  for k in [:d+1] do
    let s : Int := Int.ofNat (2^(d-k))
    left := left.push (row[0]! * s)
    right := right.push (row[row.size-1]! * s)
    let mut next := #[]
    for i in [:row.size-1] do
      next := next.push (row[i]!+row[i+1]!)
    row := next
  return (left,right.reverse)

def aBern : Array Int := bernNum nums 10

def aBernDen : Nat := scale*fact 10

def residualBern : Array Int := bernNum residualNum 31

def quarterBern : Array Int :=
  let (l,r) := half residualBern
  let (ll,lr) := half l
  let (rl,rr) := half r
  ll ++ lr ++ rl ++ rr

def quarterDen : Nat := denom * fact 31 * 2^62

'''
BOUNDS = '''theorem aBounds : aBern.all (fun a => 2*Int.ofNat aBernDen < 3*a && 12*a < 19*Int.ofNat aBernDen) = true := by decide_cbv

theorem residualBound : quarterBern.all (fun a => 250000*a.natAbs < quarterDen) = true := by
  simp only [quarterBern,firstHalf_eq,leftHalf_eq,rightHalf_eq]
  decide_cbv
-- Rational inequalities used in the analytic contraction argument.
def eps : Rat := 1/250000
def rad : Rat := 1/2000
def cInv : Rat := 52
def eBound : Rat := 1/(1-3*rad)
def remBound : Rat := (1+eps)*(9/2)*rad^2*eBound

theorem upperProduct : (19/12 : Rat)^3 < 4 := by decide_cbv
theorem coercivityBound : (8/27 : Rat)*(1/2-2/9)>2/25 := by decide_cbv
theorem squareRootBound : 4*(1+eps)<(201/100 : Rat)^2 := by decide_cbv
theorem inverseBound : (1+2*(201/100)*(25/2))/(1-eps)<cInv := by decide_cbv
theorem contractionBall : cInv*(eps+remBound)<rad := by decide_cbv
theorem contractionLipschitz : cInv*3*(1+eps)*(eBound-1)<1/4 := by decide_cbv
theorem gapBound : 3*eps^2/(2*(2/25)*(1-3*rad)) < (31/100000000000 : Rat) := by decide_cbv

'''


def generate(out):
    out.mkdir(parents=True,exist_ok=True)
    parts=[inner_part(i) for i in range(11)]
    inner=list(map(sum,zip(*parts))); mp=[0]*32
    for i,a in enumerate(NUMS):
        for j,b in enumerate(inner): mp[i+j]+=a*b
    res=mp.copy();res[0]-=DEN
    b=bern(res);l,r=half(b);ll,lr=half(l);rl,rr=half(r)
    names=['CentralBase47']; files={names[0]:BASE+'end CentralProduct47\n'}
    groups=[('CentralBlock047',range(0,3)),('CentralBlock347',range(3,6))]
    groups += [(f'CentralPart{i}47',range(i,i+1)) for i in range(6,11)]
    for name,ids in groups:
        names.append(name)
        files[name]='import CentralBase47\n'+OPTIONS+''.join(
            f'theorem innerPart{i} : innerPart {i} = {arr(parts[i])} := by decide_cbv\n' for i in ids)+''.join(
            f'#print axioms innerPart{i}\n' for i in ids)+'end CentralProduct47\n'
    head=''.join('import '+name+'\n' for name,_ in groups)+OPTIONS
    term='innerPart 0'
    for i in range(1,11): term=f'plus ({term}) (innerPart {i})'
    body=f'def inner : Array Int := {term}\n'
    body+=f'theorem inner_eq : inner = {arr(inner)} := by\n  simp only [inner, '+','.join('innerPart'+str(i) for i in range(11))+']\n  decide_cbv\n'
    body+=MARGINAL
    body+=f'theorem marginal_eq : marginalNum = {arr(mp)} := by\n  rw [marginalNum,inner_eq]\n  decide_cbv\n'
    body+='def residualNum : Array Int := addAt marginalNum 0 (-Int.ofNat denom)\n'
    body+=f'theorem residual_eq : residualNum = {arr(res)} := by\n  rw [residualNum,marginal_eq]\n  decide_cbv\n'
    body+=BERN
    body+=f'theorem residualBern_eq : residualBern = {arr(b)} := by\n  rw [residualBern,residual_eq]\n  decide_cbv\n'
    body+=f'theorem firstHalf_eq : half residualBern = ({arr(l)}, {arr(r)}) := by\n  rw [residualBern_eq]\n  decide_cbv\n'
    body+=f'theorem leftHalf_eq : half {arr(l)} = ({arr(ll)}, {arr(lr)}) := by decide_cbv\n'
    body+=f'theorem rightHalf_eq : half {arr(r)} = ({arr(rl)}, {arr(rr)}) := by decide_cbv\n'
    body+=BOUNDS
    theorems=[f'innerPart{i}' for i in range(11)]+['inner_eq','marginal_eq','residual_eq',
        'residualBern_eq','firstHalf_eq','leftHalf_eq','rightHalf_eq','aBounds','residualBound',
        'upperProduct','coercivityBound','squareRootBound','inverseBound','contractionBall',
        'contractionLipschitz','gapBound']
    body+=''.join('#print axioms '+t+'\n' for t in theorems)+'end CentralProduct47\n'
    names.append('CentralProduct47');files[names[-1]]=head+body
    for name in names: (out/(name+'.lean')).write_text(files[name],encoding='utf-8')
    return names


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('out',type=Path);p.add_argument('--check',action='store_true')
    p.add_argument('--lean',default='lean');a=p.parse_args();out=a.out.resolve()
    names=generate(out)
    if a.check:
        env=dict(os.environ);env['LEAN_PATH']=str(out)+os.pathsep+env.get('LEAN_PATH','')
        for name in names:
            subprocess.run([a.lean,'-o',name+'.olean',name+'.lean'],cwd=out,env=env,check=True)
        print('PASS: all generated central-product Lean modules')


if __name__=='__main__':main()
