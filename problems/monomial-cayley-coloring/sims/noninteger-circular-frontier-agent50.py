"""Exact replay of a regenerable integer cut certificate; LP only proposes rows."""
import sys, time, math, hashlib
from pathlib import Path
from collections import defaultdict
import numpy as np
F=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2)
S=(-5,-3,-1,1,3,5)
P,Q=509,1483
def norm(v):
    c=[0]*(len(v)+12)
    for i,a in enumerate(v):
        for j,b in enumerate(F): c[i+j]+=a*b
    return sum(map(abs,c))
def orbit(w):
    return [w,w[::-1],tuple(-x for x in w),tuple(-x for x in w[::-1])]
def validcut(v,w):
    return any(v) and Q*abs(sum(a*b for a,b in zip(w,v)))>=P*norm(v)
def safe(v,k):
    return Q*5*sum(map(abs,v))<2**62 and P*k<2**62
def exactdual(A,v,w):
    import sympy as sp
    c=A.T@v
    Z=[i for i,t in enumerate(c) if abs(t)<1e-8]
    B=sp.Matrix(A[:,Z].T.astype('int64').tolist()).nullspace()
    if len(B)==1:
        x=B[0]; D=sp.ilcm(*[t.q for t in x]); z=tuple(int(t*D) for t in x)
        if validcut(z,w): return z
def generate(path):
    from scipy.optimize import linprog
    old={()}; cuts=[]
    for n in range(1,94):
        N=n+12; A=np.zeros((n,N+1))
        for i in range(n): A[i,i:i+13]=F
        B=np.zeros((2*N,N+1)); B[:N,:N]=np.eye(N); B[N:,:N]=-np.eye(N); B[:,-1]=-1
        cost=np.zeros(N+1); cost[-1]=1
        cand={min(orbit(w+(s,))) for w in old for s in S if (w+(s,))[1:] in old}
        C=[]; rhs=[]; new=set(); big=[]; start=time.monotonic()
        for w in sorted(cand):
            if C and np.any(Q*np.abs(np.asarray(C,dtype=np.int64)@np.asarray(w,dtype=np.int64))>=P*np.asarray(rhs,dtype=np.int64)): continue
            res=linprog(cost,A_ub=B,b_ub=np.zeros(2*N),A_eq=A,b_eq=w,bounds=[(None,None)]*N+[(0,None)],method='highs')
            if not res.success: raise RuntimeError(res.message)
            z=None
            if res.fun>=P/Q-1e-10:
                v=res.eqlin.marginals
                for scale in [100,10000,1000000,100000000]:
                    zz=tuple(round(float(x)*scale) for x in v); g=math.gcd(*zz)
                    if g: zz=tuple(x//g for x in zz)
                    if validcut(zz,w): z=zz; break
                if z is None: z=exactdual(A[:,:N],v,w)
            if z is None: new.update(orbit(w))
            else:
                k=norm(z); cuts.append(z)
                if safe(z,k): C.extend([z,z[::-1]]); rhs.extend([k,k])
                else: big.append(z)
        for z in big: new={w for w in new if not validcut(z,w) and not validcut(z[::-1],w)}
        old=new
        path.write_text(''.join(str(len(v))+' '+' '.join(map(str,v))+'\n' for v in cuts))
        print('proposal',n,len(old),'cuts',len(cuts),'seconds',round(time.monotonic()-start,2),flush=True)
        if not old: break
def replay(path):
    C=defaultdict(list); big=defaultdict(list); count=0
    for line in path.read_text().splitlines():
        n,*v=map(int,line.split()); assert len(v)==n and any(v) and 1<=n<=93
        k=norm(v); assert k>0 and k==norm(v[::-1]); count+=1
        target=C if safe(v,k) else big
        target[n].extend([(v,k),(v[::-1],k)])
    print('cuts',count,'large',sum(map(len,big.values()))//2,flush=True)
    old={()}
    for n in range(1,94):
        cand=[w+(s,) for w in old for s in S if (w+(s,))[1:] in old]
        if C[n] and cand:
            A=np.asarray(cand,dtype=np.int64); B=np.asarray([v for v,k in C[n]],dtype=np.int64); rhs=np.asarray([k for v,k in C[n]],dtype=np.int64)
            ok=np.all(Q*np.abs(A@B.T)<P*rhs,axis=1); cand=[v for v,k in zip(cand,ok) if k]
        old={w for w in cand if all(Q*abs(sum(x*y for x,y in zip(w,v)))<P*k for v,k in big[n])}
        print('exact',n,len(old),flush=True)
    assert not old
    print('PASS: no strict winding at length 93')
def witness():
    D=123814784256; H=41847383296
    x=[-11294039314,-12763395949,-37320586900,-13566354774,-603172968,-32292360308,-4722891024,21478403880,-14565342496,34846976048,-16900787264,-13317769312]
    w=[1 if t=='+' else -1 for t in '------++++++---++---++---++++---++---++++++------++++++---++---++++---++---++---++++++------']
    assert len(w)==92 and sum(F)==1
    for i,s in enumerate(w):
        a=D*s-sum(F[j]*x[i+j] for j in range(12))
        assert a%2==0
        x.append(a//2)
    assert len(x)==104 and max(map(abs,x))==H and Q*H<P*D
    assert all(sum(a*b for a,b in zip(F,x[i:i+13]))==D*s for i,s in enumerate(w))
    print('PASS: explicit lower-ratio character at N=103')
if __name__=='__main__':
    path=Path(sys.argv[1] if len(sys.argv)>1 else '/tmp/circular-cuts.txt')
    witness()
    if '--replay' not in sys.argv: generate(path)
    print('sha256',hashlib.sha256(path.read_bytes()).hexdigest())
    replay(path)
