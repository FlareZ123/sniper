#!/usr/bin/env python3
"""Exact checks for no-trivial-summand counts. Python 3, stdlib only.
Count by Gaussian inversion of joint-image rank sum; independent double
Mobius count and literal small matrix tuple enumeration included.
"""
from itertools import product
from functools import lru_cache


def C(x): return x*(x-1)//2

def J(x): return (x//2)*((x-1)//2)

def prediction(r,n,p,v):
    if n==0: return (0,1,0)
    if n==1 or (r==1 and n%2): return None
    if r==1:
        m=n//2; E=C(m)
        return E,(-1)**m,v*E
    H,t=divmod(n,2*r+2)
    A=r*(r+1)*H*H-r*H+r*H*t
    k=1+(t%2)
    if t==0: E,c=A,1
    elif t==1: E,c=A+H+1,2
    elif t<=r+1: E,c=A+J(t),(-1)**(t+1)*k
    elif t==r+2: E,c=A+J(t)+H+1,(-1)**t*2*k
    else: E,c=A+J(t)+r+2-t,(-1)**t*k
    eps=0
    if p==2:
        if t!=r+2: eps=t%2
        elif v>=2: eps=1+t%2
        elif H==0:
            if r==2: eps=3
            elif r==4: eps=9
            elif r%2: eps=(r+3)//2
            else: eps=r//2+3
        elif not r%2: eps=1
        elif r>=5: eps=2
        else: eps=H+2 if H<=5 else 9 if H==6 else 8
    return E,c,v*E+eps


def gaussian_triangle(n,q):
    rows=[[1]]; powers=[q**k for k in range(n+1)]
    for m in range(1,n+1):
        prev=rows[-1]
        rows.append([1]+[prev[k-1]+powers[k]*prev[k] for k in range(1,m)]+[1])
    return rows


def all_counts(r,n,q,G):
    B=[]
    for m in range(n+1):
        total=0
        for u, gaussian in enumerate(G[m]):
            t=m-u
            if u>r*t: continue
            power=q**(r*t); term=gaussian
            for k in range(u): term*=power-q**k
            total+=term
        B.append(total)
    return B


def reduced_count(n,q,G,B):
    return sum((-1)**d*q**C(d)*G[n][d]*B[n-d] for d in range(n+1))


def direct_mobius(r,n,q,G):
    total=0
    for u in range(n+1):
        t=n-u; subtotal=0
        for a,b in product(range(u+1),range(t+1)):
            subtotal+=(-1)**(a+b)*q**(C(a)+C(b)+r*(u-a)*(t-b))*G[u][a]*G[t][b]
        total+=G[n][u]*subtotal
    return total


def vp(x,p):
    assert x>0
    if p==2: return (x & -x).bit_length()-1
    lo,hi=0,1
    while x%p**hi==0: lo,hi=hi,hi*2
    while hi-lo>1:
        mid=(lo+hi)//2
        if x%p**mid==0: lo=mid
        else: hi=mid
    return lo


def verify(r,n,p,v,x):
    pred=prediction(r,n,p,v); q=p**v
    if pred is None: assert x==0,(r,n,p,v,x); return
    E,c,e=pred
    assert x%q**E==0 and (x//q**E-c)%q==0,(r,n,p,v,E,c,vp(x,p))
    assert vp(x,p)==e,(r,n,p,v,e,vp(x,p))


def theta_odd_even(mod):
    ev=sum(2**(z*z) for z in range(-20,21) if z*z<mod.bit_length())%mod
    od=sum(2**(z*(z-1)) for z in range(-20,21) if z*(z-1)<mod.bit_length())%mod
    return ev,od


def special_r3_tail():
    # F_1(2) modulo 512, in the proof for r=3, H>=8.
    # (1-2)^(-1)=-1. Exponents g-a and g-b are nonnegative.
    M=512; theta=theta_odd_even(M); out=[]
    for l in range(9):
        z=0
        for a in range(l+1):
            b=l-a; g=J(5+l)-J(5)+3*a*b
            z+=(-1)**(l+6)*theta[(l+5)%2]*(2**(g-a)+2**(g-b)-2**(g+a+1)-2**(g+b+1))
        out.append(z%M)
    assert out==[236,308,32,192,0,0,0,0,0],out
    assert sum(out)%M==256
    return out


def literal_small():
    # All square-zero matrices, then pairwise compatible ordered tuples;
    # literal equality of combined image and common kernel via sets.
    total=0
    for q,n in [(2,0),(2,1),(2,2),(2,3),(3,1),(3,2)]:
        def apply(a,x): return tuple(sum(a[i*n+j]*x[j] for j in range(n))%q for i in range(n))
        V=list(product(range(q),repeat=n)); zero=(0,)*n
        S=[]
        for a in product(range(q),repeat=n*n):
            I={apply(a,x) for x in V}
            if all(apply(a,y)==zero for y in I):
                K={x for x in V if apply(a,x)==zero}
                S.append((I,K))
        @lru_cache(None)
        def rec(I,K,r):
            if not r: return int(I==K)
            ans=0
            for i,k in S:
                if I<=k and i<=K:
                    II=frozenset(tuple((x+y)%q for x,y in zip(z,w)) for z in I for w in i)
                    ans+=rec(II,K&k,r-1)
            return ans
        G=gaussian_triangle(n,q)
        for r in range(1,6):
            x=rec(frozenset([zero]),frozenset(V),r)
            assert x==reduced_count(n,q,G,all_counts(r,n,q,G)),(r,n,q,x)
            total+=1
    return total


def main():
    cases=direct=0
    for p,v in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(7,1),(11,1)]:
        q=p**v; G=gaussian_triangle(40,q)
        for r in range(1,13):
            B=all_counts(r,40,q,G)
            for n in range(41):
                x=reduced_count(n,q,G,B);verify(r,n,p,v,x);cases+=1
                if n<=8:
                    assert x==direct_mobius(r,n,q,G),(r,n,q);direct+=1
    # Include r=3 high-critical, t=1 small H, and h=0 odd/even branches.
    for r in range(2,15):
        q=2; n=(2*r+2)*2+r+2
        G=gaussian_triangle(n,q); B=all_counts(r,n,q,G)
        for H in range(3):
            for t in (1,r+2):
                m=(2*r+2)*H+t
                verify(r,m,2,1,reduced_count(m,q,G,B));cases+=1
    for r in (2,3,4,5):
        q=2;n=(2*r+2)*12+r+2
        G=gaussian_triangle(n,q); B=all_counts(r,n,q,G)
        for H in range(13):
            for t in (1,r+2):
                m=(2*r+2)*H+t
                x=reduced_count(m,q,G,B); verify(r,m,2,1,x);cases+=1
                if t==r+2 and (r==3 and H<=7 or H==0 and r in (2,4)):
                    print('critical finite',r,H,vp(x,2),prediction(r,m,2,1), flush=True)
    print('tail residues:',special_r3_tail())
    print(f'PASS {cases} exact inversion/valuation cases; {direct} direct double-Mobius; {literal_small()} literal tuple counts')

if __name__=='__main__': main()
