"""Exact dyadic four-ball covering certificate. Proposal LP not trusted.
q=log_2(3). All accepted cells verified with integer arithmetic.
"""
from fractions import Fraction as F
from functools import lru_cache
import argparse, json, math, time
import numpy as np
from scipy.optimize import linprog

P=1<<80
B=1<<28
D=240*(1<<20) # permits k=4/5, s=1/10 and 20 dyadic divisions

def ceildiv(a,b): return -(-a//b)
def mullo(a,b): return a*b//P
def mulhi(a,b): return ceildiv(a*b,P)

def log_interval(n,d):
    """Floor/ceiling P*log(n/d), 1 <= n/d <= 3."""
    assert d<=n<=3*d
    zl=P*(n-d)//(n+d); zh=ceildiv(P*(n-d),n+d)
    z2l=mullo(zl,zl); z2h=mulhi(zh,zh)
    pl,ph=zl,zh; L=H=0
    for k in range(48):
        L+=2*pl//(2*k+1)
        H+=ceildiv(2*ph,2*k+1)
        pl=mullo(pl,z2l);ph=mulhi(ph,z2h)
    # exact tail <=2*(1/2)^97/((97)*(1-1/4)) < 1/P.
    return L,H+1

ln2=log_interval(2,1);ln3=log_interval(3,1)
ql=P*ln3[0]//ln2[1];qh=ceildiv(P*ln3[1],ln2[0])
assert P<ql<=qh<2*P

def exp_interval(xl,xh):
    """Floor/ceiling P*exp(x), 0<=x<=2."""
    assert 0<=xl<=xh<=2*P
    tl=th=P;L=H=P
    for k in range(1,49):
        tl=tl*xl//(P*k);th=ceildiv(th*xh,P*k)
        L+=tl;H+=th
    # tail <= (2^49/49!)/(1-2/50) < 1/P.
    return L,H+1
assert (1<<49)*P*25<math.factorial(49)*24
assert P*8<97*3*(1<<97)

@lru_cache(None)
def power_interval(n,d):
    """Integer lower/upper bounds for B*(n/d)^q."""
    if n==0:return 0,0
    assert n>0 and d>0
    k=0
    while n<d:n*=2;k-=1
    while n>=2*d:d*=2;k+=1
    L,H=log_interval(n,d)
    L,H=exp_interval(mullo(L,ql),mulhi(H,qh))
    if k>=0: L*=3**k;H*=3**k;den=P
    else:den=P*3**(-k)
    return L*B//den,ceildiv(H*B,den)

@lru_cache(None)
def grid(N):
    M=4*N
    vals=[power_interval(j,M) for j in range(4*M+1)]
    low=np.array([x[0] for x in vals],dtype=np.int64)
    high=np.array([x[1] for x in vals],dtype=np.int64)
    # three charts: one coordinate is +1, other two in [-1,1].
    yz=np.arange(-N,N+1,dtype=np.int64);y,z=np.meshgrid(yz,yz,indexing='ij')
    u=np.column_stack((np.full(y.size,N,dtype=np.int64),y.ravel(),z.ravel()))
    u=np.concatenate((u,np.roll(u,1,axis=1),np.roll(u,2,axis=1)),axis=0)*4
    a=np.abs(u)
    R=np.column_stack((np.zeros(len(u),dtype=np.int64),u[:,1]+u[:,2],u[:,0]+u[:,2],u[:,0]+u[:,1]))
    # s_i are obtained from these r_i by reflection/translation.
    assert R.max()<=2*M and R.min()>=-2*M
    Ulo=low[a]
    E=ceildiv(int(high[4]),4)
    return R,Ulo,high,E

def center_costs(N,verts):
    R,Ulo,high,E=grid(N)
    w=np.asarray(verts,dtype=np.int64).sum(0)
    lo=R.min(1);hi=R.max(1)
    # A deterministic integer proposal for a center on the 1/(4N) lattice.
    # Even if rounding spoiled discrete convexity, acceptance below is exact.
    def cost(t):
        V=high[np.abs(R-t[:,None])]
        return V[:,0]*w[0]+V[:,1]*w[1]+V[:,2]*w[2]+V[:,3]*w[3]
    while np.any(lo<hi):
        m=(lo+hi)//2
        c0=cost(m);c1=cost(np.minimum(m+1,hi))
        go=(c0>c1)&(lo<hi)
        lo=np.where(go,m+1,lo);hi=np.where(go,hi,m)
    C=high[np.abs(R-lo[:,None])]
    return Ulo,C,E


def alpha_lp(Ulo,C,E,v):
    # Target = upper cost + interpolation allowance, all in exact integer units D*B.
    target=C@np.asarray(v,dtype=np.int64)+D*E
    X=Ulo.astype(float)/B;Y=target.astype(float)/(B*D)
    # Cutting-plane LP. Floating-point results are proposals only.
    active=set(np.argsort(Y)[-12:].tolist())
    for j in range(3):active.add(int(np.argmax(X[:,j]-X[:,(j+1)%3]-X[:,(j+2)%3])))
    opt=None
    for _ in range(32):
        ids=np.fromiter(sorted(active),dtype=np.int64)
        opt=linprog(np.ones(3),A_ub=-X[ids],b_ub=-Y[ids],bounds=(0,None),method='highs')
        if not opt.success:return None,math.inf
        if opt.fun>1+1e-8:return None,opt.fun
        residual=Y-X@opt.x
        i=int(residual.argmax())
        if residual[i]<1e-8:break
        # add a few diverse maximally violated constraints
        old=len(active)
        for j in range(3):
            m=len(Y)//3;ii=j*m+int(residual[j*m:(j+1)*m].argmax());active.add(ii)
        active.add(i)
        if len(active)==old and residual[i]>1e-7:break
    if opt is None:return None,math.inf
    aa=np.maximum(0,np.ceil(opt.x*D).astype(np.int64))
    deficit=int(np.max(target-Ulo@aa))
    if deficit>0:
        # Every grid row has one unit coordinate; add uniform exact slack.
        aa+=ceildiv(deficit,B)
    if int(aa.sum())>D:return None,float(aa.sum())/D
    assert np.all(aa>=0) and np.all(Ulo@aa>=target)
    return aa.tolist(),float(aa.sum())/D


def certify(verts,N):
    Ulo,C,E=center_costs(N,verts)
    A=[];worst=0.
    for v in verts:
        a,m=alpha_lp(Ulo,C,E,v)
        if a is None:return None,m
        A.append(a);worst=max(worst,m)
    return A,worst


def check_leaf(verts,N,A):
    Ulo,C,E=center_costs(N,verts)
    assert len(A)==4
    for v,a in zip(verts,A):
        assert len(v)==4 and sum(v)==D and min(v)>=0
        assert len(a)==3 and min(a)>=0 and sum(a)<=D
        assert np.all(Ulo@np.asarray(a,dtype=np.int64)>=C@np.asarray(v,dtype=np.int64)+D*E)


def weights(x,y,z):
    d=(1-x-2*y-3*z)/4
    w=(d+x+y+z,d+y+z,d+z,d)
    assert sum(w)==1 and all((i*D).denominator==1 for i in w)
    return tuple(int(i*D) for i in w)


def roots(k=F(4,5),s=F(1,10)):
    """Sorted weights min>= (1-k)/4, max<= (1+k)/4, x+2y+z>=s.
    Split x>=z / x<=z, truncate origin of each tetrahedron, 3 tets each."""
    out=[]
    for flip in (False,True):
        V=[(k/3,F(0),F(0)),(F(0),k/2,F(0)),(k/4,F(0),k/4)]
        W=[tuple(t*s/(x+2*y+z) for t in (x,y,z)) for x,y,z in V]
        if flip:
            V=[(z,y,x) for x,y,z in V];W=[(z,y,x) for x,y,z in W]
        v=[weights(*r) for r in V];w=[weights(*r) for r in W]
        out.extend(((w[0],w[1],w[2],v[2]),(w[0],w[1],v[1],v[2]),(w[0],v[0],v[1],v[2])))
    return out


def split(v):
    i,j=max(((i,j) for i in range(4) for j in range(i+1,4)),key=lambda ij:sum((a-b)**2 for a,b in zip(v[ij[0]],v[ij[1]])))
    a,b=v[i],v[j]
    if any((x+y)%2 for x,y in zip(a,b)):return None
    m=tuple((x+y)//2 for x,y in zip(a,b));l=list(v);r=list(v);l[i]=m;r[j]=m
    return tuple(l),tuple(r)


def solve(output,max_nodes=100000,k=F(4,5),s=F(1,10)):
    todo=[(str(i),v,0) for i,v in enumerate(roots(k,s))]
    leaves={};failed=[];nodes=0;t0=time.time();hist={}
    while todo and nodes<max_nodes:
        key,v,depth=todo.pop();nodes+=1
        A=None;chosen=0
        # Try modest resolution first. Very large excess at low resolution usually indicates center mismatch.
        for N in (8,16,32,64,128):
            A,m=certify(v,N)
            if A is not None:chosen=N;break
            if m>1+3.2*(N**(-math.log2(3)))/4+0.003:break
        if A is not None:
            leaves[key]=[chosen,A];hist[chosen]=hist.get(chosen,0)+1
        else:
            sp=split(v)
            if sp is None or depth>=20:
                failed.append((key,v,depth,m));print('FAIL',key,depth,m,flush=True)
            else:
                l,r=sp;todo.append((key+'1',r,depth+1));todo.append((key+'0',l,depth+1))
        if nodes%25==0:
            print(f'nodes {nodes} leaves {len(leaves)} remaining {len(todo)} failed {len(failed)} depth {depth} hist {hist} elapsed {time.time()-t0:.1f}',flush=True)
        if nodes%100==0:
            with open(output+'.progress','w') as f:json.dump(dict(k=str(k),s=str(s),leaves=leaves,todo=todo,failed=failed,nodes=nodes),f,separators=(',',':'))
    data=dict(k=str(k),s=str(s),leaves=leaves,failed=failed,pending=todo,nodes=nodes)
    with open(output,'w') as f:json.dump(data,f,separators=(',',':'))
    print('DONE',nodes,len(leaves),len(failed),len(todo),hist,time.time()-t0,flush=True)
    return data


def verify(path):
    with open(path) as f:d=json.load(f)
    assert not d['failed'] and not d['pending']
    todo=[(str(i),v) for i,v in enumerate(roots(F(d['k']),F(d['s'])))]
    leaves=d['leaves'];seen=set();nodes=0
    while todo:
        key,v=todo.pop();nodes+=1
        if key in leaves:
            N,A=leaves[key];check_leaf(v,N,A);seen.add(key)
        else:
            sp=split(v);assert sp is not None
            l,r=sp;todo.extend(((key+'0',l),(key+'1',r)))
    assert seen==set(leaves) and nodes==d['nodes']
    print('VERIFIED',nodes,len(seen),'leaves')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=['solve','verify']);p.add_argument('path');p.add_argument('--max-nodes',type=int,default=100000);p.add_argument('--k',default='4/5');p.add_argument('--s',default='1/10');a=p.parse_args()
    if a.mode=='solve':solve(a.path,a.max_nodes,F(a.k),F(a.s))
    else:verify(a.path)
