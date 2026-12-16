#!/usr/bin/env python3
"""Exact finite-field Laurent diagnostics for the rank-two maximal-pole theorem.
No external packages; no numerical approximations or proof by census.
"""
from collections import Counter
from functools import lru_cache
from math import comb
from random import Random


def prime(p):
    return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))

@lru_cache(None)
def root(K):
    """Find prime l>2M (K>M/2) and primitive K-th root in F_l."""
    l=5*K+1
    while not prime(l): l+=K
    # direct order check; small diagnostic orders only
    for a in range(2,l):
        x=pow(a,(l-1)//K,l)
        if x!=1 and pow(x,K,l)==1 and all(pow(x,i,l)!=1 for i in range(1,K)):
            return l,x
    raise AssertionError(K)


def src(signs):
    return [i for i in range(1,len(signs)) if signs[i-1]==0 and signs[i]==1]


def exponents(w,s,M):
    # signs 0=left, 1=right; sentinel convention from Lean
    left=[0]+[1-t for t in s]+[1]
    return [v+M*(left[i+1]-left[i]) for i,v in enumerate(w)]


def prefix(w):
    p=[0]
    for a in w:p.append(p[-1]+a)
    return p


def comps(w,s,A,c):
    u=exponents(w,s,c)
    bounds=[-1]+A+[len(w)]
    return [(u[i+1:j],s[i+1:j-1]) for i,j in zip(bounds,bounds[1:])]


def G(u,s,x,l):
    """Nonsingular prefix partial fractions for general vertex exponents."""
    B=[1];D=[1];P=0
    def inv(a):return pow(a%l,-1,l)
    for w,t in zip(u,s):
        P+=w;v=pow(x,-P,l)
        if t==0:
            new=sum(a*inv(1-v*inv(b)) for a,b in zip(D,B))%l
            D=[a*inv(1-b*inv(v))%l for a,b in zip(D,B)]+[new];B.append(v)
        else:
            D=[a*inv(1-v*inv(b))%l for a,b in zip(D,B)]
    Z=pow(x,-sum(u),l)
    return sum(a*inv(1-Z*inv(b)) for a,b in zip(D,B))%l


def laurent_H(w,s,x,l):
    """Independent normalized prefix transfer at X=x+epsilon.
    All series truncated to degree N; every later inverse factor loses at
    most one degree. N=2*len(w)+4 leaves all nonpositive degrees exact.
    """
    M=sum(w);N=2*len(w)+4;lo=-len(w)-2
    @lru_cache(None)
    def mon(e):
        return {i:comb(e,i)*pow(x,e-i,l)%l for i in range(min(e,N-lo)+1)}
    @lru_cache(None)
    def B(e):
        z={i:(-v)%l for i,v in mon(e).items()};z[0]=(z.get(0,0)+1)%l
        return z
    @lru_cache(None)
    def invB(e):
        b=B(e);d=0 if b.get(0,0) else 1
        assert b.get(d,0) # root characteristic chosen >2M
        inv=pow(b[d],-1,l);v=[inv]
        for k in range(1,N-lo+2):
            v.append((-inv*sum(b.get(j+d,0)*v[k-j] for j in range(1,k+1)))%l)
        return {k-d:t for k,t in enumerate(v) if t}
    def add(a,b,sgn=1):
        v=a.copy()
        for j,t in b.items():v[j]=(v.get(j,0)+sgn*t)%l
        return {j:t for j,t in v.items() if t}
    def mul(a,b):
        v={}
        for i,t in a.items():
            for j,u in b.items():
                k=i+j
                if lo<=k<=N:v[k]=(v.get(k,0)+t*u)%l
        return {j:t for j,t in v.items() if t}
    P=0;nodes=[0];D=[{0:1}]
    for w,t in zip(w,s):
        P+=w
        if t==0:
            new=M+P
            D=[mul(a,invB(new-b)) for a,b in zip(D,nodes)]
            z={}
            for a in D:z=add(z,a,-1)
            D.append(z);nodes.append(new)
        else:
            first=mul(mul(D[0],mon(P)),invB(P));first={j:(-u)%l for j,u in first.items()}
            D=[first]+[mul(a,invB(b-P)) for a,b in zip(D[1:],nodes[1:])]
    v={}
    for a,b in zip(D[1:],nodes[1:]):v=add(v,mul(a,invB(2*M-b)))
    return add(D[0],mul(B(2*M),v))


def limit(H,K,k,x,l):
    assert all(j>=-k for j in H if H[j]),(K,k,min(H))
    return H.get(-k,0)*pow(-K*pow(x,K-1,l),k,l)%l


def cut_product(w,s,E,x,l,start,stop,skip=()):
    """At full product 1, product over cuts in induced interval [start,stop)."""
    p=prefix(E);v=1
    for j in range(start,stop-1):
        a,b=(j+1,stop) if s[j]==0 else (start,j+1)
        if b==a+1 and a in skip:continue
        e=p[b]-p[a]
        v=v*pow((1-pow(x,-e,l))%l,-1,l)%l
    return v


def isolated_outer(w,s):
    M=sum(w);P=prefix(w)
    c=Counter(P[i+1] if t==0 else M-P[i+1] for i,t in enumerate(s))
    c.update(P[j+1]-P[i+1] for i,t in enumerate(s) if t==0
             for j in range(i+1,len(s)) if s[j]==1)
    for i,t in enumerate(s):
        if t:break
        a=P[i+1]
        if 2*a<M and c[a]==1:yield a,i+1,len(w),0,i+1
    for j in range(len(s)-1,-1,-1):
        if s[j]==0:break
        a=M-P[j+1]
        if 2*a<M and c[a]==1:yield a,0,j+1,j+1,len(w)


def run():
    r=Random(912026);ct=Counter();N=0;Nall=0
    for case in range(2400):
        # Random arbitrary paths and all-source ties, with many endpoint ties.
        n=r.randint(5,10);s=[0]+[r.randrange(2) for _ in range(n-3)]+[1]
        S=src(s)
        if len(S)<2:continue
        Nall+=1
        w=[r.randint(1,8) for _ in range(n)]
        if case%3==0:
            c=r.randint(1,4)
            for j in S:w[j]=c
            w[0]=r.randint(c,c+5);w[-1]=r.randint(c,c+5)
        if case%3==1:
            c=r.randint(1,3)
            if S[0]==1:
                for j in S:w[j]=r.randint(c+1,c+5)
                w[1]=c;w[0]=c;w[-1]=r.randint(c,c+5)
        M=sum(w);E=exponents(w,s,M);c=min(w[0],w[-1],*(w[i] for i in S));K=M-c
        A=[i for i in S if w[i]==c]
        assert 3*c<M
        for a,L,R,J1,J2 in isolated_outer(w,s):
            K1=M-a;l,x=root(K1);H=laurent_H(w,s,x,l)
            v=cut_product(w,s,E,x,l,L,R)
            # exterior chain proper initial segments measured from the attachment
            seq=E[J1:J2]
            if J1==0:seq=seq[::-1]
            p=prefix(seq)
            for e in p[1:-1]:v=v*pow((1-pow(x,-e,l))%l,-1,l)%l
            assert limit(H,K1,1,x,l)==(-v)%l,(w,s,a,L,R)
            ct['isolated_outer']+=1
            break # one sufficient representative
        if not A:continue
        l,x=root(K);H=laurent_H(w,s,x,l);u=comps(w,s,A,c)
        ep=[j for j in (0,n-1) if w[j]==c]
        adjacent=[j for j in ep if (1 if j==0 else n-2) in A]
        if len(A)==1 and adjacent:
            j=adjacent[0];L,R=(1,n) if j==0 else (0,n-1)
            v=cut_product(w,s,E,x,l,L,R,A)
            assert limit(H,K,2,x,l)==(-v)%l,(w,s,A,j)
            ct['adjacent_unique_min']+=1
        elif not ep or (len(A)>=2 and len(A)-1>=2) or (len(A)>=2 and not adjacent):
            # Regular component formula, incl. tied endpoints when all correction
            # terms vanish. No need for G to be nonzero in this diagnostic.
            if any(not (0<sum(U)<K and min(U)>0) for U,T in u):continue
            v=(1-pow(x,-2*M,l))%l
            for U,T in u:v=v*G(U,T,x,l)%l
            assert limit(H,K,len(A),x,l)==v,(w,s,A,ep,adjacent)
            ct['component_formula']+=1
            if len(A)==len(S):
                assert v
                ct['all_sources_equal']+=1
        elif (len(A)==2 and adjacent) or (len(A)==1 and ep and not adjacent):
            # Directional correction in the double-source case.
            if any(not (0<sum(U)<K and min(U)>0) for U,T in u):continue
            v=(1-pow(x,-2*M,l))%l
            for U,T in u:v=v*G(U,T,x,l)%l
            for j in (adjacent if len(A)==2 else ep):
                L,R=(1,n) if j==0 else (0,n-1)
                v-=cut_product(w,s,E,x,l,L,R,A)
            assert limit(H,K,len(A),x,l)==v%l,(w,s,A,ep,adjacent)
            ct['double_min_correction' if len(A)==2 else 'single_min_correction']+=1
        N+=1
    print('PASS',Nall,'multi-source profiles;',N,'minimum-source profiles;',dict(ct))

if __name__=='__main__':run()
