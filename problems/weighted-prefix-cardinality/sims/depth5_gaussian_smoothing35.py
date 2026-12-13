#!/usr/bin/env python3
"""Exact Gaussian bridge-stock certificates; optionally generate Lean replay."""
import argparse, itertools, math, json, pathlib
from fractions import Fraction
from collections import Counter
F=math.factorial
CERTS=[((0,2),[0,1,2,3,4],5,1,5),((0,3),[0,1,2,3,4],5,7,30),
       ((1,1),[1,2,3,4],4,1,6),((1,2),[1,2,3,4],4,1,5),
       ((1,3),[1,2,3,4],4,1,5),((2,1),[2,3,4],3,1,15),
       ((2,2),[2,4],2,1,30)]
T=[a for a in itertools.product(range(6),repeat=5) if sum(a)==5]

def multi(a):
    if min(a,default=0)<0:return 0
    return F(sum(a))//math.prod(map(F,a))

def check(codes):
    assert len(codes)==7 and len(T)==126
    for code,(sr,E,m,cn,cd) in zip(codes,CERTS):
        assert len(E)==m and len(set(code))==len(code)
        assert all(w and set(w)<=set('01234') and len(set(w))==len(w) for w in code)
        counts=Counter(tuple(w.count(str(i)) for i in range(5)) for w in code)
        b=Fraction(1,30) if sr==(1,2) else Fraction(1,60); c=Fraction(cn,cd)
        for a in T:
            n=multi(a)
            z=n-sum(v*multi(tuple(x-y for x,y in zip(a,k))) for k,v in counts.items())
            if a==(1,)*5: assert Fraction(z,n)==-b
            elif sum(a[i] for i in E):assert Fraction(z,n)>=c,(sr,a,z,n,c)
            else:assert z>=0
        assert c/(c+b)>=Fraction(2,3)
        if m==5:assert 120*3<2*5**4
        else:
            A=4*m-5; B=20-4*m
            assert 120**5*A**A*B**B*3**5 < 2**5*m**(4*m)*(5-m)**(4*(5-m))*15**15
        print(sr,len(code),len(T),'b',b,'c',c,'m',m)

def generate_lean(codes,path):
    def L(x):return '['+', '.join(map(str,x))+']'
    s="""import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace DepthFiveGaussian35

def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n
def hist (code : List (List Nat)) (mask : Nat) : Nat :=
  (code.filter fun w => (w.foldl (fun x i => x + 2^i) 0) == mask).length
def masks : List Nat := List.range 32
def coeff (mask : Nat) : Nat := fac (5-(List.range 5).countP (fun i => mask.testBit i))
def coeffCheck (code : List (List Nat)) (h : List Nat) : Bool :=
  masks.all (fun m => hist code m == h[m]!)
def term (a : List Nat) (m : Nat) : Nat :=
  ((List.range 5).map fun i => if m.testBit i then a[i]! else 1).prod
def stock120 (h a : List Nat) : Int :=
  120 - ((masks.map fun m => h[m]! * coeff m * term a m).sum : Nat)
def checkAt (h : List Nat) (E : List Nat) (bd cn cd : Nat) (a : List Nat) : Bool :=
  let z := stock120 h a
  if a == [1,1,1,1,1] then decide (z * bd = -120)
  else if E.any (fun i => a[i]! > 0) then decide (z * cd ≥ 120 * cn)
  else decide (z ≥ 0)
"""
    names=[]
    for j,(code,cert) in enumerate(zip(codes,CERTS)):
        sr,E,m,cn,cd=cert;bd=30 if sr==(1,2) else 60
        H=Counter(sum(2**int(i) for i in w) for w in code)
        s+=f'def code{j} : List (List Nat) := '+L([L(list(map(int,w))) for w in code])+'\n'
        s+=f'def h{j} : List Nat := '+L([H[i] for i in range(32)])+'\n'
        name=f'hist{j}';names.append(name)
        s+=f'theorem {name} : coeffCheck code{j} h{j} = true := by decide\n'
        for a0 in range(6):
            ts=[t for t in T if t[0]==a0];name=f'coeff{j}_{a0}';names.append(name)
            s+=f'theorem {name} : ({L([L(t) for t in ts])} : List (List Nat)).all (checkAt h{j} {L(E)} {bd} {cn} {cd}) = true := by decide\n'
        name=f'margin{j}';names.append(name)
        s+=f'theorem {name} : 3*({cn}*{bd}) ≥ 2*({cn}*{bd}+{cd}) := by decide\n'
    for m in (2,3,4):
        A=4*m-5;B=20-4*m;name=f'bridge{m}';names.append(name)
        s+=f'theorem {name} : 120^5 * {A}^{A} * {B}^{B} * 3^5 < 2^5 * {m}^{4*m} * {5-m}^{4*(5-m)} * 15^15 := by decide\n'
    names.append('bridge5');s+='theorem bridge5 : 120*3 < 2*5^4 := by decide\n'
    s+='\n'+'\n'.join('#print axioms '+n for n in names)+'\nend DepthFiveGaussian35\n'
    path.write_text(s)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--witnesses',type=pathlib.Path,default=pathlib.Path(__file__).parent/'depth5-agent35'/'witnesses.json')
    p.add_argument('--lean',type=pathlib.Path);a=p.parse_args()
    ws=json.loads(a.witnesses.read_text())
    assert [(w['s'],w['r']) for w in ws]==[s for s,*_ in CERTS]
    codes=[w['code'] for w in ws];check(codes)
    if a.lean:generate_lean(codes,a.lean)
