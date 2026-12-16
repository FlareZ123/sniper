from math import gcd
from random import Random
from functools import lru_cache


def cd(x, y): return -((-x)//y)


def D(a,h,b,k,s,m):
    return max(0,-m,cd(m-a*s,k-1),cd(a*s-k*m,k-1))+max(0,-b*s+h*m,m,b*s-(h-1)*m)


def G(k,rho,g,d,h,s):
    return cd(rho*s+k,k-1)+max(0,d*s-h,g*s-1,(g-d)*s+h-1)


def formula(a,h,b,k,r,q, check=False):
    g,rho=divmod(a,k); d=h*g-b; A=a-g
    L=lambda l: cd(r+a*l,k)
    Q=lambda l: h*L(l)-b*l
    U=lambda l: min(r+a*l,(q+b*l)//h)
    if q<Q(0): return None
    P=k//gcd(a,k); R=(h*a-k*b)//gcd(a,k)
    T=max(j+P*((q-Q(j))//R) for j in range(P))
    assert Q(T)<=q<Q(T+1)
    if T==0:
        y=L(0)
        return h+1 if y<U(0) else (2 if k>=3 and y>=2 and y+2<=r<=k*y-2 else 0)
    # New high formula: the two independent one-sided clamps.
    if h==1 or a*(h-1)<=b*k: num,den=a,k
    else: num,den=b,h-1
    cost=lambda m: D(a,h,b,k,1,m)
    m=min((num//den,cd(num,den)),key=cost)
    t=q-Q(T); amin=max(L(1)-r,-((t-b)//h)); bmax=L(T)-L(T-1)+t//h
    high=max(h+1,cost(max(amin,m)),cost(min(bmax,m)))
    if check and T<=100:
        assert high==max([h+1]+[min(cost(i) for i in range(L(l+1)-U(l), U(l+1)-L(l)+1)) for l in range(T)])
    c0=cd(rho,k-1)+max(g,d)
    if c0>h: return high
    l0=(q-h*r)//(h*a-b)
    xmin=L(0); xmax=max(U(min(T,max(0,l)))-g*min(T,max(0,l)) for l in (l0,l0+1))
    if xmin==xmax: return c0
    if d<=g: return high
    lo=lambda x:max(0,cd(x-r,A))
    hi=lambda x: min((k*x-r)//rho,(q-h*x)//d) if rho else (q-h*x)//d
    K=min(hi(xmin)-lo(xmin+1),hi(xmax-1)-lo(xmax))
    if K<1:return high
    clip=lambda s:min(K,max(1,s))
    low=min(G(k,rho,g,d,h,clip(h//d)), G(k,rho,g,d,h,clip(cd(h,d))))
    if check and K<=100: assert low==min(G(k,rho,g,d,h,s) for s in range(1,K+1))
    return max(c0,low) if low<=h else high


def raw(gens,n):
    @lru_cache(None)
    def fs(i,x):
        if i==len(gens): return ((),) if x==0 else ()
        return tuple((j,)+z for j in range(x//gens[i]+1) for z in fs(i+1,x-j*gens[i]))
    v=fs(0,n)
    if not v:return None
    if len(v)==1:return 0
    def dist(x,y):
        return max(sum(max(0,i-j) for i,j in zip(x,y)),sum(max(0,j-i) for i,j in zip(x,y)))
    best=[0]+[10**9]*(len(v)-1); used=set(); ans=0
    for _ in v:
        i=min((i for i in range(len(v)) if i not in used),key=best.__getitem__)
        ans=max(ans,best[i]);used.add(i)
        for j in range(len(v)):
            if j not in used:best[j]=min(best[j],dist(v[i],v[j]))
    return ans


def main():
    rng=Random(991205); tests=0; rawtests=0; periods=0; lowtests=0; witnesses=0
    for _ in range(40000):
        a=rng.randrange(3,120);k=rng.randrange(2,a);h=rng.randrange(2,80);g,rho=divmod(a,k)
        b=rng.randrange(1,h*g);d=h*g-b
        if gcd(a,b)!=1 or (rho==0 and d==1):continue
        r=rng.randrange(a);q=rng.randrange(0,4000)
        c=formula(a,h,b,k,r,q,True);tests+=1
        # Explicit finite onset and period from the signed candidate.
        B=h*a-b;R=(h*a-k*b)//gcd(a,k);L=max(2,k-1,2+(2*h-1)//d)
        q0=h*(a-1)+B*L;p=R*B//gcd(R,B)
        Q=q0+rng.randrange(2000)
        assert formula(a,h,b,k,r,Q)==formula(a,h,b,k,r,Q+p);periods+=1
        # C0 is always realized by a two-state fiber.
        rw=1 if rho else 0; qw=h*cd(rw+a,k)-b
        assert formula(a,h,b,k,rw,qw)==cd(rho,k-1)+max(g,d);witnesses+=1
    for _ in range(30000):
        k=rng.randrange(2,30);rho=rng.randrange(k);g=rng.randrange(1,30);h=rng.randrange(1,120);d=rng.randrange(1,120);K=rng.randrange(1,150)
        vals=[G(k,rho,g,d,h,s) for s in range(1,K+1)]
        if d<=g:assert min(vals)>h
        else:
            clip=lambda s:min(K,max(1,s))
            assert min(vals)==min(G(k,rho,g,d,h,clip(h//d)),G(k,rho,g,d,h,clip(cd(h,d))))
        assert all(g*s+1<=h for s,v in enumerate(vals,1) if v<=h);lowtests+=1
    for a in range(3,10):
        for k in range(2,min(a,5)):
            for h in range(1,5):
                g,rho=divmod(a,k)
                for b in range(1,h*g):
                    if gcd(a,b)!=1 or (rho==0 and h*g-b==1):continue
                    gens=(a,)+tuple(h*a-i*b for i in range(1,k+1))
                    inv=pow(-b,-1,a)
                    for n in range(0,75):
                        r=n*inv%a;q=(n+b*r)//a
                        assert formula(a,h,b,k,r,q)==raw(gens,n),(a,h,b,k,n)
                        rawtests+=1
    print(dict(high_and_element=tests, raw=rawtests,periods=periods,low=lowtests,C0_witnesses=witnesses))

if __name__=='__main__':main()
