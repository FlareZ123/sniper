"""Independent exact finite scalar/remainder checker for A41's four proofs.
Uses direct character-coordinate enumeration rather than order-count bounds.
All upper cutoffs are certified by the monotone inequalities in the manuscripts.
"""
from math import comb, gcd, lcm, prod, factorial, isqrt
from itertools import product
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def primes(n):return [p for p in range(3,n+1,2) if all(p%d for d in range(3,isqrt(p)+1,2))]
@lru_cache(None)
def factors(n):
    out=[];p=2
    while p*p<=n:
        a=0
        while n%p==0:n//=p;a+=1
        if a:out.append((p,a))
        p+=1
    if n>1:out.append((n,1))
    return out

def parts(n,b=1):
    if n==0:yield ()
    for i in range(b,n+1):
        for tail in parts(n-i,i):yield (i,)+tail

def types(m,p,rank):
    fs=factors(m)
    for ps in product(*(tuple(parts(a)) for q,a in fs)):
        if (rank==1 and len(ps[0])==1 and any(len(x)>1 for x in ps[1:])) or (rank==2 and len(ps[0])>=2):
            yield tuple(q**i for (q,a),part in zip(fs,ps) for i in part)

def rat_gt(n,d,k,b):
    return k>=0 and n>=d*(k-1) and prod(n-i*d for i in range(k))>b*d**k*factorial(k)

def eligible(p,g,mode):
    fs=factors(g)
    if mode=='rank':return g%p==0 and fs[0][0]==p and len(fs)>1
    if mode=='inactive':return fs[0][0]>p and any(a>1 for q,a in fs)
    return fs[0][0]>=p and any(q>p and a>1 for q,a in fs)

def cut(start,step,safe):
    # Exponential search and exact integer bisection; monotonicity justified analytically.
    if safe(start):return start
    lo=0;hi=1
    while not safe(start+step*hi):hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if safe(start+step*mid):hi=mid
        else:lo=mid
    G=start+step*hi
    assert safe(G) and not safe(G-step)
    return G

def size(p,s):return (r for r in range(1,p+1) if (p*s+r)%2==0)

