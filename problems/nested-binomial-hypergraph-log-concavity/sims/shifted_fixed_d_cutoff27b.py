#!/usr/bin/env python3
"""General corrected-mode exact uniform edge/start certificate for fixed d.
Proof of tail, transport and gap estimates in companion manuscript.
The A15 dyadic interval primitives are used only for exact interval arithmetic.
"""
from fractions import Fraction as Q
from math import comb,isqrt,ceil,factorial
import argparse
import shifted_d5_cutoff15 as C
from wkb_constants27b import node,transport,stirling,small_gaps,lohi_cos,lohi_sin,falling,params
from gap27 import polynomial_pair,positive as poly_positive

# Each entry: edge node count, analytic correction order.
BASE_CONFIG={7:(20,5),8:(24,5),9:(27,5),10:(33,5),11:(36,5),12:(43,5)}
CONFIG={13:(28,5),14:(32,5),15:(35,5),16:(37,7),17:(41,7)}
G0=Q(11,5);STARTTOL=Q(1,100)
N0=512

def size_plan(d,J,A):
    V,a=node(d,J);vmax=Q(ceil(V));amax=vmax
    vbound=vmax/(1-amax/256);bmax=vbound/256;assert bmax<Q(1,2)
    E=d*(vbound-vmax)+d*vbound*vbound/(512*(1-bmax))
    cl,_=lohi_cos(d)
    # Lower powers: crude absolute torus bound |s/epsilon|<=|v|.
    Elow=max(Q(0),vmax*((d-1)/(1-amax/256)/(1-bmax)-d*cl))
    Emode=E+(d-1)*bmax/(1-bmax)+Q(d-1,2)*amax/(256-amax)
    der=((1+Q(d-2,256))/(1-bmax))**(d-1)
    pref=d*(Q(44,7)*vmax)**ceil(Q(d-1,2))
    inv=(1+bmax)**(d-1)*sum((1+bmax)**i for i in range(d))/d
    inv*= (1+Q(d-1,2)*(1+amax/256)/(d*V))**(d-1)/(1-Q(1,256))**(d-1)
    # e^a<=2^(ceil(1.5a)); ln2>2/3. Include all falling powers and
    # projected mismatch inequalities, amp/50 and target mode.
    vmin=V/(1+amax/256)
    abound=sum(abs(w)*Q(1,256)**(j-i)*(vbound if j>=0 else vmin)**j for (i,j),w in A.items())
    assert abound<2
    const=8*pref*(factorial(d)+der*inv+1)
    ebits=ceil(Q(3,2)*max(E,Elow,Emode))+ceil(const).bit_length()
    P=ebits+80;B=max(768,4*P+256)
    # N-tail on circle, before normalization; multiply by falling sum
    # or inverse and then by <2 from truncated Taylor evaluation.
    target=Q(1,2**(100+ceil(4*(factorial(d)+inv)).bit_length()))
    term=Q(1);n=0
    while True:
        n+=1;term*=(vbound*Q(256+n-1,256*n))**d
        ratio=(vbound*Q(256+n,256*(n+1)))**d*Q(n+1,n)**(d-1)
        if ratio<Q(1,2) and 2*(d*n)**(d-1)*term<target:break
        assert n<2000
    print('Taylor plan',d,'P',P,'bits',B,'nmax',n-1,'Cauchy exponent',float(max(E,Elow,Emode)),flush=True)
    return P,B,n-1

def configure(d,J,A):
    global D,P,B,TERMS,S,Z,ONE,CZ,CO,rat,add,sub,mulq,mul,div,sqrt
    D=d;P,B,TERMS=size_plan(d,J,A)
    C.D,C.N0,C.J,C.P,C.B=D,N0,J,P,B
    C.S=1<<B;C.Z=(0,0);C.ONE=(C.S,C.S);C.CZ=(C.Z,C.Z);C.CO=(C.ONE,C.Z)
    C.TAIL=1<<(B-78);C.DEN=[comb(P,j) for j in range(P+1)]
    C.PI=C.sub(C.mulq(C.atan_inv(5),16),C.mulq(C.atan_inv(239),4))
    C.COS,C.SIN=C.trig(C.mulq(C.PI,1,D))
    S,Z,ONE,CZ,CO=C.S,C.Z,C.ONE,C.CZ,C.CO
    rat,add,sub,mulq,mul,div,sqrt=C.rat,C.add,C.sub,C.mulq,C.mul,C.div,C.sqrt

