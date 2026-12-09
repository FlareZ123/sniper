#!/usr/bin/env python3
"""Exact replay of the complete best-response theorem, Agent27.
Requires Python 3, g++ (C++17), Boost multiprecision headers.
Run: python3 penney_complete_best_response_agent27.py
All finite proof decisions are exact fractions or integers.
"""
from fractions import Fraction as F
from math import comb, factorial as fac
from itertools import permutations, product
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

def L(k,d):return F(fac(k),fac(k+d))
def f(k,d):return comb(2*d,d)*L(k,d)
def H(k):return F(8*(k-1),fac(k)-2*(k-1))
def S3(k):return sum(F(5,2)*f(k,d) for d in range(3,k-1))+3*f(k,k-1)+2*H(k)
def generic(k):
    return F(3,k+2)+F(50,(k+2)*(k+3))/(1-F(4,k+4))+F(1,2)*(k+1)*f(k,k-1)+2*(k+1)*H(k)
def mono_generic(k):
    return F(3,k+2)/(1-F(8,3*(k+3)))+3*(k+1)*(f(k,k-2)+f(k,k-1))+2*(k+1)*H(k)
def mono_exception(k):
    return F(2,k+2)+F(30,(k+2)*(k+3))/(1-F(4,k+4))+F(3,2)*(k+1)*(f(k,k-2)+f(k,k-1))+2*(k+1)*H(k)
def alt_exception(k):
    return F(6,k+2)+F(30,(k+2)*(k+3))+F(210,(k+2)*(k+3)*(k+4))/(1-F(4,k+5))+2*(k+1)*H(k)
def E(k):return 4*(f(k,k-2)+f(k,k-1))+H(k)
def check_scalars():
    assert F(3,8)+F(3,2)*f(7,2)/(1-F(4,10))+H(7)<1
    assert (8)*(9*L(7,2)+S3(7))<F(1957,1000)<2
    assert (9)*(3*L(8,2)+S3(8))<F(962,1000)<1
    assert (9)*(9*L(8,2)+S3(8))<2
    assert generic(9)<F(824,1000)<1
    assert 9*(3*f(8,7)+2*H(8))<1
    assert mono_generic(8)<F(436,1000)<1
    assert mono_exception(8)<F(642,1000)<1
    assert alt_exception(9)<F(948,1000)<1
    assert E(8)/L(8,2)<F(1,3)
    assert (11*L(31,3)/(1-F(4,35))+E(31))/L(31,2)<F(37,100)
    assert (15*L(31,4)/(1-F(4,36))+E(31))/L(31,3)<F(49,100)
    print("exact analytic base inequalities PASS",flush=True)

def std(a):return tuple(sorted(range(len(a)),key=a.__getitem__))
def predecessor(a,r):
    k=len(a);z=[0]*(k-1)
    for i,j in enumerate(std(a[:-1])):z[j]=i+(i>=r)
    return (r,)+tuple(z)
def alt(k):
    h=k//2
    return tuple(x for i in range(h) for x in (i,h+1+i))+(h,)
def mono(k):return tuple(range(1,k))+(0,)
def complement(a):return tuple(len(a)-1-x for x in a)
def shuffles(x,y):
    if not x:yield tuple(y);return
    if not y:yield tuple(x);return
    for z in shuffles(x[1:],y):yield (x[0],)+z
    for z in shuffles(x,y[1:]):yield (y[0],)+z
def gaps(a,b,d):
    k=len(a);A=sorted(range(k),key=lambda i:a[i]);B=sorted(range(d,k+d),key=lambda i:b[i-d])
    SA=[i for i in A if i>=d];SB=[i for i in B if i<k]
    if SA!=SB:return None
    ai=bi=0;z=[]
    for anchor in SA+[None]:
        na=A.index(anchor) if anchor is not None else k
        nb=B.index(anchor) if anchor is not None else k
        z.append((A[ai:na],B[bi:nb],anchor));ai,bi=na+1,nb+1
    return z
def overlap(a,b,d):
    g=gaps(a,b,d)
    if g is None:return 0
    z=1
    for x,y,_ in g:z*=comb(len(x)+len(y),len(x))
    return z
def overlap_orders(a,b,d):
    g=gaps(a,b,d)
    if g is None:return
    g=[[s+((c,) if c is not None else ()) for s in shuffles(x,y)] for x,y,c in g]
    for zz in product(*g):yield tuple(x for z in zz for x in z)
