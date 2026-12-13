"""Exact certificate refining A100's global finite reduction. Python 3, no dependencies.
No floating comparisons, search cutoffs certified by rational geometric induction.
"""
from fractions import Fraction as Q
from math import comb
from collections import defaultdict

CAP=75
ROUGH=262143
J=7
SCALE=256

def floorq(x): return x.numerator//x.denominator
def ceilq(x): return -floorq(-x)
def aa(i): return comb(i+2,2)
def elmax(K):
    e=2
    while comb(e+1,3)-(e-1)<=K: e+=1
    return e

def prefixes(j):
    # literal startup, b>=0, E<=75, r>=1; enumerate every length j independently
    def walk(c,h,E,T,r):
        i=len(c)
        if i>j:
            yield c,E
            return
        base=1+sum(c[a]*h[i-a] for a in range(1,i))
        for a in range(max(0,T-base-(CAP-E[-1]+1)),min(T-base,2*r-1)+1):
            v=base+a
            yield from walk(c+[a],h+[v],E+[E[-1]+T-v-1],T+v,2*r-a)
    yield from walk([0,1],[1,2],[0,0],4,1)

def early_caps():
    caps={e:[0,0]+[-10**9]*(J-1) for e in range(2,elmax(CAP)+2)}
    count=0
    for i in range(2,J+1):
        for c,E in prefixes(i):
            count+=1
            e=next((a for a in range(2,i+1) if c[a]),None)
            for k in ([e] if e else range(i+1,elmax(CAP)+2)):
                caps[k][i]=max(caps[k][i],E[i])
    assert all(min(v)>-10**9 for v in caps.values())
    return caps,count
CAPS,PREFIX_COUNT=early_caps()
assert PREFIX_COUNT==6738
assert CAPS=={2:[0,0,-1,-1,1,7,20,45],3:[0,0,0,1,4,11,24,46],4:[0,0,0,2,6,13,25,45],5:[0,0,0,2,7,15,27,45],6:[0,0,0,2,7,16,29,47],7:[0,0,0,2,7,16,30,49],8:[0,0,0,2,7,16,30,50],9:[0,0,0,2,7,16,30,50]}

def mass_majorant(K,e,m):
    caps=[min(K,x) for x in CAPS[e]]+[K]
    p2=2-caps[2]
    lam=min(Q(8+p2,7),Q(4+p2,3),Q(p2))
    prev=0;ds=[]
    for j in range(3,J+2):
        v=max(prev,caps[j]-2)
        ds.append((j,v-prev));prev=v
    U=[1,2]
    for i in range(2,m+1):
        U.append((U[i-3] if i>=3 else 0)+floorq(Q(aa(i)+sum(a*U[i-j] for j,a in ds if j<=i))/lam))
    return lam,ds,U

def h_bounds(K,e,m):
    h=[1]
    for i in range(1,m+1): h.append(1+h[i-1]+(h[i-e] if i>=e else 0))
    H=[h[0]]
    for v in h[1:]: H.append(H[-1]+v)
    D=[2-K]
    for j in range(1,m+1): D.append(D[-1]+H[j-1])
    lower=[Q(0)]*(m+1)
    for i in range(2,m+1):
        lower[i]=Q(2*H[i]-i-1,2**i)
        if i<e: lower[i]=Q(2*(H[i]-1)+comb(i+1,3)-(i-1),2**i)
    Tlo=[0]*(m+1);g=[Q(1),Q(1)];d=Q(0)
    for i in range(2,m+1):
        d=max(d,Q(D[i],2**(i+1)))
        Tlo[i]=max(H[i-1],ceilq(d*2**i))
        g.append(max(lower[i],4*d-Q(i+1,2**i)))
    return Tlo,g,D,lower

def uniform_bounds(K,e):
    _,_,D,low=h_bounds(K,e,24)
    d=max(Q(D[j],2**(j+1)) for j in range(2,25))
    g=max(min([Q(1),Q(2*D[j]-j-1,2**j)]+low[2:j]) for j in range(2,25))
    assert d>0 and g>0
    return d,g

def dlo(K,e,i):
    d=0
    while comb(d+3,3)<=K+i: d+=1
    return max(0,i-d,int(i>=e-1))

