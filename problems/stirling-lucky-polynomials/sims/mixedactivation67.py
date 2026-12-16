"""Exact test of mixed-core activation overlap and anchored root-orbit bounds."""
from itertools import product
from fractions import Fraction as F
from math import factorial
from collections import Counter, defaultdict
from anchor_bound67 import state,hook,candidates,hist


def params(st,pi,block,T,S):
    z,q,p,e,_,_,_,_,_=st
    a,b,beta=block
    tb=[j for j in T if a<=j<beta]
    top=max((j for j in range(a,beta) if z[j]==1),default=a-1)
    D=int(any(j>top and q[j]%2==pi for j in tb))
    ss=[j for j in S if a<=j<beta]
    if not ss:
        return F(D,len(tb))
    j=max(ss);u=sum(i>j for i in tb)
    K=sum(i<=j for i in T)+sum(i<=j for i in S)
    A=int(j==top)
    return F(A*K+D,K+u)


def overlap(H,par):
    ans=F(0)
    for bits in product((0,1),repeat=len(par)):
        X,Y=map(F,H)
        for bit,(x,y) in zip(bits,par):
            X*=x if bit else 1-x
            Y*=1-y if bit else y
        ans+=min(X,Y)
    return ans


def matchbound(st,j=None,pi=None,all_subsets=True):
    z,q,p,e,T,S,B,R,top=st
    tt=[T,T];ss=list(S)
    if j is not None:
        tt[pi]=tuple(i for i in T if i!=j)
        ss[pi]=tuple(i for i in S[pi] if i!=j)
    H=[hook(tt[k],ss[k]) for k in range(2)]
    good=[]
    for block in B:
        a,b,beta=block
        if j is not None and a<=j<beta:continue
        pp=tuple(params(st,k,block,tt[k],ss[k]) for k in range(2))
        if sum(pp)<=1:good.append((a,pp))
    best=min(H);bestset=None
    if all_subsets:
        subsets=([good[i] for i in range(len(good)) if mask>>i&1] for mask in range(1<<len(good)))
    else:
        subsets=[[],good]+[[x] for x in good]
    for sel in subsets:
        selected={a for a,pp in sel}
        J=[sum(a not in selected and not (k==pi and j in (a,b)) for a,b in R) for k in range(2)]
        A=[F(H[k],2**J[k]) for k in range(2)]
        val=overlap(A,[pp for a,pp in sel])
        if val<best:best=val;bestset=(sel,J)
    return best,bestset


def anchored(st,d):
    return sum(matchbound(st,j,d%2)[0] for j in candidates(st,d))


def check(nmax=7):
    states=histories=words=improve=mixedimprove=anchorimprove=0;great=None;cuts=Counter();bad=Counter()
    for n in range(1,nmax+1):
        for c in product(range(3),repeat=n):
            if c[-1]==0:continue
            st=state(c);z,q,p,e,T,S,B,R,top=st
            H=[hook(T,x) for x in S];base=F(min(H),2**len(R))
            b,_=matchbound(st)
            C=Counter(w for w,h,ep in hist(c))
            M=max(C.values(),default=1)
            assert M<=b,(c,p,e,H,B,M,b)
            states+=1;histories+=sum(C.values());words+=len(C)
            if b<base:
                improve+=1
                if any(z[j]==1 for a,end,beta in B for j in range(a,beta)):
                    mixedimprove+=1
                    if great is None or b/base<great[0]:great=(b/base,c,p,e,H,B,b,M)
            byD=defaultdict(int)
            for w,k in C.items():
                d=next((x for x in w if x>=2),None)
                if d is not None:byD[d]=max(k,byD[d])
            for d,m in byD.items():
                a=anchored(st,d);assert m<=a,(c,p,e,d,m,a,b)
                if a<min(b,base):anchorimprove+=1
                if min(a,b)<=factorial((p+1)//2):cuts[e]+=1
                else:bad[e]+=1
        print(n,states,histories,words,improve,mixedimprove,anchorimprove,dict(cuts),dict(bad),flush=True)
    print('best mixed ratio:',great,flush=True)
if __name__=='__main__':check()
