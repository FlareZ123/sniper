#!/usr/bin/env python3
"""Exact replay of rank-four no-pure-a signed tails with b^2 in C."""
from fractions import Fraction as F
from itertools import product
from math import comb, lcm
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent

def g(r,k):
    if k < 0: return 0
    if r == 0: return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))

def cost(i,j,k):
    return g(j-i,k) if i<j else 2**(i-j)*g(0,k-i+j)

def exterior(i,t):
    if i == 1: return min(t+1,2)
    return sum(comb(k+i-2,i-2)*min(t-k+1,2) for k in range(t+1))

def cumulative(i,S):
    if i == 1: return min(2,comb(S+2,2))
    return sum(comb(k+i-2,i-2)*min(2,comb(S-k+2,2)) for k in range(S+1))

def conv(a,b):
    return [sum(a[k]*b[i-k] for k in range(i+1)) for i in range(5)]

XS = sorted({F(a,100) for a in range(30,91)} | {F(2,3),F(3,5),F(4,7)})
XY = [(x,y) for x in XS for y in (1-x,1/sum(x**r for r in range(9)))]

def tests(vs,c):
    out=[]
    for x,y in XY:
        K=1-y*y
        w=[x**i*y**t for i,t in vs]
        den=lcm(K.denominator,*(wi.denominator for wi in w));K=int(K*den);ww=[int(wi*den) for wi in w]
        for l,d in {(0,1)}|{(ci,wi) for ci,wi in zip(c,ww) if ci}:
            out.append((l*K,d,[max(0,d*ci-l*wi) for ci,wi in zip(c,ww)]))
    return out

def run(tmp):
    census=tmp/'census'; target=tmp/'target'
    for name,out in [('rank4_profiles_agent40.cpp',census),('rank4_m2_target_agent40.cpp',target)]:
        subprocess.run(['g++','-O3','-std=c++17',str(ROOT/name),'-o',str(out)],check=True)
    p=[tuple(map(int,l.split())) for l in subprocess.check_output([str(census),'2'],text=True).splitlines()]
    assert len(p)==len(set(p))==3382
    assert [max(sum(v[:j]) for v in p) for j in range(1,5)]==[2,3,4,5]
    for j in range(1,5):
        for S in range(2,j+2):
            if (j,S)==(4,3): continue
            vs=[(i,t) for t in range(1,S+1) for i in range(1,5)]
            c=[cost(i,j,S-t) for i,t in vs];B=g(j,S)-g(j,S-2)
            T=tests(vs,c)
            for v in p:
                u=[v[k] if t<=2 else exterior(i,t) for k,(i,t) in enumerate(vs)]
                assert any(num+sum(ui*ci for ui,ci in zip(u,corr))<d*(B+1) for num,d,corr in T),(j,S,v)
            print('dual PASS',j,S,len(p),flush=True)
    # Full (not just maximal) profile downset because low costs will be fixed exactly.
    ps=sorted({h for v in p for h in product(*(range(k+1) for k in v))})
    assert len(ps)==16351
    b0=g(4,3)-g(4,1)
    xy=[(x,1/sum(x**r for r in range(9))) for x in XS]+[(F(2,3),F(11,32))]
    bad=[];simple=0;tilted=0
    for p0 in ps:
        f1=[0]+list(p0[:4]);f2=[0]+list(p0[4:])
        p11=conv(f1,f1);p12=conv(f1,f2);p111=conv(p11,f1)
        u=[max(0,min(exterior(i,3)-f1[i]-2*p12[i]-p111[i],
                     cumulative(i,3)-f1[i]-f2[i]-p11[i]-2*p12[i]-p111[i])) for i in range(1,5)]
        b=b0-sum(cost(i,4,3-t)*p0[(t-1)*4+i-1] for t in (1,2) for i in range(1,5))
        if sum(u)<=b: simple+=1; continue
        for x,y in xy:
            K=1-y*y-sum(x**i*y**t*p0[(t-1)*4+i-1] for t in (1,2) for i in range(1,5))
            w=[x**i*y**3 for i in range(1,5)]
            if K<0:break
            if any(K/wi+sum(ui*max(F(0),1-wk/wi) for ui,wk in zip(u,w))<b+1 for wi in w):break
        else:
            bad.append((*p0,b+1));continue
        tilted+=1
    assert simple==10158 and tilted==6054 and len(bad)==139,(simple,tilted,len(bad))
    print('H4[3] profiles',len(ps),'simple',simple,'tilted',tilted,'literal',len(bad),flush=True)
    target_path=tmp/'targets.tsv';target_path.write_text(''.join(' '.join(map(str,row))+'\n' for row in bad))
    subprocess.run([str(target),str(target_path)],check=True)
    print('COMPLETE: all finite m=2 cases',flush=True)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as d: run(Path(d))
