"""Mixed first-large anchor theorem, exact diagnostic (Python 3, stdlib)."""
from itertools import product
from collections import Counter
from math import factorial
from fractions import Fraction


def hist(c, path=(), word=(), ep=()):
    n=len(c)
    if not any(c):
        yield word,path,ep;return
    q=[];v=0
    for x in c:
        v=max(0,v+x-1);q.append(v)
    q+=list(range(v-1,-1,-1))
    h=max((i for i,x in enumerate(c) if x==1),default=-1)
    for i in range(max(h,0),n):
        if c[i]==2 or i==h:
            j=i
            while q[j]:j+=1
            cc=c[:i]+(c[i]-1,)+c[i+1:]
            yield from hist(cc,path+(i,),word+(j-i,),ep+(j,))


def state(c):
    n=len(c); q=[];v=0
    for x in c:v=max(0,v+x-1);q.append(v)
    e=v;p=sum(c)-e
    z=list(c)+[0]*e;q+=list(range(e-1,-1,-1))
    T=tuple(j for j,x in enumerate(c) if x==2)
    S=tuple(tuple(j for j,x in enumerate(c) if x==1 and q[j]%2==pi) for pi in range(2))
    blocks=[];a=0
    while a<len(z):
        if q[a]==0:a+=1;continue
        b=a+1
        while q[b]:b+=1
        if sum(z[j]==2 for j in range(a,b))>=2:
            beta=b
            while z[beta-1]==1 and q[beta-1]==1:beta-=1
            blocks.append((a,b,beta))
        a=b+1
    pairs=tuple((a,a+1) for a,b,beta in blocks if z[a+1]==2)
    top=max((j for a,b,beta in blocks for j in range(a,beta) if z[j]==1),default=-1)
    return z,q,p,e,T,S,blocks,pairs,top


def hook(T,S):
    den=1
    for j in S:den*=sum(i<j for i in T)+sum(i<=j for i in S)
    num=factorial(len(T)+len(S));assert num%den==0
    return num//den


def candidates(st,d):
    z,q,p,e,T,S,B,R,top=st
    C=[]
    for a,b,beta in B:
        j=beta-d
        if a<=j<beta and j>=top and z[j]>0 and q[j]%2==d%2:C.append(j)
    return C


def bound(st,d):
    z,q,p,e,T,S,B,R,top=st;pi=d%2
    H=[hook(T,S[i]) for i in range(2)]
    ans=Fraction(0)
    C=candidates(st,d)
    for j in C:
        Hdel=hook(tuple(i for i in T if i!=j),tuple(i for i in S[pi] if i!=j))
        r=len(R)-sum(j in pair for pair in R)
        ans+=Fraction(Hdel,2**r)
    return min(*H,ans),C


def check(nmax=7):
    states=words=histories=anchorwords=e2=improved=0;hard=0;unhandled=[]
    for n in range(1,nmax+1):
        for c in product(range(3),repeat=n):
            if c[-1]==0:continue
            st=state(c);z,q,p,e,T,S,B,R,top=st
            C=Counter()
            for w,h,ep in hist(c):
                C[w]+=1
                d=next((x for x in w if x>=2),None)
                if d is not None:
                    j=h[w.index(d)];assert j in candidates(st,d),(c,w,h,st,d)
            states+=1;histories+=sum(C.values());words+=len(C)
            for w,k in C.items():
                d=next((x for x in w if x>=2),None)
                if d is None:continue
                anchorwords+=1;N,Cd=bound(st,d)
                assert k<=N,(c,w,k,N,Cd)
                pi=d%2;m=len(T)+len(S[pi]);r=len(R)
                Ranchors=sum(any(j in pair for pair in R) for j in Cd)
                exceptional=sum(not any(a<=j<b and z[a+1]==2 for a,b,beta in B) for j in Cd)
                evenhook=len(S[0])>=2 or any(i<j for i in T for j in S[0])
                simple=(not exceptional or pi==1 or evenhook or r>=3 or sum(2 if any(j in pair for pair in R) else 1 for j in Cd)<=2**r)
                if simple:assert N<=factorial(m-1),(c,w,N,m,st,Cd)
                if e==2:
                    e2+=1
                    if N>factorial((p+1)//2):
                        assert len(S[0])==len(S[1])==1 and S[0][0]<min(T) and pi==0 and exceptional and r in (1,2) and Ranchors==r,(c,w,N,st,Cd)
                        hard+=1
                        if len(unhandled)<5:unhandled.append((c,w,k,N,Cd))
                Hmin=min(hook(T,x) for x in S)
                if N<Hmin:improved+=1
        print(n,states,histories,words,anchorwords,e2,hard,improved,flush=True)
    print('hard examples:',unhandled,flush=True)

if __name__=='__main__':check()
