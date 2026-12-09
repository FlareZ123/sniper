"""Exact certificates for A48's fixed-system planar cofinite-period family.
Uses only standard Python and the same-directory scalar integer replay.
Run assertions enabled. Search or floating point is not used.
"""
from fractions import Fraction as Q
from itertools import product
from math import lcm
from check_hk_agent48 import canonical, step_integer, solve, mul

W=(6,8,4,8,1)
r,R=Q(13,50),Q(32,59)
MASK={'A':(23,21,85,64,256),'B':(31,21,85,64,256),
      'C':(31,20,85,64,256),'E':(23,20,85,64,256),'F':(23,21,341,64,256)}
X=((Q(12,59),Q(0)),(Q(20,59),Q(0)),(Q(32,59),Q(0)),(Q(1),Q(0)),(Q(27,25),Q(13,50)))
WORD='BCCCCEAFFFFA'

def mat(m):
    rows=[]
    for mask in MASK[m]:
        num=[W[j]*(bool(mask&(1<<(2*j)))-bool(mask&(1<<(2*j+1)))) for j in range(5)]
        den=sum(W[j]*(bool(mask&(1<<(2*j)))+bool(mask&(1<<(2*j+1)))) for j in range(5))
        rows.append(tuple(Q(t,den) for t in num))
    return tuple(rows)
M={m:mat(m) for m in MASK};A=M['A']

def mv(M,x):
    return tuple(tuple(sum(a*b[k] for a,b in zip(row,x)) for k in range(2)) for row in M)
def dist2(u,v,sign=1):return sum((a-sign*b)**2 for a,b in zip(u,v))
def switch2(x):return dist2(x[0],x[1],-1)
def norm_inf(x,y):return max(abs(a-b) for u,v in zip(x,y) for a,b in zip(u,v))
def determinant(u,v,w):
    return (v[0]-u[0])*(w[1]-u[1])-(v[1]-u[1])*(w[0]-u[0])

def margins(x,m,margin,skip_switch=True):
    for i,j,k in product(range(5),range(5),range(2)):
        if skip_switch and (i,j,k)==(0,1,1):continue
        rr=R if i in (0,2) else r
        d2=dist2(x[i],x[j],(-1)**k)
        if MASK[m][i]&(1<<(2*j+k)):
            assert rr>margin and d2<(rr-margin)**2
        else:assert d2>(rr+margin)**2

def uniform_tail():
    assert mv(A,X)==X and switch2(X)==R**2 and 2*r<R
    for K in M.values():
        assert all(a>=0 for row in K for a in row)
        assert all(sum(row[:3])<=1 and sum(row)<=1 for row in K[:3])
        assert K[3]==(0,0,0,1,0) and K[4]==(0,0,0,0,1)
    norm=max(sum(row[:3]) for row in mul(A,A)[:3]);assert norm==Q(179,234)
    assert 2*norm**59<Q(1,10**6)
    y=X;states=[]
    for m in WORD:
        states.append(y);margins(y,m,Q(1,1000))
        if m=='C':assert switch2(y)<(R-Q(1,200))**2
        if m in 'EAF':assert switch2(y)>(R+Q(1,200))**2
        y=mv(M[m],y)
    Z=y;AZ=mv(A,Z)
    for i,k in product(range(3),range(2)):
        assert Z[i][k]-X[i][k]>Q(1,1000)
        assert Z[i][k]-AZ[i][k]>Q(1,2000)
    assert determinant(states[6][2],states[7][2],states[8][2])>Q(1,3000)
    for _ in range(24):
        margins(y,'A',Q(1,1000));y=mv(A,y)
    assert norm_inf(y,X)<Q(1,1000)
    margins(X,'A',Q(1,100))
    print('PASS planar analytic tail margins, coordinate monotonicity, determinant, contraction for t>=120')


def eye(n):return tuple(tuple(Q(i==j) for j in range(n)) for i in range(n))

def rational_sqrt_interval(lo2,hi2):
    """Find a positive dyadic q with lo2<q*q<hi2, without square roots."""
    assert 0<=lo2<hi2<=16
    low,high=Q(0),Q(4)
    while True:
        q=(low+high)/2; v=q*q
        if lo2<v<hi2:return q
        if v<=lo2:low=q
        else:high=q


def finite_prefix():
    G=eye(5)
    for m in WORD:G=mul(M[m],G)
    P=eye(5);success=[];failed=[];comp=0
    for t in range(120):
        F=mul(P,G)
        K=tuple(tuple(Q(i==j)-F[i][j] for j in range(3)) for i in range(3))
        cols=[solve(K,tuple(sum(F[i][j]*X[j][k] for j in (3,4)) for i in range(3))) for k in range(2)]
        Y=tuple(zip(*cols))+X[3:];Z=mv(G,Y)
        word='A'*t+WORD
        q=Z;lo,hi=Q(0),Q(16);states=[]
        for m in word:
            states.append(q)
            for i,j,k in product(range(5),range(5),range(2)):
                d2=dist2(q[i],q[j],(-1)**k)
                if i not in (0,2):d2*= (R/r)**2
                if MASK[m][i]&(1<<(2*j+k)):lo=max(lo,d2)
                else:hi=min(hi,d2)
            q=mv(M[m],q)
        assert q==Z
        if lo>=hi:
            failed.append(t);P=mul(A,P);continue
        # All comparisons strict at a rational normalized R_p; dilation fixes r,R.
        Rp=rational_sqrt_interval(lo,hi);scale=R/Rp
        z=tuple(tuple(scale*x for x in v) for v in Z)
        d=lcm(*(x.denominator for v in z for x in v));d,v=canonical(d,tuple(tuple(int(x*d) for x in row) for row in z));init=(d,v);seen=set();h=[]
        for m in word:
            assert (d,v) not in seen;seen.add((d,v));h.append(tuple(Q(x,d) for x in v[2]))
            d,v,mask=step_integer(d,v,W,[(32,59),(13,50),(32,59),(13,50),(13,50)])
            assert mask==MASK[m];comp+=50
        assert (d,v)==init
        assert determinant(*h[t+6:t+9])!=0
        success.append(t);P=mul(A,P)
    assert success==list(range(15,120)) and failed==list(range(15)) and comp==414750
    print('success t',success,'failed t',failed,'comparisons',comp)
    return success,failed,comp

if __name__=='__main__':
    uniform_tail();finite_prefix()
