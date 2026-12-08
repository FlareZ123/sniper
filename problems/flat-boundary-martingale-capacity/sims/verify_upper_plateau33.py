#!/usr/bin/env python3
"""Exact A33 upper plateau certificates. The only geometry change from
verify_param_plateau33.py (blob 3802cc81156d14f00755a19f82b881d6c880e625)
is an additional sum-slab cut at the moving T=R-1.
No LP is used for verification.
"""
from fractions import Fraction as Q
from math import comb
from sympy import QQ
from sympy.polys.matrices import DomainMatrix
import base64,gzip,json,sys
from pathlib import Path

def mid(x):return (x[0]+x[1])/2
def C(x):return (x,x)
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def scale(a,b):return (a[0]*b,a[1]*b)
def average(a,b):return scale(add(a,b),Q(1,2))
def mul1(a,b):return (a[0]*b[0],(a[0]*b[1]+a[1]*b[0])/2,a[1]*b[1])
def prod(a,b):
    p,q=len(a)-1,len(b)-1
    return tuple(sum(a[i]*b[k-i]*Q(comb(p,i)*comb(q,k-i),comb(p+q,k)) for i in range(max(0,k-q),min(p,k)+1)) for k in range(p+q+1))
def elev(a,n):
    assert n>=len(a)-1
    return prod(a,(Q(1),)*(n-len(a)+2))
def vadd(a,b):return tuple(x+y for x,y in zip(a,b))
def vsub(a,b):return tuple(x-y for x,y in zip(a,b))
def cmp(a,b):
    d=sub(a,b);m=mid(d)
    if m>0:assert min(d)>=0
    elif m<0:assert max(d)<=0
    else:assert d==(0,0)
    return (m>0)-(m<0)
def le(a,b):return cmp(a,b)<=0
def lt(a,b):return cmp(a,b)<0

def make(A,B,step,extra_I=(),extra_Z=()):
    R=(A,B);T=sub(R,C(Q(1)));zero=C(Q(0));one=C(Q(1));half=C(Q(1,2))
    def uniq(lst,low,high):
        ds={x for x in lst if le(low,x) and le(x,high)}
        out=sorted(ds,key=mid)
        assert all(lt(x,y) for x,y in zip(out,out[1:]))
        return out
    I=uniq([C(i*step) for i in range(int(mid(T)/step)+1)]+[T]+list(extra_I),zero,T)
    Z=uniq([C(i*step) for i in range(int(mid(R)/step)+1)]+[R]+list(extra_Z),zero,R)
    # All projection breakpoints of rectangles cut by sum slabs.
    X=uniq(I+Z+[sub(z,y) for z in Z for y in I]+[add(x,y) for x in I for y in I],zero,R)
    keys=[];cells=[];inds={};verts=[]
    for i,(x0,x1) in enumerate(zip(I,I[1:])):
      for j,(y0,y1) in enumerate(zip(I,I[1:])):
       for k,(z0,z1) in enumerate(zip(Z,Z[1:])):
        if lt(add(x0,y0),z1) and lt(z0,add(x1,y1)):
          inds[i,j,k]=len(keys);keys.append((i,j,k));cells.append((x0,x1,y0,y1,z0,z1))
          pts={(x,y) for x in (x0,x1) for y in (y0,y1)}
          pts|={(x,sub(z,x)) for x in (x0,x1) for z in (z0,z1)}
          pts|={(sub(z,y),y) for y in (y0,y1) for z in (z0,z1)}
          pts=sorted((x,y) for x,y in pts if le(x0,x) and le(x,x1) and le(y0,y) and le(y,y1) and le(z0,add(x,y)) and le(add(x,y),z1))
          assert len(pts)>=3
          verts.append(pts)
    def mass(cell,m,x,p):
        x0,x1,y0,y1,z0,z1=cell
        if m==0:
            if not (lt(x0,p) and lt(p,x1)):return None
            low=(y0,sub(z0,p));high=(y1,sub(z1,p))
            atlow=(y0,sub(z0,x));athigh=(y1,sub(z1,x))
        elif m==1:
            if not (lt(y0,p) and lt(p,y1)):return None
            low=(x0,sub(z0,p));high=(x1,sub(z1,p))
            atlow=(x0,sub(z0,x));athigh=(x1,sub(z1,x))
        else:
            if not (lt(z0,p) and lt(p,z1)):return None
            low=(x0,sub(p,y1));high=(x1,sub(p,y0))
            atlow=(x0,sub(x,y1));athigh=(x1,sub(x,y0))
        il=int(lt(*low));ih=int(lt(high[1],high[0]))
        lo,hi=atlow[il],athigh[ih]
        assert le(atlow[1-il],lo) and le(hi,athigh[1-ih])
        if not lt(low[il],high[ih]):
            assert le(hi,lo)
            return None
        v=sub(hi,lo);assert min(v)>=0
        if m==0:xm,ym=x,average(lo,hi)
        elif m==1:xm,ym=average(lo,hi),x
        else:xm=average(lo,hi);ym=sub(x,xm)
        return [elev(v,2),mul1(v,scale(sub(xm,x0),1/step)),mul1(v,scale(sub(ym,y0),1/step))]
    eqs=[];zeros=(Q(0),)*3
    for xl,xr in zip(X,X[1:]):
      p=average(xl,xr)
      for x in (xl,p,xr):
        H={};L={}
        for k,cell in enumerate(cells):
          h=mass(cell,0,x,p);kk=mass(cell,1,x,p);g=mass(cell,2,x,p)
          for j in range(3):
            if h is not None and h[j]!=zeros:H[3*k+j]=h[j]
            a=vsub(kk[j] if kk is not None else zeros,g[j] if g is not None else zeros)
            if a!=zeros:L[3*k+j]=a
        if lt(p,T):eqs.append((H,'H',x))
        eqs.append((L,'A' if lt(p,half) else 'B' if lt(p,one) else 'C' if lt(p,T) else 'D',x))
    inequalities=[]
    for i,((i0,j,k),cell,pts) in enumerate(zip(keys,cells,verts)):
      l=inds[j,i0,k];x0,x1,y0,y1,z0,z1=cell
      for x,y in pts:
        fx,fy=scale(sub(x,x0),1/step),scale(sub(y,y0),1/step)
        row={3*i:C(Q(1)),3*i+1:fx,3*i+2:fy}
        inequalities.append((row,'lower'))
        if i<=l:
          row2=dict(row)
          for u,v in [(3*l,C(Q(1))),(3*l+1,fy),(3*l+2,fx)]:row2[u]=add(row2.get(u,zero),v)
          inequalities.append((row2,'upper'))
    return keys,eqs,inequalities,X

