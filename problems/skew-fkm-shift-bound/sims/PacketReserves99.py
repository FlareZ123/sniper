#!/usr/bin/env python3
"""Exact diagnostics for the suffix-reserve theorem (Agent99).
No floating point. Small instances use explicit compressed shift words;
large packet instances check the proved rational reserve margins only.
"""
from functools import lru_cache
from fractions import Fraction as F
from math import comb, factorial, prod
from random import Random

def rising(a,k):
    return prod(range(a,a+k))

def words_add(dst, src, scale=1, fixed=()):
    if scale:
        for w,c in src.items():
            w2=tuple(sorted(w+fixed))
            dst[w2]=dst.get(w2,0)+scale*c

def words_mul(a,b):
    out={}
    for w,c in a.items():
        words_add(out,b,c,w)
    return out

def value(words,t):
    return sum(c*prod(t+s for s in w) for w,c in words.items())

def pol_word(w):
    a=[1]
    for s in w:
        b=[0]*(len(a)+1)
        for i,v in enumerate(a):
            b[i]+=v*s
            b[i+1]+=v
        a=b
    return tuple(a)

def pol_words(wdict):
    a=[]
    for w,c in wdict.items():
        p=pol_word(w)
        if not a:
            a=[0]*len(p)
        assert len(a)==len(p)
        for i,v in enumerate(p):
            a[i]+=c*v
    return tuple(a)

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            z[i+j]+=x*y
    return z

def transport(a,b,x,K,extras=(),certificate=True):
    """gamma*H_a H_b - K*H_(a+b-x) H_x, times common extras."""
    a,b=max(a,b),min(a,b)
    lo=list(range(x,b))
    hi=list(range(a,a+b-x))
    common=tuple(range(1,a))+tuple(range(1,x))+tuple(extras)
    out={}
    n=K
    for j,(L,H) in enumerate(zip(lo,hi)):
        nn=(n*H+L-1)//L
        d=nn-n
        c=nn*L-n*H
        assert d>=0 and 0<=c<=d*L
        if d and certificate:
            q,r=divmod(c,d)
            fixed=common+tuple(lo[:j])+tuple(hi[j+1:])
            if d-r:
                w=tuple(sorted(fixed+(q,)))
                out[w]=out.get(w,0)+d-r
            if r:
                w=tuple(sorted(fixed+(q+1,)))
                out[w]=out.get(w,0)+r
        n=nn
    return n,out

def group_spans(r,mask):
    ends=[i for i in range(1,r) if mask>>(i-1)&1]+[r]
    return list(zip([0]+ends[:-1],ends))