def dual_poly(K,e,g):
    # for i>=14, D_i>=i/2, by the cubic mass bound; base i=14,15 and +2 induction
    assert all(comb(i//2+3,3)>CAP+i for i in (14,15))
    w0=Q(0)
    for i in range(e-1,14):
        low=dlo(K,e,i);assert low>=1
        v=Q(2**max(0,i-1),low)
        if i>=2: v=min(v,(Q(aa(i)+K-2,low)+K-2)/g)
        w0=max(w0,v)
    E0=sum((i+1)*2**max(0,i-1) for i in range(e-1))
    c=Q(K+1)+Q(K-1,7)
    return lambda m:(m+1)*max(w0,(m+c)/g)+E0

def spec(K,e):
    lam,ds,_=mass_majorant(K,e,2)
    for p in range(1500,2000,5):
        rho=Q(p,1000);q=1/rho
        eps=1-q**3-sum(a*q**j for j,a in ds)/lam
        if eps<=0: continue
        C=max(Q(1),2*q,max(Q(aa(i))*q**i for i in range(2,5))/(lam*eps))
        yield rho,C

def all_order():
    count=defaultdict(int)
    for K in range(3,CAP+1):
        for e in range(2,elmax(K)+1):
            d,g=uniform_bounds(K,e);F=dual_poly(K,e,g);t=K-2-e
            if t>=0 and F(ROUGH)<=d*2**t:
                count['weighted']+=1;continue
            # W3 and first-negative bound imply F(m)>d*2^t when t>=0.
            lo=25;hi=ROUGH
            if t>=0:
                while lo<hi:
                    mid=(lo+hi)//2
                    if F(mid)>d*2**t: hi=mid
                    else: lo=mid+1
            low=lo
            # For K>=23 exclude the entire m>=25 residual; otherwise exclude m>=84.
            N=min(max(low,84 if K<=22 else 25),5000)
            ok=None
            for rho,C in spec(K,e):
                x=2/rho
                if x>Q(N+1,N)**2 and d*x**N>C*F(N):
                    ok='mass';break
                if t>=0 and x>Q(N+1,N)**3:
                    V=1+(2-rho)*C*(1+Q(N-1)*(rho-1)/rho)
                    if d*x**N*rho**t>F(N)*V:
                        ok='moment';break
            assert ok is not None,(K,e,low,N)
            count[ok]+=1
    return dict(count)

def dual(K,e,m,U,g):
    w=0;W=0
    for i in range(m,-1,-1):
        low=m+2 if i==m else dlo(K,e,i)
        hi=1 if i<=1 else min(2**(i-1),U[i]-i)
        v=ceilq(Q(SCALE*hi+w,low+1))
        if i>=2:
            a=aa(i)+K-2;beta=K-2
            v=min(v,max(ceilq(SCALE*beta/g[i]),ceilq((SCALE*(a+beta*low)+g[i]*w)/(g[i]*(low+1)))))
        w=max(w,v);W+=w
    return W,w

def filter_order(K,e,m,U,Tlo,g):
    if m<max(2,K-1,e-1): return 'basic'
    L=m+1;t=K-2-e;amax=U[m]-1
    if t>=0:
        k=next((i for i in range(2,J+1) if CAPS[e][i]>=K),J+1)
        H0=comb(m,2)+L*(k+1+e)+1
        amax=min(amax,floorq(Q(2**m-1,2**t)-Q(H0,2)),(sum(U[1:m])+1-H0)//(t+1))
        for rho in [Q(3,2),Q(7,4),Q(15,8),Q(31,16)]:
            V=Q(0)
            for i in range(1,m): V=rho*V+U[i]
            S=rho**m+(2-rho)*(U[m]+(rho-1)*V-rho**(m-1))-1
            amax=min(amax,floorq(S/rho**t-H0*(rho-1)/rho))
    if amax<=L: return 'weighted_mass'
    W,w0=dual(K,e,m,U,g)
    assert W>=SCALE
    if SCALE*(Tlo[m]+1)>(amax-L)*(W-SCALE)-w0: return 'dual'
    return 'survive'

def finite_filter():
    count=defaultdict(int);sur=[]
    for K in range(3,26):
        for e in range(2,elmax(K)+1):
            _,_,U=mass_majorant(K,e,83)
            Tlo,g,_,_=h_bounds(K,e,83)
            for m in range(2,84):
                v=filter_order(K,e,m,U,Tlo,g)
                count[v]+=1
                if v=='survive': sur.append((K,e,m))
    assert max(x[0] for x in sur)==19
    assert max(x[2] for x in sur)==43
    return dict(count),sur

if __name__=='__main__':
    print('prefixes',PREFIX_COUNT,'caps',CAPS)
    print('all-order exact certificates',all_order())
    count,sur=finite_filter()
    print('finite filter',count,'max K',max(x[0] for x in sur),'max m',max(x[2] for x in sur))
    for K in range(3,20):
        print(K,[(e,min(v),max(v),len(v)) for e in range(2,elmax(K)+1) if (v:=[m for k,a,m in sur if k==K and a==e])])
