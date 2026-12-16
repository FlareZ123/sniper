"""Exact coefficient interpolation from Haar projection pairs, and RR stress test.
All coefficient tensors are rational. Floats are used only for candidate discovery;
verify any putative counterexample with exact integer/rational Sturm counts.
"""
from functools import lru_cache
from math import comb, factorial
import argparse, json, os
import sympy as sp
import numpy as np
x,u=sp.symbols('x u')

@lru_cache(None)
def kernel(m,a,b,group):
    n=m+1
    lam=lambda j:j*(j+a+b+1)
    Q=sp.Poly(u**2-(1+2*x)*u+x*x,u)
    total=sp.Poly(0,x,domain=sp.QQ)
    for j in range(m+1):
        P=sp.Poly(sp.jacobi(j,b,a,2*u-1),u,domain=sp.QQ)
        prod=sp.Poly(sp.resultant(Q.as_expr(),P.as_expr(),u),x,domain=sp.QQ)
        norm=sp.Rational(factorial(j+a)*factorial(j+b),(2*j+a+b+1)*factorial(j)*factorial(j+a+b))
        total+=(lam(n)-lam(j) if group=='O' else 1)*prod/norm
    return total.monic()

@lru_cache(None)
def proj(d,r,s,group):
    if r>s:return proj(d,s,r,group)
    m=min(r,s,d-r,d-s)
    n2=max(0,r+s-d);n0=d-2*m-n2
    return sp.Poly(x**n0*(x-2)**n2,x,domain=sp.QQ)*(kernel(m,abs(r-s),abs(d-r-s),group) if m else sp.Poly(1,x,domain=sp.QQ))

def B(k,r,l):
    return comb(r,l)*comb(r-l,k-2*l) if r>=l and r-l>=k-2*l else 0

@lru_cache(None)
def tensor(d,k,group):
    q=k//2+1;rs=list(range(k-q+1,k+1))
    M=sp.Matrix([[B(k,r,l) for l in range(q)] for r in rs]);I=M.inv()
    V=sp.Matrix(q,q,lambda i,j: (-1)**k*proj(d,rs[i],rs[j],group).nth(d-k))
    assert V==V.T
    C=I*V*I.T
    assert C==C.T and M*C*M.T==V
    return C

@lru_cache(None)
def tensors(d,group):return [tensor(d,k,group) for k in range(d+1)]

