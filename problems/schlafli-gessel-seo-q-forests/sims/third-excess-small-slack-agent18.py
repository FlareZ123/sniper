#!/usr/bin/env python3
"""All-index small-slack central third-excess certificate; Python integers only."""
import itertools, math, time, collections, argparse
from functools import lru_cache

# Polynomials in r,B, truncated r<=3; tuple of four tuples of B coefficients.
Z=((),(),(),()); O=((1,),(),(),())
def padd(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    while c and c[-1]==0: c.pop()
    return tuple(c)
def pmul(a,b):
    if not a or not b: return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[i+j]+=x*y
    while c and c[-1]==0: c.pop()
    return tuple(c)
def add(a,b): return tuple(padd(x,y) for x,y in zip(a,b))
def mul(a,b):
    c=[()]*4
    for i,x in enumerate(a):
        if x:
            for j in range(4-i):
                if b[j]: c[i+j]=padd(c[i+j],pmul(x,b[j]))
    return tuple(c)
def scale(a,s): return tuple(tuple(s*x for x in t) if s else () for t in a)
def shift(a,j,k): return tuple(() if i<j or not a[i-j] else (0,)*k+a[i-j] for i in range(4))
def fromr(a): return tuple((x,) if x else () for x in a)
def rmul(a,b): return tuple(sum(a[j]*b[i-j] for j in range(i+1)) for i in range(4))
@lru_cache(maxsize=20000)
def qpow(a): return tuple(math.comb(a,j) if j<=a else 0 for j in range(4))
@lru_cache(maxsize=20000)
def qint(a): return tuple(math.comb(a,j+1) if j+1<=a else 0 for j in range(4))
@lru_cache(maxsize=50000)
def gauss(a,b):
    if b<0 or b>a: return (0,)*4
    b=min(b,a-b)
    if b==0: return (1,0,0,0)
    v=(1,0,0,0)
    for i in range(1,b+1):
        w=rmul(v,qint(a-b+i)); den=qint(i); u=[]
        for j in range(4):
            t=w[j]-sum(u[k]*den[j-k] for k in range(j))
            assert t%i==0,(a,b,i,j,t)
            u.append(t//i)
        v=tuple(u)
    return v
@lru_cache(None)
def g(j):
    a=(1,0,0,0)
    for i in range(1,j+1):
        a=rmul(a,rmul(qpow(i-1),(0,)+qint(i)[:3]))
    return a
@lru_cache(maxsize=100000)
def G_ratio(a,s):
    p=O
    for h in range(a-s,a):
        p=mul(p,((1,),)+tuple((0,x) if x else () for x in qpow(h)[1:]))
    return p
@lru_cache(maxsize=100000)
def upper(a,d):
    # K[a,2a-d]/B^(a-d)
    if not (0<=d<=a): return Z
    p=Z
    for s in range(d+1):
        l=a-s
        for h in range(min(l,s,d-s,3)+1):
            t=a-d+h
            v=rmul(gauss(a,s),rmul(gauss(l,h),rmul(gauss(s,h),rmul(gauss(l,t),g(h)))))
            v=rmul(v,qpow(l*(l-1)//2+(a-h)*(l-t)))
            p=add(p,shift(mul(fromr(v),G_ratio(a,s)),0,d-s))
    return p
@lru_cache(maxsize=20000)
def w(h):
    return mul(fromr(rmul(qpow(h),qint(h+1))),((1,),)+tuple((0,x) if x else () for x in qpow(h)[1:]))
@lru_cache(None)
def perms(m):
    return [(p,(-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))) for p in itertools.permutations(range(m))]
def eval_phi(U,V):
    m=len(U)
    dm=sum(max(u-v,0) for u,v in zip(U,V))
    s=sum(2*min(u,v)-max(u,v) for u,v in zip(U,V))
    edges=sorted(set(U+V))
    base=[sum(v<=h for v in V)-sum(u<=h for u in U) for h in edges[:-1]]
    p=Z
    for perm,sgn in perms(m):
        pairs=list(zip(U,[V[i] for i in perm]))
        k=sum(max(u-v,0) for u,v in pairs)-dm
        assert k>=0
        if k>3: continue
        slacks=[2*min(u,v)-max(u,v) for u,v in pairs]
        if min(slacks)<0: continue
        assert sum(slacks)==s-3*k,(U,V,perm,slacks,s,k)
        a=O
        for (u,v),d in zip(pairs,slacks): a=mul(a,upper(min(u,v),d))
        if k:
            c=0
            for h,h1,b in zip(edges,edges[1:],base):
                extra=sum(v<=h<u for u,v in pairs)-max(b,0)
                assert extra>=0
                if extra:
                    c+=extra*(h1-h)
                    for x in range(h,h1):
                        for _ in range(extra): a=mul(a,w(x))
            assert c==k
        p=add(p,scale(shift(a,k,2*k),sgn))
    return p
def patterns(Smax=10):
    def rec(ds,dirs,gs,S):
        if len(ds)>1: yield ds,dirs,gs
        for d in range(2,Smax+1-S):
            for g in range(1,d//2+1):
                if d<=ds[-1]+2*g-1:
                    yield from rec(ds+(d,),dirs+(dirs[-1],),gs+(g,),S+d)
                if g<=ds[-1]:
                    yield from rec(ds+(d,),dirs+(1-dirs[-1],),gs+(g,),S+d)
    for d in range(1,Smax+1): yield from rec((d,),(0,),(),d)
def affine(pat):
    ds,dirs,gs=pat
    a=[(1,0)]
    for i,g in enumerate(gs):
        x,y=a[-1]
        a.append((x,y+g) if dirs[i]==dirs[i+1] else (2*x,2*y-ds[i]+g))
    h=[(2*x,2*y-d) for (x,y),d in zip(a,ds)]
    U=tuple(x if o==0 else y for x,y,o in zip(a,h,dirs))
    V=tuple(y if o==0 else x for x,y,o in zip(a,h,dirs))
    n0=max(0,max(-((y-d)//x) for (x,y),d in zip(a,ds)))
    return U,V,n0
def at(forms,n): return tuple(x*n+y for x,y in forms)
def sub(x,y): return (x[0]-y[0],x[1]-y[1])
def sc(x,c): return (x[0]*c,x[1]*c)
def stable(form,n):
    a,b=form
    return max(n,1+(-b)//a) if a>0 else max(n,1+b//(-a)) if a<0 else n
def tail(U,V,n0):
    # Strictly beyond all nonconstant roots of orientation/support/cut comparisons.
    n=n0
    for u in U:
        for v in V:
            for f in (sub(u,v),sub(sc(u,2),v),sub(sc(v,2),u)): n=stable(f,n)
    base=n
    A=at(U,n); B=at(V,n); A1=at(U,n+1); B1=at(V,n+1)
    dm=sum(max(u-v,0) for u,v in zip(A,B))
    dm1=sum(max(u-v,0) for u,v in zip(A1,B1))
    for perm,_ in perms(len(U)):
        k=sum(max(u-B[j],0) for u,j in zip(A,perm))-dm
        k1=sum(max(u-B1[j],0) for u,j in zip(A1,perm))-dm1
        assert k1>=k,(U,V,n,k,k1)
        if k1>k: n=max(n,base+(3-k)//(k1-k)+1)
    return n
def nonneg(p): return all(x>=0 for r in p for x in r)
def diff(a,b): return add(a,scale(b,-1))
def check(Smax,limit=None,start=0):
    ps=list(patterns(Smax))
    print('patterns',len(ps),flush=True)
    if Smax==10: assert len(ps)==764
    fails=[]; t=time.time(); counts=collections.Counter(); maxn=0
    for j,pat in enumerate(ps):
        if j<start: continue
        if limit is not None and j>=start+limit: break
        U,V,n0=affine(pat)
        nt=tail(U,V,n0)
        degree=sum(pat[0])+6
        maxn=max(maxn,nt+degree)
        for n in range(n0,nt):
            a=eval_phi(at(U,n),at(V,n))
            counts['finite']+=1
            if not nonneg(a):
                fails.append((j,pat,n,'finite',a))
                break
        else:
            a=[eval_phi(at(U,n),at(V,n)) for n in range(nt,nt+degree+1)]
            counts['tails']+=1
            for k in range(degree+1):
                counts['newton']+=1
                if not nonneg(a[0]):
                    fails.append((j,pat,nt,'newton'+str(k),a[0]))
                    break
                a=[diff(a[i+1],a[i]) for i in range(len(a)-1)]
        if fails and fails[-1][0]==j: print('FAIL',fails[-1],flush=True)
        if j%25==0: print(j,counts,'fails',len(fails),'maxn',maxn,'sec',round(time.time()-t,1),flush=True)
    print('END',counts,'fails',len(fails),'maxn',maxn,'sec',time.time()-t,flush=True)
    if Smax==10 and limit is None and start==0 and not fails:
        assert counts=={'newton':12328,'finite':1320,'tails':764} and maxn==26
    return fails
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--S',type=int,default=10)
    p.add_argument('--start',type=int,default=0)
    p.add_argument('--limit',type=int)
    a=p.parse_args()
    assert not check(a.S,a.limit,a.start)