def OE(p,g,s,r):
    # Independently calculate using convolution of the literal triangular weights.
    k=p*s+r;j=k//2
    def W(J):return J*(J+1)//2-sum(J-h+1 for h in range(p,J+1,p))
    def U(J):return J-J//p
    O=sum((-1)**i*C(2*g,i)*W(k-p*i) for i in range(s+1))
    E=sum((-1)**i*C(g,i)*U(j-p*i) for i in range(j//p+1))
    return O,E

# Equivalent closed form, checked independently on every finite profile.
def moments(p,g,s,r):
    a=r*(r+1)//2-int(r==p)
    b=(p-r-1)*(p-r-2)//2 if r<=p-2 else 0
    c=p*(p-1)-a-b;t=s//2;w=(p*s+r)//2-p*t;d=min(w,p-1)
    O=(-1)**s*(a*C(2*g-3,s)-c*C(2*g-3,s-1)+b*C(2*g-3,s-2))
    E=(-1)**t*(d*C(g-2,t)-(p-1-d)*C(g-2,t-1))
    assert (O,E)==OE(p,g,s,r),(p,g,s,r,(O,E),OE(p,g,s,r))
    return min(abs(O+E),abs(O-E))

def V(d,k):return sum(k-h+2 for h in range(d,k+1,d))

def order(ds,x):return lcm(*(d//gcd(d,i) for d,i in zip(ds,x)))

def bounds(ds,k,p,rank,signed=False):
    m=prod(ds);Q=lcm(*ds);xi=tuple(1 for _ in ds)
    def one(f,skip=0):
        total=0
        for x in product(*(range(d) for d in ds)):
            q=order(ds,x)
            if q==1 or q==skip:continue
            hs=range(1,min(2*q,k+1),2) if signed else range(1,min(q,k+1))
            for h in hs:
                if tuple(h*i%d for d,i in zip(ds,x))!=f:continue
                if signed:total+=k-h+1 if 2*q>k else q*C(m//q-2,(k-h)//(2*q))
                else:total+=2*(k-h+1) if q>k else q*(C(2*m//q-2,(k-h)//q)+C(m//q-1,(k-h)//(2*q)))
        return total
    eta=[x for x in product(*(range(d) for d in ds)) if order(ds,x)==p] if rank==2 else [(ds[0]//p,)+(0,)*(len(ds)-1)]
    return max(one(x,p) for x in eta),one(xi)

def high(mode):
    rank=2 if mode=='rank' else 1
    count=0;maxG=0;res={};intervals=0
    for p in (3,5,7,11,13):
        for s in range(p,120):
            t=s//2;c=s//p;u=s-1-t;v=s-1-c;z=t-c
            def safe(g):
                if g>=32*p*p*(s+1):return True
                if u<1 or v<2 or z<2:return False
                return C(g-1,u)>4*p*g*s and rat_gt((2*p-2)*g-3*p,p,v,16*p*p*g*g*s*(s+1)) and rat_gt((p-2)*g-2*p,p,z,4*p*p*g*g*(s+1))
            if rank==2:
                a=(max(p*(p+2),s+1)+p-1)//p;L=p*(a|1);step=2*p
            else:L=max((p+2)**2,s+1)|1;step=2
            H=cut(L,step,safe);intervals+=H>L;maxG=max(maxG,H)
            for g in range(L,H,step):
                if not eligible(p,g,mode):continue
                B=C(2*g//p,c)
                for r in size(p,s):
                    k=p*s+r
                    if k>=p*g-1:continue
                    count+=1
                    margin=moments(p,g,s,r)
                    zfail=margin<=(2*p*g*k+2*k*k)*B
                    nfail=C(2*g-2,s)-C(g-1,k//(2*p))<=4*g*k*(p-1)*B
                    if zfail or nfail:res[p,g,s,r]=(zfail,nfail)
    terminal=0
    for (p,g,s,r),(zf,nf) in sorted(res.items()):
        k=p*s+r
        for ds in types(p*g,p,rank):
            if rank==1 and ds[0]!=p:continue
            L,J=bounds(ds,k,p,rank)
            if zf:assert moments(p,g,s,r)>L+J,(mode,ds,k,L,J)
            if nf:assert p*(C(2*g-2,s)-C(g-1,k//(2*p)))>2*(p-1)*L,(mode,ds,k,L)
            terminal+=1
    print(mode,'high',count,'scalar profiles;',intervals,'intervals;',len(res),'coarse residuals;',terminal,'terminal group cases PASS',flush=True)
    assert terminal==(12 if rank==2 else 3)

def low(mode):
    rank=2 if mode=='rank' else 1;count=0;intervals=0
    for p in primes(47 if rank==2 else 149):
        for s in range(5,p):
            t=s//2;u=s-1-t
            def safe(g):
                return C(g-1,u)>4*p*g*s and C(2*g-3,s-1)>(8 if rank==2 else 4*p)*g*g*s*(s+1)**2 and C(g-2,t)>(4 if rank==2 else 2*p)*g*(s+1)**2
            L=p*(p+2) if rank==2 else (p+2)**2;step=2*p if rank==2 else 2
            H=cut(L,step,safe);intervals+=H>L
            for g in range(L,H,step):
                if rank==1 and not eligible(p,g,mode):continue
                for r in size(p,s):
                    k=p*s+r
                    R=2*g*(s+1)**2 if rank==2 else (g-1)*V(p+2,k)+k*(k+3)//2
                    assert moments(p,g,s,r)>R,(mode,p,g,s,r)
                    count+=1
    print(mode,'low',count,'scalar profiles;',intervals,'intervals; no residual PASS',flush=True)

def active():
    count=0;res=[]
    for p in (3,5,7,11,13):
        for s in range(max(p,4),15):
            c=s//p;u=s-1-c
            L=max((p+2)**2,s+1)|1
            H=cut(L,2,lambda g:C(g,u)>16*g*p*(p-1)*(s+1))
            for g in range(L,H,2):
                if not eligible(p,g,'active'):continue
                B=C(2*g//p,c);E=C(g-1,s//2);Cm=C(2*g-2,s-1)
                for r in size(p,s):
                    k=p*s+r
                    if k>=p*g-1:continue
                    count+=1
                    if Cm<=4*E+8*g*k*(p-1)*B:res.append((p,g,s,r))
    n=0
    for p,g,s,r in res:
        for ds in types(p*g,p,1):
            L,J=bounds(ds,p*s+r,p,1)
            assert p*C(2*g-2,s-1)>4*p*C(g-1,s//2)+4*(p-1)*L,(ds,p*s+r)
            n+=1
    print('active nonweak',count,'scalar;',len(res),'coarse;',n,'terminal PASS',flush=True);assert n==3
    count=0;res=[]
    for p in primes(23):
        for j in range(p,25):
            u=j-j//p;L=max((p+2)**2,2*j+3)|1
            H=cut(L,2,lambda g:g>=3*j+1 and rat_gt((p-1)*g-2*p,p,u,36*p*g*(2*j+1)))
            z=(p-1)//4 if p%4==1 else (p+1)//4
            for g in range(L,H,2):
                if not eligible(p,g,'active'):continue
                k=(2*j+1)*p-1;A=C(g-2,j)-C(g-2,j-1);B=C(g//p,j//p)
                count+=1
                if p*z*A<=(p*k*k+2*(p-1)*p*g*k)*B:res.append((p,g,j,z))
    n=0
    for p,g,j,z in res:
        k=(2*j+1)*p-1;A=C(g-2,j)-C(g-2,j-1)
        for ds in types(p*g,p,1):
            L,J=bounds(ds,k,p,1,True)
            assert p*z*A>2*(p-1)*L+2*p*J,(ds,k,L,J)
            n+=1
    print('active weak',count,'scalar;',len(res),'coarse;',n,'terminal PASS',flush=True);assert n==16

if __name__=='__main__':
    for mode in ('rank','inactive'):high(mode);low(mode)
    active()
