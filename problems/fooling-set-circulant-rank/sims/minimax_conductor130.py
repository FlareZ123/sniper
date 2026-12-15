#!/usr/bin/env python3
"""Exact finite diagnostics for the minimax conductor proof; not an unbounded proof."""
from itertools import product, combinations, combinations_with_replacement
from math import prod, isqrt
from fractions import Fraction

def vs(a):
    return list(product(*(range(x+1) for x in a)))

def blocks(a):
    return [tuple(x if bit else 0 for x,bit in zip(a,b))
            for b in product((0,1),repeat=len(a)) if 0<sum(b)<len(a)]

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def on(x,b):
    return all(not i or j for i,j in zip(x,b))

def covers(x,y,c):
    return all(z<=max(u,v) and (u==v or z==max(u,v)) for u,v,z in zip(x,y,c))

def phi(p,a):
    return 1 if not a else (p-1)*p**(a-1)

def w(p,x):
    return prod(phi(i,j) for i,j in zip(p,x))

def isprime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def check_pattern(a):
    N=sum(a); F=blocks(a)
    d=min(max(sum(b),N-sum(b)) for b in F); e=N-d
    if d==e:
        return (0,0,0,0,0)
    H=[b for b in F if sum(b)==d]
    p=(101,107,113,127,131)[:len(a)]
    # Use all top blocks for structural checks, minimum top for weight inequalities.
    Bmin=min(H,key=lambda b:w(p,b)); V=vs(a)
    count=[0]*5
    for B in H:
        A=sub(a,B); gap=d-e
        assert all(j>=gap for j in B if j)
        pureB=[x for x in V if on(x,B)]
        for s in range(e,d):
            low=[x for x in V if sum(x)<=s]
            high=[x for x in pureB if s<sum(x)<=d]
            for v in pureB:
                if sum(v)!=s: continue
                count[0]+=1
                deficit=sub(B,v); c=add(A,v)
                # No pure high witness can pair with another low or high pure witness.
                for x in high:
                    for y in low+high:
                        count[1]+=1
                        assert not covers(x,y,c),(a,B,s,v,x,y)
                seen=False
                for ix,x in enumerate(low):
                    for y in low[ix:]:
                        if not covers(x,y,c):continue
                        seen=True;count[2]+=1
                        # At least one exact partial conductor of an alternative full block.
                        options=[(C,sub(C,deficit)) for C in H
                                 if all(u<=z for u,z in zip(deficit,C))]
                        assert any(z==x or z==y for C,z in options),(a,B,v,x,y)
                        fullrem=any(t and u==t for t,u in zip(B,deficit))
                        if s>e: assert not fullrem
                        if not fullrem:
                            # Deficit is visible on the chosen partial conductor.
                            match=[(C,z) for C,z in options if z==x or z==y]
                            for C,z in match:
                                assert tuple(t-j if 0<j<t else 0 for t,j in zip(a,z))==deficit
                                assert w(p,z)*w(p,B)==w(p,v)*w(p,C)
                                if s==e:
                                    other=y if z==x else x
                                    assert other==sub(a,C)
                                    if C!=B:
                                        assert not on(other,A) and not on(other,B)
                                count[3]+=1
                        else:
                            assert s==e and sum(x)==sum(y)==e
                            assert all(j in (0,t) for t,j in zip(a,x)) # x is full
                            assert all(j in (0,t) for t,j in zip(a,y))
                            if on(x,A) or on(x,B) or on(y,A) or on(y,B):
                                assert {x,y}=={A,v}
                            if B==Bmin:
                                assert w(p,x)<=w(p,A) and w(p,y)<=w(p,A)
                                assert w(p,x)*w(p,y)==w(p,A)*w(p,v)
                            count[4]+=1
                assert seen
    return tuple(count)