def expi(a):
    assert 0<=a[0]
    L=max(512,ceil(Q(2*a[1],S))+32);t=s=ONE
    for n in range(1,L+1):t=mulq(mul(t,a),1,n);s=add(s,t)
    return(s[0],s[1]+2*mulq(mul(t,a),1,L+1)[1])

def f_series(v,a,k,derivs):
    term=C.scalar(ONE);out=[C.scalar(ONE)]+[C.zero() for _ in range(derivs)]
    for n in range(1,TERMS+1):
        sh=D-k
        if sh*n>P:break
        for _ in range(k):term=C.linmul(term,Q(n-1,N0))
        for _ in range(D):term=C.lindiv(term,a/N0)
        fac=-v**D/Q(n**k*N0**sh)
        term=[Z]*sh+[mulq(c,fac) for c in term[:P+1-sh]]
        out[0]=[add(x,y) for x,y in zip(out[0],term)]
        m=1
        for l in range(1,derivs+1):
            m*=D*n-l+1
            out[l]=[add(x,mulq(y,m)) for x,y in zip(out[l],term)]
    for l in range(1,derivs+1):
        for _ in range(l):out[l]=C.linmul(out[l],a/N0)
        out[l]=[mulq(c,(D*v)**(-l)) for c in out[l]]
    return out

def magnitude(v):
    b=mulq(C.PI,2*v);p=Q(D-1,2);den=sqrt(rat(D))
    for _ in range(int(p)):den=mul(den,b)
    if p.denominator==2:den=mul(den,sqrt(b))
    return div(expi(mulq(C.COS,D*v)),den)

def mode(v,a,j):
    om=(C.COS,C.SIN);ap=(rat(a/N0),Z);c=C.cs(ap,C.cq(om,v/N0))
    ac=[CO];cc=[CO]
    for _ in range(P+1):ac.append(C.cm(ac[-1],ap));cc.append(C.cm(cc[-1],c))
    logd=[CZ]
    for i in range(1,P+1):
        logd.append(C.ca(C.ca(C.cq(C.cs(cc[i+1],ac[i+1]),-D*N0*(-1)**i,i+1),C.cq(C.cs(cc[i],ac[i]),(D-1)*(-1)**(i+1),i)),C.cq(ac[i],(D-1)*(-1)**(i+1),2*i)))
    phase=sub(mulq(C.SIN,D*v),mulq(C.PI,Q(D-1,2*D)+j));c0=C.trig(phase)
    if j%2:c0=C.cn(c0)
    L=C.exps(logd,c0);amp=[z[0] for z in C.exps([(z[0],Z) for z in logd],CO)]
    return amp,L

def mode_amplitude(v,a,L,A):
    om=(C.COS,C.SIN);ombar=(C.COS,C.neg(C.SIN));out=[CZ]*(P+1)
    for (i,j),w in A.items():
        q=j-i;assert q>=0
        if q>P:continue
        re=[x[0] for x in L];im=[x[1] for x in L]
        fun=C.lindiv if j>=0 else C.linmul
        for _ in range(abs(j)):re=fun(re,a/N0);im=fun(im,a/N0)
        z=C.cq(C.cp(om if j>=0 else ombar,abs(j)),w*v**j/N0**q)
        for k in range(P+1-q):out[k+q]=C.ca(out[k+q],C.cm(z,(re[k],im[k])))
    return out

