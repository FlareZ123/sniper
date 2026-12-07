"""Exact enumeration of the first positive macro shells of narrow MAK.
Run: python mak_macro_shells_agent14.py
Requires numpy, sympy, a C++17 compiler. Uses four subprocesses by default.
No floating-point search bounds, tolerances, or precomputed input matrices.
"""
import itertools as it
import math
import re
import subprocess as sub
import tempfile
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from pathlib import Path
import numpy as np
import sympy as sp
from mak_moments_agent14 import main as moment_data, features

def shells(Q, radius):
    R,pv=Q.rref(simplify=False)
    assert pv==(8,10,11,12,13,14,16,19,21,23,24,25,26,27,30)
    assert all(x.q==1 for x in R)
    G=Q[list(pv),list(pv)]
    L,D=G.LDLdecomposition(hermitian=False)
    L=[[F(x) for x in row] for row in L.tolist()]
    d=[F(D[i,i]) for i in range(G.rows)]
    assert all(t>0 for t in d)
    v=[0]*G.rows
    G0=np.array(G,dtype=np.int64)
    sols={}
    def rec(k,rem):
        if k<0:
            q=int(np.array(v)@G0@np.array(v))
            assert 0<=q<=radius
            sols.setdefault(q,[]).append(tuple(v))
            return
        c=sum(L[j][k]*v[j] for j in range(k+1,len(v)))
        r=rem/d[k]
        if r<0:return
        m,den=c.numerator,c.denominator
        t=r*den*den
        t=math.isqrt(t.numerator//t.denominator)
        lo=(-t-m+den-1)//den
        hi=(t-m)//den
        for z in range(lo,hi+1):
            v[k]=z
            cost=d[k]*(z+c)**2
            if cost<=rem:rec(k-1,rem-cost)
        v[k]=0
    rec(len(v)-1,F(radius))
    assert len(set(it.chain.from_iterable(sols.values())))==sum(map(len,sols.values()))
    return pv,G0,sols

def h0_matrix():
    H=np.zeros((50,19),dtype=np.int64)
    for i,j in enumerate((2,4,3,5,9,7,6,11,10,8,49)):
        H[j,i]=1
    H[30,11]=1;H[31,11]=-1
    H[42,12]=-1;H[44,12]=1
    for i in range(6):H[12+i,13+i]=1
    return H

# A17's 13 left-anchored all-order statistics, using A17's IDs.
# H=LA(A)+LB(S-A); their reversal-complements also belong to narrow MAK.
SUMS=[(0,-1,0,1,0,0),(0,-1,0,1,0,0),(0,-1,1,0,0,0),
 (0,-1,1,1,-1,0),(0,-1,1,1,-1,0),(0,0,0,0,0,0),
 (0,0,0,0,0,0),(0,0,0,0,0,0),(0,0,0,1,-1,0),
 (0,0,0,2,-1,-1),(0,0,1,0,-1,0),(0,0,1,0,-1,0),(1,-1,1,-1,0,0)]
AS=[(0,0,0,0,-1,-1),(0,0,0,0,0,0),(0,0,0,0,0,0),
 (0,0,1,0,-2,-1),(0,0,1,0,-1,-1),(0,0,0,0,-1,-1),
 (0,0,0,0,0,0),(0,1,0,0,0,0),(0,0,0,0,0,0),
 (0,0,0,0,-1,-1),(0,0,0,0,0,0),(0,1,1,0,-1,0),(0,0,0,0,1,1)]

def known_scores(W,Wr):
    for i,(S,A) in enumerate(zip(SUMS,AS)):
        v=np.zeros(50,dtype=np.int64)
        v[24:30]=A;v[30:36]=np.array(S)-A
        yield 'L'+str(i+1), W@v
        yield 'R'+str(i+1), -Wr@v

def main():
    p,N,Q,b,K,V,A=moment_data()
    pv,G,sols=shells(Q,48)
    assert {q:len(ys) for q,ys in sorted(sols.items())}=={
        0:1,8:4,16:6,24:10,32:28,40:44,48:100}
    W={n:np.array([features(w)[:50] for w in it.permutations(range(n))])
       for n in range(4,9)}
    W45=np.concatenate([W[4],W[5]])
    Wr45=np.array([features(w[::-1])[:50] for n in (4,5)
                  for w in it.permutations(range(n))])
    known={tuple(score):name for name,score in known_scores(W45,Wr45)}
    H=h0_matrix();N=np.array(N,dtype=np.int64);b=np.array(b,dtype=np.int64).ravel()
    # Check the covariance weight in the macro-null normal form.
    c=(A[5,:50,50]-2*A[4,:50,50]+A[3,:50,50])@H
    assert list(c)==[60]*10+[180,-72,48,1080,1176,1164,1104,1116,1200]
    tasks=[(q,y) for q in (24,48) for y in sols[q]]
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'census'
        sub.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name(
                 'mak_shell_census14.cpp')),'-o',str(exe)],check=True)
        def run(task):
            q,y=task;x=np.zeros(32,dtype=np.int64);x[list(pv)]=y;c=N@x
            lines=['1',' '.join(map(str,[q,int(x@b),*y]))]
            lines+=[' '.join(map(str,W[n][:,p]@c)) for n in W]
            out=sub.run([str(exe)],input='\n'.join(lines)+'\n',text=True,
                        stdout=sub.PIPE,check=True).stdout
            counts=tuple(map(int,re.search(
              r'S4 pairs (\d+) S5 nonempty bases (\d+) S5 hist (\d+) S5 hist\+cov (\d+) S6 (\d+) S7 (\d+)',out).groups()))
            found=[]
            for line in out.splitlines():
                if not line.startswith('SOLUTION '):continue
                q1,*v=map(int,line.split()[1:])
                assert q1==q and tuple(v[:15])==y and len(v)==34
                raw=H@v[15:];raw[p]+=c
                found.append(known[tuple(W45@raw)])
            assert int(re.search(r'S8 survivors (\d+)',out).group(1))==len(found)
            return q,counts,found
        with ThreadPoolExecutor(max_workers=4) as pool:
            ans=list(pool.map(run,tasks))
    expected={24:((2614468,2602701,3233,56,0,0),[]),
              48:((25607840,25428694,45874,896,10,10),
                  sorted(side+str(i) for side in 'LR' for i in (2,3,8,9,11)))}
    for q in (24,48):
        rows=[a for a in ans if a[0]==q]
        counts=tuple(map(sum,zip(*(a[1] for a in rows))))
        found=sorted(it.chain.from_iterable(a[2] for a in rows))
        assert (counts,found)==expected[q],(q,counts,found)
        print('shell',q,'directions',len(rows),'counts',counts,'survivors',found)
    print('PASS: sharp positive macro norm 1/30, exactly ten all-order statistics')
if __name__=='__main__':main()
