"""Diagnostic sampler of the explicit continuous path in the four-qubit phase space.
The proof uses exact trigonometric identities and Lean coefficient checks, not these samples.
"""
from math import pi, sin, cos, tan, asin, acos, atan2, sqrt
from cmath import exp

Q=[0,0,-1,0,2,-2,-2,1,0,0,-1,0,4,0,-4,-1]
U=[0,-2,0,1,0,0,1,-2,0,0,-2,1,-2,0,1,0]
B=[0,0,-1,-1,0,0,-1,-1,0,0,-1,-1,0,0,-1,-1]
V=[0,1,0,1,1,1,0,0,0,0,1,1,1,0,1,0]
W=[0,1,0,0,0,1,0,0,0,0,1,0,0,0,1,0]
G=[0,-5,-3,0,-5,-6,-3,2,-1,-2,-4,0,1,-1,-9,-3]
R=[0,2,0,-6,2,0,0,-2,-2,-4,-2,-6,2,-2,0,0]
SIG=[1,-1,-1,1,1,1,1,-1,1,1,1,1] # physical signs; row 10 has extra Y_4 sign

def six(a,b,c,d,e,f):return [0,b,-pi/2,d,e,-pi,f,a+pi/2,a,c,a-pi/2,d,e+pi,a,f-pi,-pi/2]

def pair(v):
    g=atan2(v.imag,v.real);r=acos(max(-1,min(1,abs(v)/2)))
    return g+r,g-r

def first(t):
    a=(t-1)*pi/6; A=a/2; delta=asin(2*sin(a));E=-3*pi/4
    b=A-pi/2+delta/2;c=A-pi/2-delta/2
    K=tan(A)*sin(delta/2)-cos(delta/2)
    D,F=pair(-K+1j*exp(1j*E))
    return six(a,b,c,A+D,A+E,A+F)

def second(t):
    d,f=pair(1+sqrt(2)/2-1j*(1-t)*sqrt(2)/2)
    return six(0,-pi/2,-pi/2,d,-3*pi/4,f)

def third(t):
    b=(t-1)*pi/2;e=-3*pi/4+t*7*pi/4
    d=acos(max(-1,min(1,(-sin(b)-sin(e))/2)))
    return six(0,b,b,d,e,-d)

def fourth(t):
    d=(1-t)*pi/2
    return six(0,0,0,d,pi,d-pi)

def fifth(t):return [pi/2*(q+t*u) for q,u in zip(Q,U)]
def sixth(t):return [pi/2*(b+2*(1-t)*v-4*w) for b,v,w in zip(B,V,W)]
def seventh(t):return [pi/2*(b-4*(1-t)*w) for b,w in zip(B,W)]
def path159(t):return [pi/6*(g+t*r) for g,r in zip(G,R)]

def bloch(h):
    # Direct physical circuit; phases are gauge h=pi/2*(source_f-weight).
    p=[0j]*16
    for z in range(16):
        c=exp(1j*(h[z]+pi/2*z.bit_count()))/sqrt(32)
        for last in (0,1):
            y=(z&7)+(last<<3);x=0;s=0
            for j in (3,2,1,0):s^=(y>>j)&1;x|=s<<j
            p[x]+=c*(-1 if z&8 and last else 1)
    r=[]
    for j in range(4):
        for k in range(3):
            r.append(sum(p[z^(1<<j) if k<2 else z].conjugate()*p[z]*(1 if k==0 else (1j if k==1 else 1)*(1-2*((z>>j)&1))) for z in range(16)).real)
    return r

if __name__=='__main__':
    phases=[first,second,third,fourth,fifth,sixth,seventh]
    for a,b in zip([path159]+phases,phases+[lambda _: [pi/2*b for b in B]]):
        t=0 if a==path159 else 1
        assert max(abs(x-y) for x,y in zip(a(t),b(0)))<2e-8
    for j,fn in enumerate(phases,1):
        err=max(max(abs(x) for x in bloch(fn(k/100))) for k in range(101))
        assert err<1e-12
        print('uniform segment',j,'max component',err)
    for k in range(101):
        t=k/100;v=(2*cos(pi*(t-1)/3)-cos(pi*t))/8
        assert max(abs(x-s*v) for x,s in zip(bloch(path159(t)),SIG))<1e-12
    print('159 radius and exact phase joins sampled PASS')
