#!/usr/bin/env python3
"""Independent endpoint/gap enumeration for root-degree strata of 1221.
Run python3 root_degree_agent74.py [max_k], default 5 (6 is slower).
"""
from collections import Counter
from itertools import product
from math import comb, factorial, prod
import sys


def endpoints(k):
    def walk(w, counts):
        if len(w) == 2*(k-1):
            yield (k,)+tuple(w)+(k,)
            return
        for x in range(1,k):
            if counts[x] < 2:
                counts[x] += 1
                yield from walk(w+[x], counts)
                counts[x] -= 1
    yield from walk([], [0]*k)


def placements(w,k):
    f=[0]+[w.index(x) for x in range(1,k+1)]
    l=[0]+[len(w)-1-w[::-1].index(x) for x in range(1,k+1)]
    choices=[]
    for b in range(1,k+1):
        if any(f[a]<f[b]<l[b]<l[a] for a in range(1,b)):
            return None
        used=sum(1<<a for a in range(1,b) if f[a]<f[b]<l[a] or f[a]<l[b]<l[a])
        eligible=[]
        for j in range(f[b],l[b]):
            W=sum(1<<a for a in range(1,b) if f[a]<=j<l[a])
            if W and not W&used:
                eligible.append((j,W))
        opt=[]
        def search(i,mask,seq):
            if i==len(eligible):
                opt.append(seq)
                return
            j,W=eligible[i]
            search(i+1,mask,seq)
            if not W&mask:
                search(i+1,mask|W,seq+(j,))
        search(0,0,())
        z=max(map(len,opt))
        choices.append([s for s in opt if len(s)==z])
    if sum(len(s[0]) for s in choices)!=k-1:
        return None
    maximal=[b for b in range(1,k) if not any(f[a]<f[b]<l[b]<l[a] for a in range(1,k) if a!=b)]
    m=len(choices[-1][0]); assert len(maximal)==m
    for a in maximal:
        assert any(sum(f[b]<=j<l[b] for b in maximal)==1 for j in range(f[a],l[a]))
    assert all(sum(f[b]<=j<l[b] for b in maximal)<=2 for j in range(2*k-1))
    e=sum(any(f[a]<j<l[a] for a in range(1,b)) for j,b in enumerate(w))
    count=0
    for ss in product(*choices):
        root=ss[-1]
        assert len(root)==m and all(sum(f[b]<=j<l[b] for b in maximal)==1 for j in root)
        count+=prod(factorial(c) for c in Counter(j for s in ss for j in s).values())
    return m,e,count


def C(n,j):
    return comb(n,j) if 0<=j<=n else 0


def star(k,e):
    n=k-1
    return factorial(n)*C(n-1,e)


def next_star(k,e):
    n=k-1;m=n-1
    v=12*m*C(m-1,e)
    if m>=2:
        v+=12*(m-1)*(C(m-2,e-1)+C(m-2,e-2))
    if m>=3:
        v+=(m-2)*(2*C(m-3,e-2)+3*C(m-3,e-3)+3*C(m-3,e-4))
    assert factorial(n)*v%6==0
    return factorial(n)*v//6


def main(K):
    for k in range(2,K+1):
        hist=Counter();good=0
        for w in endpoints(k):
            out=placements(w,k)
            if out is not None:
                m,e,c=out; hist[m,e]+=c;good+=1
        assert all(hist[k-1,e]==star(k,e) for e in range(2*k+1))
        if k>=3:
            assert all(hist[k-2,e]==next_star(k,e) for e in range(2*k+1))
        for d in range((k-1)//2+1):
            m=k-1-d
            if m>=1:
                assert sum(hist[m,e] for e in range(2*k+1))>=factorial(k-1)*2**(k-2)*comb(m,d)
        print(k,good,sum(hist.values()),'root-degree histograms',[(m,[hist[m,e] for e in range(max((j for b,j in hist if b==m),default=-1)+1)]) for m in sorted(set(b for b,j in hist))],flush=True)


if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 5)
