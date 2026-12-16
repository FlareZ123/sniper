"""All-offset sharp five-prime phase law, reusing the checked enumeration.
Run from sims with Python3/numpy/scipy/g++/OpenMP:
    python phase2310_offset44.py /tmp/phase2310-offset-replay
    python phase2310_offset44.py witness  # solver-free endpoints only
No -O (Python) or -DNDEBUG (C++): assertions are proof obligations.
"""
import phase2310_sharp44 as H
from phase2310_sharp44 import A, M, N, S, C0, HERE, Fraction
import math, json, gzip, sys
import numpy as np
from scipy.optimize import linprog


def affine_bound(T,row):
    """Certified upper bound on 21*C+U, conditional on C>=C0/S."""
    b=list(map(int,row[:11]));q=np.asarray(row[11:],dtype=np.int64)
    v=4*q+np.arange(105)%2*2-1-2*sum(np.array(T[a][b[a]][4],dtype=np.int64) for a in range(11))
    k,rhs,bb=A.data(T,b,v)
    obj=np.r_[np.zeros(M),-1.,-21.]
    r=linprog(obj,A_ub=A.Aub,b_ub=bb,A_eq=A.Aeq,b_eq=rhs,
              bounds=[(-N,N)]*M+[(0,1),(0,N)],method='highs-ds')
    assert r.success,r.message
    def bound(lam,mu,D):
        residual,B=A.dual(bb,rhs,lam,mu,21*D)
        residual[M]+=D;BS=B*S
        for j,x in enumerate(residual[:M]):
            t=T[j%11][b[j%11]];BS+=x*(t[3][j%105] if x>=0 else t[2][j%105])
        ul=max(T[a][b[a]][6] for a in range(11));uh=min(T[a][b[a]][7] for a in range(11));BS+=residual[M]*(uh if residual[M]>=0 else ul)+max(residual[-1]*C0,residual[-1]*N*S)
        return Fraction(BS,D*S)
    lam,mu=H.proposal(r,10**8);ub=bound(lam,mu,10**8)
    if ub>20576:
        for den in (10000,100000,1000000,10000000):
            l=[Fraction(max(0,-float(x))).limit_denominator(den) for x in r.ineqlin.marginals]
            m=[Fraction(-float(x)).limit_denominator(den) for x in r.eqlin.marginals]
            D=math.lcm(*(x.denominator for x in l),*(x.denominator for x in m))
            ub=bound([int(x*D) for x in l],[int(x*D) for x in m],D)
            if ub<=20576:break
    assert ub<=20576,(list(row),ub)
    return ub


def endpoint_lifts(w,k,U):
    D=w['D'];Cn=w['Cnum'];Un=w['Unum'];z=w['znum']
    assert isinstance(D,int) and D>0 and Un==U*D and 21*Cn+Un==20576*D
    assert len(k)==len(z)==M and all(type(t)==int for t in k+z)
    a=[0]*N
    for j in range(M):
        s=D*(M+2*j+N*k[j])+Un;t=(-1)**j*z[j]
        a[j]=s+t;a[j+M]=s-t
    assert all(Cn<=x<=2*D*N-Cn for x in a)
    K=[]
    for p in (2,3,5,7,11):
        for i in range(N//p):
            q,r=divmod(sum(a[j] for j in range(i,N,N//p))-2*D*(p*i+M*(p-1))-p*Un,2*D*N)
            assert r==0
            K.append(q)
    print('ENDPOINT',U,'D',D,'C',Fraction(Cn,D),'cycle lifts',len(K),'boxes',len(a),flush=True)
    return K


def endpoints():
    x=json.loads(gzip.open(HERE/'phase2310_witness44.json.gz','rt').read())
    y=json.loads(gzip.open(HERE/'phase2310_endpoint1_44.json.gz','rt').read())
    assert endpoint_lifts(x,x['k'],0)==endpoint_lifts(y,x['k'],1)
    print('ALL 2927 INTEGER LIFTS IDENTICAL; AFFINE INTERPOLATION VALID',flush=True)
    assert 21*Fraction(C0,S)+1<20576


def main(work):
    endpoints()
    # Reuse the entire original checked enumeration.  Replace its final-bound
    # callback by a stronger weighted objective: U>=0 implies C<=(21C+U)/21.
    # H.main still checks the earlier maximum and all file/count obligations.
    def checked(T,row):
        ub=affine_bound(T,row)
        print('WEIGHTED DUAL UPPER',ub,flush=True)
        return ub/21
    H.final_bound=checked
    H.main(work)
    print('EXACT OFFSET LAW: 21*C+U <= 20576; both endpoints attain equality',flush=True)

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='witness':endpoints()
    else:main(sys.argv[1] if len(sys.argv)>1 else '/tmp/phase2310-offset-replay')