def data(p,x,D):
    r=len(D)
    @lru_cache(None)
    def g(i,j): # inclusive indices of D groups
        l,h=D[i][0],D[j][1]
        k=h-l
        n=sum(p[l:h])
        a=n-sum(x[l:h-1])
        den=factorial(a+k-1)*prod(factorial(z-1) for z in x[l:h-1])
        assert n==a+k-1+sum(z-1 for z in x[l:h-1])
        assert factorial(n)%den==0
        d=factorial(k-1)
        # use labelled boundary positions: replace factors j by j+1
        for z in range(i,j):
            K=D[z][1]-l
            assert 1<=K<k
            assert d%K==0
            d=d//K*(K+1)
        w=tuple(range(1,a))+tuple(s for z in x[l:h-1] for s in range(1,z))
        assert len(w)==n-k
        return n,k,a,d*(factorial(n)//den),w
    return g

def direct_polynomials(p,x,D,g):
    r=len(D)
    P={r:[1]}
    for i in range(r-1,-1,-1):
        n,k,a,d,w=g(i,r-1)
        z=[0]*(n-k+1)
        for h in range(i,r):
            N,K,A,c,W=g(i,h)
            c*=comb(n,N)*(-1)**(h-i)
            term=mul(pol_word(W),P[h+1])
            assert len(term)==len(z)
            for u,v in enumerate(term): z[u]+=c*v
        P[i]=z
    return P

def reserve_certificate(p,x,D,certificate=True):
    r=len(D); g=data(p,x,D)
    lam={}; S={}; P={r:{():1}}
    checks=0
    for i in range(r-1,-1,-1):
        n,k,a,d,w=g(i,r-1)
        N,K,A,c,W=g(i,i)
        B=comb(n,N)*c
        if i==r-1:
            lam[i]=B; S[i]={}; P[i]={tuple(sorted(W)):B}
            continue
        if lam[i+1]==0:
            return False,None,checks
        def pair(h):
            N,K,A,c,W=g(i,h)
            V,L,b,e,Y=g(h+1,h+1)
            M,H,aa,beta,Z=g(i,h+1)
            alpha=comb(n,N)*c
            beta*=comb(n,M)
            cut=D[h][1]-1
            ov=x[cut]
            # all internal overlap words except the boundary being split
            extras=tuple(s for j in range(D[i][0],D[h+1][1]-1)
                         if j!=cut for s in range(1,x[j]))
            gam,cert=transport(A,b,ov,beta,extras,certificate)
            # independent ratio cancellation (using exact integers)
            e0=F(factorial(K+L-1),factorial(K-1)*factorial(L-1))
            R=e0*F(K+1,K)*F(rising(A,K)*rising(b,L),rising(aa,K+L))
            Bnext=comb(g(h+1,r-1)[0],V)*e
            assert F(beta*prod(Z),alpha*Bnext*prod(W)*prod(Y))==R
            if certificate:
                lhs=pol_words({tuple(sorted(W+Y)):gam})
                rhs=pol_words({tuple(sorted(Z)):beta})
                dif=tuple(u-v for u,v in zip(lhs,rhs))
                got=pol_words(cert) if cert else (0,)*len(dif)
                assert got==dif
            return alpha,gam,cert,tuple(sorted(W)),tuple(sorted(Y))
        alpha,gam,cert,W,Y=pair(i)
        need=(gam+lam[i+1]-1)//lam[i+1]
        lam[i]=B-need
        if lam[i]<0:
            return False,None,checks
        out={}
        for h in range(i,r-1,2):
            if h!=i:
                alpha,gam,cert,W,Y=pair(h)
            else:
                alpha-=lam[i]
            L=lam[h+1]
            if alpha*L<gam:
                return False,None,checks
            checks+=1
            if certificate:
                words_add(out,S[h+1],alpha,W)
                words_add(out,P[h+2],alpha*L-gam,W+Y)
                words_add(out,words_mul(cert,P[h+2]))
        if (r-i)%2:
            N,K,A,c,W=g(i,r-1)
            if certificate:
                words_add(out,{tuple(sorted(W)):c})
        S[i]=out
        P[i]=dict(out)
        if certificate:
            words_add(P[i],P[i+1],lam[i],tuple(sorted(g(i,i)[4])))
    if certificate:
        literal=direct_polynomials(p,x,D,g)
        for i in range(r):
            got=pol_words(P[i]) if P[i] else (0,)*len(literal[i])
            assert got==tuple(literal[i])
    return True,P[0] if certificate else None,checks

def det(M):
    # exact Bareiss elimination
    A=[list(row) for row in M]
    n=len(A); s=1; d=1
    for k in range(n-1):
        if A[k][k]==0:
            h=next((i for i in range(k+1,n) if A[i][k]),None)
            if h is None:return 0
            A[k],A[h]=A[h],A[k]; s=-s
        z=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=A[i][j]*z-A[i][k]*A[k][j]
                assert v%d==0
                A[i][j]=v//d
            A[i][k]=0
        d=z
    return s*A[-1][-1]

def literal(p,x,t):
    r=len(p); la=[0]*r; mu=[0]*r
    la[-1]=p[-1]
    for i in range(r-2,-1,-1):
        mu[i]=la[i+1]-x[i]
        la[i]=mu[i]+p[i]
    def c(i,j):
        a=la[i]-mu[j]
        b=a-i+j
        return comb(t+a-1,b) if 0<=b<=t+a-1 else 0
    return factorial(sum(p))*det([[c(i,j) for j in range(r)] for i in range(r)])

def cut_value(p,x,t):
    n=sum(p); r=len(p); z=0
    for mask in range(1<<(r-1)):
        D=group_spans(r,mask)
        # merged group with no additional D boundary inside it
        g=data(p,x,D)
        term=t**len(D)
        den=1
        for l,h in D:
            k=h-l; a=sum(p[l:h])-sum(x[l:h-1])
            den*=factorial(a+k-1)*prod(factorial(z-1) for z in x[l:h-1])
            term*=prod(t+s for s in range(1,a))
            term*=prod(t+s for j in x[l:h-1] for s in range(1,j))
            term*=prod(j-t for j in range(1,k))
        assert factorial(n)%den==0
        z+=factorial(n)//den*term
    return z

def packet_bounds(p,x,packets,D,ribbon=False):
    """Proved sufficient normalized inequalities, no huge factorials."""
    r=len(p); m=len(D)
    ends={b-1 for a,b in packets if b-a==2}
    strong=[D[i+1][1]-D[i+1][0]==1 and D[i+1][0] in ends
            for i in range(m-1)]
    low=F(1,5) if ribbon else F(1,20)
    theta=[low if i<m-1 and strong[i] else
           1-low if i and strong[i-1] else F(1,2) for i in range(m)]
    assert not any(a and b for a,b in zip(strong,strong[1:]))
    @lru_cache(None)
    def g(i,j):
        l,h=D[i][0],D[j][1]
        return sum(p[l:h])-sum(x[l:h-1]),h-l
    count=0
    for i in range(m-1):
        for h in range(i,m-1,2):
            a,k=g(i,h); b,l=g(h+1,h+1)
            ov=x[D[h][1]-1]; c=a+b-ov
            R=F(factorial(k+l-1),factorial(k-1)*factorial(l-1))*F(k+1,k)
            R*=F(rising(a,k)*rising(b,l),rising(c,k+l))
            if ribbon:
                assert R <= (F(50,99) if strong[h] else F(6,199))
            else:
                assert R <= (F(8,9) if strong[h] else F(459,225000))
                R*=F(151,150)
            avail=theta[h+1]-F(1,200) if h+1<m-1 else F(1)
            if h==i:avail*=1-theta[i]
            assert R<=avail
            count+=1
    return count

def main():
    rng=Random(99)
    tc=0; ratio_checks=0; successes=0; all_success=0; dets=0
    for _ in range(72):
        r=rng.randint(2,5)
        p=[rng.randint(2,6) for _ in range(r)]
        x=[rng.randint(1,max(1,min(a,b)//2)) for a,b in zip(p,p[1:])]
        # add triple-overlap-one cases
        if _%3==0:
            x=[rng.randint(1,min(a,b)) for a,b in zip(p,p[1:])]
            if any(x[i-1]+x[i]>p[i]+1 for i in range(1,r-1)):continue
        certs=[]; okall=True
        for mask in range(1<<(r-1)):
            D=group_spans(r,mask)
            ok,P,c=reserve_certificate(p,x,D)
            ratio_checks+=c; tc+=1
            if ok:
                successes+=1; certs.append((len(D)-1,P))
                assert all(len(w)==sum(p)-r and max(w,default=0)<=sum(p)-sum(x)-1
                           and n>0 for w,n in P.items())
            else:okall=False
        for t in (1,2,3,5):
            expected=literal(p,x,t)
            assert cut_value(p,x,t)==expected
            dets+=1
            if okall:
                got=t*sum(value(P,t)*t**k*(t+1)**(r-1-k) for k,P in certs)
                assert got==expected
        all_success+=okall
    packet_cases=packet_pairs=0
    for r in (3,4,7,10,15,20,40):
        for trial in range(4):
            ribbon=trial%2==1
            L=200 if ribbon else 9000
            p=[]; packets=[]
            while len(p)<r:
                l=len(p); a=L*(1+sum(p)) if p else 100
                p.append(a)
                if len(p)<r and (trial<2 or rng.randrange(3)):
                    p.append(a if trial<2 else rng.randint(100,2*a))
                packets.append((l,len(p)))
            x=[1 if ribbon else rng.choice([1,min(a,b)//2,max(1,min(a,b)//3)])
               for a,b in zip(p,p[1:])]
            masks=range(1<<(r-1)) if r<=7 else [0,(1<<(r-1))-1]+[rng.getrandbits(r-1) for _ in range(8)]
            for mask in masks:
                packet_pairs+=packet_bounds(p,x,packets,group_spans(r,mask),ribbon)
                packet_cases+=1
    print("PASS small basis cases",tc,"positive",successes,"all-basis diagrams",all_success,
          "successful pair inequalities",ratio_checks,"literal determinant evaluations",dets)
    print("PASS packet cut partitions",packet_cases,"normalized pair inequalities",packet_pairs)

if __name__=="__main__":main()
