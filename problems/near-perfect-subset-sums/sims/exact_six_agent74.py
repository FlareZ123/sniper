#!/usr/bin/env python3
"""Exact r=6 exclusion certificate; standard library, no floating point."""
from math import comb, gcd, isqrt
from itertools import product
from functools import lru_cache

R = 6

def prime(p):
    return p >= 2 and all(p % q for q in range(2, isqrt(p)+1))

def smooth_part(m):
    h = m
    for p in (2,3,5):
        while h % p == 0: h //= p
    return m // h

def candidates():
    # Power-stable Newton gives R_max < 20; hence m < 403.
    assert 20**6 > 15*20**5 + 85*20**4 + 225*20**3 + 274*20**2 + 120*20
    out = []
    for m in range(12,403):
        N = comb(m,6)
        # Half-layer packing (k=3) and majorant binom(22,3).
        if (m-12)*comb(m,3) > m*comb(22,3)**2: continue
        if N % 2 == 0:
            if not any(sum((-1)**j*comb(b,j)*comb(m-b,6-j) for j in range(7)) == 0
                       for b in range(m//2+1)): continue
        d = smooth_part(m)
        if d < m and (d <= 3 or any(smooth_part(m-j) != m-j for j in range(1,6))): continue
        out.append(m)
    assert out == [12,15,16,25,30,54,135,150], out
    return out

def order(a,p):
    x = a%p; L = 1
    while x != 1:
        x = x*a%p; L += 1
    return L

def check_resonance(m,p):
    assert prime(p) and p>6 and (m-1)%p==0
    c = (m-1)//p; L = order(6*pow(5,-1,p),p); d = (p-1)//L
    assert 1<=c<=p-2 and L>=3 and 2*c<=6
    assert d==1 or (L>=d>=2 and 2*(d-1)*m < d*L*(L-d+1))
    return c,L,d

def compositions(n,k):
    if k==1:
        yield (n,); return
    for a in range(n+1):
        for v in compositions(n-a,k-1): yield (a,)+v

@lru_cache(maxsize=16384)
def uniform(c):
    m=sum(c); d=len(c); N=comb(m,R)
    if N%d: return False
    dp=[[0]*d for _ in range(R+1)]; dp[0][0]=1
    for x,n in enumerate(c):
        for k in range(R,0,-1):
            for a in range(1,min(k,n)+1):
                b=comb(n,a)
                for y,v in enumerate(dp[k-a]): dp[k][(y+a*x)%d]+=b*v
    return all(z==N//d for z in dp[R])

def canonical(c):
    p=len(c)
    return min(tuple(c[(a*x+b)%p] for x in range(p))
               for a in range(1,p) if gcd(a,p)==1 for b in range(p))

@lru_cache(None)
def scalar(m,p):
    assert prime(p) and p>R and comb(m,R)%p==0
    inv=[0]+[pow(i,-1,p) for i in range(1,p)]
    fac=[1]*p
    for i in range(1,p): fac[i]=fac[i-1]*i%p
    P=[[pow(a,k,p) for k in range(p)] for a in range(R+1)]
    L=[[0]+[sum((-1)**(a-1)*P[a][k-1]*comb(m,j-a) for a in range(1,j+1))%p
              for k in range(1,p)] for j in range(R+1)]
    E=[0]*p; E[0]=m%p
    F=[[0]*p for j in range(R+1)]
    for j in range(R+1): F[j][0]=comb(m,j)%p
    I=[[fac[k]*((int(k==0)-int(k==p-1)) if x==0 else
                (0 if k==0 else -pow(x,-k,p)))%p for k in range(p)] for x in range(p)]
    target=[0]*p; target[-1]=(-(comb(m,R)//p)*inv[fac[-1]])%p
    good=set(); stats=[0,0]
    def rec(k):
        stats[0]+=1
        if k==p:
            stats[1]+=1
            c=tuple(sum(a*b for a,b in zip(row,E))%p for row in I)
            rem=m-sum(c)
            if rem<0 or rem%p: return
            for v in compositions(rem//p,p):
                cc=tuple(x+p*y for x,y in zip(c,v))
                if uniform(cc): good.add(cc)
            return
        E[k]=0; K=[0]*(R+1)
        for j in range(1,R+1):
            K[j]=sum((-1)**(a-1)*(E[0]*K[j-a]+sum(P[a][h]*E[h]*F[j-a][k-h]
                       for h in range(1,k))) for a in range(1,j+1))*inv[j]%p
        b=(target[k]-K[R])%p; l=L[R][k]
        if l: opts=(b*inv[l]%p,)
        elif b: return
        else: opts=range(p)
        if k==1 and m%p: opts=(0,) if 0 in opts else ()
        for e in opts:
            E[k]=e
            for j in range(1,R+1): F[j][k]=(K[j]+L[j][k]*e)%p
            rec(k+1)
    rec(1)
    return tuple(sorted(good)),tuple(sorted({canonical(c) for c in good})),tuple(stats)

def rref(mat,q):
    a=[[x%q for x in row] for row in mat]; n=len(a[0]); i=0; piv=[]
    for j in range(n):
        k=next((k for k in range(i,len(a)) if a[k][j]),None)
        if k is None: continue
        a[i],a[k]=a[k],a[i]; u=pow(a[i][j],-1,q); a[i]=[(x*u)%q for x in a[i]]
        for k in range(len(a)):
            if k!=i and a[k][j]:
                v=a[k][j]; a[k]=[(x-v*y)%q for x,y in zip(a[k],a[i])]
        i+=1; piv.append(j)
    return a,piv

def incidence(c):
    p=len(c); xs=[x for x,v in enumerate(c) for _ in range(v)]; D=[]
    for x in range(p):
        if not c[x]: D.append([0]*p); continue
        dp=[[0]*p for _ in range(R)]; dp[0][0]=1
        for a in range(p):
            n=c[a]-(a==x)
            for k in range(R-1,0,-1):
                for i in range(1,min(k,n)+1):
                    for y,v in enumerate(dp[k-i]): dp[k][(y+i*a)%p]+=comb(n,i)*v
        D.append([dp[R-1][(y-x)%p] for y in range(p)])
    return xs,[[D[x][y]-D[x][0] for x in xs] for y in range(1,p)]

def lifts(c,q):
    p=len(c); m=sum(c)
    assert prime(p) and prime(q) and p!=q and comb(m,R)%(p*q)==0
    xs,A=incidence(c)
    A.append([1]+[0]*(m-1)) # translate first indexed q-label to zero
    a,piv=rref(A,q); free=[j for j in range(m) if j not in piv]
    dups=[j for j in range(1,m) if xs[j]==xs[j-1]]
    mp=[[x+p*((b-x)*pow(p,-1,q)%q) for b in range(q)] for x in xs]
    # For q>r, obtain every possible marginal from the same exact recursion,
    # allowing all translates since the q-labels here are not centered.
    marg=None
    if q>R:
        raw,_,_=scalar(m,q)
        marg={tuple(v[(x+b)%q] for x in range(q)) for v in raw for b in range(q)}
    good=0; tested=0
    for u in product(range(q),repeat=len(free)):
        f=[0]*m
        for j,v in zip(free,u): f[j]=v
        for i,j in enumerate(piv): f[j]=(-sum(a[i][k]*f[k] for k in free))%q
        if any(f[j]<f[j-1] for j in dups): continue
        counts=tuple(f.count(k) for k in range(q))
        if marg is not None:
            if counts not in marg: continue
        elif not uniform(counts): continue
        cc=[0]*(p*q)
        for j,v in enumerate(f): cc[mp[j][v]]+=1
        tested+=1
        if uniform(tuple(cc)): good+=1
    return len(free),q**len(free),tested,good

def main():
    assert candidates()==[12,15,16,25,30,54,135,150]
    print('eight residual sizes',candidates(),flush=True)
    for m,p in [(54,53),(135,67),(150,149)]:
        print('analytic resonance',m,p,check_resonance(m,p),flush=True)
    # These centered projections have exactly one orbit; verify counts,
    # then use the full-fiber collision for m=15,30.
    for m,p,c in [(15,7,2),(30,29,1)]:
        raw,rs,stats=scalar(m,p)
        assert len(raw)==len(rs)==1 and rs[0]==(c,)*(p-1)+(c+1,)
        assert (m-1)==c*p and order(6*pow(5,-1,p),p)>=3 and 2*c<=6
        print('finite rigidity + collision',m,p,len(raw),stats,flush=True)
    # For remaining m, every affine orbit must fail a necessary quotient.
    for m,p,q,nraw,norb in [(12,11,3,1,1),(16,13,7,35,5),(25,23,2,12,2)]:
        raw,rs,stats=scalar(m,p)
        assert len(raw)==nraw and len(rs)==norb
        print('projection',m,p,len(raw),len(rs),stats,flush=True)
        for c in rs:
            result=lifts(c,q)
            assert result[-1]==0,(m,c,result)
            print('  ',c,'q',q,'(nullity, full kernel, tested, survivors)',result,flush=True)
    print('PASS: no perfect exact-six basis with m>=12')
if __name__=='__main__': main()
