#!/usr/bin/env python3
"""Exact diagnostic: literal connected-subset masks vs closed-form deck."""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, product
from math import comb

def mul(p,q):
    z=Counter()
    for a,c in p.items():
        for b,d in q.items():
            z[tuple(x+y for x,y in zip(a,b))]+=c*d
    return +z

def structural(m):
    n=2*m+1;r=2*m
    A=tuple(range(m)); B=tuple(range(m,2*m))
    edges=[(i,j) for C in (A,B) for i in C for j in C if i<j]
    edges += [(i,m+i) for i in A]+[(i,r) for i in B]
    adj=[0]*n
    for i,j in edges:
        adj[i]|=1<<j;adj[j]|=1<<i
    masks=[]
    for mask in range(1,1<<n):
        c=mask&-mask
        while True:
            d=c
            for i in range(n):
                if c>>i&1:d |= adj[i]&mask
            if d==c:break
            c=d
        if c==mask:masks.append(mask)
    return edges,masks

def formula(pairs,r,k):
    zero=(0,)*k
    unit=[tuple(int(i==j) for i in range(k)) for j in range(k)]
    A=B=P=Counter({zero:1})
    for a,b in pairs:
        A=mul(A,Counter([zero,unit[a]]))
        B=mul(B,Counter([zero,unit[b]]))
        P=mul(P,Counter([zero,unit[a],unit[b]]))
    F=mul(A,B);F.update(B);F.subtract(P);assert min(F.values())>=0
    D=mul(+F,Counter([zero,unit[r]]));D.update(A);D[zero]-=2
    assert min(D.values())>=0
    return +D

def literal(m,pairs,r,k,masks):
    labels=[a for a,b in pairs]+[b for a,b in pairs]+[r]
    cb=[sum(1<<i for i,x in enumerate(labels) if x==j) for j in range(k)]
    return Counter(tuple((s&b).bit_count() for b in cb) for s in masks)

def key(d):return tuple(sorted(d.items()))
def inv(pairs,r,k):
    return (r,tuple(sum(a==i for a,b in pairs) for i in range(k)),tuple(sum(b==i for a,b in pairs) for i in range(k)),tuple(sorted(tuple(sorted(p)) for p in pairs)))

def decode_invariants(m,d,k):
    n=2*m+1
    T=next(a for a in d if sum(a)==n)
    s2=tuple(sum(a[j]*c for a,c in d.items() if sum(a)==2) for j in range(k))
    s3=tuple(sum(a[j]*c for a,c in d.items() if sum(a)==3) for j in range(k))
    B=tuple(s2[j]-m*T[j] for j in range(k))
    C=m*(m+1)//2
    A=tuple((s3[j]-C*T[j])//(m-1)-2*B[j] for j in range(k))
    R=tuple(T[j]-A[j]-B[j] for j in range(k))
    assert sum(R)==1 and set(R)<=set((0,1));r=R.index(1)
    U=[]
    for i in range(k):
        for j in range(i,k):
            e=tuple(int(t==i)+int(t==j) for t in range(k))
            clique=comb(A[i],2)+comb(B[i],2) if i==j else A[i]*A[j]+B[i]*B[j]
            root=(B[i] if r==i else 0) if i==j else (B[j] if r==i else 0)+(B[i] if r==j else 0)
            c=d[e]-clique-root;assert c>=0
            U.extend([(i,j)]*c)
    return r,A,B,tuple(U)

def main():
    checks=0
    for m in range(3,6):
        edges,masks=structural(m)
        for k in (2,3):
            groups=defaultdict(set); rev={}
            for pairs in combinations_with_replacement(list(product(range(k),repeat=2)),m):
                for r in range(k):
                    d=literal(m,pairs,r,k,masks)
                    assert d==formula(pairs,r,k)
                    z=inv(pairs,r,k)
                    assert decode_invariants(m,d,k)==z
                    q=key(d)
                    groups[q].add(z)
                    rev.setdefault(z,set()).add(q)
                    checks+=1
            assert all(len(v)==1 for v in groups.values())
            assert all(len(v)==1 for v in rev.values())
            multiplicity=Counter()
            for pairs in combinations_with_replacement(list(product(range(k),repeat=2)),m):
                for r in range(k): multiplicity[inv(pairs,r,k)]+=1
            mx=max(multiplicity.values())
            assert mx==(1 if k==2 else m//3+1)
            print('m',m,'k',k,'literal label orbits',sum(multiplicity.values()),'deck classes',len(groups),'max class',mx)
    fam=0
    for m in range(3,51):
        d=m//3;s=m%3
        signatures=[];orbits=set()
        for t in range(d+1):
            p=tuple(sorted([(0,1),(1,2),(2,0)]*t+[(1,0),(2,1),(0,2)]*(d-t)+[(0,0)]*s))
            orbits.add(p);signatures.append(inv(p,0,3));fam+=1
        assert len(set(signatures))==1 and len(orbits)==d+1
    print('PASS',checks,'literal connected-deck comparisons and decodes;',fam,'explicit sharp class members')

if __name__=='__main__':main()