def project(v,a,f,M):
    # Inverse triangular/diagonal part, followed by exact Mobius-Fourier rows.
    p=Q(D-1,2);Y=[[div(x,M) for x in row] for row in f];Zs=[]
    for l in range(D):
        z=C.zero()
        for m in range(l+1):
            q=l-m;t=Y[m][:]
            for _ in range(q):t=C.linmul(t,a/N0)
            c=comb(l,m)*falling(p,q)/(D*v)**q
            z=[add(x,mulq(y,c)) for x,y in zip(z,t)]
        for u in range(l):z=C.lindiv(z,Q(u-D+1,D*N0))
        Zs.append(z)
    # Precompute real coefficients for every ell, since only omega^(-ell) varies by row.
    T=[]
    for ell in range(D):
        z=C.zero()
        for l in range(ell,D):
            q=l-ell;t=Zs[l][:]
            for _ in range(q):t=C.lindiv(t,a/N0)
            t=[Z]*q+[mulq(x,Q(comb(D-1-ell,q),D)*(v/N0)**q) for x in t[:P+1-q]]
            z=[add(x,y) for x,y in zip(z,t)]
        T.append(z)
    om=(C.COS,C.SIN);out=[]
    for j in range((D+1)//2):
        w=C.cp(om,2*j+1);wbar=(w[0],C.neg(w[1]));z=[CZ]*(P+1);pw=CO
        for ell in range(D):
            z=[C.ca(x,(mul(y,pw[0]),mul(y,pw[1]))) for x,y in zip(z,T[ell])]
            pw=C.cm(pw,wbar)
        c=C.cs((rat(a/N0),Z),C.cq(w,v/N0))
        for _ in range(D-1):z=[z[0]]+[C.ca(z[i],C.cm(z[i-1],c)) for i in range(1,P+1)]
        re=[x[0] for x in z];im=[x[1] for x in z]
        for _ in range(D-1):re=C.lindiv(re,a/N0);im=C.lindiv(im,a/N0)
        out.append(list(zip(re,im)))
    return out

def main():
    ap=argparse.ArgumentParser();ap.add_argument('d',type=int);ap.add_argument('--first',type=int,default=1);ap.add_argument('--last',type=int);ap.add_argument('--constants-only',action='store_true');args=ap.parse_args()
    d=args.d;J,order=CONFIG[d];last=args.last or J
    res=transport(d,J,N0,order,True,g0=G0,starttol=STARTTOL);assert res['err']<Q(17,10) and res['lower']<Q(1,20)
    starts={4:34,5:44,6:60,**{k:ceil(node(k,j)[0]) for k,(j,o) in (BASE_CONFIG|CONFIG).items()}}
    assert small_gaps(d,starts,g0=G0)
    for k in range(3,d):
        g=G0+Q(2,5)*(d-1-k)
        assert poly_positive(polynomial_pair(d,k,g))[0],(d,k,g)
    if args.constants_only:
        configure(d,J,res['A']);return
    assert 1<=args.first<=last<=J
    cfs=stirling(d)
    for j in range(args.first,last+1):
        configure(d,j,res['A'] if j==J else {(0,0):Q(1)})
        v,a=node(d,j);assert 0<a<res['V'] and 0<v<=res['V']
        f=f_series(v,a,d,d-1 if j==J else 0);M=magnitude(v);assert M[0]>S
        h=f[0][:]
        for k in range(1,d):h=[add(x,mulq(y,cfs[k])) for x,y in zip(h,f_series(v,a,k,0)[0])]
        C.positive([mulq(div(x,M),(-1)**j) for x in h],f'd {d} edge {j}')
        if j==J:
            amp,L=mode(v,a,j);L=mode_amplitude(v,a,L,res['A']);U=project(v,a,f,M)
            for i,row in enumerate(U):
                delta=[C.cs(x,y) for x,y in zip(row,L)] if i==0 else row
                for c in [0,1]:
                    for sign in [-1,1]:C.positive([add(mulq(x,STARTTOL),mulq(y[c],sign)) for x,y in zip(amp,delta)],f'd {d} projected mismatch {i} {c} {sign}')
    print('CERTIFICATE PASS',d,args.first,last,flush=True)
if __name__=='__main__':main()
