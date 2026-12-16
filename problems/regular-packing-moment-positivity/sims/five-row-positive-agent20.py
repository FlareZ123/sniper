"""Exact interval certificate for width-five density. Python standard library."""
from fractions import Fraction as F
from math import comb, factorial
import time
DU=[6,39,81,54]; AU=[0,0,-1,-2]; CU=[4,14]
DV=[2160,52380,556680,3419085,13458255,35521455,63745485,76890000,59722500,27000000,5400000]
AV=[0,0,0,0,18,249,1389,4008,6324,5184,1728]
BV=[0,0,-240,-4020,-26770,-91310,-169140,-162080,-63040]
CV=[672,12456,93136,358982,751746,811256,353152]
def shifted(P):
    return [sum(P[j]*comb(j,i)*(-1)**(j-i) for j in range(i,len(P))) for i in range(len(P))]
def ratseries(A,D,N):
    shift=len(D)-len(A);assert shift>=0
    a=A[::-1];d=D[::-1];out=[]
    for i in range(N-shift):
        out.append(F((a[i] if i<len(a) else 0)-sum(d[j]*out[i-j] for j in range(1,min(i+1,len(d)))),d[0]))
    return [F(0)]*shift+out
def init(N):
    a,b,c,d,e=[ratseries(A,D,N) for A,D in [(AU,DU),(CU,DU),(AV,DV),(BV,DV),(CV,DV)]]
    u=[F(0)]*N;v=[F(0)]*N
    for k in range(N):
        def delta(f):return sum(f[l]*(-1)**(k-l)*comb(k-1,k-l) for l in range(1,k))
        u[k]=(b[k]+sum(a[j]*u[k-j] for j in range(1,k+1))-delta(u))/(1-a[0])
        v[k]=(e[k]+sum(d[j]*u[k-j] for j in range(k+1))+sum(c[j]*v[k-j] for j in range(1,k+1))-delta(v))/(1-c[0])
    stir=[[0]*N for _ in range(N)];stir[0][0]=1
    for k in range(1,N):
        for j in range(1,k+1):stir[k][j]=stir[k-1][j-1]+j*stir[k-1][j]
    def conv(f):
        b=[]
        for k in range(N-1):b.append(f[k+1]-sum(b[j]*(-1)**(k-j)*stir[k][j] for j in range(k)))
        return [v/F(factorial(k)) for k,v in enumerate(b)]
    return conv(u),conv(v)
def powers(f,m):
    for _ in range(m):f=[(k+1)*f[k+1]-k*f[k] for k in range(len(f)-1)]
    return f
def exact_initial():
    u,v=init(16);f=powers(u,2);g=powers(v,4)
    def series(a,source,c):
        out=[c]
        for k in range(10):out.append(((k+a)*out[-1]+source[k])/(k+1))
        return out
    p=series(F(1,2),[F(0)]*10,F(1));q=series(F(1,2),p,F(0))
    g1=series(F(1,4),f,F(1,4));g2=series(F(1,2),f,F(1,4))
    h=[p[k]/12+q[k]/32-f[k]-g1[k]/4-g2[k]/3+16*g[k]/5 for k in range(10)]
    assert h[:9]==[0]*9 and h[9]==F(1,1321205760)
    return u,v
P=8192;S=1<<P;Z=(0,0)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def div(a,k):
    if k<0:a=scale(a,-1);k=-k
    return a[0]//k,-(-a[1]//k)
