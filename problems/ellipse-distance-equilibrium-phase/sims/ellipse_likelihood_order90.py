#!/usr/bin/env python3
"""Certify strict TP2 of the signed ellipse density in aspect and z=cos(2t).
Uses exact rational intervals from ellipse_angular_order90.py (imported as its problem-local module).
"""
import ellipse_angular_order90 as a
from ellipse_angular_order90 import F, box, add, sub, mul, scale, hullabs, up, require, Z, S, comb
import sys
# Tuned for the smaller normalized determinant margin; all inherited tests rerun.
a.RHO=F(4,5);a.I=40;a.J=120;a.M=72;a.N=60;a.P=7
rho=a.RHO;N=a.N;P=a.P

def poly_hull(poly):
    e=sum(map(hullabs,poly[1:]));return (poly[0][0]-e,poly[0][1]+e)
def norm(p):return F(hullabs(poly_hull(p)),S)
def derivx(p,d):return [scale(p[i],F(i)/d) for i in range(1,len(p))]
def derivz(bern):
    m=len(bern)-1
    return [[scale(sub(v,u),F(m,2)) for u,v in zip(bern[i],bern[i+1])] for i in range(m)]
def product_diff(B,C,D,E):
    # B,C and D,E have equal respective z-degrees; preserve determinant cancellation
    m=len(B)-1;n=len(C)-1;p=len(B[0])+len(C[0])-2
    out=[[Z]*(p+1) for _ in range(m+n+1)]
    # B*C-D*E; each parameter coefficient uses integer outward products.
    for i in range(m+1):
        for j in range(n+1):
            c=F(comb(m,i)*comb(n,j),comb(m+n,i+j))
            row=[Z]*(p+1)
            for k,b in enumerate(B[i]):
                for l,v in enumerate(C[j]):row[k+l]=add(row[k+l],mul(b,v))
            for k,d in enumerate(D[i]):
                for l,e in enumerate(E[j]):row[k+l]=sub(row[k+l],mul(d,e))
            out[i+j]=[add(x,scale(y,c)) for x,y in zip(out[i+j],row)]
    return out

def check_cell(l,r):
    c=(l+r)/2;d=(r-l)/2;require(d>0 and 0<=l<r<=a.RMAX)
    q=a.q_models(c,d,P);margin=a.row_check([a.poly_box(q,k) for k in range(len(q))],r)
    H=a.solve_poly(q,N,P);res,resd=a.poly_residual(q,c,d,H,P)
    e=10*res;ed=10*(resd/d+a.derivative_bound(r)*e)
    # h, h_r, h_z, h_rz approximations, plus uniform infinite-series errors.
    m=N;table=a.bern_table(m);B=[[box(1)]+[Z]*P for _ in range(m+1)]
    for i,h in enumerate(H,1):
        for j,bb in enumerate(table[i]):
            for k,y in enumerate(h):B[j][k]=add(B[j][k],box(2*bb*y))
    D=[derivx(b,d) for b in B];E=derivz(B);C=derivz(D)
    # Use elementary Chebyshev coefficient norms, not huge Bernstein coefficients.
    M0=1+2*sum(sum(map(abs,h)) for h in H)
    Mr=2*sum(sum(k*abs(y)/d for k,y in enumerate(h)) for h in H)
    Mz=2*sum(i*i*sum(map(abs,h)) for i,h in enumerate(H,1))
    Mrz=2*sum(i*i*sum(k*abs(y)/d for k,y in enumerate(h)) for i,h in enumerate(H,1))
    E0=2*e*rho/(1-rho);Er=2*ed*rho/(1-rho)
    Ez=2*e*rho*(1+rho)/(1-rho)**3;Erz=2*ed*rho*(1+rho)/(1-rho)**3
    error=M0*Erz+Mrz*E0+E0*Erz+Mr*Ez+Mz*Er+Er*Ez
    out=product_diff(B,C,D,E)
    # enclosure after full determinant cancellation, then exact spatial subdivision
    leaves,lower=a.bern_positive([poly_hull(row) for row in out],error)
    print(str(l),str(r),'leaves',leaves,'lower',float(lower),'Ed',float(ed),'deterr',float(error),'margin',float(margin),flush=True)
    return lower
if __name__=='__main__':
    a.high_rows();count=int(sys.argv[1]) if len(sys.argv)>1 else 180
    start=int(sys.argv[2]) if len(sys.argv)>2 else 0;stop=int(sys.argv[3]) if len(sys.argv)>3 else count
    require(count>0 and 0<=start<stop<=count)
    low=min(check_cell(a.RMAX*i/count,a.RMAX*(i+1)/count) for i in range(start,stop))
    print('PASS',start,stop,count,'min',float(low),flush=True)
