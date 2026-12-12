#!/usr/bin/env python3
"""Second exponent-eight sieve: exact distance, phase variance, square-lift means."""
from ExponentEight53 import *

@lru_cache(None)
def g(t,u,w):return scale((C[0]**(t*(u-w))*C[1]**(t*w)+C[0]**(t*w)*C[1]**(t*(u-w)))/2)

@lru_cache(None)
def moment_bound(t,u,N,K,delta):
    # N complement pairs of active lifts, unit multiplicity <= K per quotient vector.
    if N==1:return O[t,u]
    if K<=0:return 0
    q,s=divmod(u,K);mom=q*K*K+s*s
    # cosh convex in squared deviation; exact chord for 0<=w<=u/2.
    base=u%2
    gl=g(t,u,u//2)
    def chord(w,B):
        x=(u-2*w)**2
        if B<base:return None
        if x==base:return gl
        return gl+CD((g(t,u,w)-gl)*min(B-base,x-base),x-base)
    best=chord(0,mom)
    if delta<=0:return best
    if 2*delta>u:return 0
    cand=0
    for w in range(u//2+1):
        x=(u-2*w)**2
        if x>N*mom-(N-1)*base:continue
        w1=max(w,delta-w)
        if w1>u//2:continue
        b=chord(w1,CD(N*mom-x,N-1))
        if b is not None:cand=max(cand,CD(g(t,u,w)+(N-1)*b,N))
    return min(best,cand)

@lru_cache(None)
def b8strong(t,u,v,d,m,caps,z):
    a=m-u-v;A=caps[-1];best=0
    for l in range(d):
        if a>caps[l] or (l==0 and a>z):continue
        K=min(u,caps[l+1]-a) if l+1<d else u
        if K<=0:continue
        L=max([CD(u,d-l)]+[CD(min(u,max(0,caps[l+j]-a)),j) for j in range(1,d-l)])
        h=min(O[t,u],rootpow(O[t,L],u,L),moment_bound(t,u,2**(d-l-1),K,u+a-A))
        best=max(best,CD(h*H[t,v],D*2**l))
    return best

def hull_mid(vals,K):
    # Exactly half of each nonzero binary square-lift vector gives -1.
    return upper_chord(dict(enumerate(vals)),K,K,2)

@lru_cache(None)
def per_u(t,u,m,d,caps,z,M,P2):
    K=P2-u;v0max=m-P2
    if K<0:return ()
    vs=set(feasible(u,m,M));arr=[b8strong(t,u,v,d,m,caps,z) if v in vs else 0 for v in range(m-u+1)]
    return tuple(hull_mid(arr[v0:v0+K+1],K) for v0 in range(v0max+1))

@lru_cache(None)
def order4(t,m,a,r,d,M,caps,z,P2):
    A=caps[-1];n=m-z;bd={}
    for u in range(m-A,min(n,P2)+1):
        k=m-u;l=next((l for l in range(d) if k<=caps[l] and (l or k<=z)),None)
        bd[u]=CD(H[t,u],2**l) if l is not None and k<=cap(m,M//4,min(4,u+1)) else 0
    # If z>0, at least one nonzero order-four element of 2G kills all square
    # classes whose square binary character is nontrivial on its half.
    # Account for via a separate cardinality bound (at most 2^(r-1)-1 classes).
    v=upper_chord(bd,P2,P2*2**(r-1),2**r-1)
    if v is None:return None
    if z:
        v=min(v,CD(max(bd.values())*(2**(r-1)-1),2**r-1))
    return v

def order8(t,m,a,r,d,M,caps,z,P2,P8):
    v0max=m-P2;u0=m-caps[-1];grid={u:per_u(t,u,m,d,caps,z,M,P2) for u in range(u0,P8+1)}
    den=2**a-1;fac=2**(a-1)
    if not grid:return None
    if a==1:return grid[P8][v0max]
    if a==2:
        # Three nonzero directions; each is the unique nonzero kernel point
        # of one nonzero binary character. Enumerate ordered v0 and sorted u.
        best=-1
        for x in range(P8+1):
            for y in range(min(x,P8-x)+1):
                w=P8-x-y
                if not 0<=w<=y:continue
                us=(P8-x,P8-y,P8-w)
                if any(u not in grid for u in us):continue
                for i in range(v0max+1):
                    for j in range(v0max-i+1):
                        k=v0max-i-j;vs=(v0max-i,v0max-j,v0max-k)
                        best=max(best,sum(grid[u][v] for u,v in zip(us,vs)))
        return CD(best,3) if best>=0 else None
    # a>=3: two marginal means, then valid Lagrange multiplier cuts.
    mu=P8*fac;mv=v0max*fac
    bd={u:max(vs) for u,vs in grid.items()}
    b=upper_chord(bd,P8,mu,den)
    if b is None:return None
    cv={j:max(vs[j] for vs in grid.values()) for j in range(v0max+1)}
    b=min(b,upper_chord(cv,v0max,mv,den))
    if v0max:
        mx=max(bd.values())
        # Any integer lambda gives an exact valid upper bound. These choices
        # range over scales of the largest conditional contribution.
        for k in range(5):
            q=CD(mx,2**k*v0max)
            for lam in (q,-q):
                h={u:max(v-lam*j for j,v in enumerate(vs)) for u,vs in grid.items()}
                b=min(b,upper_chord(h,P8,mu,den)+CD(lam*mv,den))
    return b

def refine(rows):
    out=[]
    for m,a,r,d,ps in rows:
        M=2**(a+r+d);N4=2**(d+r)-2**d;N8=M-2**(d+r)
        caps=tuple(cap(m,2**(a+r+h),2**(d-h)) for h in range(d));good=[]
        for z,P2,P8 in ps:
            b4=[order4(t,m,a,r,d,M,caps,z,P2) for t in (1,2)]
            if None in b4:continue
            b8=[order8(t,m,a,r,d,M,caps,z,P2,P8) for t in (1,2)]
            if None in b8:continue
            if not reject(M,m,*[N4*b4[t-1]+N8*b8[t-1] for t in (1,2)]):good.append([z,P2,P8])
        if good:out.append([m,a,r,d,good])
    return out

if __name__=='__main__':
    rows=json.load(open('/tmp/ExponentEight53-residual.json'));R=refine(rows)
    print('rows',len(R),'profiles',sum(len(p) for m,a,r,d,p in R),'ranks',dict(sorted(Counter((a,r,d) for m,a,r,d,p in R).items())))
    json.dump(R,open('/tmp/ExponentEight53Refine-residual.json','w'))