def rat(a,k,d):return div(scale(a,k),d)
def hull(f):return (f.numerator*S//f.denominator,-(-f.numerator*S//f.denominator))
def lin(cs,ys):
    a=Z
    for c,y in zip(cs,ys):
        if c:a=add(a,scale(y,c))
    return a
def mul_E(coeff):return [add(scale(coeff[k+1],k+1),scale(coeff[k],-k)) for k in range(len(coeff)-1)]
PU=shifted(DU);PV=shifted(DV)
def generate(den,Pc,Ac,y0,N,rhs=None):
    d=len(Pc)-1; assert len(Ac)==d+1 and len(y0)==d
    lam=Pc[d]-den*Ac[d]; assert lam!=0
    W=[[] for _ in range(d+1)]; y=y0[:]; prev=Z
    b=[den*(Pc[d]*Ac[j]-Ac[d]*Pc[j]) for j in range(d)]
    a=[den*Ac[j]-Pc[j] for j in range(d)]
    for k in range(N+1):
        q=scale(rhs[k],den) if rhs is not None else Z
        last=div(add(add(lin(a,y),prev),q),lam)
        prev=div(add(add(lin(b,y),scale(prev,Pc[d])),scale(q,Pc[d])),lam)
        yy=y+[last]
        for j in range(d+1):W[j].append(yy[j])
        y=[div(add(scale(yy[j],k),yy[j+1]),k+1) for j in range(d)]
    return W
def first(c,source,N,a_num,a_den):
    out=[c]
    for k in range(N):out.append(div(add(scale(out[-1],a_den*k+a_num),scale(source[k],a_den)),a_den*(k+1)))
    return out
def ceil_frac(n,d):return -(-n//d)
def tail(N,bn,bd,rn,rd,Mexp=140):
    a=bn*rd;b=bd*rn; assert 0<a<b
    return ceil_frac((1<<(P+Mexp))*a**(N+1)*b,b**(N+1)*(b-a))
def evaluate(co,bn,bd):
    v=Z
    for c in reversed(co):v=add(c,rat(v,bn,bd))
    return v
def check_h(co,bn,bd,rn,rd,initial):
    first_k=9 if initial else 0
    low=co[first_k][0];v=0
    for k in range(len(co)-1,first_k,-1):v=min(0,co[k][0])+v*bn//bd
    low+=v*bn//bd
    err=tail(len(co)-1,bn,bd,rn,rd)
    if initial:err=ceil_frac(err*bd**first_k,bn**first_k)
    return low-err
def main():
    iu,iv=exact_initial()
    u0=[hull(powers(iu,j)[0]) for j in range(3)]
    v0=[hull(powers(iv,j)[0]) for j in range(10)]
    g10=g20=hull(F(1,4));p0=hull(F(1));q0=Z
    i=0;segments=0
    while i<26:
        start=time.time(); den=1<<i
        bn,bd,steps=(7,8,3) if i==10 else (1,2,1)
        rn,rd=(15,16) if i==10 else (3,4)
        K=5000 if i<10 else (4000 if i==10 else 1200)
        U=generate(den,PU,AU,u0,K+6)
        high=U[:]
        for j in range(4,9):high.append(mul_E(high[-1]))
        B=[lin(BV,[high[j][k] for j in range(len(BV))]) for k in range(K+1)]
        V=generate(den,PV,AV,v0,K,B)
        f=U[2][:K+1];g=V[4]
        g1=first(g10,f,K,1,4);g2=first(g20,f,K,1,2)
        p=first(p0,[Z]*K,K,1,2);q=first(q0,p,K,1,2)
        h=[div(lin([40,15,-480,-120,-160,1536],[p[k],q[k],f[k],g1[k],g2[k],g[k]]),480) for k in range(K+1)]
        lb=check_h(h,bn,bd,rn,rd,i==0);assert lb>0,('interval failed',i)
        def advance(co):
            v=evaluate(co[:K+1],bn,bd);err=tail(K,bn,bd,rn,rd)
            return v[0]-err,v[1]+err
        u0=[advance(co) for co in U[:3]];v0=[advance(co) for co in V[:10]]
        g10,g20,p0,q0=[advance(co) for co in [g1,g2,p,q]]
        worst=max((a[1]-a[0]).bit_length()-P for a in u0+v0+[g10,g20,p0,q0])
        print('i',i,'K',K,'h lower',float(F(lb,S)),'error log2',worst,'seconds',round(time.time()-start,2),flush=True)
        i+=steps;segments+=1
    assert segments==24
    print('PASS all intervals to x=2^-26',flush=True)
    assert sum(max(abs(a[0]),abs(a[1])) for a in v0[:4]) < 1000*S
    b=[F(77,4),F(5,12),F(560,81),F(32,81),F(5,2)]
    c=[F(1001,4),F(5,24),F(8960,81),F(64,81),F(5),F(15,8)]
    assert F(985,27)+7*sum(b)+sum(c)<620
    assert (F(620)+F(11995*1700,2**26))/(1-F(3125,2**26))<700
    assert (F(35,96)-F(25,1024))*8192-F(30,8192)-F(16,5)*700>0
    print('PASS analytic endpoint constants and derivative bounds')
if __name__=='__main__':main()
