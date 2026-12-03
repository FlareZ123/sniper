#!/usr/bin/env python3
"""Exact rank-envelope certificates for weighted codimension three, n >= 22.

All score comparisons are integer or Fraction arithmetic. No numerical solver.
See ../im-results/codimension-three-agent23.md for the analytic reductions.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

H = 4

def rank_condition(n, r):
    """(n-r) Pr(B=r-1) >= Pr(B>=r), B~Bin(n-1,4/n)."""
    d=n-H
    return (n-r)*comb(n-1,r-1)*H**(r-1)*d**(n-r) >= sum(
        comb(n-1,j)*H**j*d**(n-1-j) for j in range(r,n))


def powers(n):
    return [H**i*(n-H)**(n-i) for i in range(n+1)]


def max_closure_three(n):
    """Bound the direction on all coordinates of maximum closure size 3.
    Count lower sinks, leaves, twins and size-1,2,3 maximum groups.
    """
    d=n-H; p=powers(n); count=0; exceptions=[]
    for c1 in range(n+1):
        for c2 in range((n-c1)//2+1):
            for c3 in range((n-c1-2*c2)//3+1):
                m=c1+2*c2+3*c3
                if not m: continue
                rho=H*m; S=[0,0,0]
                for i in range(c1+1):
                    for j in range(c2+1):
                        for k in range(c3+1):
                            r=i+2*j+3*k
                            S[2 if i else (1 if j else 0)]+=comb(c1,i)*comb(c2,j)*comb(c3,k)*H**r*d**(m-r)*max(0,n*r-rho)
                for s in range(n-m+1):
                    for b in range((n-m-s)//2+1):
                        for ell in range(n-m-s-2*b+1):
                            if not s and ell: continue
                            lower=s+ell+2*b
                            if (c1 and lower<2) or (c2 and not s): continue
                            # Lower-family weight bounds, all scaled by d**lower.
                            if s:
                                W0=n**(s-1)*(d**(ell+1)+H*n**ell)*(d*d+H*H)**b
                                W1=H*n**(s+ell-1)*(d*d+H*H)**b
                            else:
                                W0=(d*d+H*H)**b; W1=0
                            W2=0
                            if s and s+ell>=2:
                                W2=H*H*n**(s+ell-2)*(d*d+H*H)**b
                            if b:
                                W2=max(W2,H*H*(W0//(d*d+H*H)))
                            pos=sum(x*y for x,y in zip(S,(W0,W1,W2)))*d**(n-lower-m)
                            neg=rho*(p[0]+s*p[1]+(ell+b)*p[2])
                            neg+=sum(c*max(0,rho-n*g)*p[3] for g,c in enumerate((0,c1,c2,c3)) if g)
                            count+=1
                            if pos>neg: exceptions.append((s,ell,b,c1,c2,c3))
    return count,exceptions


def convolution(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def outside_counts(s,ell,b):
    """Coefficientwise upper rank counts for outside stars and twins."""
    if s:
        a=convolution([1]+[comb(ell,i) for i in range(ell+1)],
                      [comb(s-1,i) for i in range(s)])
    else:
        assert not ell
        a=[1]
    tw=[0]*(2*b+1)
    for v in range(b+1):tw[2*v]=comb(b,v)
    return convolution(a,tw)


def fiber_bounds(n):
    """p[l][r] bounds the leaf score of a center-containing fiber with
    outside rank r, scaled by n*(n-4)**l; outside rank 0 has bound 0.
    """
    d=n-H; out=[[0]*n for _ in range(n)]
    for l in range(1,n):
        W=[comb(l,j)*H**j*d**(l-j) for j in range(l+1)]
        P=sum(max(0,n*j-H*l)*W[j] for j in range(l+1))
        for r in range(1,n):
            out[l][r]=P
            if r<=2:
                out[l][r]=min(P,H*n**l+sum(max(0,H*l-n*j)*W[j] for j in range(4-r,l+1)))
    return out


def large_star(n,L,structured=True):
    """Every star with >=L leaves has a fixed leaf-only certificate.
    In the structured case, the outside is a star/twin system; otherwise
    use the entire outside cube and only the mandatory empty set.
    """
    d=n-H; p=powers(n); pb=fiber_bounds(n); count=0
    T=n-L-1
    if structured:
        patterns=((s,ell,b) for s in range(T+1)
                  for b in range((T-s)//2+1)
                  for ell in range(T-s-2*b+1) if s or not ell)
    else:
        patterns=((t,0,0) for t in range(T+1))
    for s,ell,b in patterns:
        t=s+ell+2*b
        a=outside_counts(s,ell,b)
        neg=p[0]+s*p[1]+(ell+b)*p[2] if structured else p[0]
        for l in range(1,n-t):
            pos=sum(a[r]*H**(r+1)*d**(n-l-r-1)*pb[l][r] for r in range(1,t+1))
            assert pos<=H*l*neg, (n,L,structured,s,ell,b,l)
            count+=1
    return count


@lru_cache(maxsize=None)
def packed_counts(s,ell,b,cap):
    """Allowed counts by sink count i and missing count j, after packing
    leaf counts into as few sinks as possible, at most cap per sink.
    Returns a sparse tuple (i,j,count).
    """
    full,rem=divmod(ell,cap)
    a=[cap]*full+([rem] if rem else [])
    iso=s-len(a); assert iso>=0
    arr={(i,0):comb(iso,i) for i in range(iso+1)}
    for t in a:
        new=dict(arr)
        for (i,j),v in arr.items():
            for r in range(t+1):
                key=(i+1,j+r); new[key]=new.get(key,0)+v*comb(t,r)
        arr=new
    out={}
    for (i,j),v in arr.items():
        for r in range(b+1):
            key=(i,j+2*r);out[key]=out.get(key,0)+v*comb(b,r)
    return tuple((i,j,v) for (i,j),v in out.items())


def sink_upper(n,s,m,a,b,p):
    """Upper score on the no-missing-coordinate fiber with direction
    P_M + (a/b) P_S, scaled by n*b*(n-4)**n.  Exact rank envelope.
    """
    d=n-H
    full=-b*H*m*n**s*d**(n-s)
    if s<2: return full
    c=[b*H*m+a*(H*s-n*t) for t in range(s+1)]
    high=sum(comb(s,t)*p[t]*max(0,c[t]) for t in range(4,s+1))
    if s<=3:high+=p[s]*max(0,c[s])
    t0=min(3,s-1)
    while t0>=2 and c[t0]<=0:t0-=1
    if t0<2:return full+high
    coeff=[comb(s-1,t)*p[t]*(c[t] if t<=3 else min(0,c[t])) for t in range(2,s)]
    caps=[F(s,s-t) for t in range(2,t0+1)]
    tail=sum(coeff[t0-1:]);best=F(0)
    for u in caps:
        best=max(best,sum(min(u,v)*w for v,w in zip(caps,coeff))+u*tail)
    return full+high+best


def small_stars(n,cap,a,b):
    """All viable reduced star/twin corner types with star degree <=cap."""
    p=powers(n);count=0
    @lru_cache(maxsize=None)
    def no_missing(s,m):return sink_upper(n,s,m,a,b,p)
    for s in range(n+1):
        for twins in range((n-s)//2+1):
            for ell in range(min(n-s-2*twins,s*cap)+1):
                m=ell+2*twins
                if not m:continue
                pos=0
                for i,j,v in packed_counts(s,ell,twins,cap):
                    if j:
                        c=b*(n*j-H*m)+a*(n*i-H*s)
                        if c>0:pos+=v*c*p[i+j]
                c1=b*(n-H*m)+a*(n-H*s)
                c2=b*(2*n-H*m)-a*H*s
                pos-=ell*max(0,-c1)*p[2]+twins*max(0,-c2)*p[2]
                assert pos+no_missing(s,m)<=0,(n,cap,a,b,s,ell,twins)
                count+=1
    packed_counts.cache_clear()
    return count


def main():
    # Full-cube conditions for all-singleton cases, and analytic n>=59.
    assert rank_condition(59,1)
    assert not rank_condition(58,1)
    for n in range(22,59):
        assert rank_condition(n,2),n
        d=n-H;c=4 if n<=31 else 3
        assert H**(c-1)*n**(n-c)<=d**(n-1),(n,c)
    # Size-three maximum closure profiles (all higher n have direct witnesses).
    max3_total=0
    for n in range(22,32):
        count,ex=max_closure_three(n);max3_total+=count
        if n==22:
            assert ex==[(1,19,0,0,1,0),(1,20,0,1,0,0)],ex
            # Both exceptions force >=19 leaves at a single sink, even in a
            # general outside dependency system. L=16 suffices by this test.
            print('n=22 general-outside large-star checks:',large_star(22,16,False),flush=True)
        else:assert not ex,(n,ex)
        print('max3',n,count,len(ex),flush=True)
    # Fixed direction for each n, with cap on every star.  Large-star
    # certificates handle all profiles violating the cap at n<=35.
    dirs={22:(5,1,2),23:(5,1,4),24:(5,1,5),25:(5,1,5),
          26:(5,1,5),27:(5,3,20),28:(5,3,20),29:(5,1,10),
          30:(4,1,10),31:(4,3,40),32:(4,3,40),33:(4,1,20),
          34:(4,1,25),35:(3,1,25)}
    total_large=total_small=0
    for n in range(22,59):
        if n<=35:
            cap,a,b=dirs[n];big=large_star(n,cap+1);total_large+=big
        else:
            cap,a,b=n,1,20;big=0
            if n>=47:a=0;b=1
        small=small_stars(n,cap,a,b);total_small+=small
        print('stars',n,cap,f'{a}/{b}',big,small,flush=True)
    print('PASS',max3_total,'maximum-closure profiles,',total_large,
          'structured large-star corner types,',total_small,'small-star corner types',flush=True)

if __name__=='__main__':main()
