#!/usr/bin/env python3
"""Agent23: sharper complex disks and local forcing-error enclosure for Finch Q1.
Requires exact A16 dependencies, scipy/numpy/mpmath and >=64-bit longdouble.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
import energy_gap_agent16 as a16
import free_boundary_agent16 as fb
from free_boundary_agent16 import I,rat,ar,exact,bound,K,H,r,L,F,np,z,u,w,N,Q,DEL,cheb,val,geom,T,BT,R,tail,REL
from bisect import bisect_right

# Complex bounds on |z-m| <= 9m/10.  In physical variables
# B(P(p),q) = C(p,q)/(r+p)^2,
# C=(3-4*r*q+7*q*q)*p*p+(-2*r+4*q+2*r*q*q)*p+1+q*q.
# Direct roots have Re<=0; reflected roots are conjugate and |root|>=1/r.
# C's discriminant equals 16 times the discriminant of B(p,q).
lo=F(1732,1000); hi=F(1733,1000); h=F(268,1000); c=F(9,10)
assert lo*lo<3<hi*hi and 2-lo<=h
assert c*h/(1/hi-h)<F(4,5)
assert (1+c*h)**3/(1-c)**3<2048
assert (1+c)**2*(1+c*h/(lo-h))**2/((1-c*h)**3*(1-c)**3)<16384
assert (1+F(4,5))**4/((1-c*h)**3*(1-F(4,5))**3)<16384
# Real ratio-2 cell lower ratio, as in A16.
assert (F(1,4)*F(3,4)**2)/(F(5,4)**3*F(3,2)**5)>F(1,128)
# D, DV and Dw analytic bounds using V=2+2(1+H*p)/sqrt(1+p^2).
pmax=(1+c)*h
assert 1-pmax*pmax>F(86,100)**2
assert 2*h/(1-pmax*pmax)<1
assert 2+2*(1+h*pmax)/F(86,100)<5
assert (1+pmax)/F(86,100)<2
rho=F(26,5)
assert (rho+1/rho)/6<c
assert 1+2048*F(5,8)*2<2600
bound(fb.leb,F(18,5))
a16.RHO=rho
a16.REL2=1280*16384*rho**(-49)/(1-1/rho)+128*16384*DEL*2**60/(1-3/rho)
a16.OBS=12*2600*rho**(-32)/(1-1/rho)
a16.QERR2=10*rho**(-49)/(1-1/rho)+DEL*2**60/(1-3/rho)
assert a16.REL2<F(1,10**24)
A=a16.A; B=a16.B; EPS=a16.EPS
cos15=a16.cos15; sin15=a16.sin15

def positive_refine(pos):
    p=list(pos)
    # Replace the factor 5 multiplying the weighted nodal error by 18/5.
    # Retain the old interpolation-tail term.
    p[7]=p[7]*rat(F(18,25))+rat(F(7,25)*F(8,3)*F(6,5)*F(1600,7**N))
    return tuple(p)

def signed_refine(sg):
    s=list(sg)
    interior=s[4]*rat(F(18,25))+rat(F(7,25)*4*a16.OBS)
    endpoint=rat(F(8,3))*rat(EPS).sqrt()*623
    s[4]=I(max(interior.a,endpoint.a),max(interior.b,endpoint.b))
    return tuple(s)

def normalize(y,wy,e,quad):
    p=H*y; root=(1+p.sq()).sqrt(); D=2*H/(1+p.sq()); V=2+2*(1+H*p)/root; W=(cos15+sin15*p)/root
    # On real interval D<27/50, V<=6, W<=1.
    Bd=(wy*D).sum().widen(quad+rat(F(27,25))*e)
    Vd=(wy*D*V).sum().widen(5*quad+rat(F(162,25))*e)
    Wd=(wy*D*W).sum().widen(2*quad+rat(F(27,25))*e)
    k=8-Vd; C=1/(3*k+6*Bd); atom=C*k; E=atom+8*C
    assert C.a>0 and atom.a>0
    return C,atom,E,6*C*Wd

def forcing(pos):
    c,cs,x,y,W,hy,wy,e,phi,ss=pos; aa=rat(A)
    mids=[F(2*j+1,16) for j in range(8)]; rad=F(1,16)
    t=ar([m+rad*v for m in mids for v in z]); vals=[]
    for i in range(0,len(t.a),32):
        tt=t[i:i+32]; vals.append((1-(K(aa*tt[:,None],y[None,:])*wy[None,:]).sum())/(1+(H*aa*tt).sq()).p32())
    vv=I(np.concatenate([v.a for v in vals]).reshape(8,N),np.concatenate([v.b for v in vals]).reshape(8,N))
    cp=vv.mid()@BT.mid().T
    vv0=val(cp,cheb(ar(z))); mx=np.max((vv0-vv).absmax(),axis=1)
    # For each t-cell, interval-box integration of K(At,y)/sqrt(y).
    # Subdivide t and y independently; positivity of the integrand is used.
    ys=geom(A,F(21,20)); yl=ar(ys[:-1]); yr=ar(ys[1:]); yi=I(yl.a,yr.b); yw=2*(yr.sqrt()-yl.sqrt())
    tl=ar([A*F(i,128) for i in range(128)]); tr=ar([A*F(i+1,128) for i in range(128)]); ti=I(tl.a,tr.b)
    rows=(K(ti[:,None],yi[None,:])*yw[None,:]).sum()
    row_hi=[max(exact(v) for v in rows.b[16*j:16*(j+1)]) for j in range(8)]
    assert max(row_hi)<50
    # On gap disks radius 1/2 A16's 5000 bound still applies.  The
    # interpolation factor 1+Lambda times 2 is below 10, Lambda<3.6.
    obs=F(10)*5000*F(14)**(-N)/(1-F(1,14))
    perr=[]
    for j in range(8):
        err=rat(F(18,5))*(rat(exact(mx[j]))+rat(15*REL))+rat(obs)+rat(row_hi[j])*e
        perr.append(exact(err.b))
    ps=[]
    for row in cp:
        pp=[F(0)]*N
        for k,cc in enumerate(row):
            cc=exact(cc)
            for i,v in enumerate(T[k]): pp[i]+=cc*v
        ps.append(pp)
    polys=[None]*8; mass=moment=F(0)
    for j in range(7,-1,-1):
        p=ps[j]; m=mids[j]; b=rad; f=[F(0)]*(N+2)
        f[0]=b*b*sum(p[k]/(k+2) for k in range(N))+moment-m*mass
        f[1]=-b*b*sum(p[k]/(k+1) for k in range(N))-b*mass
        for k in range(N): f[k+2]=b*b*p[k]/((k+1)*(k+2))
        polys[j]=f
        mp0=sum(2*p[k]/(k+1) for k in range(0,N,2)); mp1=sum(2*p[k]/(k+2) for k in range(1,N,2))
        moment+=b*m*mp0+b*b*mp1; mass+=b*mp0
    norms=[sum(abs(a) for a in p) for p in polys]; assert max(norms)<1
    print('localized forcing row bounds', [float(x) for x in row_hi], flush=True)
    print('localized P errors',[float(x) for x in perr],flush=True)
    return polys,norms,perr

def Ferror(v,perr):
    total=F(0)
    for j,e in enumerate(perr):
        a=max(v,F(j,8)); b=F(j+1,8)
        if a<b: total+=e*((b-v)**2-(a-v)**2)/2
    return total

def main():
    fb.schur(); p0=fb.end(A); pu=fb.end(B); assert p0[8].b<0<pu[8].a
    pos=positive_refine(p0); c,cs,x,y,W,hy,wy,e,phi,ss=pos
    strip=rat(B-A); first=rat(exact(ss.b[0]))+37*e; hd=rat(F(8,3))*45*first*strip
    assert np.min((I(c[:,0])-I(abs(c[:,1:])).sum()).a)>fb.up(37*(e+hd).b)
    Cp,ap,Ep,Wp=normalize(y,wy,e,rat(a16.QERR1))
    sg=signed_refine(a16.signed()); cs,es=sg[1],sg[4]
    Cs,ass,Es,Ws=normalize(sg[2],sg[3],es,rat(a16.QERR2))
    print('refined density bounds',e,es,'C positive',Cp,'C signed',Cs,'W diff',Wp-Ws,flush=True)
    polys,norms,perr=forcing(pos)
    phi_poly=sum((-1)**k*p for k,p in enumerate(polys[0])); phi1=rat(phi_poly).widen(rat(Ferror(F(0),perr)))
    phi=I(max(phi.a,phi1.a),min(phi.b,phi1.b)); assert phi.a<=phi.b<0
    bcoef=-8*Cp*H.sq()*rat(A).sq()*phi/cos15
    J=a16.integrate(sg,polys,norms,I(0))
    # |F-F_poly|(v)<=Ferror(v) is nonincreasing. Bound its product
    # with |h_s| on each common cell, integrating the singular weight exactly.
    bounds=sorted(set([v for v in cs if v<A]+[A*j/8 for j in range(1,9)]))
    err=2*es*rat(EPS).sqrt()*rat(Ferror(F(0),perr))
    for l,u0 in zip(bounds,bounds[1:]):
        i=bisect_right(cs,l)-1
        mass=rat(u0-l)*rat(exact(sg[5].b[i]))+2*es*(rat(u0).sqrt()-rat(l).sqrt())
        err+=mass*rat(Ferror(l/A,perr))
    J=J.widen(err)
    print('localized Phi',phi,'b',bcoef,'forcing error',err,'refined J',J,flush=True)
    trial=bcoef*(Wp-Ws)-96*Cp*Cs*H.sq()*H*rat(A).sq()*J
    tv=100*(hd+first*strip); opt=2*I(0,bcoef.absmax())*tv
    result=trial-I(0,opt.b)
    print('PASS refined gap',result,'TV',tv,'optimality correction',opt,flush=True)
    assert F('6.08990627737e-18')<exact(result.a)<=exact(result.b)<F('6.08990627758e-18')
    assert F('6.089906277463e-18')<exact(result.a)<=exact(result.b)<F('6.089906277485e-18')
    print('exact endpoints',exact(result.a),exact(result.b),flush=True)
if __name__=='__main__': main()
