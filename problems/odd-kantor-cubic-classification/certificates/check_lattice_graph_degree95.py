from itertools import product
import math
import numpy as np

def binary_ovoid(p):
    e=(1,-1,0,0,0,0,0,0)
    pts=[]
    # all integer v in e+2 E, norm 2p; odd p forces odd coefficient of e
    for parity in [0,1]:
        opts=[[i for i in range(-math.isqrt(2*p),math.isqrt(2*p)+1) if (i-ej)%2==parity] for ej in e]
        def visit(v,norm):
            if len(v)==8:
                if norm==2*p and sum(v)%4==0:
                    w=[x%p for x in v]; j=next(j for j,x in enumerate(w) if x); inv=pow(w[j],-1,p); pts.append(tuple(x*inv%p for x in w))
                return
            for i in opts[len(v)]:
                if norm+i*i<=2*p:visit(v+[i],norm+i*i)
        visit([],0)
    pts=sorted(set(pts));assert len(pts)==p**3+1,(p,len(pts))
    a=np.array(pts,dtype=np.int64);b=a@a.T%p;assert np.all(np.diag(b)==0) and np.count_nonzero(b==0)==len(pts)
    return a


def canonical(v,p):
    z=next(x for x in v if x%p);return tuple(int(x)*pow(int(z)%p,-1,p)%p for x in v)

def infinity_orbits(a,p):
    pts=set(map(tuple,a.tolist()));remaining=set(pts);out=[]
    moves=[]
    for i,j in [(0,1)]+[(i,i+1) for i in range(2,7)]:
        def move(v,i=i,j=j):
            v=list(v);v[i],v[j]=v[j],v[i];return canonical(v,p)
        moves.append(move)
    for i,j in [(0,1)]+[(2,j) for j in range(3,8)]:
        def move(v,i=i,j=j):
            v=list(v);v[i]=-v[i]%p;v[j]=-v[j]%p;return canonical(v,p)
        moves.append(move)
    while remaining:
        v=min(remaining);orbit={v};queue=[v]
        for w in queue:
            for f in moves:
                z=f(w);assert z in pts
                if z not in orbit:orbit.add(z);queue.append(z)
        remaining-=orbit;out.append((v,len(orbit)))
    return out


def rref(A,p):
    a=np.array(A,dtype=np.int64).copy()%p; piv=[];r=0
    for j in range(a.shape[1]):
        q=next((i for i in range(r,len(a)) if a[i,j]),None)
        if q is None:continue
        a[[r,q]]=a[[q,r]];a[r]=a[r]*pow(int(a[r,j]),-1,p)%p
        factors=a[:,j].copy();factors[r]=0;a=(a-factors[:,None]*a[r])%p
        piv.append(j);r+=1
        if r==len(a):break
    return a,piv

def nullspace(A,p):
    a,piv=rref(A,p);n=a.shape[1];free=[j for j in range(n) if j not in piv];B=[]
    for j in free:
        v=np.zeros(n,dtype=np.int64);v[j]=1
        for i,k in enumerate(piv):v[k]=-a[i,j]%p
        B.append(v)
    return np.array(B,dtype=np.int64).reshape(-1,n)

def projvecs(p,n):
    for k in range(n):
        for v in product(range(p),repeat=n-k-1):yield np.array([0]*k+[1]+list(v),dtype=np.int64)

def hyperbolic_basis(a,b,p):
    B=nullspace([a,b],p);E=[];F=[];inv2=pow(2,-1,p)
    while len(B):
        G=B@B.T%p
        e=next((v@B%p for v in projvecs(p,len(B)) if v@G@v%p==0),None)
        assert e is not None
        f=next(v for v in B if e@v%p);f=f*pow(int(e@f%p),-1,p)%p
        f=(f-(f@f%p)*inv2*e)%p
        E.append(e);F.append(f)
        B=nullspace(np.array([e@B.T,f@B.T])%p,p)@B%p
    E=np.array(E);F=np.array(F);assert len(E)==3 and np.all(E@E.T%p==0) and np.all(F@F.T%p==0) and np.array_equal(E@F.T%p,np.eye(3,dtype=np.int64))
    return E,F

def wedge(v,w,p):
    return np.array([v[0]*w[1]-v[1]*w[0],v[0]*w[2]-v[2]*w[0],v[0]*w[3]-v[3]*w[0],v[2]*w[3]-v[3]*w[2],v[3]*w[1]-v[1]*w[3],v[1]*w[2]-v[2]*w[1]])%p

def kernels(p):
    seen=set(); eye=np.eye(4,dtype=np.int64);out=[]
    for v in projvecs(p,4):
        U=nullspace([v],p)
        for raw in [[wedge(v,w,p) for w in eye],[wedge(U[i],U[j],p) for i in range(3) for j in range(i+1,3)]]:
            a,piv=rref(raw,p);assert len(piv)==3;a=a[:3];x,y=a[:,:3],a[:,3:];assert np.all((x@y.T+y@x.T)%p==0)
            key=tuple(a.flat);assert key not in seen;seen.add(key);out.append(a)
    assert len(out)==2*(p**3+p*p+p+1)
    return out