def mono(a,d=None):
    """m_l^{(k)} coefficient of t^(k-2l)s^l in prod_i(1+a_i t+a_i^2 s)."""
    if d is None:d=len(a)
    out={(0,0):1}
    for z in a:
        nxt=dict(out)
        for (i,j),v in out.items():
            if i+2*j+1<=d:nxt[i+1,j]=nxt.get((i+1,j),0)+z*v
            if i+2*j+2<=d:nxt[i,j+1]=nxt.get((i,j+1),0)+z*z*v
        out=nxt
    return [[out.get((k-2*l,l),0) for l in range(k//2+1)] for k in range(d+1)]

def exact_poly(a,b,group):
    d=len(a); assert len(b)==d
    ma,mb=mono(a),mono(b)
    return sp.Poly.from_list([(-1)**k*(sp.Matrix([ma[k]])*tensor(d,k,group)*sp.Matrix(mb[k]))[0] for k in range(d+1)],x,domain=sp.QQ)

def float_mono(A):
    # input shape (batch,d); output shape (d+1,batch, q)
    batch,d=A.shape;q=d//2+1
    M=np.zeros((d+1,q,batch));M[0,0,:]=1
    for a in A.T:
        N=M.copy();N[1:]+=M[:-1]*a;N[2:,1:]+=M[:-2,:-1]*a*a;M=N
    return M

def float_coefs(A,B,T):
    d=A.shape[1];ma,mb=float_mono(A),float_mono(B)
    return np.array([(-1)**k*np.einsum('ib,ij,jb->b',ma[k,:len(t)],t,mb[k,:len(t)]) for k,t in enumerate(T)]).T

def float_roots(C):
    d=C.shape[1]-1;C=C[:,1:]
    M=np.zeros((C.shape[0],d,d));M[:,0,:]=-C
    for j in range(1,d):M[:,j,j-1]=1
    return np.linalg.eigvals(M)

def verify(a,b,group):
    p=exact_poly(a,b,group); sqf=p.sqf_list()[1]
    real=sum(q.count_roots(-sp.oo,sp.oo)*e for q,e in sqf)
    return real,p

def stress(d,group,batches,batch,seed):
    rng=np.random.default_rng(seed)
    TT=tensors(d,group);T=[np.array(t,dtype=float) for t in TT]
    # check simple rank specialization for each degree
    for r in range(d+1):
        a=[1]*r+[0]*(d-r)
        for s in range(d+1):
            b=[1]*s+[0]*(d-s)
            if exact_poly(a,b,group)!=proj(d,r,s,group):raise AssertionError((d,r,s))
    print('projection specialization exact check OK',d,group,flush=True)
    best=0;bad=0;untrusted=0
    for i in range(batches):
        # sample broad sparse/clustered spectra, round to integer grid for certifiable findings
        sig=10**rng.uniform(-1,0.8,(batch,1))
        A=np.exp(np.clip(rng.normal(size=(batch,d))*sig,-8,8))
        B=np.exp(np.clip(rng.normal(size=(batch,d))*sig,-8,8))*rng.choice([-1,1],(batch,d))
        A*=rng.random((batch,d))>rng.uniform(0,0.7,(batch,1));B*=rng.random((batch,d))>rng.uniform(0,0.7,(batch,1))
        A=np.rint(A/np.maximum(np.max(abs(A),axis=1,keepdims=True),1e-20)*10000).astype(int)
        B=np.rint(B/np.maximum(np.max(abs(B),axis=1,keepdims=True),1e-20)*10000).astype(int)
        # additional discrete clusters / shifted indefinite B
        if i%4==1:
            A=rng.choice([0,1,2,3,5],(batch,d));B=rng.integers(-6,7,(batch,d))
        if i%4==2:
            A=rng.choice([0,1,2,100,101],(batch,d));B=rng.integers(-100,101,(batch,d))
        if i%4==3:
            A=rng.integers(10,101,(batch,d));B=rng.choice([-100,-99,-1,0,1,99,100],(batch,d))
        ascale=np.maximum(np.max(abs(A),axis=1,keepdims=True),1);bscale=np.maximum(np.max(abs(B),axis=1,keepdims=True),1)
        C=float_coefs(A/ascale,B/bscale,T)
        R=float_roots(C);errs=np.max(abs(R.imag),axis=1)
        best=max(best,float(max(errs)))
        inds=np.argsort(errs)[::-1]
        for j in inds[:min(4,batch)]:
            if errs[j]<1e-7:break
            # repeated roots at 0 or near-coincident roots can be false positives
            aa=A[j].tolist();bb=B[j].tolist();real,p=verify(aa,bb,group);bad+=1
            if real<d:
                print('CERTIFIED COUNTEREXAMPLE',d,group,aa,bb,'real',real,'poly',p.as_expr(),flush=True)
                print('factorization',p.factor_list(),flush=True)
                return True
            untrusted+=1
        if i%50==0:print('search',d,group,'tested',(i+1)*batch,'worst float imaginary',best,'Sturm false alarms',untrusted,flush=True)
    print('no certified failures',d,group,batches*batch,'max float imaginary',best,'Sturm false alarms',untrusted,flush=True)
    return False

def main():
    p=argparse.ArgumentParser();p.add_argument('--d',type=int,default=5);p.add_argument('--group',choices=['U','O'],default='O');p.add_argument('--batches',type=int,default=100);p.add_argument('--batch',type=int,default=1000);p.add_argument('--seed',type=int,default=135);p.add_argument('--print-tensor',action='store_true');args=p.parse_args()
    if args.print_tensor:
        for k,T in enumerate(tensors(args.d,args.group)):print(k,T)
    else:stress(args.d,args.group,args.batches,args.batch,args.seed)
if __name__=='__main__':main()
