"""Recompute every algebraic certificate in the bounded family.
Usage: python verify.py [start end] (orbit indexes, optional chunking).
Requires Python 3 and SymPy 1.14.0; no downloaded data.
"""
from frag import Grammar, sep, contains
from modcert import find_cert
from tower import solve
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys

def sym(p):
    n=len(p);q=tuple(n+1-i for i in p[::-1])
    return tuple(q.index(i)+1 for i in range(1,n+1))
def mirror(B):return tuple(sorted(sym(p) for p in B))
def key(B):return min(tuple(sorted(B)),mirror(B))
def cases(m):
    B4=[b for b in sep(4) if contains(b,(2,3,1))];B5=[b for b in sep(5) if contains(b,(2,3,1))]
    assert len(B4)==8 and len(B5)==48
    for long in combinations(B5,m):
        a=[b for b in B4 if not any(contains(c,b) for c in long)]
        for mask in range(1<<len(a)):
            yield tuple(a[i] for i in range(len(a)) if mask>>i&1)+long

def parse_manifest():
    d={}
    for line in Path(__file__).with_name('tower-manifest.txt').read_text().splitlines():
        b,p=line.split();B=tuple(tuple(map(int,s)) for s in b.split(','));k=key(B)
        assert k not in d;d[k]=(B,int(p))
    assert len(d)==172 and Counter(p for B,p in d.values())=={3:150,17:22}
    return d

def main():
    bases=[list(cases(m)) for m in (1,2)];assert list(map(len,bases))==[3488,31088]
    weights=[Counter(key(B) for B in fam) for fam in bases]
    keys=sorted(set(weights[0])|set(weights[1]));assert len(keys)==18047
    manifest=parse_manifest();assert set(manifest)<=set(keys)
    start=int(sys.argv[1]) if len(sys.argv)>1 else 0;end=int(sys.argv[2]) if len(sys.argv)>2 else len(keys)
    count=Counter();famcount=[Counter(),Counter()]
    for i,k in enumerate(keys[start:end],start):
        if k in manifest:
            B,p=manifest[k];F,T=solve(Grammar(B),p);assert not T.base(),(i,B,p)
            typ='tower'
        else:
            c=find_cert(k,primes=(17,))
            if c is None and mirror(k)!=k:c=find_cert(mirror(k),primes=(17,))
            assert c is not None,(i,k)
            typ='place'
        count[typ]+=1
        for f in range(2):famcount[f][typ]+=weights[f][k]
        if (i-start+1)%500==0:print('verified',i+1,dict(count),flush=True)
    print('PASS orbit interval',start,end,dict(count),'weighted families',famcount,flush=True)
    if start==0 and end==len(keys):
        assert count=={'place':17875,'tower':172}
        assert famcount==[{'place':3450,'tower':38},{'place':30806,'tower':282}]
if __name__=='__main__':main()
