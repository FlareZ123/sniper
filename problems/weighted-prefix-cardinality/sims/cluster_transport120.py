"""Exact integer diagnostics for clustered Gaussian-to-dyadic transport.
Usage: python cluster_transport120.py injective.txt repeated.txt
Each input file has one digit-labelled macro dictionary per line, words space-separated.
Default reads the repository's original witness JSON files if no args.
The finite diagnostic is not the analytic uniform-in-M proof.
"""
from collections import Counter, defaultdict
from itertools import product
from math import comb
from random import Random
from fractions import Fraction
from pathlib import Path
import sys,json


def expand(c,s=1):
    for _ in range(s):
        d=[0]*(len(c)+1)
        for j,x in enumerate(c): d[j]+=x;d[j+1]+=x
        c=d
    return c

def mass(c):return sum(x<<j for j,x in enumerate(c))

def take(c,w,lo=0,hi=None):
    c=c.copy();sel=[0]*len(c)
    if hi is None:hi=len(c)-1
    for a in range(hi,lo-1,-1):
        v=min(c[a],w>>a);c[a]-=v;w-=v<<a;sel[a]=v
    return (c,sel) if not w else (None,None)


def allocate(stock,groups,d):
    c=stock.copy();out={}
    for (s,A),n in sorted(groups.items(),key=lambda x:x[0][1]-x[0][0],reverse=True):
        u=A-s
        if u<0 or u>=len(stock):return None
        T=(1<<u)*((n*(1<<s)+3**s-1)//3**s)
        assert 0<=3**s*T-n*(1<<A)<3**s*(1<<u)
        c,sel=take(c,T,max(0,u-d),u)
        if c is None:return None
        out[s,A]=sel
    return out


def transport(counts,M,H):
    by=defaultdict(Counter)
    for (r,s,A),n in counts.items():
        if n:by[r][s,A]+=n
    nsrc=sum(counts.values());total=0;worst=0;groupchecks=0
    stock=[1];depth=0
    maxr=max(by,default=0)
    for r in range(maxr+1):
        groups=by[r];k=r*M
        stock=expand(stock,k-depth);depth=k
        if r==0:
            targets=Counter()
            for (s,A),n in groups.items():targets[s]+=n<<A
            for s in sorted(targets):
                stock=expand(stock,s-depth);depth=s
                stock,sel=take(stock,targets[s]);assert stock is not None
                total+=sum(sel)
            continue
        if not groups:continue
        assert all(0<=A-s<=k for s,A in groups)
        lo=-1;hi=k
        if allocate(stock,groups,hi) is None:return None
        while hi-lo>1:
            d=(lo+hi)//2
            if allocate(stock,groups,d) is None:lo=d
            else:hi=d
        d=hi;worst=max(worst,d)
        alloc=allocate(stock,groups,d);selected=defaultdict(Counter)
        for (s,A),anc in alloc.items():
            n=groups[s,A];desc=expand(anc,s)
            assert mass(desc)>=n<<A
            assert all(not x or A-s-d<=j<=A for j,x in enumerate(desc))
            rem,sel=take(desc,n<<A);assert rem is not None
            assert mass(sel)==n<<A and sum(sel)<=n*(1<<(s+d))
            for j,x in enumerate(sel):selected[s][j]+=x
            total+=sum(sel);groupchecks+=1
        # Put only selected leaves into the actual trie; unused rounded ancestors
        # release their remaining branches for the next physical cluster.
        for s in sorted(selected):
            stock=expand(stock,k+s-depth);depth=k+s
            assert len(stock)==depth+1
            for j,x in selected[s].items():stock[j]-=x
            assert min(stock)>=0
    assert total<=nsrc*(1<<(H+worst))
    return worst,groupchecks,total,nsrc


def conv(a,b):
    out=Counter()
    for (r,A),x in a.items():
        for (t,B),y in b.items():out[r+t,A+B]+=x*y
    return out


def profile(code,M,m,rng):
    k=1+max(int(z) for w in code for z in w)
    labels=[Counter() for _ in range(k)];continuation=Counter()
    for bits in product(range(2),repeat=m):
        A=sum(bits)
        if A in (0,m):continue
        i=rng.randrange(k+2)
        if i<k:labels[i][0,A]+=1
        elif i==k:continuation[A]+=1
    if not continuation:continuation[1]=1;labels=[Counter() for _ in range(k)]
    # Arbitrary nonmonotone/soft score labels, with unused portions. All blocks
    # stay within a fixed central score band (integer bounds for the diagnostic).
    for A in range(M+1):
        if (3*A-2*M)**2>8*M:continue
        left=comb(M,A)
        cuts=sorted([0,left]+[rng.randrange(left+1) for _ in range(k)])
        ns=[cuts[i+1]-cuts[i] for i in range(k+1)];rng.shuffle(ns)
        for i,n in enumerate(ns[:k]):
            if n:
                for a,c in continuation.items():labels[i][1,A+a]+=n*c
    out=Counter()
    for w in code:
        h=Counter({(0,0):1})
        for z in w:h=conv(h,labels[int(z)])
        for (r,A),n in h.items():
            if n:out[r,len(w)*m,A]+=n
    # Arbitrary grouped deletions preserve codehood; check both complete and subprofiles.
    if rng.randrange(3)==0:
        out=Counter({x:rng.randrange(n+1) for x,n in out.items()})
        out=+out
    assert sum(Fraction(n*(1<<A),3**(r*M+s)) for (r,s,A),n in out.items())<1
    return out


def load():
    if len(sys.argv)>1:
        return [line.split() for p in sys.argv[1:] for line in Path(p).read_text().splitlines() if line.strip()]
    root=Path(__file__).resolve().parent/'depth5-agent35'
    return [v['code'] for p in ['witnesses.json','repeated-witnesses.json'] for v in json.loads((root/p).read_text())]


def main():
    rng=Random(1204203);codes=load();cases=groups=worst=0;ratio=Fraction(0);fail=[]
    for i,code in enumerate(codes):
        for M in [32,64]:
            for m in [2,3]:
                for _ in range(1):
                    P=profile(code,M,m,rng)
                    if not P:continue
                    result=transport(P,M,max(map(len,code))*m)
                    if result is None:fail.append((i,M,m));continue
                    d,g,sz,n=result;cases+=1;groups+=g;worst=max(worst,d);ratio=max(ratio,Fraction(sz,n))
    print('PASS cases',cases,'integer groups',groups,'max shift',worst,'max size ratio',float(ratio),'finite failures',fail)

if __name__=='__main__':main()
