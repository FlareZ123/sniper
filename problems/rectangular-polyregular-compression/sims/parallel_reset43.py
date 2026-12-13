#!/usr/bin/env python3
"""Exact diagnostics for parallel Boolean reset-channel theorem (Agent 43)."""
from collections import Counter, defaultdict
from itertools import product
import random


def mul(A,B):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]


def mat(letter):
    a,f,c,channels=letter
    n=len(channels)+2
    M=[[0]*n for _ in range(n)]
    M[0][0]=a; M[-1][-1]=f; M[0][-1]=c
    for j,(d,b,e) in enumerate(channels,1):
        M[0][j]=b; M[j][j]=d; M[j][-1]=e
    return M


def direct(A,w,lam,rho):
    row=[lam]
    for s in w:
        row=[[sum(row[0][k]*A[s][k][j] for k in range(len(lam))) for j in range(len(lam))]]
    return sum(x*y for x,y in zip(row[0],rho))


def group_data(L):
    C=frozenset(s for s,(a,f,_,_) in L.items() if a==f==1)
    groups=defaultdict(list)
    for j in range(len(next(iter(L.values()))[3])):
        U=frozenset(s for s in C if L[s][3][j][0])
        groups[U].append(j)
    def K(J,s,t):
        return sum(L[s][3][j][1]*L[t][3][j][2] for j in J)
    sym=all(K(J,s,t)==K(J,t,s) for U,J in groups.items() for s in U for t in U)
    cfp=sym and all(U==C or not any(K(J,s,t) for s in U for t in U) for U,J in groups.items())
    return C,groups,K,sym,cfp


def literal_pairs(L,w):
    ans=0
    A=next((i for i,s in enumerate(w) if not L[s][0]),len(w))
    F=next((i for i in range(len(w)-1,-1,-1) if not L[w[i]][1]),-1)
    for j in range(len(next(iter(L.values()))[3])):
        ans+=sum(L[w[i]][3][j][1]*L[w[k]][3][j][2]
                 for i in range(len(w)) for k in range(i+1,len(w))
                 if i<=A and k>=F and all(L[w[r]][3][j][0] for r in range(i+1,k)))
    return ans


def one_jump_and_diag(L,w,lam,rho):
    # Deliberately separate direct scalar transition, no 2-jump contribution.
    ans=lam[0]*rho[0]*int(all(L[s][0] for s in w))
    ans+=lam[-1]*rho[-1]*int(all(L[s][1] for s in w))
    ans+=lam[0]*rho[-1]*sum(L[s][2] for i,s in enumerate(w)
           if all(L[t][0] for t in w[:i]) and all(L[t][1] for t in w[i+1:]))
    for j in range(len(lam)-2):
        D=lambda s:L[s][3][j][0]
        ans+=lam[j+1]*rho[j+1]*int(all(D(s) for s in w))
        ans+=lam[0]*rho[j+1]*sum(L[s][3][j][1] for i,s in enumerate(w)
           if all(L[t][0] for t in w[:i]) and all(D(t) for t in w[i+1:]))
        ans+=lam[j+1]*rho[-1]*sum(L[s][3][j][2] for i,s in enumerate(w)
           if all(D(t) for t in w[:i]) and all(L[t][1] for t in w[i+1:]))
    return ans


def boundary_product(L,w,j,h,left,right):
    """Eligible pairs i<=h<=k, excluding equality, split into 3 products."""
    d=lambda i:L[w[i]][3][j][0]
    b=lambda i:L[w[i]][3][j][1]
    e=lambda i:L[w[i]][3][j][2]
    B=sum(b(i) for i in left if i<h and all(d(r) for r in range(i+1,h)))
    E=sum(e(k) for k in right if k>h and all(d(r) for r in range(h+1,k)))
    return d(h)*B*E + (b(h)*E if h in left else 0) + (B*e(h) if h in right else 0)


