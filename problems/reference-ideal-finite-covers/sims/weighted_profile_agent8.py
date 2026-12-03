#!/usr/bin/env python3
"""Exact weighted residue profiles and (3,2,3,5) certificate. Standard library only."""
from collections import Counter
from itertools import product, permutations, combinations
from random import Random

CERT = [
    ((-2,-2,-4),1,(10,89,110)),
    ((1,1,3),1,(120,141,220)),
    ((3,1,1),1,(202,211,230)),
    ((-2,-4,-2),1,(6,85,94)),
    ((1,3,1),1,(136,145,224)),
    ((-4,-2,-2),1,(0,19,28)),
    ((-3,-3,-2),1,(1,44,53)),
    ((-3,-2,-3),1,(2,45,60)),
    ((2,1,2),1,(170,185,228)),
    ((2,2,1),1,(177,186,229)),
    ((1,2,2),1,(129,144,223)),
    ((-2,-3,-3),1,(7,86,101)),
    ((2,0,1),1,(135,161,209,225)),
    ((1,0,2),1,(109,133,215)),
    ((2,1,0),1,(168,183,226)),
    ((-1,-3,-2),1,(25,146,155)),
    ((0,2,1),1,(75,84,199)),
    ((0,1,2),1,(68,83,200)),
    ((1,2,0),1,(127,142,221)),
    ((-2,-1,-3),1,(15,96,121)),
    ((-3,-2,-1),1,(4,47,62)),
    ((-1,-2,-3),1,(30,147,162)),
    ((-2,-3,-1),1,(9,88,103)),
    ((-3,-1,-2),1,(5,50,69)),
    ((0,-2,-2),1,(64,187,196)),
    ((-1,1,1),1,(34,43,158)),
    ((1,-1,1),1,(72,100,212)),
    ((-2,0,-2),1,(18,105,130)),
    ((-2,-2,0),1,(14,29,93,95)),
    ((1,1,-1),1,(57,137,216)),
    ((-2,-3,-2),1,(8,87,102)),
    ((2,1,1),1,(169,184,227)),
    ((-3,-2,-2),1,(3,46,61)),
    ((1,2,1),1,(128,143,222)),
    ((1,1,2),1,(119,140,219)),
    ((-2,-2,-3),1,(11,90,111)),
    ((-2,-2,-2),1,(12,91,112)),
    ((0,0,0),2,(58,77,80,192,195,208)),
    ((-1,-1,-1),3,(22,26,35,37,38,51,70,150,152,153,156,172)),
    ((1,1,1),1,(118,139,218)),
    ((0,0,1),1,(59,78,193)),
    ((-1,-1,-2),1,(21,36,151,171)),
    ((0,1,1),1,(67,82,201,205)),
    ((-1,-2,-2),1,(31,148,163)),
    ((1,0,0),1,(107,132,213)),
    ((-2,-1,-1),1,(17,98,123)),
    ((-2,-1,-2),1,(16,97,122)),
    ((0,0,-1),2,(65,76,79,106,131,191,194,197)),
    ((1,1,0),1,(117,138,217)),
    ((-1,0,0),2,(27,33,40,41,157,160,179)),
    ((-2,-2,-1),1,(13,92,113)),
    ((-1,-1,0),1,(39,154,173)),
    ((0,-1,0),2,(52,71,74,99,188,189,204)),
    ((1,0,1),1,(108,134,180,214)),
    ((-1,0,-1),1,(42,159,178)),
    ((-1,-2,-1),1,(32,149,164)),
    ((0,-1,-1),1,(73,190,203)),
    ((0,1,0),1,(66,81,198)),
]

def norm(x): return sum(map(abs,x))

def diamond(w,R):
    if w==0:
        yield ();return
    for a in range(-R,R+1):
        for b in diamond(w-1,R-abs(a)):yield (a,)+b