def inv_vandermonde(p):
    V=np.array([[pow(t,e,p) for e in range(p)] for t in range(p)],dtype=np.int64)
    R,piv=rref(np.hstack([V,np.eye(p,dtype=np.int64)]),p);assert piv==list(range(p));assert np.array_equal(R[:,:p],np.eye(p,dtype=np.int64))
    return R[:,p:]

def coeffs(w,k,p,I):
    X=(w[:,:3]@k[:,3:].T+w[:,3:]@k[:,:3].T)%p
    ix=X@np.array([p*p,p,1]);assert len(np.unique(ix))==p**3
    z=np.empty((p**3,6),dtype=np.int64);z[ix]=w;z=z.reshape(p,p,p,6)
    c=np.einsum('ai,bj,ck,ijkd->abcd',I,I,I,z,optimize=True)%p
    return c

def all_chart_degrees(p,a=None,orb=None,label="binary"):
    a=binary_ovoid(p) if a is None else a;orb=infinity_orbits(a,p) if orb is None else orb;K=kernels(p);I=inv_vandermonde(p);totals={};argmin=None;degmin=3*(p-1)
    D=np.indices((p,p,p)).sum(axis=0)
    for v,weight in orb:
        inf=np.array(v);other=a[np.any(a!=inf,axis=1)];scalars=other@inf%p;assert all(scalars)
        norm=other*np.array([pow(int(s),-1,p) for s in scalars])[:,None]%p;e0=norm[0];E,F=hyperbolic_basis(e0,inf,p);w=np.hstack([norm@F.T%p,norm@E.T%p]);count={}
        for idx,k in enumerate(K):
            c=coeffs(w,k,p,I);deg=int(D[np.any(c!=0,axis=3)].max());count[deg]=count.get(deg,0)+1
            if deg<degmin:
                degmin=deg;argmin=(v,idx,k.tolist(),E.tolist(),F.tolist())
        print('degree census',label,p,v,weight,dict(sorted(count.items())),flush=True)
        for deg,c in count.items():totals[deg]=totals.get(deg,0)+c*weight
    print('TOTAL',label,p,dict(sorted(totals.items())),'min',degmin,'witness',argmin,flush=True)
    assert sum(totals.values())==(p**3+1)*len(K)
    return totals,argmin


def ternary_ovoid(p,x):
    # r=3 has just i=1,n_i=1 and norms 4p. Here x is integral.
    assert (sum(a*a for a in x)+2*p)%3==0
    R=math.isqrt(16*p);pts=set()
    for parity in [0,1]:
        opts=[[a for a in range(-R,R+1) if a%2==parity and (a-2*xj)%3==0] for xj in x]
        def visit(v,norm):
            if len(v)==8:
                if norm==16*p and sum(v)%4==0:pts.add(canonical(v,p))
                return
            for a in opts[len(v)]:
                if norm+a*a<=16*p:visit(v+[a],norm+a*a)
        visit([],0)
    a=np.array(sorted(pts),dtype=np.int64);assert len(a)==p**3+1,(p,len(a));b=a@a.T%p;assert np.all(np.diag(b)==0) and np.count_nonzero(b==0)==len(a)
    return a

def general_orbits(a,p,moves):
    pts=set(map(tuple,a.tolist()));remaining=set(pts);out=[]
    while remaining:
        v=min(remaining);orbit={v};queue=[v]
        for w in queue:
            for f in moves:
                z=canonical(f(w),p);assert z in pts
                if z not in orbit:orbit.add(z);queue.append(z)
        remaining-=orbit;out.append((v,len(orbit)))
    return out

def ternary_orbits(a,p,x):
    moves=[]
    if x[0]==2 and all(v==0 for v in x[1:]):
        for i in range(1,7):
            def f(v,i=i):w=list(v);w[i],w[i+1]=w[i+1],w[i];return w
            moves.append(f)
        for i in range(1,8):
            def f(v,i=i):w=list(v);w[0]=-w[0];w[i]=-w[i];return w
            moves.append(f)
    else:
        assert all(abs(v)==1 for v in x)
        for i in range(7):
            def f(v,i=i):w=list(v);w[i],w[i+1]=x[i]*x[i+1]*w[i+1],x[i]*x[i+1]*w[i];return w
            moves.append(f)
    return general_orbits(a,p,moves)

if __name__=='__main__':
 for p in (5,7):all_chart_degrees(p)
 for p,x,label in [(5,(1,1,1,1,1,1,1,-1),'Cooperstein'),(7,(2,0,0,0,0,0,0,0),'Shult')]:
    a=ternary_ovoid(p,x);orb=ternary_orbits(a,p,x);print(label,'orbits',orb);all_chart_degrees(p,a,orb,label)
