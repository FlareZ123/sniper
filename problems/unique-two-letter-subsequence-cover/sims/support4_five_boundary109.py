#!/usr/bin/env python3
"""Exhaustive marked-support exclusion of the five-nonhome p=13,14 cases.

The preceding core theorem implies the indicated (p,k,q) possibilities.
There are at most p-2 exterior words; pad with empty words if necessary.
No search cutoff, interval reconstruction, or numerical solver is used.
"""
from itertools import combinations, product


def subsets(a, lo, hi):
    return [frozenset(s) for k in range(lo, hi+1) for s in combinations(a,k)]


def check(p, k, q, present):
    U=tuple(range(p-2))
    R=tuple(map(frozenset,[(0,1,2) if present else (0,1),
                           (0,3,4),(0,5,6),(1,3,5),(1,4,6)]))
    core=set().union(*R)
    TH=list(product(*(sorted(t) for t in R)))
    H=[B for B in subsets(U,1,3) if all(len(B&t)<=1 for t in R)]
    M=[]
    for A in subsets(U,2,4):
        if any(len(A&t) not in (1,2) for t in R): continue
        for h in sorted(A):
            mask=0
            for i,homes in enumerate(TH):
                if all(len(A&t)==2 or h in A&t or g in A&t
                       for t,g in zip(R,homes)):
                    mask|=1<<i
            if mask: M.append((A,h,mask))
    M.sort(key=lambda x:(-len(x[0]&core),tuple(sorted(x[0]&core)),
                         x[1] not in core,x[1],tuple(sorted(x[0]))))
    NH,NM=len(H),len(M)
    MM=[0]*NM; MH=[0]*NM; HH=[0]*NH
    for i,j in combinations(range(NM),2):
        a,h,_=M[i]; b,g,_=M[j]; c=a&b
        if a!=b and (len(c)==2 or (len(c)==1 and (h in c or g in c))):
            MM[i]|=1<<j
    for i,j in combinations(range(NH),2):
        a,b=H[i],H[j]
        if a!=b and len(a&b)<=1: HH[i]|=1<<j
    for i,(a,h,_) in enumerate(M):
        for j,b in enumerate(H):
            c=a&b
            if len(c)==2 or (len(c)==1 and h in c): MH[i]|=1<<j
    pairs=list(combinations(U,2)); pi={pair:i for i,pair in enumerate(pairs)}
    def pindices(a): return [pi[pair] for pair in combinations(sorted(a),2)]
    cap=[4-sum(set(pair)<=t for t in R) for pair in pairs]
    wcap=[4-sum(x in t for t in R) for x in U]
    MP=[pindices(a) for a,h,mask in M]; HP=[pindices(b) for b in H]
    count=[0]*len(pairs); marks=[0]*len(U); wc=[0]*len(U)
    byM=[0]*len(pairs); byH=[0]*len(pairs); byW=[0]*len(U)
    for i,L in enumerate(MP):
        for z in L: byM[z]|=1<<i
    for i,L in enumerate(HP):
        for z in L: byH[z]|=1<<i
        for x in H[i]: byW[x]|=1<<i
    Mnodes=Hnodes=Mcliques=Hcliques=0
    def home_visit(P,n):
        nonlocal Hnodes,Hcliques
        Hnodes+=1
        if n==k:
            Hcliques+=1
            return
        while P and n+P.bit_count()>=k:
            b=P&-P; P^=b; i=b.bit_length()-1
            if any(count[z]>=cap[z] for z in HP[i]) or any(wc[x]>=wcap[x] for x in H[i]): continue
            pp=P&HH[i]
            for z in HP[i]:
                count[z]+=1
                if count[z]==cap[z]: pp&=~byH[z]
            for x in H[i]:
                wc[x]+=1
                if wc[x]==wcap[x]: pp&=~byW[x]
            home_visit(pp,n+1)
            for x in H[i]: wc[x]-=1
            for z in HP[i]: count[z]-=1
    def missing_visit(P,HC,mask,n):
        nonlocal Mnodes,Mcliques
        Mnodes+=1
        if n==q:
            Mcliques+=1
            home_visit(HC,0)
            return
        while P and n+P.bit_count()>=q:
            b=P&-P; P^=b; i=b.bit_length()-1
            a,h,ok=M[i]; newmask=mask&ok
            if not newmask or marks[h]>=4 or any(count[z]>=cap[z] for z in MP[i]): continue
            qq=HC&MH[i]
            if qq.bit_count()<k: continue
            pp=P&MM[i]
            for z in MP[i]:
                count[z]+=1
                if count[z]==cap[z]: pp&=~byM[z]; qq&=~byH[z]
            if qq.bit_count()>=k:
                marks[h]+=1; missing_visit(pp,qq,newmask,n+1); marks[h]-=1
            for z in MP[i]: count[z]-=1
    P=(1<<NM)-1; HC=(1<<NH)-1
    for z,c in enumerate(cap):
        if c==0: P&=~byM[z]; HC&=~byH[z]
    for x,c in enumerate(wcap):
        if c==0: HC&=~byW[x]
    missing_visit(P,HC,(1<<len(TH))-1,0)
    return len(TH),NH,NM,Mnodes,Mcliques,Hnodes,Hcliques


if __name__=='__main__':
    for p,k,q in ((14,4,5),(13,3,5),(13,4,4)):
        for present in (False,True):
            r=check(p,k,q,present)
            print((p,k,q,present),'T marks,H,M,M nodes,M cliques,H nodes,H cliques:',r)
            assert r[-1]==0
    print('PASS all six exceptional five-nonhome cases')
