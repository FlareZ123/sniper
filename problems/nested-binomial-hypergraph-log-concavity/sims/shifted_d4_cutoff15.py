#!/usr/bin/env python3
"""Exact interval certificate for d=4, even t>=256. Python stdlib only.
All polynomial coefficients enclose Taylor coefficients in x=256/(t+1).
Analytic truncation and transport bounds are in the accompanying manuscript.
"""
from fractions import Fraction as Q
from math import comb, isqrt, factorial
import argparse
P=176
B=768
S=1<<B
Z=(0,0); ONE=(S,S)

def rat(a,b=1):
    if isinstance(a,Q): a,b=a.numerator,a.denominator
    assert b>0
    return (a*S//b,-(-a*S//b))
def add(a,b):return(a[0]+b[0],a[1]+b[1])
def neg(a):return(-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def mulq(a,n,d=1):
    if isinstance(n,Q):n,d=n.numerator,n.denominator
    assert d>0
    if n<0:return mulq(neg(a),-n,d)
    return(a[0]*n//d,-(-a[1]*n//d))
def mul(a,b):
    c=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]);return(min(c)//S,-(-max(c)//S))
def div(a,b):
    assert b[0]>0
    return mul(a,(S*S//b[1],-(-S*S//b[0])))
def sqrt(a):
    assert a[0]>=0
    return(isqrt(a[0]*S),isqrt(a[1]*S)+1)
def absmax(a):return max(abs(a[0]),abs(a[1]))
def inflate(a,r):return(a[0]-r,a[1]+r)

def atan_inv(n):
    s=Z
    for k in range(320):s=add(s,rat((-1)**k,(2*k+1)*n**(2*k+1)))
    return inflate(s,rat(1,641*n**641)[1])
PI=sub(mulq(atan_inv(5),16),mulq(atan_inv(239),4))
SQ2=sqrt(rat(2)); INV2=div(ONE,SQ2)

def expi(a):
    assert 0<=a[0] and a[1]<100*S
    t=s=ONE
    for n in range(1,513):t=mulq(mul(t,a),1,n);s=add(s,t)
    return(s[0],s[1]+2*mulq(mul(t,a),1,513)[1])

def trig(a):
    assert absmax(a)<S
    x2=mul(a,a);c=ct=ONE;si=st=a
    for k in range(1,80):
        ct=mulq(mul(ct,x2),-1,(2*k-1)*2*k); c=add(c,ct)
        st=mulq(mul(st,x2),-1,2*k*(2*k+1)); si=add(si,st)
    return (inflate(c,absmax(ct)),inflate(si,absmax(st)))

def node(j):
    v=Q(11107*j+4165,10000); a=Q(7071,10000)*v-Q(3,4)
    return v,a

def zero():return [Z]*(P+1)
def scalar(a):return [a]+[Z]*P

def linmul(p,k): # multiply by 1+k*x, rational k
    return [p[0]]+[add(p[i],mulq(p[i-1],k)) for i in range(1,P+1)]
def lindiv(p,k):
    q=[p[0]]
    for i in range(1,P+1):q.append(sub(p[i],mulq(q[-1],k)))
    return q

def f_series(v,a,k,derivs):
    # T_n=(-v^4)^n epsilon^((4-k)n) prod(1+j epsilon)^k/(n!)^k,
    # with v=V/(1+a epsilon) and x=256 epsilon.
    term=scalar(ONE); out=[scalar(ONE)]+[zero() for _ in range(derivs)]
    for n in range(1,231):
        sh=4-k
        if sh*n>P:break
        for _ in range(k):term=linmul(term,Q(n-1,256))
        for _ in range(4):term=lindiv(term,a/256)
        fac=-v**4/Q(n**k*256**sh)
        term=[Z]*sh+[mulq(c,fac) for c in term[:P+1-sh]]
        out[0]=[add(x,y) for x,y in zip(out[0],term)]
        m=1
        for l in range(1,derivs+1):
            m*=4*n-l+1
            out[l]=[add(x,mulq(y,m)) for x,y in zip(out[l],term)]
    for l in range(1,derivs+1):
        for _ in range(l):out[l]=linmul(out[l],a/256)
        out[l]=[mulq(c,(4*v)**(-l)) for c in out[l]]
    return out

# complex interval and series arithmetic, used only at the transport node.
CZ=(Z,Z); CO=(ONE,Z)
def ca(a,b):return(add(a[0],b[0]),add(a[1],b[1]))
def cn(a):return(neg(a[0]),neg(a[1]))
def cs(a,b):return ca(a,cn(b))
def cm(a,b):return(sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0])))
def cq(a,n,d=1):return(mulq(a[0],n,d),mulq(a[1],n,d))
def cp(a,n):
    out=CO
    for _ in range(n):out=cm(out,a)
    return out

def polycm(a,b):
    out=[CZ]*(P+1)
    ia=[(i,x) for i,x in enumerate(a) if x!=CZ];ib=[(i,x) for i,x in enumerate(b) if x!=CZ]
    for i,x in ia:
        for j,y in ib:
            if i+j>P:break
            out[i+j]=ca(out[i+j],cm(x,y))
    return out

def exps(d,constant):
    assert d[0]==CZ
    e=[constant];kd=[cq(x,i) for i,x in enumerate(d)]
    for n in range(1,P+1):
        v=CZ
        for k in range(1,n+1):v=ca(v,cm(kd[k],e[n-k]))
        e.append(cq(v,1,n))
    return e

def powseries(a,n):
    r=[CO]+[CZ]*P
    for _ in range(n):r=polycm(r,a)
    return r

def modes(v,a,j):
    om=(INV2,INV2); ap=(rat(a/256),Z); c=cs(ap,cq(om,v/256))
    ac=[CO]; cc=[CO]
    for _ in range(P+1):ac.append(cm(ac[-1],ap));cc.append(cm(cc[-1],c))
    # L/M_inf(V) = exp(i Phi_inf) exp(D(x)).
    d=[CZ]
    for i in range(1,P+1):
        d.append(ca(ca(cq(cs(cc[i+1],ac[i+1]),-1024*(-1)**i,i+1),cq(cs(cc[i],ac[i]),3*(-1)**(i+1),i)),cq(ac[i],3*(-1)**(i+1),2*i)))
    phase=sub(mulq(INV2,4*v),mulq(PI,Q(3,8)+j))
    c0=trig(phase)
    if j%2:c0=cn(c0)
    L=exps(d,c0)
    amp=exps([(z[0],Z) for z in d],CO)
    # mu = omega (1+ap*x)/(1+c*x), tau=(1+ap*x)/(4V)
    mu=[om]
    for i in range(1,P+1):mu.append(cm(om,cq(cs(cc[i],cm(ap,cc[i-1])),(-1)**i)))
    tau=[(rat(1/(4*v)),Z),(rat(a/(1024*v)),Z)]+[CZ]*(P-1)
    vs=[]
    for l in range(4):
        V=[CZ]*(P+1)
        for k in range(l+1):
            ak=[CO]+[CZ]*P
            for u in range(k):ak=polycm(ak,[CO,(rat(Q(u-3,1024)),Z)]+[CZ]*(P-1))
            term=polycm(polycm(ak,powseries(mu,k)),powseries(tau,l-k))
            factor=Q(comb(l,k)*(-1)**(l-k))
            for i in range(l-k):factor*=Q(3,2)+i
            V=[ca(x,cq(y,factor)) for x,y in zip(V,term)]
        vs.append([mulq(z[0],2) for z in polycm(L,V)])
    return [z[0] for z in amp],vs

# Exact Taylor -> Bernstein and bisection. The analytic tail in the
# manuscript is at most 2^-49 (includes the series tail after n=230).
TAIL=1<<(B-49)
DEN=[comb(P,j) for j in range(P+1)]
def bern(p):
    out=[]
    for i in range(P+1):
        y=Z
        for j in range(i+1):y=add(y,mulq(p[j],comb(i,j),DEN[j]))
        out.append(y)
    return out

def bisect(b):
    l=[b[0]];r=[b[-1]]
    while len(b)>1:
        b=[mulq(add(x,y),1,2) for x,y in zip(b,b[1:])];l.append(b[0]);r.append(b[-1])
    return l,r[::-1]

def positive(p,label):
    work=[(bern(p),0)];minlo=None;maxdepth=0
    while work:
        b,d=work.pop();lo=min(x[0] for x in b)
        if lo>TAIL:
            minlo=lo if minlo is None else min(minlo,lo);maxdepth=max(maxdepth,d);continue
        if d>=10:raise AssertionError((label,'unproved Bernstein positivity',d,lo/S,max(x[1] for x in b)/S))
        l,r=bisect(b);work.extend([(l,d+1),(r,d+1)])
    print(label,'PASS lower dyadic',minlo>> (B-40),'*2^-40 depth',maxdepth,flush=True)

def check_constants():
    # elementary arithmetic used in the analytic tail, transport, lower powers.
    term=Q(1)
    for n in range(1,232):term*= (42*Q(128+n-1,128*n))**4
    assert 2*(4*231)**3*term < Q(1,2**128)
    assert (42*Q(128+231,128*232))**4*Q(232,231)**3 < Q(1,2)
    assert Q(34)/(1-Q(24,128))<42
    assert Q(34)*Q(24,128)/(1-Q(24,128))<8
    assert Q(4)*8+2*Q(42)**2/128/(1-Q(42,128))<74
    # C4 residual, with a3>0.99; transport and lower-power constants.
    assert Q(7,2)*Q(5,2)*(40+Q(70,30)+Q(30,900))/(64*Q(99,100))<6
    assert Q(3,2)*Q(1,32)**2*(1+Q(32,31))<Q(3,1000)
    assert Q(1,2)*(Q(7,5)-1)+Q(3,2)*(Q(7,5)-Q(17,16))>Q(7,10)
    # exp(.2)<1.222 and 4(1.1 exp(.2)-1)<1.38.
    assert expi(rat(1,5))[1]<rat(1222,1000)[0]
    assert 4*(Q(11,10)*Q(1222,1000)-1)<Q(138,100)
    assert expi(rat(39,2))[0]>200_000_000*S
    assert 77*90*30*6<Q(1,100)*200_000_000
    for j in range(1,31):
        v,a=node(j);assert Q(3,2)<v<34 and 0<a<24
    v,a=node(30);assert v/(1+a/256)>30 and v/(256+a)<Q(13,100)
    print('analytic scalar bounds PASS',flush=True)

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--first',type=int,default=1);parser.add_argument('--last',type=int,default=30);args=parser.parse_args()
    check_constants()
    for j in range(args.first,args.last+1):
        v,a=node(j);d=3 if j==30 else 0
        f=f_series(v,a,4,d)
        # M_inf(V)=exp(2 sqrt(2) V)/(2(2 pi V)^(3/2)).
        b=mulq(PI,2*v);M=div(expi(mulq(SQ2,2*v)),mulq(mul(b,sqrt(b)),2))
        assert M[0]>S
        h=f[0][:]
        for k,c in [(3,-6),(2,11),(1,-6)]:h=[add(x,mulq(y,c)) for x,y in zip(h,f_series(v,a,k,0)[0])]
        positive([mulq(div(x,M),(-1)**j) for x in h],f'edge {j}')
        if j==30:
            amp,vs=modes(v,a,j)
            for l in range(4):
                delta=[sub(div(x,M),y) for x,y in zip(f[l],vs[l])]
                for sign in [-1,1]:positive([add(mulq(x,1,40),mulq(y,sign)) for x,y in zip(amp,delta)],f'mismatch {l} {sign}')
    print('CERTIFICATE PASS',args.first,args.last,flush=True)

if __name__=='__main__':main()