def synth_pairs(L,w):
    C,groups,K,sym,cfp=group_data(L)
    assert sym
    n=len(w)
    A=next((i for i,s in enumerate(w) if not L[s][0]),n)
    F=next((i for i in range(n-1,-1,-1) if not L[w[i]][1]),-1)
    ans=0
    for j in range(len(next(iter(L.values()))[3])):
        if F>=0:
            ans+=boundary_product(L,w,j,F,range(0,min(A,F)+1),range(F,n))
        if A<n and F<A:
            ans+=boundary_product(L,w,j,A,range(F+1,A+1),range(A,n))
    if F>=A:
        return ans
    mid=w[F+1:A]
    for U,J in groups.items():
        # Augmented gaps have optional left/right reset and arbitrary U-interior.
        start=0; left=None
        for k in range(len(mid)+1):
            if k<len(mid) and mid[k] in U:
                continue
            right=mid[k] if k<len(mid) else None
            N=Counter(mid[start:k]); keys=sorted(N)
            ans+=sum(K(J,s,s)*N[s]*(N[s]-1)//2 for s in keys)
            ans+=sum(K(J,s,t)*N[s]*N[t] for i,s in enumerate(keys) for t in keys[i+1:])
            if left is not None:
                ans+=sum(K(J,left,s)*N[s] for s in keys)
            if right is not None:
                ans+=sum(K(J,s,right)*N[s] for s in keys)
            if left is not None and right is not None:
                ans+=K(J,left,right)
            left=right;start=k+1
    return ans


def swap(L,w,u,v,r):
    X=w+u+w*r+v+w;Y=w+v+w*r+u+w
    return literal_pairs(L,X)-literal_pairs(L,Y)


def swap_prediction(L,T,w,u,v,r):
    n=len(next(iter(L.values()))[3]); W=Counter(w);X=Counter(u);Y=Counter(v)
    J=[j for j in range(n) if all(L[s][3][j][0] for s in T)]
    def alt(P,Q):
        return sum((L[s][3][j][1]*L[t][3][j][2]-L[t][3][j][1]*L[s][3][j][2])*p*q
                   for j in J for s,p in P.items() for t,q in Q.items())
    return alt(X,Y)+r*(alt(X,W)+alt(W,Y))


def core_model(rng,n,k):
    return {s:(1,1,rng.randrange(3),tuple((rng.randrange(2),rng.randrange(4),rng.randrange(4)) for _ in range(k))) for s in range(n)}


def random_model(rng,n,k):
    return {s:(rng.randrange(2),rng.randrange(2),rng.randrange(3),tuple((rng.randrange(2),rng.randrange(4),rng.randrange(4)) for _ in range(k))) for s in range(n)}


def symmetric_model(rng,n,k):
    # Paired oppositely directed channels, shared central resets but arbitrary exterior bits.
    core={s:(rng.randrange(2),rng.randrange(2)) for s in range(n)}
    L={s:[*core[s],rng.randrange(3),[]] for s in core}
    for _ in range(k):
        for s,(a,f) in core.items():
            d=rng.randrange(2); dd=d if a==f==1 else rng.randrange(2)
            b,e=rng.randrange(4),rng.randrange(4)
            L[s][3].extend([(d,b,e),(dd,e,b)])
    return {s:(a,f,c,tuple(ch)) for s,(a,f,c,ch) in L.items()}


def check():
    rng=random.Random(4305128)
    replay=synt=swaps=curves=0
    for _ in range(900):
        n=rng.randrange(1,6);k=rng.randrange(1,5)
        L=(symmetric_model(rng,n,k) if _%2 else random_model(rng,n,k))
        C,G,K,ok,cfp=group_data(L)
        M={s:mat(l) for s,l in L.items()};d=len(M[0]);lam=[rng.randrange(3) for _ in range(d)];rho=[rng.randrange(3) for _ in range(d)]
        for __ in range(25):
            w=[rng.randrange(n) for _ in range(rng.randrange(20))]
            Q=literal_pairs(L,w);assert direct(M,w,lam,rho)==one_jump_and_diag(L,w,lam,rho)+lam[0]*rho[-1]*Q
            replay+=1
            if ok:
                assert synth_pairs(L,w)==Q
                synt+=1
    for _ in range(1200):
        n=rng.randrange(2,6);k=rng.randrange(1,5);L=core_model(rng,n,k)
        T=rng.sample(range(n),rng.randrange(2,n+1));s,t=rng.sample(T,2)
        w=T[:];rng.shuffle(w);w=w*2;r=rng.randrange(1,4)
        D={}
        for a,b in product(range(2),repeat=2):
            u=w+[s]*a;v=w+[t]*b
            d=swap(L,w,u,v,r);assert d==swap_prediction(L,T,w,u,v,r)
            D[a,b]=d;swaps+=1
        expect=sum(L[s][3][j][1]*L[t][3][j][2]-L[t][3][j][1]*L[s][3][j][2] for j in range(k) if all(L[z][3][j][0] for z in T))
        assert D[1,1]-D[1,0]-D[0,1]+D[0,0]==expect
        # CFP curvature of variable repeated words separated by a core letter.
        x=rng.sample(range(n),rng.randrange(1,n+1));tau=rng.randrange(n);base=rng.randrange(1,4);p=rng.randrange(1,4)
        vals=[]
        for a,b in [(2,0),(1,1),(0,2)]:
            w2=x*(base+p*a)+[tau]+x*base+[tau]+x*(base+p*b)+[tau]
            vals.append(literal_pairs(L,w2))
        expect=2*p*p*sum(sum(L[z][3][j][1] for z in x)*sum(L[z][3][j][2] for z in x)
                        for j in range(k) if all(L[z][3][j][0] for z in x) and not L[tau][3][j][0])
        assert vals[0]-2*vals[1]+vals[2]==expect,(L,x,tau,vals,expect)
        curves+=1
    print(f"PASS matrix/path {replay}, unsigned gap synthesis {synt}, swap identities {swaps}, curvature {curves}")

if __name__=='__main__':
    check()
