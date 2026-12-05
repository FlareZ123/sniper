#!/usr/bin/env python3
"""Exact r=26 arithmetic, using the cited author-level analytic lemmas."""
from math import comb, isqrt, gcd
R=26
P=[p for p in range(2,71*R) if all(p%d for d in range(2,isqrt(p)+1))]
def smooth(m):
    h=m
    for p in P:
        if p>R: break
        while h%p==0: h//=p
    return m//h
def parity(m):
    for b in range(m//2+1):
        x=m-2*b; a,u=1,x
        for k in range(1,R): a,u=u,x*u-k*(m-k+1)*a
        if u==0: return True
    return False
def aug(m,N):
    for p in P:
        if p>m: break
        if N%p: continue
        q=N; v=0
        while q%p==0: q//=p; v+=1
        j=next(j for j in range(R+1) if comb(m-j,R-j)%p)
        if j>=p**v: return False
    return True
def order(g,p):
    x=g; n=1
    while x!=1: x=x*g%p; n+=1
    return n
def resonance(m):
    for p in P:
        if p>m: break
        if p<=R or m%p!=1: continue
        c=m//p
        if not 1<=c<=min(p-2,R//2): continue
        L=order(R*pow(R-1,-1,p)%p,p); d=(p-1)//L
        if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))): return False
    return True
def first(m,p,d):
    return next((k for k in range(1,p) if sum((-1)**l*comb(m//d,l)*pow(R-l*d,k-1,p) for l in range(R//d+1))%p==0),p)
def scalar(m,p):
    j=m%p
    return next((k for k in range(j+1,p-1) if sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p==0),p-1)
def c3_balance():
    m=63; T=comb(m,R)//3; assert comb(m,R)%3==0
    C=[[comb(n,k) if k<=n else 0 for k in range(R+1)] for n in range(m+1)]
    count=0; solutions=[]
    for a in range(m+1):
        for b in range(a,m-a+1):
            c=m-a-b
            if c<b: continue
            count+=1; E=[0]*3
            for i in range(min(a,R)+1):
                for j in range(max(0,R-i-c),min(b,R-i)+1):
                    k=R-i-j; E[(j+2*k)%3]+=C[a][i]*C[b][j]*C[c][k]
            if E==[T]*3: solutions.append((a,b,c))
    assert count==363 and solutions==[(21,21,21)]
    print('C3 exact balance',count,solutions)
def check(m,p,t,method,A,B):
    N=comb(m,R); c,j=divmod(m,p); M=m//t
    assert p in P and p>R and N%p==0 and N%(p*p)!=0 and 1<=c<p and 1<=j<R
    assert t>1 and gcd(R,t)==1 and m%t==0 and N%t==0 and gcd(p,t)==1
    ds=[d for d in range(2,t+1) if t%d==0]
    if (m,t)==(63,3): c3_balance()
    else: assert all(any(d%l==0 and comb(m//d-1,R//d)%l for l in P if l<=d) for d in ds)
    assert A==scalar(m,p) and B==min(first(m,p,d) for d in ds)
    assert B==p or (M<p and B>M)
    if method=='sparse':
        K=M+j-1; assert K<p-1 and A>K
    else:
        assert method=='weighted' and A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m
    print('mixed exclusion',m,p,t,method,A,B)
def main():
    counts=[0]*5; can=[]
    for m in range(2*R,71*R):
        counts[0]+=1; N=comb(m,R); d=smooth(m)
        if d<m and (d<=R//2 or any(smooth(m-j)!=m-j for j in range(1,R))): continue
        counts[1]+=1
        if N%2==0 and not parity(m): continue
        counts[2]+=1
        if not aug(m,N): continue
        counts[3]+=1
        if not resonance(m): continue
        counts[4]+=1; can.append(m)
    assert counts==[1794,491,49,33,12] and can==[63,66,91,105,126,154,286,442,990,1210,1242,1275]
    print('arithmetic',counts,can)
    rows=[(63,59,3,'sparse',58,40),(66,29,11,'sparse',24,29),(91,29,7,'sparse',28,29),(105,43,5,'sparse',42,43),(126,29,7,'sparse',28,29),(154,29,11,'sparse',28,29),(286,47,11,'sparse',46,41),(442,29,17,'weighted',28,28),(990,163,5,'weighted',162,163),(1210,41,605,'sparse',40,11),(1242,47,621,'sparse',46,3),(1275,79,17,'weighted',78,79)]
    assert [row[0] for row in rows]==can
    for row in rows: check(*row)
    print('PASS: all effective radius 26 sizes excluded')
if __name__=='__main__': main()
