#!/usr/bin/env python3
"""Independent exact coefficient-box replay, no LP solver. Default r=6, m<=20.
All interval pruning comes from mixed counting, clique moments, Maclaurin,
core-face bounds and exact finite affine majorants. Any unresolved singleton
is reported as failure, not silently discarded. Python integers throughout.
"""
from math import comb, gcd
from functools import lru_cache
import argparse, itertools, time

def C(n,k): return comb(n,k) if 0<=k<=n else 0
def ceildiv(a,b): return -((-a)//b)
def rootfloor(x,k):
    if x<=1 or k==1:return x
    l,h=0,1<<((x.bit_length()+k-1)//k)
    while l<h:
        m=(l+h+1)//2
        if m**k<=x:l=m
        else:h=m-1
    return l

def moment_lower(n,k,x,p):
    if p==0:return 0
    return max(0,ceildiv(k*k*x*x-n*p*x,(k*k-1)*p))

def moment_upper(n,k,y,p):
    # k^2 x^2 - np x - (k^2-1)py <= 0.
    from math import isqrt
    return (n*p+isqrt((n*p)**2+4*k*k*(k*k-1)*p*y))//(2*k*k)

def routh(c):
    d=len(c)-1
    if d==0:return c[0]>0
    a=list(c[::-2]);b=list(c[-2::-2]);w=max(len(a),len(b))
    a += [0]*(w-len(a));b += [0]*(w-len(b))
    if a[0]<=0 or b[0]<=0:return False
    for _ in range(d-1):
        u=[b[0]*a[j+1]-a[0]*b[j+1] for j in range(w-1)]+[0]
        if u[0]<=0:return False
        g=0
        for x in u:g=gcd(g,x)
        a,b=b,[x//g for x in u]
    return True

@lru_cache(maxsize=400000)
def corners(lo,hi):
    for e,o in itertools.product((0,1),repeat=2):
        c=tuple((hi if ((k//2)&1)^(e if k%2==0 else o) else lo)[k] for k in range(len(lo)))
        if not routh(c):return False
    return True

def exterior_counts(t,r,e):
    L=[1,t,C(t,2)-e];U=L.copy()
    for j in range(3,r+1):
        L.append(max(0,C(t,j)-e*C(t-2,j-2),moment_lower(t,j-1,L[-1],U[-2])))
        U.append(min(C(t,j),(t-j+1)*U[-1]//j) if j<=t else 0)
        if L[-1]>U[-1]:return None
    return L,U

def lower_mixed(R,L,D,k):
    if L==0:return 0
    if k==0:return L
    z=min(D,L*R);q,s=divmod(z,L)
    return (L-s)*C(R-q,k)+s*C(R-q-1,k)

def upper_mixed(R,U,S,k):
    if k==0:return U
    if R==0:return 0
    q,s=divmod(min(S,U*R),R)
    return q*C(R,k)+C(s,k)

@lru_cache(maxsize=None)
def singleton_max(t,R,H,f):
    if t==0:return 0 if H==0 else None
    if H<0 or H>t*R:return None
    vals=[f[h]+v for h in range(max(0,H-(t-1)*R),min(R,H)+1) if (v:=singleton_max(t-1,R,H-h,f)) is not None]
    return max(vals) if vals else None

def support_bound(R,L,U,D,S,f):
    if R==0:return max(L*f[0],U*f[0])
    U=min(U,(D+S)//R)
    if L>U:return None
    slopes={(0,1)}
    for i in range(R+1):
        for j in range(i+1,R+1):
            b=f[j]-f[i];d=j-i;g=gcd(b,d);slopes.add((b//g,d//g))
    best=None
    for b,d in slopes:
        a=max(d*f[h]-b*h for h in range(R+1))
        kink=(S if b>=0 else D)//R
        ns={L,U,max(L,min(U,kink)),max(L,min(U,kink+1))}
        bound=max((a*N+b*(min(S,R*N) if b>=0 else max(0,R*N-D)))//d for N in ns)
        best=bound if best is None else min(best,bound)
    return best

def problem(n,m,r,e):
    t=n-r;M=m-e;H=t*r-M;W=M-t
    counts=exterior_counts(t,r,e)
    if counts is None:return None
    L,U=counts;D=[0]+[W*C(t-1,j-1) for j in range(1,r+1)];S=[0]+[H*C(t-1,j-1)//j for j in range(1,r+1)]
    # Singleton sum is exact, strengthen excess at j=1 automatically.
    lo=[1,n,C(n,2)-m];hi=lo.copy()
    for k in range(3,r+1):
        lo.append(C(r,k)+sum(lower_mixed(r-j,L[j],D[j],k-j) for j in range(1,k+1)))
        hi.append(min(C(r,k)*n**k//r**k,C(r,k)+sum(upper_mixed(r-j,U[j],S[j],k-j) for j in range(1,k+1))))
    if any(a>b for a,b in zip(lo,hi)):return None
    cuts=[]
    for i,j in itertools.combinations(range(3,r+1),2):
        for p,q in itertools.product(range(-3,4),repeat=2):
            if p*q>=0 or gcd(p,q)!=1:continue
            v=p*C(r,i)+q*C(r,j)
            for k in range(1,j+1):
                f=tuple(p*C(h,i-k)+q*C(h,j-k) for h in range(r-k+1))
                b=singleton_max(t,r-1,H,f) if k==1 else support_bound(r-k,L[k],U[k],D[k],S[k],f)
                if b is None:return None
                v+=b
            cuts.append((i,j,p,q,v))
    return lo,hi,cuts

def tighten(n,r,lo,hi,cuts):
    while True:
        old=(tuple(lo),tuple(hi))
        for k in range(1,r):
            A=C(r,k);B=C(r,k+1)
            hi[k+1]=min(hi[k+1],rootfloor(hi[k]**(k+1)*B**k//A**(k+1),k))
            if k>=2:
                hi[k+1]=min(hi[k+1],C(r,k+1)+(n-k)*(hi[k]-C(r,k))//k)
                lo[k+1]=max(lo[k+1],moment_lower(n,k,lo[k],hi[k-1]))
                hi[k]=min(hi[k],moment_upper(n,k,hi[k+1],hi[k-1]))
                den=(k*k-1)*hi[k+1]+n*lo[k]
                if den>0:lo[k-1]=max(lo[k-1],ceildiv(k*k*lo[k]*lo[k],den))
            # Invert normalized clique inequality exactly, no root rounding ambiguity.
            v=ceildiv(lo[k+1]**k*A**(k+1),B**k)
            x=rootfloor(max(0,v),k+1)
            lo[k]=max(lo[k],x+(x**(k+1)<v))
            if any(a>b for a,b in zip(lo,hi)):return False
        for i,j,p,q,v in cuts:
            x=min(p*lo[i],p*hi[i]);y=min(q*lo[j],q*hi[j])
            if x+y>v:return False
            if p>0:hi[i]=min(hi[i],(v-y)//p)
            else:lo[i]=max(lo[i],ceildiv(v-y,p))
            if q>0:hi[j]=min(hi[j],(v-x)//q)
            else:lo[j]=max(lo[j],ceildiv(v-x,q))
            if lo[i]>hi[i] or lo[j]>hi[j]:return False
        if old==(tuple(lo),tuple(hi)):return True

def solve(n,m,r,e,limit):
    data=problem(n,m,r,e)
    if data is None:return 0,0,0,None
    lo,hi,cuts=data;stack=[(lo,hi)];nodes=stable=pruned=0
    while stack:
        lo,hi=stack.pop();nodes+=1
        if limit and nodes>limit:return nodes,stable,pruned,('LIMIT',)
        if not tighten(n,r,lo,hi,cuts):pruned+=1;continue
        if corners(tuple(lo),tuple(hi)):stable+=1;continue
        cand=[k for k in range(3,r+1) if lo[k]<hi[k]]
        if not cand:return nodes,stable,pruned,('UNRESOLVED',tuple(lo))
        k=max(cand,key=lambda j:((hi[j]-lo[j])*10**7//max(1,hi[j]),hi[j]-lo[j],j))
        mid=(lo[k]+hi[k])//2
        l=lo.copy();h=hi.copy();l[k]=mid+1;h[k]=mid
        stack.append((l,hi.copy()));stack.append((lo,h))
    return nodes,stable,pruned,None

def main():
    p=argparse.ArgumentParser();p.add_argument('--r',type=int,default=6);p.add_argument('--max-m',type=int,default=20);p.add_argument('--min-m',type=int,default=12);p.add_argument('--nmin',type=int,default=13);p.add_argument('--nmax',type=int,default=21);p.add_argument('--limit',type=int,default=1000000);p.add_argument('--stop',action='store_true');a=p.parse_args()
    assert routh((1,1)) and routh((1,2,1)) and not routh((1,0,1)) and not routh((1,15,84,236,373,360,241,124,45,10,1))
    r=a.r;total=[0,0,0];cells=bad=0;start=time.time()
    for n in range(a.nmin,a.nmax+1):
        t=n-r
        if t<1:continue
        ns=[0,0,0];nc=nb=0
        for m in range(max(n-1,a.min_m),a.max_m+1):
            if r*n*n-r*2*(C(n,2)-m)<n*n:continue # 2r*c2 <= (r-1)n^2
            for e in range(min(C(t,2),m-max(t,r))+1):
                cells+=1;nc+=1;v=solve(n,m,r,e,a.limit)
                for j in range(3):total[j]+=v[j];ns[j]+=v[j]
                if v[3] is not None:
                    bad+=1;nb+=1;print('FAIL',n,m,r,e,v,flush=True)
                    if a.stop:return 1
        print('ORDER',n,'CELLS',nc,'NODES STABLE PRUNED',*ns,'BAD',nb,flush=True)
    print('TOTAL',cells,*total,'BAD',bad,'TIME',time.time()-start,flush=True)
    return bool(bad)
if __name__=='__main__':raise SystemExit(main())
