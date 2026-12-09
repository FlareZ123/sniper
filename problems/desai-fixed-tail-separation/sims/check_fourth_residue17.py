"""Exact fourth-gate polynomial and periodic lattice certificate (A17)."""
from fractions import Fraction as F
from math import gcd,lcm
from collections import defaultdict
from random import Random
from check_third_residue17 import KV,coeff,p3,constants,survivors

# Ascending polynomial coefficients, exact rational arithmetic.
def add(*ps):
    return [sum((p[i] if i<len(p) else 0 for p in ps),F(0)) for i in range(max(map(len,ps)))]
def scale(p,a): return [a*x for x in p]
def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): r[i+j]+=a*b
    return r
def ev(p,x): return sum(a*x**i for i,a in enumerate(p))
def den(*ps): return lcm(*(F(a).denominator for p in ps for a in p))
def intpol(p):
    assert all(F(a).denominator==1 for a in p),p
    return list(map(int,p))
def divlinear(p,a):
    q=[F(0)]*(len(p)-1);q[-1]=p[-1]
    for i in reversed(range(1,len(q))): q[i-1]=p[i]-a*q[i]
    assert p[0]==a*q[0]
    return q

def p4(d,u,w,t,v,U):
    return (-U*d-U+5*d**4*t+3*d**4*u-8*d**4*w-4*d**4+50*d**3*t+21*d**3*u-72*d**3*w-34*d**3
            +175*d*d*t+42*d*d*u-2*d*d*v-208*d*d*w-98*d*d+250*d*t+54*d*u-8*d*v-192*d*w-104*d+120*t+120*u)

def check_expansion(d,r,tail,v,U):
    C=sum(tail);assert C==d-3 and 2 not in tail
    u,w,t=(tail.count(l) for l in (3,4,5));q=d*(d+1);Q=q*(d+2);D=Q*(d+3);F4=D*(d+4)
    M=r*d+C-1;z=F(1,M);p=coeff(tail)
    def f(j): return F((j+1)*(M-2*j-2),(M-j)*(M-2*j))
    def Qj(j):
        val=term=F(1)
        for i in range(1,len(p)):
            term*=f(j+i-1);val+=p[i]*term
        return val
    L,B=d-1,d+1;qs={j:Qj(j) for j in range(L,B+5)}
    H=(qs[L]/(f(L)*f(d))-(r-1)*qs[d]/f(d))/qs[B]
    gs=[];prod=F(1)
    for i in range(1,5):
        prod*=f(B+i-1);gs.append(prod*qs[B+i]/qs[B])
    a=F(d-1,q);K1=F(-C*d+2*C+6,q)
    H1=F(4*(d+2),d+1)-F(3*u*(d+2),d)
    H2=(d+2)*(8-F(6*u*(d+1),d)+F(4*w*(d+3),d)-3*u*a*(d+3))
    H3=-F(d+2,q)*(5*d**3*t+18*d**3*u-16*d**3*w-16*d**3+40*d*d*t+39*d*d*u-84*d*d*w-32*d*d+95*d*t-30*d*u-104*d*w-16*d+60*t-51*u+12*w)
    assert abs(H-a*M-K1-H1*z-H2*z*z-H3*z**3)<=2**23*d**6*z**4
    A=d+2;Bc=A*(d-1);Cc=A*(d+1)*(d-5)
    G14=(d+2)*(d**3+3*d*d*u-11*d*d+21*d*u-25*d+36*u-13)
    Dc=(d+2)*(d+3);Ec=Dc*(2*d-1);G24=Dc*(3*d*d-7*d-13)
    Fc=Dc*(d+4);G34=3*d*Fc;G44=Fc*(d+5)
    assert abs(gs[0]-A*z-Bc*z*z-Cc*z**3-G14*z**4)<=786432*d**7*z**5
    assert abs(gs[1]-Dc*z*z-Ec*z**3-G24*z**4)<=147456*d**7*z**5
    assert abs(gs[2]-Fc*z**3-G34*z**4)<=27648*d**6*z**5
    assert abs(gs[3]-G44*z**4)<=5184*d**6*z**5
    R=d-4;S=v*d-12-6*u
    P2=(d+2)*(4*d-3*u*(d+1))+(d-1)*R
    B2=F(S-P2,Q);a2=F(R,Q);a3=F(S,D);B3=F(U+p3(d,u,w,v),D);a4=F(U,F4)
    K4=-(H3+Cc*B2+G14*a2-Ec*B3-G24*a3+G34*a4)/Fc
    assert F4*K4==p4(d,u,w,t,v,U)
    assert abs(K4)<=6

