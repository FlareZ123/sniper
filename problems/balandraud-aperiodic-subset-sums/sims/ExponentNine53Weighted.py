#!/usr/bin/env python3
"""Weighted cube-lift, cheap affine-line and phase-budget refinement.
Run next to ExponentNine53.py; all rejections use upward integer rounding.
The output profiles are necessary conditions for a minimum counterexample.
"""
from ExponentNine53 import *

@lru_cache(None)
def params(m,r,d):
    M=3**(r+d);A=min(AM(M//3),AM(CD(F(m),3)),m-2)
    if 2*F(m-1)<F(m) and F(m-1)<M//3:A=m-1
    vals={u:v for u in range(max(1,m-A),m+1) if (v:=feasible(u,m,M)) is not None}
    qfull=lambda e:3**e if 3**e-1<2**(m-A) else 2**e
    caps=[min(AM(CD(F(m),qfull(d-h))),AM(3**(r+h)),m-1) for h in range(d)]
    caps[-1]=min(caps[-1],A)
    return M,A,vals,tuple(caps),min(AM(CD(F(m),qfull(r))),AM(3**d),m-1)

@lru_cache(None)
def weighted_pair(caps,n,u,d):
    v=n-u;maxL=max([CD(n,d)]+[CD(caps[h],h) for h in range(1,d)])
    out=[]
    # all h-subspaces: nonunit points lie in a hyperplane; if x>0,
    # its intersection with that hyperplane has dimension h-1.
    for i in range(1,maxL+1):
        if u>i*d:continue
        j=1;ok=True
        for h in range(1,d+1):
            cap=n if h==d else caps[h]
            for x in range(min(u,cap)+1):
                y=min(v,cap-x)
                if h<d and x:y=min(y,caps[h-1])
                if h*i<x or (h*i==x and y):ok=False;break
                if y:j=max(j,CD(y*i,h*i-x))
            if not ok:break
        if ok and (not out or j<out[-1][1]):out.append((i,j))
    for j in range(1,maxL):
        i=1;ok=True
        for h in range(1,d+1):
            cap=n if h==d else caps[h]
            for x in range(min(u,cap)+1):
                y=min(v,cap-x)
                if h<d and x:y=min(y,caps[h-1])
                if h*j<y or (h*j==y and x):ok=False;break
                if x:i=max(i,CD(x*j,h*j-y))
            if not ok:break
        if ok:out.append((i,j))
    return tuple(sorted(set(out)))

@lru_cache(None)
def wbound(caps,n,u,d,t,vmin):
    i=max([CD(u,d)]+[CD(min(caps[h],u),h) for h in range(1,d)])
    best=CD(prod_root(O[t,i],D,u,u,i),2**(t*vmin))
    for i,j in weighted_pair(caps,n,u,d):
        a=prod_root(O[t,i],D,u,u,i)
        for half in (False,True):
            b=prod_root(B(t,j,half),D,n-u,n-u,j)
            if half:b=CD(b*half_decay(t,vmin),D)
            best=min(best,CD(a*b,D))
    return best

def classbounds(m,r,d,z,caps,vals):
    n=m-z
    return {t:{u:min(CD(O[t,u],2**(t*v)),wbound(caps,n,u,d,t,v))
               for u,v in vals.items() if u<=n} for t in (1,2)}

def retain(m,r,d,z,P,pure,bds):
    if None in pure:return False
    bs=[upper_chord(bds[t],P,P*2*3**(r-1),3**r-1) for t in (1,2)]
    return None not in bs and not reject(3**(r+d),m,*[pure[t-1]+3**d*(3**r-1)*bs[t-1] for t in (1,2)])

def weighted_sieve(rows):
    out=[]
    for m,r,d,ps in rows:
        if r+d<5:continue # exact small-group census already closes these
        M,A,vals,caps,maxTors=params(m,r,d);good=[]
        for z in sorted(set(z for z,P in ps)):
            if z>caps[0]:continue
            pure=[pure_upper(m,d,z,A,t) for t in (1,2)]
            bd=classbounds(m,r,d,z,tuple(max(0,c-z) for c in caps),vals)
            for zz,P in ps:
                if zz==z and P>=m-maxTors and retain(m,r,d,z,P,pure,bd):good.append([z,P])
        if good:out.append([m,r,d,good])
    return out

@lru_cache(None)
def cheap_mean(m,r,d,z,b,l,t):
    """Does a full affine rank-l subgroup of 3G from <=b terms contradict
    the counterexample, by quotient inversion (t=1) or Parseval (t=2)?"""
    M,A,vals,caps,_=params(m,r,d);k0=m-A
    if k0<=b:return False
    if r==l:
        U=(3**d-1)*CD(D,2**(t*(k0-b)))
        return U<D if t==1 else 3**l*CD(3**(r+d-l)*D,D+U)>=F(m)
    n=m-z;maxTors=caps[d-(r-l)];Mp=m-b;Cmax=0
    for bz in range(min(z,b)+1):
        zp=z-bz;nz=Mp-zp;cz=tuple(max(0,c-zp) for c in caps)
        pure=pure_upper(Mp,d,zp,A,t)
        if pure is None:continue
        bd={}
        for u,v in vals.items():
            if u>n:continue
            for bu in range(min(b-bz,u)+1):
                uu=u-bu
                if not 0<uu<=nz:continue
                vv=max(0,v-(b-bu))
                bd[uu]=max(bd.get(uu,0),min(CD(O[t,uu],2**(t*vv)),wbound(cz,nz,uu,d,t,vv)))
        bd=dict(sorted(bd.items()))
        for Pp in range(max(1,Mp-maxTors),nz+1):
            mean=upper_chord(bd,Pp,Pp*2*3**(r-l-1),3**(r-l)-1)
            if mean is not None:Cmax=max(Cmax,pure+3**d*(3**(r-l)-1)*mean)
    return Cmax<D if t==1 else 3**l*CD(3**(r+d-l)*D,D+Cmax)>=F(m)

def cheap(m,r,d,z,b,l):
    return cheap_mean(m,r,d,z,b,l,1) or cheap_mean(m,r,d,z,b,l,2)

def mincost(q,n):
    if n<=2*q:return 0
    if q==0:return 10**6
    a,b=divmod(n-2*q,q)
    return q*a*(a+1)//2+b*(a+1)

def conditional_cap(J,T,n,R):
    return max((a for a in range(n+1) if mincost(J,a)+mincost(T-J,n-a)<=R),default=-1)

@lru_cache(None)
def local_opts(r,t,L,unit,half):
    amax=(3**(r-1)-1)//2;bmax=3**(r-1);opts={}
    for k in range(1,10):
        if k*(k-1)//2>amax+bmax:break
        for x in range(k+1):
            for y in range(k-x+1):
                K=(x,y,k-x-y);a=sum(i*(i-1)//2 for i in K);b=k*(k-1)//2-a
                if a>amax or b>bmax:continue
                for dup in (-1,0,1,2):
                    if dup>=0 and K[dup]==0:continue
                    N=tuple(K[i]+(i==dup) for i in range(3));n=sum(N)
                    if unit:val=sum(C[i]**(t*L*N[0])*C[(i+1)%3]**(t*L*N[1])*C[(i+2)%3]**(t*L*N[2]) for i in range(3))/3
                    else:
                        base=SQ if half else Fraction(1,2)
                        val=sum(base**(t*L*(n-j)) for j in N)/3
                    q=prod_root(scale(val),D,1,1,L)
                    opts[n,a,b]=max(opts.get((n,a,b),0),q)
    opts[0,0,0]=D
    return tuple((n,a,b,q) for (n,a,b),q in opts.items())

@lru_cache(None)
def linedp(r,t,L,unit,half,lines,maxn,linecap):
    amax=(3**(r-1)-1)//2;bmax=3**(r-1)
    dp={(0,0,0):D};opts=local_opts(r,t,L,unit,half)
    for _ in range(lines):
        nxt={}
        for (n,a,b),q in dp.items():
            for nn,aa,bb,qq in opts:
                if nn>linecap or n+nn>maxn or a+aa>amax or b+bb>bmax:continue
                key=(n+nn,a+aa,b+bb);val=CD(q*qq,D)
                if val>nxt.get(key,0):nxt[key]=val
        dp=nxt
    return dp

@lru_cache(None)
def linebounds(r,d,m,z,t,cap,vmin_items):
    n=m-z;amax=(3**(r-1)-1)//2;bmax=3**(r-1);U=3**(d-1);V=(U-1)//2
    pairs=[]
    for i in range(1,15):
        for j in range(1,25):
            if all((3**h-1)//2<=h*j for h in range(1,d)) and all(3**(h-1)*j+(3**(h-1)-1)//2*i<=h*i*j for h in range(1,d+1)):
                if not any(ii<=i and jj<=j for ii,jj in pairs):pairs.append((i,j))
    vals=dict(vmin_items);bd={u:D for u in vals if u<=n}
    for i,j in pairs:
        for half in (False,True):
            pu=linedp(r,t,i,True,False,U,n,cap);pv=linedp(r,t,j,False,half,V,n,cap)
            env={}
            for v in range(n+1):
                for a in range(amax+1):
                    for b in range(bmax+1):env[v,a,b]=max(pv.get((v,a,b),0),env.get((v,a-1,b),0),env.get((v,a,b-1),0))
            cur={u:0 for u in bd}
            for (u,a,b),w in pu.items():
                if u not in cur:continue
                for z0 in range(max(0,z-bmax),min(z,amax)+1):
                    z1=z-z0;A=amax-z0-a;B=bmax-z1-b
                    if A<0 or B<0:continue
                    v=env.get((n-u,A,B),0)
                    if not v:continue
                    dec=half_decay(t,max(vals[u],z1)+z1) if half else CD(D,2**(t*z1))
                    cur[u]=max(cur[u],CD(CD(w*v,D)*dec,D))
            bd={u:min(bd[u],cur[u]) for u in bd}
    return bd

def affine_sieve(rows,phase=False):
    res=[]
    for m,r,d,ps in rows:
        M,A,vals,caps,_=params(m,r,d);out=[]
        for z in sorted(set(z for z,P in ps)):
            n=m-z
            if not cheap(m,r,d,z,4,1):
                out.extend([x for x in ps if x[0]==z]);continue
            R=(3**r-1)//2-z;T=(3**d-1)//2
            if R<0 or mincost(T,n)>R:continue
            newcaps=tuple(min(max(0,c-z),conditional_cap((3**h-1)//2,T,n,R)) if h else 0 for h,c in enumerate(caps))
            vs={u:v for u,v in vals.items() if u<=n and mincost(3**(d-1),u)+mincost((3**(d-1)-1)//2,n-u)<=R}
            pure=[pure_upper(m,d,z,min(A,z+newcaps[-1]),t) for t in (1,2)]
            if phase:bd={t:linebounds(r,d,m,z,t,newcaps[1],tuple(vs.items())) for t in (1,2)}
            else:bd=classbounds(m,r,d,z,newcaps,vs)
            for zz,P in ps:
                if zz==z and retain(m,r,d,z,P,pure,bd):out.append([z,P])
        if out:res.append([m,r,d,out])
    return res

def report(tag,R):
    print(tag,len(R),'rows',sum(len(p) for m,r,d,p in R),'profiles',flush=True)
    for k in sorted({(r,d) for m,r,d,p in R}):print(k,[m for m,r,d,p in R if (r,d)==k],flush=True)

if __name__=='__main__':
    _,R=sieve();R=weighted_sieve(R);report('weighted',R)
    R=affine_sieve(R);report('affine',R)
    R=affine_sieve(R,True);report('phase',R)
    # The six surviving homocyclic rank-three rows admit the plane cap.
    for m,r,d,ps in R:
        if (r,d)==(3,3):
            assert m>=48 and all(cheap(m,r,d,z,8,2) for z,P in ps)
    json.dump(R,open('/tmp/ExponentNine53Weighted-residual.json','w'))