def short_counts(a,b,d):
    k=len(a);aa,bb=std(a),std(b);P=Q=0
    for x in (a,b):
        for y in (a,b):
            for positions in overlap_orders(x,y,d):
                assert len(positions)==k+d
                values=[0]*(k+d)
                for r,i in enumerate(positions):values[i]=r
                if any(std(tuple(values[j:j+k])) in (aa,bb) for j in range(1,d)):continue
                if y==a:P+=1
                else:Q+=1
    return P,Q
def ratio_bounds(a,b,J=6):
    k=len(a);J=min(k-1,J);P=Q=F(0);PR=QR=F(0)
    for d in range(1,J+1):
        p,q=short_counts(a,b,d);P+=p*L(k,d);Q+=q*L(k,d)
    for d in range(J+1,k):
        PR+=(overlap(a,a,d)+overlap(b,a,d))*L(k,d)
        QR+=(overlap(a,b,d)+overlap(b,b,d))*L(k,d)
    h=H(k)
    Plo,Phi=P-h,P+PR+h;Qlo,Qhi=Q-h,Q+QR+h
    assert max(Phi,Qhi)<1
    return (Plo-Qhi)/(2-Plo-Qhi),(Phi-Qlo)/(2-Phi-Qlo)
def check_odd():
    for k in range(9,31,2):
        a=alt(k);h=k//2;b=predecessor(a,h+1)
        assert [short_counts(a,b,d) for d in range(1,4)]==[(1,0),(2,0),(3,0)]
        assert overlap(a,a,2)==2
        bounds=[ratio_bounds(a,predecessor(a,r)) for r in range(k)]
        margin=min(bounds[h+1][0]-bounds[r][1] for r in range(k) if r!=h+1)
        assert margin>0
        print("alternating",k,"exact margin",margin,flush=True)

def formula(a):
    k=len(a);ca=complement(a)
    for x,flip in [(a,False),(ca,True)]:
        b=None
        if x==mono(k):b=predecessor(x,k-1)
        elif k%2 and x==alt(k):b=predecessor(x,k//2+1)
        if b is not None:return complement(b) if flip else b
    return a[-1:]+a[:-1]
def digits(a):return ''.join(str(x+1) for x in a)
def run(exe,args,data=None):
    p=subprocess.run([str(exe),*map(str,args)],input=data,text=True,capture_output=True,check=True)
    if p.stderr:print(p.stderr.strip(),flush=True)
    return p.stdout.splitlines()
def finite():
    home=Path(__file__).resolve().parent
    with TemporaryDirectory() as tmp:
        tmp=Path(tmp);exes={}
        for name in ['short','poset','k3']:
            exe=tmp/name
            subprocess.run(['g++','-O3','-std=c++17',str(home/('penney_best_response_'+name+'_agent27.cpp')),'-o',str(exe)],check=True)
            exes[name]=exe
        corrections=set()
        expected_short={5:0,6:356,7:2519}
        schedules={4:7,5:6,6:1,7:2}
        for k in range(3,8):
            pats=list(permutations(range(k)));n=len(pats)//2
            results={}
            if k==3:
                rows=run(exes['k3'],[40])
                rows=[l for l in rows if l.startswith('S ')]
            elif k==4:
                rows=['U '+str(a)+' '+' '.join(str(b) for b in range(2*n) if a!=b) for a in range(n)]
            else:
                rows=run(exes['short'],[k])
                assert sum(l.startswith('S ') for l in rows)==expected_short[k]
            def collect(rows):
                pending=[]
                for l in rows:
                    s=l.split();a=int(s[1]);assert 0<=a<n and a not in results
                    if s[0]=='S':assert len(s)==3;results[a]=int(s[2])
                    else:
                        assert s[0]=='U' and len(s)>3
                        pending.append(l)
                assert len(results)+len(pending)==n
                return pending
            rows=collect(rows)
            if k>3:
                for h in range(1,schedules[k]+1):
                    if not rows:break
                    rows=collect(run(exes['poset'],[k,h],'\n'.join(rows)+'\n'))
            assert not rows and len(results)==n
            for a,b in results.items():
                assert a!=b
                if pats[b]!=formula(pats[a]):corrections.add((digits(pats[a]),digits(pats[b])))
            print("all",n,"representatives certified at length",k,flush=True)
        assert corrections=={('132','213'),('213','321'),('2341','2134'),('14253','12435'),('23451','21345')},corrections
        print("PASS all 2955 finite representatives; five corrections",sorted(corrections),flush=True)

if __name__=='__main__':
    check_scalars()
    check_odd()
    finite()
