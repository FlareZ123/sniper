"""Exact affine-pivot and degree-reduced Bernstein axis certificate."""
from rank5_joint_sample_agent17 import *

@lru_cache(maxsize=32)
def structure(caps,N,k,masks):
    iv=intervals(caps,N,masks)
    alpha=np.array(vectors(caps,k),dtype=np.int16)
    bits=np.array([[int(bool(m>>i&1)) for i in range(len(caps))] for m in masks],dtype=np.int16)
    counts=alpha@bits.T
    D=C(N,k); w=k+1; n=len(masks)*w
    ws=[[(s,weights(N,k,s)) for s in range(iv[m][0],iv[m][1]+1)] for m in masks]
    i=[];j=[];v=[];srows=[]
    for r,ww in enumerate(ws):
        for s,weight in ww:
            index=len(srows);srows.append((r,s))
            for col,z in enumerate(weight):
                if z:i.append(index);j.append(r*w+col);v.append(-z/D)
    l=len(srows); na=len(alpha); nm=len(masks)
    ri=np.repeat(np.arange(l,l+na,dtype=np.int32),nm+1)
    ci=np.column_stack((counts+np.arange(nm,dtype=np.int32)*w,np.full(na,n,dtype=np.int32))).ravel()
    va=np.ones((na,nm+1));va[:,-1]=-1
    A=coo_matrix((np.concatenate((v,va.ravel())),(np.concatenate((i,ri)),np.concatenate((j,ci)))),shape=(l+na,n+1)).tocsr()
    obj=np.zeros(n+1);obj[-1]=1
    return iv,counts,ws,srows,A,obj

