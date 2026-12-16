#!/usr/bin/env python3
"""Exact all-weight five-circuit obstruction. Python standard library only.

Rebuild the polarization equations and the six interval x simplex Bernstein
certificates from scratch. No stored floating-point inputs, LP, or fitted data.
Variables of every polynomial are (u,x,y,z). See the companion proof.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, prod
from functools import lru_cache

ZERO = (0,0,0,0)

class P(dict):
    def __init__(self, value=0):
        if isinstance(value, P):
            super().__init__(value)
        elif isinstance(value, dict):
            super().__init__((m,Q(v)) for m,v in value.items() if v)
        else:
            super().__init__({ZERO:Q(value)} if value else {})
    def __add__(a,b):
        b=P(b); r=dict(a)
        for m,v in b.items(): r[m]=r.get(m,0)+v
        return P(r)
    __radd__=__add__
    def __neg__(a): return P({m:-v for m,v in a.items()})
    def __sub__(a,b): return a+-P(b)
    def __rsub__(a,b): return P(b)+-a
    def __mul__(a,b):
        if not isinstance(b, dict):
            return P({m:v*b for m,v in a.items()})
        b=P(b); r={}
        for m,v in a.items():
            for n,w in b.items():
                k=tuple(i+j for i,j in zip(m,n)); r[k]=r.get(k,0)+v*w
        return P(r)
    __rmul__=__mul__
    def __truediv__(a,b): return P({m:v/Q(b) for m,v in a.items()})
    def __pow__(a,n):
        r=P(1)
        for _ in range(n):r=r*a
        return r
    def remove_u2(a):
        assert all(m[0]>=2 for m in a)
        return P({(m[0]-2,*m[1:]):v for m,v in a.items()})

def var(i): return P({tuple(int(i==j) for j in range(4)):1})

def solve(rows,rhs):
    """Full-column-rank exact linear system, arbitrary polynomial RHS."""
    M=[list(map(Q,row)) for row in rows]; b=list(map(P,rhs)); n=len(M[0]); m=len(M)
    for i in range(n):
        j=next(j for j in range(i,m) if M[j][i])
        M[i],M[j]=M[j],M[i]; b[i],b[j]=b[j],b[i]
        v=M[i][i]; M[i]=[x/v for x in M[i]];b[i]=b[i]/v
        for j in range(m):
            if j==i or not M[j][i]:continue
            v=M[j][i];M[j]=[x-v*y for x,y in zip(M[j],M[i])];b[j]=b[j]-v*b[i]
    assert all(M[i][j]==(i==j) for i in range(m) for j in range(n))
    assert not any(b[n:]), 'inconsistent residual equations'
    return b[:n]

def unit(n,k,a=1):return [Q(a) if j==k else Q(0) for j in range(n)]
def va(a,b):return [x+y for x,y in zip(a,b)]
def vs(a,b):return [x-y for x,y in zip(a,b)]
def vm(a,k):return [x*k for x in a]

I=tuple(range(5)); J=I[:4]
pairs4=list(combinations(J,2))
triples=list(combinations(I,3))
xkeys=[(i,j,k) for i in I for j,k in combinations([a for a in I if a!=i],2)]
xi={k:j for j,k in enumerate(xkeys)}; ci={k:j for j,k in enumerate(triples)}
def xkey(i,j,k): return (i,*sorted((j,k)))
def ckey(i,j,k): return tuple(sorted((i,j,k)))

def certificate(edge):
    u,x,y,z=(var(i) for i in range(4))
    d=[P(0),x/3,x/3+y/2,x/3+y/2+z]; ds=sum(d); L=1+d[3]
    c=[L-u*a for a in d]+[u]; a=[v*v for v in c]
    R=3+ds*ds-4*sum(v*v for v in d)
    e={p:(R if p==edge else P(0)) for p in pairs4}
    B={(i,j):-2*c[i]*c[j]+u*u*e[i,j] for i,j in pairs4}
    for i in J:
        B[i,4]=2*u*c[i]*(4*d[i]-ds)-u*u*sum(e[p] for p in pairs4 if i in p)
    def b(i,j):return 6*a[i] if i==j else B[tuple(sorted((i,j)))]
    assert all(not sum(b(i,j) for j in I) for i in I)

    # X_i(j,k)=T(w_i^4,w_j,w_k)/a_i.
    def xu(i,j,k):return unit(30,xi[xkey(i,j,k)])
    @lru_cache(maxsize=None)
    def yrow(i,j,k):
        return va(vm(xu(i,j,k),-1),vm(va(xu(j,i,k),xu(k,i,j)),Q(1,2)))
    @lru_cache(maxsize=None)
    def yconst(i,j,k):return (a[j]*b(i,k)+a[k]*b(i,j))/60
    rows=[]; rhs=[]
    for i in I:
        K=[j for j in I if j!=i]
        for j in K:
            row=[Q(0)]*30
            for k in K:
                if k!=j:row=va(row,xu(i,j,k))
            rows.append(row);rhs.append(a[i]*(a[j]/15-b(i,j)/6))
        j,k,l,m=K
        for pair1,pair2 in [((j,l),(k,m)),((j,m),(k,l))]:
            p,q=pair1; v,w=pair2
            rows.append(vs(va(yrow(i,j,k),yrow(i,l,m)),va(yrow(i,p,q),yrow(i,v,w))))
            rhs.append(-yconst(i,j,k)-yconst(i,l,m)+yconst(i,p,q)+yconst(i,v,w))
    xx=dict(zip(xkeys,solve(rows,rhs)))
    @lru_cache(maxsize=None)
    def X(i,j,k):return xx[xkey(i,j,k)]
    @lru_cache(maxsize=None)
    def Y(i,j,k):return -X(i,j,k)+(X(j,i,k)+X(k,i,j))/2+yconst(i,j,k)
    @lru_cache(maxsize=None)
    def E(i,j,k,l):
        m=next(v for v in I if v not in (i,j,k,l))
        return (Y(i,j,k)+Y(i,j,l)-Y(i,j,m))/2
    for i,j,k in xkeys:
        l,m=[v for v in I if v not in (i,j,k)]
        assert E(i,j,k,l)+E(i,j,k,m)==Y(i,j,k)
    @lru_cache(maxsize=None)
    def U(i,j,k):return -a[i]*a[j]*b(i,k)/60-a[i]*X(j,i,k)/2

    # C_{ijk}=T(w_i^2,w_j^2,w_k^2). Affine expressions in ten unknowns.
    @lru_cache(maxsize=None)
    def cv(i,j,k):return unit(10,ci[ckey(i,j,k)])
    @lru_cache(maxsize=None)
    def Drow(i,j,k,l):
        m=next(v for v in I if v not in (i,j,k,l))
        return vm(vs(cv(i,j,m),va(cv(i,j,k),cv(i,j,l))),Q(1,2))
    @lru_cache(maxsize=None)
    def s0(i,j,k):return -U(i,j,k)-U(j,i,k)
    @lru_cache(maxsize=None)
    def D0(i,j,k,l):
        m=next(v for v in I if v not in (i,j,k,l))
        return (s0(i,j,k)+s0(i,j,l)-s0(i,j,m))/2
    @lru_cache(maxsize=None)
    def Frow(i,j,k,l):return vm(va(va(Drow(i,j,k,l),Drow(i,k,j,l)),Drow(i,l,j,k)),-1)
    @lru_cache(maxsize=None)
    def F0(i,j,k,l):return -a[i]*E(i,j,k,l)-D0(i,j,k,l)-D0(i,k,j,l)-D0(i,l,j,k)
    rows=[];rhs=[];totalrow=[Q(0)]*10;total0=P(0)
    for i in I:
        ts=list(combinations([v for v in I if v!=i],3)); j,k,l=ts[0]
        fr=Frow(i,j,k,l);f0=F0(i,j,k,l)
        totalrow=va(totalrow,fr);total0=total0+f0
        for t in ts[1:]:
            rows.append(vs(Frow(i,*t),fr));rhs.append(f0-F0(i,*t))
    rows.append(totalrow);rhs.append(-total0)
    cc=solve(rows,rhs)
    @lru_cache(maxsize=None)
    def C(i,j,k):return cc[ci[ckey(i,j,k)]]
    @lru_cache(maxsize=None)
    def D(i,j,k,l):return D0(i,j,k,l)+sum(v*p for v,p in zip(Drow(i,j,k,l),cc))

    # N_ij = a_i*a_j*T((v_i+v_j)^4,(w_k-w_l)^2), k,l the complement in J.
    S=P(0)
    for i,j in pairs4:
        k,l=[v for v in J if v not in (i,j)]
        S+=-2*a[i]*a[j]*(a[k]+a[l])/15-2*(a[j]*X(i,k,l)+a[i]*X(j,k,l))
        S+=6*(C(i,j,k)+C(i,j,l)-2*D(i,j,k,l))
        S-=c[i]*c[j]*(2*(a[k]+a[l])*b(i,j)/15+4*(X(k,i,j)+X(l,i,j))+8*(E(i,j,k,l)+E(j,i,k,l)))
    poly=S.remove_u2()
    assert all(m[0]<=4 and sum(m[1:])<=6 for m in poly)
    return poly

def compositions(n,k):
    if k==1:yield (n,);return
    for i in range(n+1):
        for tail in compositions(n-i,k-1):yield (i,*tail)

def bernstein(poly):
    """Tensor Bernstein degrees 4 (interval), 6 (3-simplex)."""
    out=[]
    for i in range(5):
        for j in compositions(6,4):
            val=Q(0)
            for m,co in poly.items():
                if m[0]>i or any(m[k+1]>j[k] for k in range(3)):continue
                h=sum(m[1:]);num=prod(comb(j[k],m[k+1]) for k in range(3))
                den=comb(6,h)*comb(h,m[1])*comb(h-m[1],m[2])
                val+=co*Q(comb(i,m[0]),comb(4,m[0]))*Q(num,den)
            out.append(val)
    assert len(out)==420 and max(out)<0
    return out

def main():
    maxima=[]
    for edge in pairs4:
        poly=certificate(edge); vals=bernstein(poly);maxima.append(max(vals))
        print(edge, 'monomials',len(poly),'Bernstein coefficients',len(vals),'max',max(vals),flush=True)
    assert maxima==list(map(Q,['-11/5','-11/5','-11/5','-1463/675','-1463/675','-19/9']))
    print('PASS: 6 exact symbolic systems, 2520 strictly negative rational Bernstein coefficients.')

if __name__=='__main__':main()
