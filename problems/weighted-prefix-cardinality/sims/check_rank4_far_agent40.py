#!/usr/bin/env python3
"""Rank-four signed tails, absent pure-b marker or exponent >= 3.
Run from any directory; C++17 and Python standard library only.
"""
from collections import Counter
from fractions import Fraction as F
from math import comb, lcm
from pathlib import Path
import subprocess
import tempfile
from check_rank4_m2_agent40 import g, cost

ROOT=Path(__file__).resolve().parent
FAIL={(3,3,4):220,(4,3,3):2039,(4,3,4):6224,(4,4,3):2,(4,4,4):445,(4,4,5):1955}
BASES={(3,3,4):109,(4,3,3):290,(4,3,4):546,(4,4,3):1,(4,4,4):99,(4,4,5):287}
XS=list(dict.fromkeys([F(2,3),F(3,5),F(13,20),F(7,10),F(11,20),F(1,2),F(3,4),F(4,7)]+[F(a,100) for a in range(30,91)]))
XY=[(F(2,3),F(11,32))]+[(x,y) for x in XS for y in (1/sum(x**r for r in range(9)),1-x)]

def exterior(i,t,m):
    if i==1:return min(t+1,m)
    return sum(comb(k+i-2,i-2)*min(t-k+1,m) for k in range(t+1))

def prep(vs,S,m,c):
    out=[]
    for x,y in XY:
        K=1-y**m if m<=S else F(1);w=[x**i*y**t for i,t in vs]
        den=lcm(K.denominator,*(wi.denominator for wi in w));K=int(K*den);ww=[int(wi*den) for wi in w]
        order=sorted(range(len(w)),key=lambda k:F(c[k],ww[k]),reverse=True)
        out.append((K,[(k,c[k],ww[k]) for k in order if c[k]]))
    return out

def cert(u,B,T):
    for K,o in T:
        val=0
        for k,c,w in o:
            maxw=u[k]*w
            if maxw>K:
                if val*w+c*K<(B+1)*w:return True
                break
            K-=maxw;val+=c*u[k]
        else:
            if val<=B:return True
    return False

def make_params(path):
    def matrix(x):return [[sum(x**g for g in range(5-u)) if v==0 else x**(4-u+v) for v in range(5)] for u in range(5)]
    def check(x,y,q):
        assert min(q)>0
        assert all(y*sum(w*v for w,v in zip(row,q))<=qi for qi,row in zip(q,matrix(x)))
    check(F(2,3),F(11,32),[11498,11313,11037,10622,10000])
    ps=list(dict.fromkeys([67,60,65,70,55,50,75,57]+list(range(30,91))))
    rows=[(2,3,11,32)]
    for p in ps:
        x=F(p,100); M=matrix(x);D=100**8
        A=[[int(D*w) for w in row] for row in M]
        assert all(F(w,D)==M[u][v] for u,row in enumerate(A) for v,w in enumerate(row))
        q=[1]*5
        for _ in range(12):q=[sum(w*v for w,v in zip(row,q)) for row in A]
        y=min(F(D*qi,sum(w*v for w,v in zip(row,q))) for qi,row in zip(q,A));n=int(y*10000);y=F(n,10000)
        check(x,y,q)
        rows.extend([(p,100,n,10000),(p,100,100-p,100)])
    assert len(rows)==123
    path.write_text(''.join(' '.join(map(str,row))+'\n' for row in rows))

def run(tmp):
    census=tmp/'census';bounds=tmp/'bounds';target=tmp/'target'
    for name,out in [('rank4_profiles_agent40.cpp',census),('far4_bounds.cpp',bounds),('rank4_far_target_agent40.cpp',target)]:
        subprocess.run(['g++','-O3','-std=c++17',str(ROOT/name),'-o',str(out)],check=True)
    profiles=tmp/'profiles.tsv'
    with profiles.open('w') as f:subprocess.run([str(census),'0'],stdout=f,check=True)
    P=[tuple(map(int,l.split())) for l in profiles.read_text().splitlines()]
    assert len(P)==len(set(P))==5615
    assert [max(sum(v[:j]) for v in P) for j in range(1,5)]==[2,3,4,5]
    failed=set()
    for j in range(1,5):
        for S in range(2,j+2):
            for m in range(3,S+2):
                vs=[(i,t) for t in range(1,S+1) for i in range(1,5)]
                c=[cost(i,j,S-t) for i,t in vs];B=g(j,S)-g(j,S-m)
                pp={tuple(v[k] if t<=2 and c[k] else exterior(i,t,m) if t>=3 and c[k] else 0 for k,(i,t) in enumerate(vs)) for v in P}
                T=prep(vs,S,m,c)
                bad=sum(not cert(v,B,T) for v in pp)
                if bad:failed.add((j,S,m))
                print('dual',j,S,m,'bad',bad,'/',len(pp),flush=True)
    assert failed==set(FAIL),failed
    params=tmp/'params.tsv';make_params(params)
    for case,n in FAIL.items():
        j,S,m=case;args=list(map(str,case));tp=tmp/'targets.tsv'
        with tp.open('w') as f:subprocess.run([str(bounds),*args,'7',str(profiles),str(params)],stdout=f,check=True)
        assert len(tp.read_text().splitlines())==n
        # All reversal-reduced low bases, with the largest marker-free
        # degree-four base split into 64 disjoint choices of six B2 words.
        if case==(4,4,5):
            batches=[(0,220),(220,250),(250,282),(282,286)]+[(286,287,6,l,r) for l,r in [(0,8),(8,16),(16,32),(32,64)]]
        elif case==(4,3,4):batches=[(0,300),(300,540),(540,546)]
        else:batches=[(0,BASES[case])]
        for batch in batches:
            result=subprocess.check_output([str(target),*args,str(tp),str(params),*map(str,batch)],text=True)
            print(result,end='',flush=True)
            assert result.startswith('PASS ') and f'bases={BASES[case]} ' in result and f'checked={batch[1]-batch[0]} ' in result
    print('COMPLETE: all finite m>=3 / absent-marker cases',flush=True)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as d:run(Path(d))
