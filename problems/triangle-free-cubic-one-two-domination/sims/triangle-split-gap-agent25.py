"""Exact seeded matching-deficiency and domination witness checks."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
from random import Random
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location('triangle_split',Path(__file__).with_name('triangle-split-agent25.py'))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)

def regularize(triples,r):
    out=list(triples);stubs=[]
    for i in range(3):
        deg=[0]*r
        for t in triples:deg[t[i]]+=1
        assert max(deg,default=0)<=3
        stubs.append([v for v,d in enumerate(deg) for _ in range(3-d)])
    for j,(a,b,c) in enumerate(zip(*stubs)):
        d=r+j
        out.extend([(a,d,d),(d,b,d),(d,d,c),(d,d,d)])
    R=r+len(stubs[0]);Q=base.host(out)
    assert all((i,x) in Q for i in range(3) for x in range(R))
    return out,R

def maximum(triples):
    n=len(triples);A=[0]*n
    for i,j in combinations(range(n),2):
        if any(a==b for a,b in zip(triples[i],triples[j])):
            A[i]|=1<<j;A[j]|=1<<i
    @lru_cache(None)
    def go(S):
        if not S:return (0,0)
        v0=(S&-S).bit_length()-1; seen=front=1<<v0
        while front:
            i=(front&-front).bit_length()-1;front^=1<<i
            x=A[i]&S&~seen;seen|=x;front|=x
        if seen!=S:
            a,x=go(seen);b,y=go(S^seen);return a+b,x|y
        verts=[i for i in range(n) if S>>i&1]
        v=min(verts,key=lambda i:(A[i]&S).bit_count())
        if (A[v]&S).bit_count()<=1:
            k,T=go(S&~(A[v]|(1<<v)));return k+1,T|(1<<v)
        v=max(verts,key=lambda i:(A[i]&S).bit_count())
        a,X=go(S&~(1<<v));b,Y=go(S&~(A[v]|(1<<v)))
        return (a,X) if a>=b+1 else (b+1,Y|(1<<v))
    k,M=go((1<<n)-1);return [i for i in range(n) if M>>i&1]

def witness(Q,chosen,R):
    B={v for v in Q if v[0]==0}|{(3,i) for i in chosen}
    bad={v for v,N in Q.items() if len(N&B)!=1};assert len(bad)==3*(R-len(chosen))
    D=set();G=base.expand(Q)
    for v,N in Q.items():
        if v in bad:continue
        x,=N&B
        if v in B:D.update((v,e,x) for e in N-{x})
        else:
            D.update((v,x,f) for f in N-{x})
            D.update((v,e,x) for e in N-{x})
    for v,e,f in G:
        if v in bad or e in bad:D.add((v,e,f))
    assert all(len(N&D)>=1+(v in D) for v,N in G.items())
    assert len(D)<=20*R+16*(R-len(chosen))
    return len(D)

def main():
    rng=Random(251205);count=0;bad=0;maxdef=0
    for r in range(1,5):
        for trial in range(30):
            rows=[list(range(r))*3 for _ in range(3)]
            for row in rows:rng.shuffle(row)
            T=list(zip(*rows));T=[t for t in T if rng.random()<0.65]
            m=len(maximum(T));U,R=regularize(T,r);mu=len(maximum(U))
            assert R-mu==r-m
            V=base.connect(U);R2=max(max(t) for t in V)+1
            mv=maximum(V);assert R2-len(mv)==r-m
            assert R2<=12*r
            Q=base.host(V);assert len(list(base.component_sets(Q)))==1
            witness(Q,mv,R2);count+=1
            bad+=r-m>0;maxdef=max(maxdef,r-m)
    print('Exact deficiency and upper witness tests:',count,'positive defect:',bad,'max deficiency:',maxdef)
if __name__=='__main__':main()