def check_forest(a,p):
    N=sum(a); F=blocks(a); d=min(max(sum(b),N-sum(b)) for b in F); e=N-d
    if d==e:return 0
    B=min((b for b in F if sum(b)==d),key=lambda b:w(p,b));A=sub(a,B)
    full=[x for x in F if sum(x)==e]
    labels=[i for i,t in enumerate(B) if t==d-e]
    E=[]
    for i in labels:
        c=list(a);c[i]=0;c=tuple(c)
        E.append([(x,y) for x,y in combinations(full,2) if add(x,y)==c])
    n=0
    for edges in product(*E):
        adj={A:[]};parent={}
        def find(x):
            parent.setdefault(x,x)
            if parent[x]!=x:parent[x]=find(parent[x])
            return parent[x]
        for i,(x,y) in zip(labels,edges):
            assert find(x)!=find(y);parent[find(x)]=find(y)
            adj.setdefault(x,[]).append((y,i));adj.setdefault(y,[]).append((x,i))
        seen=set();baseline=w(p,A);paid=0
        for root in [A]+list(adj):
            if root in seen:continue
            stack=[root];seen.add(root);paid+=w(p,root)
            while stack:
                x=stack.pop()
                for y,i in adj[x]:
                    if y in seen:continue
                    seen.add(y);stack.append(y);paid+=w(p,y)
                    v=list(B);v[i]=0;v=tuple(v)
                    assert w(p,y)>=w(p,v)
                    baseline+=w(p,v)
        assert paid>=baseline;n+=1
    return n

def verify_examples():
    p=(10007,15013,20011);a=(2,2,2);L=min(p)-1;U=max(p);d=4;e=2;K=2**(d+1);g=L-2
    assert all(map(isprime,p))
    assert L**(d+1)>=4*K*U**d
    H=[b for b in blocks(a) if sum(b)==d];H.sort(key=lambda b:w(p,b));B=H[0];A=sub(a,B)
    eta=Fraction(w(p,H[1])-w(p,B),w(p,B))
    assert all(eta*L**s>K*U**(s-1)+g for s in range(e+1,d+1))
    def order(v):return prod(q**j for q,j in zip(p,v))
    T=order(A)+order(B)-1
    assert T==min(order(b)+order(sub(a,b))-1 for b in blocks(a))
    print('all-repeated example:',p,a,'B',B,'T',T,'eta',eta)
    p=(10007,10009,10037,10039);a=(3,3,2,1);N=sum(a);m=N//2;d=m+1;L=min(p)-1;U=max(p);K=2**(d+1);g=L-2
    assert all(map(isprime,p)) and all(sum(a[:j])!=d for j in range(1,len(a)))
    assert L**(d+1)>=4*K*U**d
    assert d*(U**m-L**m)+K*U**(m-1)+g<L**m
    print('nonsorted balanced example:',p,a)
    # Support coverage alone is weaker than functional realizability. Formal equal
    # layer weights (not distinct-prime totients) permit a nonpure cheaper cover.
    a=(2,2,2);B=(0,2,2);A=(2,0,0)
    S=[(0,2,2),(2,0,1),(2,1,0),(0,0,2),(0,2,0),(1,0,1),(1,1,0)]
    assert all(any(covers(x,y,c) for x in S for y in S) for c in vs(a))
    pure=[v for v in vs(a) if on(v,A) or on(v,B)]
    assert [sum(sum(v)==j for v in S) for j in range(4,-1,-1)]==[1,2,4,0,0]
    assert [sum(sum(v)==j for v in pure) for j in range(4,-1,-1)]==[1,2,4,3,1]
    print('formal equal-layer cover obstruction:',S)

if __name__=='__main__':
    stats=[0]*5;patterns=forests=0
    for k in range(2,5):
        for a in combinations_with_replacement(range(1,5),k):
            if prod(x+1 for x in a)>90:continue
            counts=check_pattern(a)
            if any(counts):patterns+=1;stats=[x+y for x,y in zip(stats,counts)]
            forests+=check_forest(a,(101,107,113,127)[:k])
    verify_examples()
    print('PASS',patterns,'unbalanced patterns;',stats,'target, high-pair, low-cover, partial, full-removal checks;',forests,'forest choices')