def fastcert(caps,N,k,tables):
    masks=tuple(tables); w=k+1;D=C(N,k)
    iv,counts,ws,srows,A,obj=structure(caps,N,k,masks)
    fs=[tables[m] for m in masks];scale=max(1,max(abs(v) for f in fs for v in f))
    rhs=np.zeros(A.shape[0]);rhs[:len(srows)]=[-fs[i][s]/scale for i,s in srows]
    sol=linprog(obj,A_ub=A,b_ub=rhs,bounds=(None,None),method='highs')
    if not sol.success or not np.all(np.isfinite(sol.x)):return None
    a=np.rint(sol.x[:-1]*scale).reshape(len(masks),w)
    coeff=[]
    for i,ww in enumerate(ws):
        c=list(map(int,a[i]));f=fs[i]
        slack=[sum(v*b for v,b in zip(weight,c))-D*f[s] for s,weight in ww]
        delta=ceildiv(-min(slack),D); c=[b+delta for b in c]; slack=[h+D*delta for h in slack]
        for _ in range(2):
            for j in range(w):
                drop=min((h//weight[j] for h,(s,weight) in zip(slack,ww) if weight[j]),default=0)
                if drop:
                    c[j]-=drop;slack=[h-drop*weight[j] for h,(s,weight) in zip(slack,ww)]
        assert min(slack)>=0
        coeff.append(c)
    if sum(max(map(abs,c)) for c in coeff)<2**63:
        v=np.array(coeff,dtype=np.int64)[np.arange(len(masks)),counts].sum(axis=1)
        best=int(v.max())
    else:best=max(sum(c[int(j)] for c,j in zip(coeff,row)) for row in counts)
    return best,coeff

def pivotR(core,lo,hi,M,z):
    x=center(lo,hi,M);T=terms(core);R=DR=0.
    for m,k,c in T:
        e=msum(x,m)-k;w=c*float(z)**e;R+=w;DR+=e*w
    return F(round(256*DR/R),256) if R>0 else F(0)

@lru_cache(maxsize=64)
def bern_values(M,a,b,u,v,K):
    """Exact scaled Bernstein lower/upper values using a Taylor tail enclosure."""
    W=2**40;D=b-a;out=[];neg=[]
    for e in range(M+1):
        A=1-a;B=e-u-v*a;C=-v*D
        p=[B*B+e-M,2*B*C,C*C]
        q=[F(4),F(0),F(0),F(0),F(0)]
        for i,ai in enumerate((A*A,-2*A*D,D*D)):
            for j,bj in enumerate(p):q[i+j]+=ai*bj
        t=[F(0)]*(e+5)
        for i in range(e+1):
            c=comb(e,i)*a**(e-i)*D**i
            for j,qj in enumerate(q):t[i+j]+=c*qj
        low=sum(min(F(0),c) for c in t[K+1:]);high=sum(max(F(0),c) for c in t[K+1:])
        t=t[:K+1]+[F(0)]*max(0,K+1-len(t))
        vls=[sum(t[j]*F(comb(i,j),comb(K,j)) for j in range(i+1)) for i in range(K+1)]
        out.append(tuple(ceildiv((W*(x+high)).numerator,(W*(x+high)).denominator) for x in vls))
        neg.append(tuple((W*(x+low)).numerator//(W*(x+low)).denominator for x in vls))
    return out,neg

def poly_tables(core,lo,hi,M,a,b,u,v,K):
    n=M-sum(lo);cap=tuple(h-l for l,h in zip(lo,hi));rev=sum(cap)-n<n
    if rev:n=sum(cap)-n
    free=[i for i,c in enumerate(cap) if c];caps=tuple(cap[i] for i in free);full=(1<<len(free))-1
    upper,lower=bern_values(M,a,b,u,v,K);tables=[defaultdict(lambda:[0]*(n+1)) for _ in range(K+1)]
    for m,k,c in terms(core):
        off=msum(hi if rev else lo,m)-k;sm=sum(1<<j for j,i in enumerate(free) if m>>i&1);sign=-1 if rev else 1
        if sm>full^sm:sm^=full;off+=sign*n;sign=-sign
        L=max(0,n-msum(caps,full^sm));H=min(n,msum(caps,sm));vals=upper if c>=0 else lower
        for s in range(L,H+1):
            e=off+sign*s;assert 0<=e<=M
            for i in range(K+1):tables[i][sm][s]+=c*vals[e][i]
    return caps,n,list(map(dict,tables))

def poly_cert(core,lo,hi,M,a,b,K=5,klist=(3,4),verbose=False):
    r1=pivotR(core,lo,hi,M,a);r2=pivotR(core,lo,hi,M,b);v=(r2-r1)/(b-a);u=r1-v*a
    caps,N,tab=poly_tables(core,lo,hi,M,a,b,u,v,K);mx=-10**100;stats=Counter();digest=hashlib.sha256()
    for i in sorted(range(K+1),key=lambda j:abs(j-K/2)):
        result=None
        for k in klist:
            r=fastcert(caps,N,min(N,k),tab[i]);stats['calls']+=1
            if r is not None and r[0]<0:
                result=r;stats['k'+str(k)]+=1;break
        if r is None or r[0]>=0:
            if verbose:print('POLY FAIL',core,float(a),float(b),i,r[0]/2**40 if r else None,'stats',stats,flush=True)
            return False,stats,None,None
        mx=max(mx,result[0]);digest.update(repr((i,result[0],result[1])).encode())
    if verbose:print('POLY PASS',core,float(a),float(b),'K',K,'margin',mx/2**40,'stats',stats,flush=True)
    return True,stats,mx,digest.hexdigest()

def poly_full(core,lo,hi,M,depth=5,K=5,klist=(3,4),grid=None):
    assert 46<=M<=55
    start=time.monotonic();stats=Counter();digest=hashlib.sha256();margin=-10**100;fail=[]
    if grid is None:grid=[F(1,2),F(6,10),F(7,10),F(74,100),F(78,100),F(82,100),F(86,100),F(90,100),F(949,1024)]
    def go(a,b,d):
        nonlocal margin
        good,s,m,h=poly_cert(core,lo,hi,M,a,b,K,klist,True);stats.update(s);stats['nodes']+=1
        if good:
            stats['leaves']+=1;margin=max(margin,m);digest.update(repr((a,b,m,h)).encode());return True
        if d>=depth:fail.append((a,b));return False
        mid=(a+b)/2
        return go(a,mid,d+1) and go(mid,b,d+1)
    good=all(go(a,b,0) for a,b in zip(grid,grid[1:]))
    print('POLYFULL',core,M,lo,hi,'count',count(tuple(h-l for l,h in zip(lo,hi)),M-sum(lo)),good,dict(stats),'worst',margin,'digest',digest.hexdigest(),'failed',fail,'sec',time.monotonic()-start,flush=True)
    return good

GRID6=[F(1,2),F(6,10),F(7,10),F(74,100),F(78,100),F(80,100),F(82,100),F(84,100),F(86,100),F(88,100),F(90,100),F(913,1000),F(949,1024)]
if __name__=='__main__':
    for core in map(int,sys.argv[1:] or list(SIGNATURES)):
        p=len(SIGNATURES[core]);L=8 if p==11 else 7
        lo=(1,2)+(1,)*(p-2);hi=(1,2)+(L,)*(p-2);M=55
        if core in (24,36):assert poly_full(core,lo,hi,M)
        else:assert poly_full(core,lo,hi,M,depth=4,K=6,klist=(3,4,5) if core==53 else (3,4),grid=GRID6)
