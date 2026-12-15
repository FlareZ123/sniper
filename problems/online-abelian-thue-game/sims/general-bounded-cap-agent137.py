#!/usr/bin/env python3
"""Independent finite regression for Agent137's all-cap extremal gap theorem."""
from collections import Counter
from itertools import product, permutations

def parity_free(w):
    seen={0}
    p=0
    for a in w:
        p ^= 1<<a
        if p in seen:return False
        seen.add(p)
    return True

def bad(w,g,p,alphabet):
    out=set()
    for x in alphabet:
        z=w[:g]+(x,)+w[g:]
        for h in range(1,p+1):
            if any(Counter(z[j:j+h])==Counter(z[j+h:j+2*h])
                   for j in range(max(0,g-2*h+1),min(g,len(z)-2*h)+1)):
                out.add(x);break
    return out

def endpoint(w):
    out=set()
    for h in range(1,(len(w)+1)//2+1):
        diff=Counter(w[h-1:2*h-1]);diff.subtract(w[:h-1])
        nz={a:v for a,v in diff.items() if v}
        if len(nz)==1 and next(iter(nz.values()))==1:out.update(nz)
    return out

def witness(k):
    if k==1:return (0,)
    if k==2:return (0,1,0)
    if k==3:return (0,1,0,2,1)
    if k==4:return (0,1,0,2,0,1,0,3,2)
    C=(0,1,0,2,1)
    D1=tuple(range(4,k-1))
    D=tuple(range(3,k-1))
    T=tuple(a for i in range(3,k-1) for a in (i+1,i))
    return C+D1+D+C+T

for k in range(1,51):
    w=witness(k)
    p=(len(w)+1)//2
    assert parity_free(w), (k,w)
    assert endpoint(w)==set(range(k)), (k,w,endpoint(w))
    z=w[::-1]+tuple(x+k for x in w)
    assert parity_free(z)
    assert endpoint(z[len(w):]) | endpoint(z[:len(w)][::-1]) == set(range(2*k))
    if k<=12:assert bad(z,len(w),p,range(2*k))==set(range(2*k))
print("Explicit endpoint and interior witnesses PASS, k=1..50")

nchecks=0
for m in range(5):
    for u in product(range(3),repeat=m):
        vs={u}
        for a in range(3):vs.add(u+(a,))
        for i in range(m):vs.add(u[:i]+u[i+1:])
        for multiset in vs:
            for v in set(permutations(multiset)):
                d=m-len(set(u));e=int(len(v)==m+1)
                assert len(endpoint(u+v))<=d+2+e,(u,v,d,e,endpoint(u+v))
                nchecks+=1
print("Near-balanced endpoint lemma PASS,",nchecks,"instances")

# Exhaust all projected equality cases through k=5, checking length-one rigidity.
def rgs(n,k):
    def rec(w,u):
        if len(w)==n:
            if u==k:yield w
            return
        for x in range(min(k,u+1)):
            yield from rec(w+(x,),max(u,x+1))
    yield from rec((),0)

def successful_lengths(w):
    out=[]
    for h in range(1,(len(w)+1)//2+1):
        diff=Counter(w[h-1:2*h-1]);diff.subtract(w[:h-1])
        nz=[(a,v) for a,v in diff.items() if v]
        if len(nz)==1 and nz[0][1]==1:out.append((h,nz[0][0]))
    return out

expected={3:2,4:26,5:190}
for k in range(3,6):
    count=0
    for u in rgs(2*k-4,k-1):
        for v in set(permutations(u+(k-1,))):
            lengths=successful_lengths(u+v)
            if len(set(x for _,x in lengths))!=k:continue
            count+=1
            assert [(h,x) for h,x in lengths if x==u[0]]==[(1,u[0])],(u,v,lengths)
    assert count==expected[k],(k,count)
    print("Projected equality rigidity PASS",k,count)
