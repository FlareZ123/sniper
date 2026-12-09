"""Exact diagnostics for A17 third-residue-gate theorem. Standard library only."""
from fractions import Fraction as F
from random import Random
from math import gcd
from collections import Counter

KV = [(k,v) for k in (1,3) for v in range((k+1)//2,6+(k-1)//2)]

def coeff(tail):
    p=[1]
    for l in tail:
        q=p+[0]*l
        for i,a in enumerate(p): q[i+l]+=(-1)**(l+1)*a
        p=q
    return p

def p3(d,u,w,v):
    return (-6*d**3*u+4*d**3*w+4*d**3-30*d*d*u-d*d*v+24*d*d*w+18*d*d
            -30*d*u+44*d*w+38*d+24*w+24)

def check_expansion(d,r,tail,v):
    C=sum(tail); assert C==d-3 and 2 not in tail
    u,w=tail.count(3),tail.count(4)
    q=d*(d+1);Q=q*(d+2);D=Q*(d+3)
    M=r*d+C-1; z=F(1,M)
    p=coeff(tail)
    def f(j): return F((j+1)*(M-2*j-2),(M-j)*(M-2*j))
    def G(j):
        val=term=F(1)
        for i in range(1,len(p)):
            term*=f(j+i-1);val+=p[i]*term
        return val
    L,B=d-1,d+1
    qs={j:G(j) for j in range(L,B+4)}
    H=(qs[L]/(f(L)*f(d))-(r-1)*qs[d]/f(d))/qs[B]
    g1=f(B)*qs[B+1]/qs[B]
    g2=f(B)*f(B+1)*qs[B+2]/qs[B]
    g3=f(B)*f(B+1)*f(B+2)*qs[B+3]/qs[B]
    a=F(d-1,q);K1=F(-C*d+2*C+6,q)
    H1=F(4*(d+2),d+1)-F(3*u*(d+2),d)
    H2=(d+2)*(8-F(6*u*(d+1),d)+F(4*w*(d+3),d)-3*u*a*(d+3))
    # Conservative integer-power upper bounds (the proof uses sqrt(d)).
    assert abs(H-a*M-K1-H1*z-H2*z*z)<=524288*d**5*z**3
    A=d+2;Bc=A*(d-1);Cc=A*(d+1)*(d-5)
    Dc=(d+2)*(d+3);Ec=Dc*(2*d-1);Fc=Dc*(d+4)
    assert abs(g1-A*z-Bc*z*z-Cc*z**3)<=49152*d**6*z**4
    assert abs(g2-Dc*z*z-Ec*z**3)<=9216*d**5*z**4
    assert abs(g3-Fc*z**3)<=1728*d**5*z**4
    R=d-4;S=v*d-12-6*u
    P2=(d+2)*(4*d-3*u*(d+1))+(d-1)*R
    B2=F(S-P2,Q);a2=F(R,Q);a3=F(S,D)
    K3=(H2+Bc*B2+Cc*a2-Ec*a3)/Dc
    assert D*K3==p3(d,u,w,v)
    assert abs(K3)<=5


def constants(k,v):
    x=19-k+2*v
    A=12*(8*v-511); B=-2*x*x-120*x-2304
    T=-3456-96*(k+19-2*v)-(2*A-B)
    J=48*(5-v)+24*k
    return x,A,B,T,J


def second_ok(d,k,v):
    a=k*(d+1)+19-2*v
    return a%12==0 and (v+3*(a//12)-3)%gcd(6,d+2)==0


def survivors(d,k,v,fast=True):
    if not second_ok(d,k,v): return []
    x,A,B,T,J=constants(k,v)
    rest=A-B+4*k*x+120*k+2*k*k*(d+2)
    j0=(-rest*(d+1)**3)%16
    out=[]
    for j in (range(j0,J+1,16) if fast else range(J+1)):
        if (A-B+j*(d+2)+156*k)%24 or (rest+j*(d+1))%16: continue
        n0=(-(j*(d+3)+A-B))%48
        for n in (range(n0,289-72*k,48) if fast else range(289-72*k)):
            if (n+j*(d+3)+A-B)%48 or (n*d+T-2*j)%1152:continue
            out.append((j,n))
    return out


def check_lift(d,k,v,j,n):
    x,A,B,T,J=constants(k,v)
    u=F(k*(d+1)+19-2*v,12)
    w=F(n*d+T-2*j,1152)
    U=F(A+(A-B)*(d+1)+j*(d+1)*(d+2),48)
    assert all(t.denominator==1 for t in (u,w,U))
    assert 0<=U<=(d+3)*(5*(d+2)-(v*d-12-6*u))
    assert 0<=w and 3*u+4*w<=d-3
    assert (U+72+24*(u+w))%d==0
    assert (2*U+9*v+132+78*u)%(d+1)==0
    assert (3*U+2*(3*u+v)**2+30*(3*u+v)+144)%(d+2)==0

if __name__=='__main__':
    rng=Random(171209)
    for i in range(300):
        d=2*rng.randrange(72,151)
        rem=d-3;tail=[]
        while rem>0:
            options=[l for l in range(3,min(15,rem)+1) if rem-l==0 or rem-l>=3]
            l=rng.choice(options);tail.append(l);rem-=l
        if i%7==0:
            # Concentrated 3- or 4-cycle tails, with one final admissible part.
            l=3 if i%14==0 else 4; rem=d-3
            tail=[l]*((rem-3)//l);tail.append(rem-sum(tail))
        check_expansion(d,256*d+rng.randrange(10**(i%8)),tail,rng.randrange(1,7))
    print('PASS 300 exact folded-ratio third expansions and numerator identities')
    allowed=[];nvals=[];num=0
    for d in range(0,1152,2):
        yes=False
        for k,v in KV:
            a=survivors(d,k,v);b=survivors(d,k,v,False)
            assert a==b
            for j,n in a:
                check_lift(d+1152*10,k,v,j,n)
                nvals.append(n);num+=1;yes=True
        if yes:allowed.append(d)
    assert len(allowed)==184 and min(nvals)==4
    assert Counter(d%24 for d in allowed)=={0:8,6:48,10:48,12:4,14:32,20:44}
    print('PASS 576 even classes modulo 1152,',len(allowed),'survive;',num,'branches; min n=',min(nvals))
    print('block counts:',[sum(48*i<=d<48*(i+1) for d in allowed) for i in range(24)])
