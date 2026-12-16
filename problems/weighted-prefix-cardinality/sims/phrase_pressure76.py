#!/usr/bin/env python3
"""Exact rational diagnostics for literal-phrase cluster pressure.

Uses only the standard library and the independent SP test in
atomic_gap_pressure76.py. The finite computations are not the theorem.
"""
from bisect import bisect_right
from collections import defaultdict, Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product, combinations
from math import comb
from random import Random
from atomic_gap_pressure76 import ud
from odd_reserve76 import protected, scalar


def words(k):
    return map(''.join,product('ab',repeat=k))


def mu(w,p):
    return p**w.count('a')*(1-p)**w.count('b')


def cross_bifix_free(U):
    # Equal length, no proper suffix/prefix agreement, including self.
    return len(set(map(len,U))) == 1 and all(
        u[-r:] != v[:r] for u in U for v in U for r in range(1,len(u)))


class Clusters:
    def __init__(self,C):
        self.C=tuple(C)
        self.pre=sorted({w[:a] for w in C for a in range(len(w))})
        self.suf=sorted({w[a:] for w in C for a in range(1,len(w)+1)})
        self.mid=sorted({''}|{w[a:b] for w in C for a in range(1,len(w))
                             for b in range(a,len(w))})
        self.memo={}
        self.parse=lru_cache(None)(self._parse)

    def _parse(self,w):
        # Unique parsing for a UD dictionary; test ambiguity defensively.
        paths=[None]*(len(w)+1)
        paths[0]=()
        for a in range(len(w)):
            if paths[a] is not None:
                for c in self.C:
                    if w.startswith(c,a):
                        b=a+len(c)
                        path=paths[a]+(b,)
                        assert paths[b] is None or paths[b]==path, (self.C,w)
                        paths[b]=path
        return paths[-1]

    def coefficient(self,U,p):
        """G_k(z; prescribed ordered phrase tuple), by leftover length."""
        key=tuple(U),p
        if key in self.memo:return self.memo[key]
        res=defaultdict(Q)
        for X in product(self.pre,*([self.mid]*(len(U)-1)),self.suf):
            v=X[0];starts=[];ends=[]
            for i,u in enumerate(U):
                starts.append(len(v));v+=u;ends.append(len(v));v+=X[i+1]
            B=self.parse(v)
            if B is None:continue
            # The first and last codeword must be touched; connected adjacent
            # phrases must share a factor (not merely adjacent factors).
            if starts[0]>=B[0] or ends[-1]<=(B[-2] if len(B)>1 else 0):continue
            if any(bisect_right(B,ends[i]-1)!=bisect_right(B,starts[i+1])
                   for i in range(len(U)-1)):continue
            d=sum(map(len,X));res[d]+=mu(''.join(X),p)
        ans=dict(res);self.memo[key]=ans
        return ans

    def mixture(self,nu,k,p):
        out=defaultdict(Q)
        for U in product(nu,repeat=k):
            prob=Q(1)
            for u in U:prob*=nu[u]
            for d,c in self.coefficient(U,p).items():out[d]+=prob*c
        return dict(out)


def evaluate(c,z=Q(1)):
    return sum(v*z**d for d,v in c.items())


def moment(c):return sum(d*v for d,v in c.items())


def positive_check(C,nu,p):
    cl=Clusters(C);g1=cl.mixture(nu,1,p);g2=cl.mixture(nu,2,p)
    F=sum(mu(w,p) for w in C);delta=1-F
    ell=sum(len(w)*mu(w,p) for w in C)
    Q2=sum(comb(len(w),2)*mu(w,p) for w in C)
    Q3=sum(comb(len(w),3)*mu(w,p) for w in C)
    A1,A2=evaluate(g1),evaluate(g2);B1,B2=moment(g1),moment(g2)
    for t in (Q(1,8),Q(1,3),Q(3,4)):
        x=1-t
        F0=sum(mu(w,p)*x**len(w) for w in C)
        assert F0+t*evaluate(g1,x)+t*t*evaluate(g2,x)<=1,(C,nu,p,t)
        assert delta>=t*(A1-ell)-t*t*B1
        assert delta>=t*(A1-ell)+t*t*(Q2-B1+A2)-t**3*(Q3+B2)
    if A1>ell:
        s=A1-ell;t=min(Q(1,2),s/(2*B1)) if B1 else Q(1,2)
        assert delta>=t*s-t*t*B1
        assert s<=4*delta or (s-4*delta)**2<=4*B1*delta
    return cl


