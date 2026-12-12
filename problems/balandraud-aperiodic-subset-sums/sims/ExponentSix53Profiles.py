"""Exact joint binary-class / ternary-incidence certificates for r<=2, d>=3.
Checking requires only the standard library; optional generation uses SciPy.
Certificate: sparse integer duals, with the normalization constant repaired exactly.
"""
import itertools,json,sys,gzip
from fractions import Fraction as Q
from functools import lru_cache
from ExponentSix53Scalar import F,capF,maxsq,power,ceil,residuals
D=10**14


def compositions(m,n):
    if n==1:yield (m,);return
    for x in range(m+1):
        for v in compositions(m-x,n-1):yield(x,)+v


def dot(u,x):return (u&x).bit_count()%2


def group_counts(m,r,d,A,B):
    assert r in (1,2) and d>=3
    for n0 in range(min(B,(3**d-1)//2)+1):
        if F(n0)>=3**d or 2**r*F(n0)>=F(m):continue
        for ns in compositions(m-n0,2**r-1):
            if ns!=tuple(sorted(ns)) or (r==2 and ns[1]==0):continue
            if max(ns)>3**d-1:continue
            if r==2 and (max(ns)+n0>B or F(max(ns)+n0)>=2*3**d):continue
            n=(n0,)+ns
            W=tuple(sum(ni for i,ni in enumerate(n) if dot(u,i)) for u in range(1,2**r))
            if any(w<m-B for w in W):continue
            # Ternary rank of the u=1 subcollection; all S if w=m.
            hs=[]
            for w in W:
                h=1
                while h<=d and (w>r*(3**h-1) or (w<m and F(w)>=2**r*3**h) or (w==m and h<d)):h+=1
                if h>d:break
                hs.append(h)
            if len(hs)!=len(W):continue
            yield n,W,tuple(hs)


def profiles(m,r,d,A,B,n,W):
    M=2**r*3**d
    # Per-class cap in the ternary kernel. 0 binary class has no antipodal pair.
    caps=tuple(min(A,ni,((3**(d-1)-1)//2 if i==0 else 3**(d-1)-1),capF((1 if i==0 else 2)*3**(d-1),m)) for i,ni in enumerate(n))
    if min(caps)<0:return
    for a in itertools.product(*(range(v+1) for v in caps)):
        z=sum(a);k=m-z
        if z>A:continue
        az=tuple(sum(ai for i,ai in enumerate(a) if not dot(u,i)) for u in range(1,2**r))
        if any(F(v)>=2**(r-1)*3**(d-1) for v in az):continue
        active=tuple(i for i,v in enumerate(az) if z==v)
        if any(min(6,2*k-W[i]+1)*F(z)>=F(m) or F(z)>=M//6 for i in active):continue
        yield a,z,active


def features(a,z,active):
    """Integer features in the exact order of moment bounds, normalization omitted."""
    E=tuple(a)+(a[0]*a[0],)
    U=[]
    for i in range(1,len(a)):U.extend((a[i]*a[i],-a[i]*a[i]))
    for i,j in itertools.combinations(range(len(a)),2):U.extend((a[i]*a[j],-a[i]*a[j]))
    U.extend((z*z,-z*z))
    U.extend(int(i in active) for i in range(len(a)-1))
    return E+tuple(U)


def rhs(m,r,d,A,n,hs):
    N=3**d-1;p=Q(3**(d-1)-1,N);q=Q(3**(d-2)-1,N)
    n0=n[0];E=tuple(ni*p for ni in n)+(q*n0*n0+(p-q)*n0,)
    U=[]
    for ni in n[1:]:
        U.extend((q*ni*ni+(p-q)*maxsq(ni,2),-q*ni*ni-(p-q)*ni))
    for i,j in itertools.combinations(range(len(n)),2):
        ni,nj=n[i],n[j];Pmax=min(ni*(1 if j==0 else 2),nj*(1 if i==0 else 2))
        U.extend((q*ni*nj+(p-q)*Pmax,-q*ni*nj))
    C=min(2*r+1,A,capF(3*2**r,m))
    assert C>0
    U.extend((q*m*m+(p-q)*maxsq(m,C),-q*m*m-(p-q)*m))
    U.extend(Q(2**h*3**(d-h),N) for h in hs)
    return E+tuple(U),len(E)


@lru_cache(None)
def objective(m,z,ws,t):
    if t==0:return Q(0)
    return (1+sum((power(t,w) for w in ws),Q(0)))/2**(t*(m-z))


def evaluate(m,r,d,A,B,n,W,hs,t,dual,cols=None):
    b,ne=rhs(m,r,d,A,n,hs)
    ys=dict(dual)
    assert len(ys)==len(dual) and all(0<=j<len(b) and type(y) is int and (j<ne or y>=0) for j,y in dual)
    if cols is None:cols=((features(a,z,active),z,tuple(W[i] for i in active)) for a,z,active in profiles(m,r,d,A,B,n,W))
    # Repair the coefficient of normalization (1) by exact maximum over columns.
    top=None
    for v,z,ws in cols:
        a=ceil(D*objective(m,z,ws,t))-sum(y*v[j] for j,y in dual)
        top=a if top is None else max(top,a)
    if top is None:return None
    U=Q(top)+sum((y*b[j] for j,y in dual),Q(0))
    return Q(3**d-1,D)*U


def excludes(m,r,d,t,U):
    if U is None:return True
    if t==0:return U<0
    if t==1:return U<1
    if t==2:return (F(m)-1)*(1+U)<2**r*3**d
    raise ValueError(t)


def solve(m,r,d,A,B,n,W,hs):
    import numpy as np
    from scipy.optimize import linprog
    b,ne=rhs(m,r,d,A,n,hs)
    cols=[(features(a,z,ac),z,tuple(W[i] for i in ac)) for a,z,ac in profiles(m,r,d,A,B,n,W)]
    if not cols:return None
    C=np.asarray([v for v,z,ws in cols],dtype=float).T
    b=np.asarray([float(x) for x in b]);scale=np.maximum(1,np.maximum(np.max(abs(C),axis=1),abs(b)))
    mat=np.vstack([np.ones(len(cols)),C/scale[:,None]]);br=np.r_[1,b/scale];ne+=1
    for t in (1,2):
        ob=np.array([float(objective(m,z,ws,t)) for v,z,ws in cols]);obscale=max(ob)
        if obscale==0:obscale=1
        res=linprog(-ob/obscale,A_eq=mat[:ne],b_eq=br[:ne],A_ub=mat[ne:],b_ub=br[ne:],bounds=(0,None),method='highs')
        if res.status==2:
            fs=linprog(br,A_ub=-mat.T,b_ub=np.zeros(len(cols)),bounds=[(-1,1)]*ne+[(0,1)]*(len(br)-ne),method='highs')
            assert fs.success and fs.fun<0,(m,r,d,n,fs.message,fs.fun)
            dual=fs.x[1:]/scale;mode=0
        else:
            assert res.success,(m,r,d,n,res.message)
            dual=-np.r_[res.eqlin.marginals,res.ineqlin.marginals][1:]*obscale/scale;mode=t
        v=[(j,int(round(D*x))) for j,x in enumerate(dual) if round(D*x)!=0]
        v=[(j,y) for j,y in v if j<ne-1 or y>0]
        U=evaluate(m,r,d,A,B,n,W,hs,mode,v,cols)
        if excludes(m,r,d,mode,U):return [mode,v]
        if mode==0:raise ValueError(('Farkas rounding failed',m,r,d,n,float(U)))
    return False


def run(command,path,rows=None):
    if rows is None:rows=residuals()
    if command=='check':
        with gzip.open(path,'rt') as f:raw=json.load(f)
        certs={tuple(x[0]):x[1] for x in raw};assert len(certs)==len(raw)
    else:certs={}
    counts=[0,0,0,0];tested=0;bad=[]
    for m,r,d,A,B in rows:
        if r>2 or d<3:continue
        before=tested
        for n,W,hs in group_counts(m,r,d,A,B):
            key=(m,r,d,*n);tested+=1
            if command=='generate':
                c=solve(m,r,d,A,B,n,W,hs)
                if c is False:bad.append(key);continue
                if c is not None:certs[key]=c
            else:
                c=certs.pop(key,None)
                if c is None:
                    assert next(profiles(m,r,d,A,B,n,W),None) is None,('missing certificate',key)
                else:
                    t,dual=c;assert t in (0,1,2)
                    U=evaluate(m,r,d,A,B,n,W,hs,t,dual)
                    assert U is not None and excludes(m,r,d,t,U),(key,t,U)
            counts[3 if c is None else c[0]]+=1
        print(command,'row',m,r,d,'binary count cases',tested-before,'cumulative',counts,'bad',len(bad),flush=True)
    assert not bad,bad
    if command=='generate':
        # gzip mtime 0 makes the file deterministic.
        with open(path,'wb') as f:
            with gzip.GzipFile(fileobj=f,mode='wb',mtime=0) as g:g.write(json.dumps([[list(k),v] for k,v in sorted(certs.items())],separators=(',',':')).encode())
    else:assert not certs,('extra certificates',list(certs)[:10])
    print('PASS',command,'joint profile cases',tested,'counts',counts,flush=True)

if __name__=='__main__':
    command,path=sys.argv[1:3];assert command in ('generate','check')
    if len(sys.argv)>3:
        import ast
        rows=[ast.literal_eval(x) for x in open(sys.argv[3]) if x.startswith('(')]
    else:rows=None
    run(command,path,rows)
