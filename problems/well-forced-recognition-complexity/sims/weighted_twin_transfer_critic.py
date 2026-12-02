#!/usr/bin/env python3
"""Exhaustive diagnostics for the one-sided weighted twin transfer theorem."""
from itertools import product

def closure(seed,nbrs,n,ordinary):
    B=seed; full=(1<<n)-1
    while True:
        W=full^B; F=0
        for i,N in enumerate(nbrs):
            if ordinary and not (B>>i&1):continue
            v=N&W
            if v and not v&(v-1):F|=v
        if not F:return B
        B|=F

def test(M,a,b,split):
    R=len(M); C=len(M[0]); sizes=a+b
    classes=[];n=0
    for s in sizes:
        classes.append(((1<<s)-1)<<n);n+=s
    masks=[sum(1<<j for j in range(C) if M[i][j]) for i in range(R)]
    trans=[sum(1<<i for i in range(R) if M[i][j]) for j in range(C)]
    allcols=sum(classes[:C]); adj=[]
    for j in range(C):
        x=sum(classes[C+i] for i in range(R) if M[i][j])
        for bit in (1<<v for v in range(n) if classes[j]>>v&1):
            adj.append(x|((allcols^bit) if split else 0))
    for i in range(R):
        x=sum(classes[j] for j in range(C) if M[i][j])
        adj.extend([x]*b[i])
    goodC={s for s in range(1<<C) if closure(s,masks,C,False)==(1<<C)-1}
    goodR={s for s in range(1<<R) if closure(s,trans,R,False)==(1<<R)-1}
    for s in range(1<<n):
        good=all((g&~s).bit_count()<=1 for g in classes)
        cf=sum(1<<j for j in range(C) if s&classes[j]==classes[j])
        rf=sum(1<<i for i in range(R) if s&classes[C+i]==classes[C+i])
        assert (closure(s,adj,n,True)==(1<<n)-1)==(good and cf in goodC and rf in goodR),(M,a,b,split,s)
    return 1<<n

if __name__=='__main__':
    graphs=seeds=0
    for R,C in ((1,1),(1,2),(2,1),(2,2),(2,3)):
        for bits in product((0,1),repeat=R*C):
            M=tuple(bits[i*C:(i+1)*C] for i in range(R))
            if not all(map(any,M)) or not all(any(M[i][j] for i in range(R)) for j in range(C)):continue
            for a in product((1,2),repeat=C):
                for b in product((2,3),repeat=R):
                    for split in (False,True):
                        seeds+=test(M,a,b,split);graphs+=1
    assert (graphs,seeds)==(1864,1630512)
    print('PASS',graphs,'graph expansions;',seeds,'seed classifications')
