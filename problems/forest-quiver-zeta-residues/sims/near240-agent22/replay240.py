#!/usr/bin/env python3
"""Full exact field replay of sparse upper hits, all 21 lower choices."""
from project240 import *
from functools import lru_cache
from collections import defaultdict
from itertools import product

def canonical_coeff(a):
    a=list(a)
    for j in range(11):
        t=a[110+j]
        for k in range(j,110,11):a[k]=(a[k]-t)%41
    return pack(a[:110])
@lru_cache(None)
def R(t):
    t%=2420;b=pow(20,t,41);r=t%121
    if r==0:
        assert b not in (1,40)
        return (1+b)*pow(1-b,-1,41)%41
    n=121 if r%11 else 11
    a=[0]*121;bn=pow(b,n,41)
    if bn!=1:
        v=pow(1-bn,-1,41)
        for j in range(n):a[(j*r)%121]=v;v=v*b%41
    else:
        assert b==1
        v=-pow(n,-1,41)%41
        for j in range(n):a[(j*r)%121]=j*v%41
    inv=canonical_coeff(a)
    a=[0]*121;a[0]=1;a[r]=(41-b)%41
    assert mul(inv,canonical_coeff(a))==1
    a[r]=b;out=mul(inv,canonical_coeff(a));assert out
    return out

def subsets(ss,sgn=1):
    H=[(1,())]
    for s in ss:
        r=R(M-s+(1210 if sgn==-1 else 0))
        H += [(mul(a,r),S+(s,)) for a,S in H]
    return H

def main():
    tg=json.load(open('a240-targets.json')); hits=[list(map(int,l.split())) for l in open('a240-upper-hits.txt') if l.strip()]
    lower=list(range(11,A,11));assert len(lower)==21
    h=defaultdict(list)
    for a,S in subsets(lower[:10]):h[a].append(S)
    q=subsets(lower[10:],-1)
    assert sum(map(len,h.values()))==1024 and len(q)==2048
    survivors=[];nq=0
    for t,*S in hits:
        for cuts in tg[str(t)]:
            target=R(1210-A)  # 1/R(-A)
            if sum(s for m,l,s in cuts)%2:target=mul(target,40)
            for m,l,s in cuts:target=mul(target,R(1210+M*(l-s)-m))
            for s in S:target=mul(target,R(1210+M-s))
            for b,T in q:
                for U in h.get(mul(target,b),[]):survivors.append((tuple(sorted(S+list(T)+list(U))),tuple(map(tuple,cuts))))
                nq+=1
    print('full replay queries',nq,'matches',len(survivors))
    for S,cc in survivors:print('S',S,'cuts',cc)
    json.dump(survivors,open('a240-survivors.json','w'))
    stats,cores,_=enumerate_cores();print('surviving cores',sum(any(tuple(cuts)==cc for S,cc in survivors) for weights,edges,slots,cuts in cores.values()))
if __name__=='__main__':main()
