"""Exact bounds for the fixed-321-occurrence amplitude growth constant.
Run next to occ321.py. SciPy constructs an upper-bound potential; all
certificate inequalities are then checked with unbounded Python integers.
Neither the theorem nor the numerical bound trusts floating point arithmetic.
"""
from collections import defaultdict
from fractions import Fraction

# Queue states retain recent ages of every arc EXCEPT the oldest.  The
# oldest's age is immaterial: it can never incur positive closure rank.
def states(H,L):
    return [(0,0,0)]+[(h,a,b) for h in range(1,H+1) for a in range(1<<L)
        for b in range(a,1<<L) if a.bit_count()<h and b.bit_count()<h]

def advance(a,L): return (a<<1)&((1<<L)-1)
def canon(h,a,b): return (h,min(a,b),max(a,b))
def openq(h,a): return a|1 if h else 0

def close(h,a,L):
    ages=[L]*(h-a.bit_count())+[i for i in range(L-1,-1,-1) if a>>i&1]
    for q,age in enumerate(ages):
        b=a^(1<<age) if age<L else a
        if q==0 and h-1==a.bit_count() and a:
            # After FIFO deletion the oldest recorded recent arc becomes oldest.
            b^=1<<(a.bit_length()-1)
        yield advance(b,L),q*max(h,q+age+1)

def moves(s,L):
    h,a,b=s;aa,bb=advance(a,L),advance(b,L)
    yield canon(h+1,openq(h,aa),openq(h,bb)),0
    yield canon(h,aa,bb),h*h
    if h:
        A=list(close(h,a,L));B=list(close(h,b,L))
        for u,c in A:
            for v,d in B: yield canon(h-1,u,v),c+d
        for u,c in A: yield canon(h,openq(h-1,u),bb),c
        for v,d in B: yield canon(h,aa,openq(h-1,v)),d

def lower():
    from occ321 import clusters
    R=12;p,q=5000,15951
    v=[1000000000,1214565988,1254633502,1262001866,1263370122,
       1263624048,1263670779,1263679146,1263680539,1263680737,
       1263680757,1263680758]
    K=clusters(R);W=[0]*R;den=4**R*q**R
    for j in range(1,R+1):
        for (a,b,l),c in K[j].items():
            W[a-1]+=c*4**(R-l)*p**j*q**(R-j)*v[b-1]
    slacks=[sum(2*(2*min(a,b)+1)*W[b-1] for b in range(1,R+1))-den*v[a-1]
            for a in range(1,R+1)]
    assert min(slacks)>0
    print('LOWER verified',Fraction(q,p),'all',R,'coordinates strictly positive')
    return Fraction(q,p)

def tail(H,y):
    eps=8*y**(H+1)/(1-y)**2
    assert H>=1 and 0<eps<1 and y**(H+1)<=Fraction(1,8)
    return (1-eps*y)/(1-eps)

def construct(H,L,y,S,index,R):
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.sparse.linalg import bicgstab
    n=len(S);rows=[];cols=[];vals=[];rhs=np.zeros(n);yf=float(y)
    for i,s in enumerate(S):
        rows.append(i);cols.append(i);vals.append(4.)
        costs=defaultdict(float)
        for t,c in moves(s,L):
            if t[0]>H:rhs[i]+=float(R)
            else:costs[index[t]]+=yf**c
        for j,v in costs.items():rows.append(i);cols.append(j);vals.append(-v)
    mat=coo_matrix((vals,(rows,cols)),shape=(n,n)).tocsr()
    f,info=bicgstab(mat,rhs+1e-6,rtol=1e-11,maxiter=3000)
    if info!=0: raise RuntimeError('numerical construction failed; not a certificate')
    return [int(round(float(x)*10**10)) for x in f]

def verify(H,L,y,S,index,R,f):
    p,q=y.numerator,y.denominator;scale=10**10
    assert len(f)==len(S) and min(f)>0
    assert all(v<=scale for v,s in zip(f,S) if s[0]==H)
    # q*(q+d) in code uses rank q; here q is the weight denominator.
    maxcost=max(H*H,2*(H-1)*max(H,H+L))
    den=q**maxcost
    w=[p**c*q**(maxcost-c) for c in range(maxcost+1)]
    least=None
    for i,s in enumerate(S):
        slack=4*f[i]*den*R.denominator
        for t,c in moves(s,L):
            if t[0]>H:slack-=w[c]*scale*R.numerator
            else:slack-=w[c]*f[index[t]]*R.denominator
        assert slack>0,(s,'certificate failure')
        least=slack if least is None else min(least,slack)
    assert least>0
    print('UPPER verified',1/y,'all',len(S),'coordinates strictly positive')
    return 1/y

def upper():
    H,L=9,8;y=Fraction(3133,10000);S=states(H,L);index={s:i for i,s in enumerate(S)};R=tail(H,y)
    f=construct(H,L,y,S,index,R)
    return verify(H,L,y,S,index,R,f)

if __name__=='__main__':
    lo=lower();hi=upper();assert lo<hi
    print('Certified interval:',float(lo),float(hi))
