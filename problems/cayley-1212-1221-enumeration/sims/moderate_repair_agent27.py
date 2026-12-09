"""Independent ordered-triple enumeration and repair-preimage gas replay.
No external packages.  python check_moderate.py [maximum alphabet, default 5].
For k<=5 visits every ordered triple diagram, not just avoiders.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import prod
import sys


def diagrams(k):
    n=k-1; stage=[0]*n; tokens=[(k,0)]
    def go():
        if len(tokens)==3*n+1:
            yield tuple(tokens+[(k,2)]); return
        for i in range(n):
            if stage[i]<3:
                tokens.append((i+1,stage[i]));stage[i]+=1
                yield from go()
                stage[i]-=1;tokens.pop()
    yield from go()


def positions(word):return {tok:i for i,tok in enumerate(word)}

def pmap(q,k):
    return {a:next(b for b in range(a+1,k+1)
                   if q[b,0]<q[a,0]<q[a,2]<q[b,2])
            for a in range(1,k)}

def literal_valid(v,k):
    q=positions(v)
    if any(q[a,0]<q[b,0]<q[b,2]<q[a,2]
           for a in range(1,k) for b in range(a+1,k+1)):return False
    p=pmap(q,k)
    word=[p[a] if e==1 else a for a,e in v]
    for a in range(1,k):
        c=Counter(word[q[a,0]+1:q[a,2]])
        if any(c[b]>1 for b in range(a+1,k+1)):return False
    # Direct latest-closing witness check; ensures literal saturation.
    for a in range(1,k):
        i=q[a,1];b=p[a]
        if max((d for d in range(1,b) if q[d,0]<i<q[d,2]),
               key=lambda d:q[d,2])!=a:return False
    return True

def repair(v,k):
    q=positions(v);v=list(v)
    E=tuple((b,s) for b in range(1,k) for s in (0,2)
            if any(q[a,0]<q[b,s]<q[a,2] for a in range(1,b)))
    for b in sorted({b for b,s in E},reverse=True):
        lo,hi=q[b,0],q[b,2]
        a0=a2=b
        while True:
            old=lo,hi
            for a in range(1,b):
                f,l=q[a,0],q[a,2]
                if f<hi and l>lo:
                    if f<lo:lo,a0=f,a
                    if l>hi:hi,a2=l,a
            if old==(lo,hi):break
        assert (a0!=b)==((b,0) in E)
        assert (a2!=b)==((b,2) in E)
        if a0!=b:
            v.remove((b,0));v.insert(v.index((a0,0)),(b,0))
        if a2!=b:
            v.remove((b,2));v.insert(v.index((a2,2))+1,(b,2))
        q=positions(v)
    ch=[[] for _ in range(k+1)]
    for a,b in pmap(q,k).items():ch[b].append(a)
    for kids in ch:kids.sort(key=lambda a:q[a,0])
    return tuple(tuple(kids) for kids in ch),E

def data(T):
    k=len(T)-1;s=[1]*(k+1)
    for v in range(1,k+1):s[v]=1+sum(s[w] for w in T[v])
    G=prod(3*s[v]-2 for v in range(1,k))
    edges={}
    for v in range(1,k):
        if T[v]:
            for side,w in [(0,T[v][0]),(2,T[v][-1])]:
                a=s[w];r=s[v]-a
                q=Fraction((3*a-1)*(3*r-2),2*(3*s[v]-2))
                assert q<=Fraction(3,2)*min(a,r)
                edges[v,side]=(w,q,3*a)
    assert sum(q*q for w,q,bad in edges.values())<=9*k*k
    return G,edges

def isolated(E,edges):
    nodes=[v for v,side in E]
    return len(nodes)==len(set(nodes)) and all(edges[e][0] not in nodes for e in E)

def matchings(edges):
    es=list(edges);n=len(es)
    def go(i,used,E):
        if i==n:yield tuple(E);return
        yield from go(i+1,used,E)
        e=es[i];v=e[0];w=edges[e][0]
        if v not in used and w not in used:
            yield from go(i+1,used|{v,w},E+[e])
    yield from go(0,set(),[])

def main(N=5):
    total=valid=groups=ind_sets=0
    for k in range(1,N+1):
        C=Counter();seen=0
        for v in diagrams(k):
            seen+=1
            if literal_valid(v,k):C[repair(v,k)]+=1
        trees={T for T,E in C};cache={T:data(T) for T in trees}
        for (T,E),count in C.items():
            G,edges=cache[T];nodes={v for v,side in E};U=Fraction(G)
            for e in E:
                w,q,bad=edges[e]
                U*=bad if w in nodes else q
            assert count<=U,(k,T,E,count,U)
            if isolated(E,edges):assert count==U,(k,T,E,count,U)
        for T,(G,edges) in cache.items():
            assert C[T,()]==G
            for E in matchings(edges):
                expected=G*prod(edges[e][1] for e in E)
                assert expected.denominator==1
                assert C[T,E]==expected,(k,T,E,C[T,E],expected)
                ind_sets+=1
        total+=seen;valid+=sum(C.values());groups+=len(C)
        print(k,'ordered diagrams',seen,'valid',sum(C.values()),'trees',len(trees),
              'nonempty preimage classes',len(C),'isolated matchings checked',ind_sets,flush=True)
    print('PASS',total,'diagrams;',valid,'literal saturated diagrams;',groups,
          'preimage bounds;',ind_sets,'exact isolated matchings')

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 5)