PROD=[6,11,6,1]

def fourth_params(opt):
    k,v,j,n=opt;x,A,B,T,J=constants(k,v)
    u=[F(k+19-2*v,12),F(k,12)]
    w=[F(T-2*j,1152),F(n,1152)]
    U=[F(2*A-B+2*j,48),F(A-B+3*j,48),F(j,48)]
    g=43+4*v-2*k
    V1=scale(add(scale(U,11),scale(u,-180),scale(w,-96),[-12*v-72]),F(1,2))
    V2=scale(add(mul(U,add(scale(u,3),[v+12])),scale(u,-180),[-24*v-72]),F(1,3))
    V3=add(scale(mul(U,add(U,scale(u,-18),[-9*v-36])),F(-2,g)),scale(U,-2),scale(u,-12),[-6*v-24])
    K=lcm(48,2,3,g,den(V1,V2,V3))
    a,b,c=intpol([K*ev(p,-i) for i,p in enumerate([V1,V2,V3],1)])
    if (a-2*b+c)%2: K*=2;a*=2;b*=2;c*=2
    L=intpol(add([a],scale([1,1],a-b),scale([2,3,1],(a-2*b+c)//2)))
    assert all(ev(L,-i)==z for i,z in enumerate([a,b,c],1))
    G=[intpol(divlinear(add(L,scale(V,-K)),i)) for i,V in enumerate([V1,V2,V3],1)]
    H=[intpol(divlinear(PROD,i)) for i in range(1,4)]
    mods=[K//2,K//3,K//g]
    T4=intpol([5*K*U[0]-120*K*u[0]-L[0]])[0]
    pp=add(L,scale(U,-5*K),scale(u,120*K),[T4]);assert pp[0]==0
    P=intpol(pp[1:]);Jmax=K*(J-j)//48;Nmax=24*K-6*K*k-(K//12)*n
    S=add([-12,v],scale(u,-6));cap=mul([4,1],add(mul([3,1],add([10,5],scale(S,-1))),scale(U,-1)))
    rem=add(scale(cap,K),scale(L,-1),scale(PROD,-Jmax));assert rem[-1]==0
    assert sum(abs(a) for a in L)<=7988454
    assert sum(abs(a) for a in rem)<=16579314
    assert abs(T4)<=1344348
    const=24*K*(-3-3*u[0]-4*w[0]);assert abs(const)+abs(T4)+6*Jmax<=3366468
    assert F(max(abs(T4),abs(T4-6*Jmax)),120*K)<=F(37343,21600)<2
    return K,L,G,H,mods,T4,P,Jmax,Nmax

def solve(a,b,m):
    g=gcd(a,m)
    if b%g:return None
    mm=m//g
    return (b//g*pow(a//g,-1,mm)%mm if mm>1 else 0,mm)
def crt(a,m,b,n):
    g=gcd(m,n)
    if (b-a)%g:return None
    t=(b-a)//g*pow(m//g,-1,n//g)%(n//g) if n//g>1 else 0
    return (a+m*t)%lcm(m,n),lcm(m,n)

def fourth_options(d,params):
    K,L,G,H,mods,T4,P,Jmax,Nmax=params
    z=(0,1)
    for gp,hp,m in zip(G,H,mods):
        y=solve(ev(hp,d),-ev(gp,d),m)
        if y is None:return
        z=crt(*z,*y)
        if z is None:return
    y=solve(ev(PROD,d),-ev(L,d),K)
    if y is None:return
    z=crt(*z,*y)
    if z is None:return
    for J in range(z[0],Jmax+1,z[1]):
        n0=(-ev(P,d)-J*ev([11,6,1],d))%K
        y=solve(K*d,6*J-T4-n0*d,120*K)
        if y is None:continue
        for t in range(y[0],(Nmax-n0)//K+1,y[1]):
            yield J,n0+K*t

def literal(d,params):
    K,L,G,H,mods,T4,P,Jmax,Nmax=params
    out=[]
    for J in range(Jmax+1):
        if (ev(L,d)+J*ev(PROD,d))%K:continue
        if any((ev(gp,d)+J*ev(hp,d))%m for gp,hp,m in zip(G,H,mods)):continue
        n0=(-ev(P,d)-J*ev([11,6,1],d))%K
        for n in range(n0,Nmax+1,K):
            if (n*d+T4-6*J)%(120*K)==0:out.append((J,n))
    return out

def check_lift(d,opt,J,n4,p):
    k,v,j,n=opt;x,A,B,T,_=constants(k,v);K,L,G,H,mods,T4,P,Jmax,Nmax=p
    u=F(k*(d+1)+19-2*v,12);w=F(n*d+T-2*j,1152)
    U=F(A+(A-B)*(d+1)+j*(d+1)*(d+2),48)
    V=F(ev(L,d)+J*ev(PROD,d),K);t=F(n4*d+T4-6*J,120*K)
    assert all(a.denominator==1 for a in (u,w,U,V,t))
    assert (V+120*(t+u)-5*U)%d==0
    assert (2*V-11*U+12*(15*u+v+8*w+6))%(d+1)==0
    assert (3*V-U*(3*u+v+12)+180*u+24*v+72)%(d+2)==0
    g=43+4*v-2*k
    assert (g*V+2*U*(U-9*(2*u+v+4))+2*g*(U+6*u+3*v+12))%(d+3)==0

if __name__=='__main__':
    rng=Random(1704)
    for i in range(200):
        d=2*rng.randrange(72,151);rem=d-3;tail=[]
        while rem>0:
            l=rng.choice([l for l in range(3,min(15,rem)+1) if rem-l==0 or rem-l>=3]);tail.append(l);rem-=l
        if i%7==0:
            l=(3,4,5)[i//7%3];tail=[l]*((d-6)//l);tail.append(d-3-sum(tail))
        check_expansion(d,256*d+rng.randrange(10**(i%8)),tail,rng.randrange(1,7),rng.randrange(5*(d+2)*(d+3)+1))
    print('PASS 200 exact folded-ratio fourth expansions and numerator identities')
    opts=defaultdict(list)
    for d in range(0,1152,2):
        for k,v in KV:
            for j,n in survivors(d,k,v):opts[k,v,j,n].append(d)
    assert len(opts)==52
    tested=total=0;minrho=F(1);classes=set();ks=set();zero=[];nopt=0;literal_count=0
    for opt,rs in sorted(opts.items()):
        p=fourth_params(opt);K,*_,Jmax,Nmax=p;period=lcm(1152,120*K);ks.add(K)
        for r in rs:
            for d in range(r,period,1152):
                tested+=1;sv=list(fourth_options(d,p))
                if sv:classes.add(d%1152);total+=len(sv)
                if tested%4001==0:
                    assert sv==literal(d,p);literal_count+=1
                for J,n4 in sv:
                    minrho=min(minrho,F(n4,120*K))
                    if not n4:zero.append((opt,d,J))
                    if (tested+J+n4)%503==0:
                        check_lift(d+period*((20000000//period)+1),opt,J,n4,p);nopt+=1
    assert tested==290460 and total==188578 and len(classes)==184 and not zero
    assert minrho==F(13,492480) and max(ks)==8784
    print('PASS',tested,'periodic d/option classes;',total,'branches; min c5/d slope',minrho)
    print('literal solver checks',literal_count,'lifted congruence checks',nopt)
