"""Exact diagnostics for support-span and two-/three-support arguments.
Uses only the Python standard library. The sample is not a classification.
"""
from itertools import combinations, product
from collections import Counter
from math import gcd, comb
from random import Random
from fractions import Fraction

def det(a,b): return a[0]*b[1]-a[1]*b[0]
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def wt(d): return sum(max(0,x) for x in d)
def rank(M):
    B={}
    for r in M:
        v=list(map(Fraction,r))
        for j,u in sorted(B.items()):
            c=v[j]
            if c: v=[x-c*y for x,y in zip(v,u)]
        j=next((i for i,x in enumerate(v) if x),None)
        if j is not None: B[j]=[x/v[j] for x in v]
    return len(B)

def sample(k,h,rng):
    H=rng.randrange(max(4,h//12),max(5,h//2))
    z=[(rng.randrange(-H,H+1),rng.randrange(-H,H+1)) for _ in range(k-1)]
    z.append(tuple(-sum(x[j] for x in z) for j in range(2)))
    minors=[det(a,b) for a,b in combinations(z,2)]
    if 0 in minors or gcd(*minors)!=1:return None
    a,b=max(combinations(z,2),key=lambda ab:abs(det(*ab)))
    D=abs(det(a,b)); X=h*(abs(a[1])+abs(b[1]))//D; Y=h*(abs(a[0])+abs(b[0]))//D
    if X*Y>2500:return None
    P={}
    for p in product(range(-X,X+1),range(-Y,Y+1)):
        if gcd(*p)!=1:continue
        d=tuple(dot(p,r) for r in z)
        if wt(d)<=h:P[p]=d
    if len(P)<4 or any(0 in d for d in P.values()):return None
    if any(len({d[i] for d in P.values()})!=len(P) for i in range(k)):return None
    return z,P

def minimum_fan(P,i):
    P={p:d for p,d in P.items() if d[i]<0}
    P={p:d for p,d in P.items() if not any(r!=p and all(max(0,x)<=max(0,y) for x,y in zip(e,d)) for r,e in P.items())}
    return P

def terms(P,i,h):
    rows=[j for j in range(len(next(iter(P.values())))) if j!=i]
    def join(T):
        mx=[max(0,*(P[p][j] for p in T)) for j in rows]
        if sum(mx)>h:return None
        return tuple(v for j,x in zip(rows,mx) for v in (max(T,key=lambda p:P[p][j]) if x else (0,0)))
    pos=[];neg=[];num=0
    for p in P:
        pos.append(join((p,)));num+=comb(h-wt(P[p])+len(rows),len(rows))
    for a,b in combinations(P,2):
        if abs(det(a,b))!=1:continue
        L=join((a,b))
        if L is not None:neg.append(L)
    triples=set()
    for a,b in combinations(P,2):
        if abs(det(a,b))==1 and add(a,b) in P:triples.add(tuple(sorted((a,b,add(a,b)))))
    for T in triples:
        L=join(T)
        if L is not None:pos.append(L)
    assert all(L is not None for L in pos)
    return pos,neg

def criterion(P,N):
    p,n,t=rank(P),rank(N),rank(P+N)
    return t-p>=2 or t-n>=2 or (t-p==t-n==1)

def classify_supports(P,i):
    S={frozenset(j for j,x in enumerate(d) if x>0) for d in P.values()}
    if len(S)==2:return 'two'
    if len(S)==3:
        for a,b in combinations(S,2):
            if a&b:continue
            c=next(s for s in S if s not in (a,b))
            if (a&c and b&c and a-c and b-c and c<=a|b):return 'sliding'
    return 'other'

def check():
    rng=Random(99); stats=Counter();examples=[]
    for _ in range(90000):
        k=5;h=rng.randrange(20,181);v=sample(k,h,rng)
        if v is None:continue
        z,P=v;stats['profiles']+=1
        any_test=False;minM=10**9
        for i in range(k):
            F=minimum_fan(P,i)
            if not F:continue
            minM=min(minM,len(F)); stats['oriented']+=1
            A,B=terms(F,i,h)
            cat=classify_supports(F,i)
            if len(F)>=3:stats[cat]+=1
            if criterion(A,B):stats['span_test']+=1; any_test=True
            if len(F)<=5 or cat in ('two','sliding'):any_test=True
            if len(F)>=6 and cat in ('two','sliding'):stats['long_support']+=1
            if len(F)>=6 and cat=='other' and not criterion(A,B):stats['hard_oriented']+=1
        if minM>=6:
            stats['all_orientations_long']+=1
            if not any_test:
                stats['not_covered']+=1
                if len(examples)<2:examples.append((h,z,len(P)))
        if stats['profiles']>=600:break
    print(dict(stats));print('uncovered sample examples (not counterexamples):',examples)
    checked=0
    for N in range(1,101):
        for r in range(N):
            for p in range(N+1):
                q=N+r-p
                if not 0<=q<=N:continue
                assert r!=p or r!=q
                checked+=1
    print('intercept coefficient zero-leading cases:',checked)
if __name__=='__main__':check()