def verify_cert():
    pts=list(diamond(3,5));used=set();total=0;tested=0
    assert pts==sorted(pts) and len(pts)==231
    for a,c,ids in CERT:
        assert len(set(ids))==len(ids) and not used.intersection(ids)
        assert all(0<=i<len(pts) for i in ids)
        used.update(ids);total+=c
        assert all(-4<=x<=3 for x in a)
        for i,j in permutations(range(3),2):
            if 0<a[i] and 0>=a[j]+2:continue
            tested+=1
            assert sum(pts[p][i]<a[i] and pts[p][j]>=a[j]+2 for p in ids)>=c
    assert total==64 and len(used)==204
    lower=sum(-2<=x[0]-x[1]<=3 for x in pts)
    assert lower==167==len(pts)-total
    print('radius-five exact certificate:',len(CERT),'disjoint blocks,',len(used),'points,',tested,'option tests; optimum',lower)

def profile(a,N,T):
    a=sorted(x for x in a if x)
    c=sum(N-x for x in a);costs=[c]
    for x in a:
        c+=2*x-N;costs.append(c)
    out=Counter(costs)
    for c in (costs[0],costs[-1]):
        for r in range(c+N,T+1,N):out[r]+=1
    return {r:v for r,v in out.items() if r<=T}

def prod_profile(a,assign,k,N,T):
    out={0:1}
    for j in range(k):
        b=profile([x for x,g in zip(a,assign) if g==j],N,T);new=Counter()
        for r,v in out.items():
            for s,u in b.items():
                if r+s<=T:new[r+s]+=v*u
        out=new
    acc=0;ans=[]
    for r in range(T+1):
        acc+=out.get(r,0);ans.append(acc)
    return ans

def thick_rank(order,N,w):
    n=len(order);chains=[]
    for c in combinations(range(n),N):
        if all(order[i][j] for i,j in zip(c,c[1:])):chains.append(c)
    def independent(a,b):
        return all(i!=j and not order[i][j] and not order[j][i] for i in a for j in b)
    def search(cs,h):
        if not h:return True
        for i,a in enumerate(cs):
            if len(cs)-i<h:break
            if search([b for b in cs[i+1:] if independent(a,b)],h-1):return True
        return False
    return next(k for k in range(w,-1,-1) if search(chains,k))

def check_random():
    rng=Random(20261203);cases=centers=comp=0
    for _ in range(120):
        w=rng.randrange(2,5);N=rng.randrange(2,5);sizes=[rng.randrange(1,5) for _ in range(w)]
        labels=[i for i,s in enumerate(sizes) for _ in range(s)];rng.shuffle(labels);n=len(labels)
        prob=rng.choice((0,.1,.3,.5));order=[[i<j and (labels[i]==labels[j] or rng.random()<prob) for j in range(n)] for i in range(n)]
        for l in range(n):
            for i in range(l):
                if order[i][l]:
                    for j in range(l+1,n):order[i][j]|=order[l][j]
        k=max(1,thick_rank(order,N,w));cases+=1
        chains=[[i for i,g in enumerate(labels) if g==j] for j in range(w)]
        cuts=[]
        for x in product(*(range(s+1) for s in sizes)):
            I={i for j,g in enumerate(chains) for i in g[:x[j]]}
            if all(not order[i][j] or j not in I or i in I for i in range(n) for j in range(n)):cuts.append(x)
        for O in rng.sample(cuts,min(5,len(cuts))):
            centers+=1;hist={}
            for x in cuts:
                d=tuple(y-z for y,z in zip(x,O));a=tuple(y%N for y in d)
                hist.setdefault(a,Counter())[norm(d)]+=1
            for a,h in hist.items():
                target=[];v=0
                for r in range(n+1):v+=h[r];target.append(v)
                assert any(all(x<=y for x,y in zip(target,prod_profile(a,assign,k,N,n))) for assign in product(range(k),repeat=w))
                comp+=n+1
    print('weighted profile diagnostics:',cases,'posets,',centers,'centers,',comp,'residue-radius comparisons')

def check_band():
    ncase=0
    for N in range(2,6):
        for w in range(1,5):
            T=7;h={}
            for x in diamond(w,T):
                if all(1-N<=x[i]-x[j]<=N for i,j in combinations(range(w),2)):
                    a=tuple(y%N for y in x);h.setdefault(a,Counter())[norm(x)]+=1
            for a in product(range(N),repeat=w):
                assert profile(a,N,T)==h.get(a,{})
                ncase+=1
    print('band profile equality:',ncase,'residue cases')

if __name__=='__main__':
    verify_cert();check_band();check_random()
