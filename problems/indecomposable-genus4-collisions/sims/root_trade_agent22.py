#!/usr/bin/env python3
"""Exact small-mass partition certificate and sharp doubled-code example."""
from collections import defaultdict
from itertools import combinations
from math import comb

def partitions(n,cap=None):
    if n==0:
        yield ()
    else:
        for j in range(min(n,n if cap is None else cap),0,-1):
            for tail in partitions(n-j,j): yield (j,)+tail

def moments(p):return tuple(sum(x**k for x in p) for k in range(2,6))
def admissible(p):
    o=sum(x%2 for x in p);e=sum(x%4==2 for x in p)
    return (o>=8 and o%2==0) or (not o and (not e or (e>=4 and e%2==0)))
def census(n,filter_=False):
    seen={};coll=[];total=eligible=0
    for p in partitions(n):
        total+=1
        if filter_ and not admissible(p):continue
        eligible+=1;m=moments(p)
        if m in seen:coll.append((seen[m],p))
        else:seen[m]=p
    print(n,total,eligible,len(coll),flush=True)
    for a,b in coll:print(a,b,flush=True)
    return total,eligible,coll

def rank(v):
    piv={}
    for x in v:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)
A={0:11,1:3,2:13,3:1,4:5,5:1,6:1,7:1,8:2,9:2,10:16}
B={0:15,1:15,2:1,3:1,4:1,5:1,6:1,7:1,8:2,9:2,10:8,12:8}
def checks(M):
    n=sum(M.values());ws=[];bonus=0
    words=[]
    for s in range(32):
        p=[x for x in M if (s&(16|x)).bit_count()%2]
        w=sum(M[x] for x in p);ws.append(w)
        if w==8:bonus+=2**(8-rank(16|x for x in p))
        words.append(sum(1<<x for x in p))
    assert all(w%4==0 and (w==0 or w>=8) for w in ws)
    assert len(set(words))==32
    S=set(words);full=sum(1<<x for x in M)
    masks=[a for a in words if all(a&b in S for b in words)]
    assert set(masks)=={0,full}
    a4=sum(comb(m,4) for m in M.values())+sum(comb(M[x],2)*comb(M[y],2) for x,y in combinations(M,2))+sum(M[x]*M[y]*M[z]*M[t] for x,y,z,t in combinations(M,4) if x^y^z^t==0)
    a2=sum(comb(m,2) for m in M.values());N=2*n
    q4=4*comb(N,2)+32*(N-4)*a2+256*(a4+bonus)
    print('mass',n,'minwt',min(w for w in ws if w),'dual4',a4,'bonus',bonus,'B8',a4+bonus,'norm4',q4,flush=True)
    return q4
if __name__=='__main__':
    assert census(47)==(124754,124754,[])
    assert census(48,True)==(147273,79107,[])
    t,e,c=census(52,True)
    assert (t,e)==(281589,159914) and len(c)==1
    p,q=c[0]
    for x in (p,q):assert sum(z%2 for z in x)==8 and sum(z%4 in (2,3) for z in x)==2
    assert sum(A.values())==sum(B.values())==56 and moments(A.values())==moments(B.values())
    assert checks(A)==10108192 and checks(B)==9346336
    print('PASS')