def rhs(R,tag,x):
    h=(2*R**3-12*R**2+9*R-1)/(6*R-3)
    D=R/2+1+(2*h-1)/(4*R)
    return {'H':Q(1),'A':D-h-2+x,'B':D-3+x,'C':D-1-x,'D':D-(R-1)-1+(x-(R-1))/2}[tag]
def normal(R):return 12*R*(2*R-1)
def rhs_poly(R,tag,x):
    RR=prod(R,R);RRR=prod(RR,R);RRRR=prod(RRR,R)
    N=vsub(tuple(24*t for t in RR),tuple(12*t for t in elev(R,2)))
    D=vadd(vsub(tuple(16*t for t in RRR),tuple(6*t for t in elev(RR,3))),(Q(1),)*4)
    h=tuple(4*t for t in vsub(vadd(vsub(tuple(2*t for t in RRRR),tuple(12*t for t in elev(RRR,4))),tuple(9*t for t in elev(RR,4))),elev(R,4)))
    assert min(N)>0
    if tag=='H':return elev(N,4)
    p=(Q(0),)*5
    if tag=='A':p=vsub(p,h);mult=vsub(x,C(Q(2)))
    elif tag=='B':mult=vsub(x,C(Q(3)))
    elif tag=='C':mult=tuple(-t for t in add(x,C(Q(1))))
    elif tag=='D':mult=add(tuple(-t for t in R),scale(sub(x,sub(R,C(Q(1)))),Q(1,2)))
    else:raise ValueError(tag)
    p=vadd(p,elev(D,4));p=vadd(p,elev(prod(N,mult),4))
    assert p[0]==normal(R[0])*rhs(R[0],tag,x[0]) and p[4]==normal(R[1])*rhs(R[1],tag,x[1])
    return p