def formal_check(C,U,p,L):
    assert cross_bifix_free(U)
    # Enumerate parsed strings in C* of length <= L, all occurrence subsets.
    # UD means each such string appears once.
    strings=[{'':()}]+[{} for _ in range(L)]
    for j in range(1,L+1):
        for c in C:
            if len(c)<=j:
                for w,B in strings[j-len(c)].items():
                    v=w+c
                    assert v not in strings[j]
                    strings[j][v]=B+(j,)
    S=[Q(0)]*(L+1);H=[Q(0)]*(L+1);H[0]=1
    cl=Clusters(C)
    # Independent cluster inventory, built directly from complete parsed words.
    brute=defaultdict(Q)
    for l in range(1,L+1):
        for w,B in strings[l].items():
            occ=[(a,a+len(u),u) for a in range(l) for u in U if w.startswith(u,a)]
            assert all(e<=b for (_,e,_),(b,_,_) in zip(occ,occ[1:]))
            if not occ:H[l]+=mu(w,p)
            if len(B)==1:S[l]+=mu(w,p)
            for k in range(1,len(occ)+1):
                for O in combinations(occ,k):
                    if O[0][0]>=B[0] or O[-1][1]<=(B[-2] if len(B)>1 else 0):continue
                    if any(bisect_right(B,O[i][1]-1)!=bisect_right(B,O[i+1][0])
                           for i in range(k-1)):continue
                    S[l]+=(-1)**k*mu(w,p)
                    u=tuple(z[2] for z in O)
                    brute[(u,l-sum(map(len,u)))]+=mu(w,p)
    for k in range(1,L//len(U[0])+1):
        for u in product(U,repeat=k):
            mul=mu(''.join(u),p)
            for d,c in cl.coefficient(u,p).items():
                if d+sum(map(len,u))<=L:assert c*mul==brute.pop((u,d),0),(C,U,u,d)
    assert not brute,brute
    for l in range(1,L+1):
        assert H[l]==sum(S[j]*H[l-j] for j in range(1,l+1)),(C,U,l)
    # All-word avoidance generating denominator: 1-z+epsilon*z^length.
    A=[sum(mu(w,p) for w in words(j) if all(u not in w for u in U)) for j in range(L+1)]
    eps=sum(mu(u,p) for u in U);d=len(U[0])
    for l in range(1,L+1):
        assert A[l]==A[l-1]-(eps*A[l-d] if l>=d else 0)
        assert H[l]<=A[l]
    return sum(map(len,strings))


def deletion_check(C,U,p):
    assert cross_bifix_free(U)
    eps=sum(mu(u,p) for u in U);L=len(U[0]);K=max(map(len,C))
    if eps*L>Q(1,4):return False
    z=1+eps;tau=eps*z**L;nu={u:mu(u,p)/eps for u in U}
    # z=1+eps is below the positive zero (strict), derivative stays positive
    # for z-1-eps*z**L with opposite sign: L eps z**(L-1)<1.
    assert L*eps*z**(L-1)<1 and 1-z+tau>0
    t=Q(1,4*K);x=1-t;A=(z/x)**(K-1);r=tau*A/t
    if r>=1:return False
    cl=Clusters(C);g1=cl.mixture(nu,1,p);g2=cl.mixture(nu,2,p)
    Fz=sum(mu(w,p)*z**len(w) for w in C)
    Fx=sum(mu(w,p)*x**len(w) for w in C)
    tail=A*r**3*(1-Fx-t*evaluate(g1,x)-t*t*evaluate(g2,x))
    assert tail>=0
    assert Fz-tau*evaluate(g1,z)+tau*tau*evaluate(g2,z)-tail<=1,(C,U,p)
    return True


def odd_barrier():
    # W3=12, W4=44; prefix realization leaves bbbb. At h=r+4,
    # expend all except r rank-one leaves, followed by r-1 demands of 2.
    base=['aab','aba','baa']+[w for w in words(4) if w.count('a')==3]+['aabb','abab','abba']
    assert len(base)==10 and not ud(base)
    for r in range(4,81):
        h=r+4;K=h+r-1
        W=[0,0,12,44]+[0]*(r-1)+[3**r-2*r]+[2]*(r-1)
        assert len(W)==K and W[h-1]%2==1
        D,Rs=scalar(W); assert D==h-(2*r).bit_length()+1
        # All-bias identity for the literal source: at h, take descendants of
        # bbbb except r rank-one words. Their symbolic mass is q^4-r*p*q^(h-1).
        for p in (Q(1,10),Q(1,3),Q(1,2),Q(2,3),Q(9,10)):
            q=1-p;F0=sum(mu(w,p) for w in base)
            assert 1-F0-q**4==p*(3*p-2)**2
            F=F0+q**4-r*p*q**(h-1)+sum(p*q**(j-1) for j in range(h+1,K+1))
            assert 1-F>=p*(3*p-2)**2+p*q**(h-1)>0
        opt=h-1 # theorem (r-1 future rank-one demands and total 2r at h)
        assert opt-D==r.bit_length()-1
        # The protected constructor need not attain optimal, but cannot beat it.
        d,_=protected(W,True);assert d>=opt
    return 77


def main():
    rng=Random(761311)
    pool=[w for k in range(1,5) for w in words(k)]
    cases=[]
    while len(cases)<180:
        C=tuple(sorted(rng.sample(pool,rng.randint(1,5))))
        if ud(C):cases.append(C)
    checks=formal=parsed=deletions=0
    for i,C in enumerate(cases):
        K=max(map(len,C));p=(Q(1,3),Q(1,2),Q(2,3))[i%3]
        U=list(dict.fromkeys(''.join(rng.choices('ab',k=rng.randint(1,5))) for _ in range(2)))
        nu={u:Q(1,len(U)) for u in U}
        positive_check(C,nu,p);checks+=1
        if i<36:
            # Cross-bifix-free phrases of length 3, 5, or 6.
            V=('aab',) if i%2 else ('aaabb','aabab')
            assert cross_bifix_free(V)
            parsed+=formal_check(C,V,p,8);formal+=1
        V=('a'*(K+6)+'b',) if i%2 else ('a'*(K+6)+'bab','a'*(K+6)+'bbb')
        deletions+=deletion_check(C,V,p)
    # Explicit non-UD dictionary passing all gap-law tests; duplicated parse.
    base=['aab','aba','baa']+[w for w in words(4) if w.count('a')==3]+['aabb','abab','abba']
    enc=lambda w:''.join('b' if a=='a' else 'ba' for a in w)
    assert enc('aab'+'aaba')==enc('aaba'+'aba')
    assert not ud(tuple(map(enc,base)))
    print('positive pressure mixtures:',checks,'(3 rational tilts each; linear and quadratic bounds)')
    print('formal signed-cluster identities:',formal,'parsed strings:',parsed)
    print('exact rational signed tail certificates:',deletions)
    print('strict all-bias one-odd barrier cases:',odd_barrier())
    print('PASS; finite diagnostics only')

if __name__=='__main__':main()
