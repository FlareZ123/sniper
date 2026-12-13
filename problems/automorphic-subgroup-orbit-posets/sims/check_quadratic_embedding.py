#!/usr/bin/env python3
"""Exhaustive small-dimensional regression of the closed embedding formula."""
from itertools import product

def types(dmax):
    for r in range(dmax//2+1):
        for s in range(dmax-2*r+1):
            yield (r,s,'+')
            if r: yield (r,s,'-')
            if s: yield (r,s,'R')

def fits(src,dst):
    r,s,a=src; R,S,b=dst
    if b=='R':
        return r+max(0,s-S+(a!='R'))<=R
    if a=='R':
        return r+max(1,s-S)<=R
    return r+max(0,s-S)+(a!=b)<=R

def audit(target):
    R,S,b=target; n=2*R+S; N=1<<n
    def beta(v,w):
        return sum((((v>>(2*i)) & (w>>(2*i+1))) ^ ((v>>(2*i+1)) & (w>>(2*i))))&1 for i in range(R))%2
    def q(v):
        h=sum(((v>>(2*i))&(v>>(2*i+1)))&1 for i in range(R))
        if b=='-': h+=(v&1)+((v>>1)&1)
        if b=='R': h+=(v>>(2*R))&1
        return h%2
    def elements(B):
        while B:
            low=B&-B; yield low.bit_length()-1; B-=low
    seen={1}; todo=[1]; labels=set()
    for B in todo:
        es=list(elements(B)); a=len(es).bit_length()-1
        rad=[v for v in es if all(not beta(v,w) for w in es)]
        s=len(rad).bit_length()-1; r=(a-s)//2
        dif=2*sum(q(v)==0 for v in es)-len(es)
        tag='+' if dif>0 else '-' if dif<0 else 'R'
        labels.add((r,s,tag))
        for v in range(1,N):
            if B>>v&1: continue
            C=B|sum(1<<(w^v) for w in es)
            if C not in seen: seen.add(C); todo.append(C)
    expected={t for t in types(n) if fits(t,target)}
    assert labels==expected,(target,labels-expected,expected-labels)
    return len(seen),len(labels)
if __name__=='__main__':
    cases=totspaces=totpairs=0
    for target in types(6):
        a,b=audit(target); cases+=1;totspaces+=a;totpairs+=b
    print('PASS:',cases,'target types;',totspaces,'subspaces;',totpairs,'positive type pairs')