def build(A,B,step,n,extra_I=(),extra_Z=()):
    keys,eqs,ineqs,X=make(A,B,step,extra_I,extra_Z);nv=3*len(keys)*(n+1);R=(A,B);norm=normal(mid(R))
    EQ=[];rhs_eq=[]
    for row,tag,x in eqs:
      y=elev(rhs_poly(R,tag,x),n+2)
      for k in range(n+3):
        out={}
        for j,a in row.items():
          for i in range(max(0,k-2),min(n,k)+1):
            c=a[k-i]*Q(comb(n,i)*comb(2,k-i),comb(n+2,k))
            if c:out[j*(n+1)+i]=c
        EQ.append(out);rhs_eq.append(y[k]/norm)
    UB=[];rhs_ub=[];N=elev(rhs_poly(R,'H',C(Q(0))),n+1)
    for row,tag in ineqs:
      for k in range(n+2):
        out={}
        for j,a in row.items():
          for i in range(max(0,k-1),min(n,k)+1):
            v=a[k-i]*Q(comb(n,i),comb(n+1,k))
            if v:out[j*(n+1)+i]=v*(1 if tag=='upper' else -1)
        UB.append(out);rhs_ub.append(N[k]/norm if tag=='upper' else Q(0))
    print('geometry:',len(keys),'cells,',len(X),'knots,',len(eqs),'marginal traces,',len(ineqs),'vertex tests')
    return nv,EQ,rhs_eq,UB,rhs_ub


def build_point(R,step,extra_I=(),extra_Z=()):
    keys,eqs,ineqs,X=make(R,R,step,extra_I,extra_Z);nv=3*len(keys)
    EQ=[{j:a[0] for j,a in row.items() if a[0]} for row,tag,x in eqs];b=[rhs(R,tag,x[0]) for row,tag,x in eqs]
    UB=[{j:a[0]*(1 if tag=='upper' else -1) for j,a in row.items() if a[0]} for row,tag in ineqs];d=[Q(tag=='upper') for row,tag in ineqs]
    print('geometry:',len(keys),'cells,',len(X),'knots,',len(eqs),'marginal traces,',len(ineqs),'vertex tests',flush=True)
    return nv,EQ,b,UB,d

def selected(cert,n,EQ,UB):
    assert (n,len(EQ),len(UB))==(cert['n'],cert['eq'],cert['ub'])
    bits=gzip.decompress(base64.b64decode(cert['mask']))
    assert len(bits)==(len(UB)+7)//8
    active=[i for i in range(len(UB)) if bits[i//8] & (1<<(i%8))]
    assert len(active)==cert['active']
    return active

def rational(cert):
    A,B=map(Q,cert['interval'])
    n,EQ,b,UB,d=build(A,B,Q(1,2),4,extra_Z=((A-1,B-1),))
    active=selected(cert,n,EQ,UB)
    q=lambda x:QQ(x.numerator,x.denominator)
    rows=EQ+[UB[i] for i in active];right=b+[d[i] for i in active]
    M=DomainMatrix({i:{**{j:q(v) for j,v in row.items() if v},**({n:q(r)} if r else {})} for i,(row,r) in enumerate(zip(rows,right))},(len(rows),n+1),QQ)
    rr,piv=M.rref(method='GJ');assert tuple(piv)==tuple(range(n))
    dd=rr.to_dod();v=[]
    for i in range(n):
        assert set(dd[i])<={i,n} and dd[i][i]==1
        x=dd[i].get(n,QQ.zero);v.append(Q(int(x.numerator),int(x.denominator)))
    assert all(sum(a*v[j] for j,a in row.items())==r for row,r in zip(EQ,b))
    assert all(sum(a*v[j] for j,a in row.items())<=r for row,r in zip(UB,d))
    print('PASS:',A,B,n,'rational coefficients;',len(EQ),'Bernstein equalities;',len(UB),'Bernstein inequalities',flush=True)

def algebraic(cert):
    from plateau_cutoff_field33 import K,R,eliminate,reconstruct,verify
    if cert['interval']:
        A=K(Q(63,10));B=R
        n,EQ,b,UB,d=build(A,B,Q(1,2),4,extra_Z=((A-1,B-1),))
    else:
        n,EQ,b,UB,d=build_point(R,Q(1,2),extra_Z=(C(R-1),))
    active=selected(cert,n,EQ,UB)
    piv=eliminate(list(zip(EQ,b))+[(UB[i],d[i]) for i in active],n)
    xx=reconstruct(piv,n,cert['free'])
    verify(list(zip(EQ,b)),list(zip(UB,d)),xx)
    print('PASS: algebraic',cert['interval'],n,'coefficients;',len(EQ),'equalities;',len(UB),'inequalities',flush=True)

if __name__=='__main__':
    data=json.loads(Path(__file__).with_name('upper_plateau_certificates33.json').read_text())
    for cert in data['rational']:rational(cert)
    for cert in data['algebraic']:algebraic(cert)
