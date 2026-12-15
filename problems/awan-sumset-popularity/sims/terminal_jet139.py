from fractions import Fraction as F
from random import Random
from math import comb
from terminal_switch139 import build,form,dot,add,mul,p0,q0
def check_jets():
    rng=Random(139014)
    for _ in range(5000):
        m=rng.randrange(2,10)*2+1
        L=[rng.randrange(1,20) for _ in range(rng.randrange(0,8))]
        J=[rng.randrange(1,20) for _ in range(rng.randrange(1,8))]
        U,V=sum(i**m for i in L),sum(i**m for i in J)
        Up,Vp=sum(i**(m-1) for i in L),sum(i**(m-1) for i in J)
        s=F(rng.randrange(1,50),200); b=1-s
        E=s*s*Up+(s*U+b*V)**2-b*b*Vp
        assert E==s*s*Up+s*s*U*U+2*s*U*b*V+b*b*(V*V-Vp)
        assert E>0 or (E==0 and not L and J==[1])
    print("Second normal jet: 5000 exact scalar checks")
def check_sections():
    rng=Random(139015)
    count=0
    for _ in range(2500):
        ell,t=rng.randrange(5),rng.randrange(1,6)
        left=[(rng.randrange(2),rng.randrange(2)) for _ in range(ell)]
        right=[(0,rng.randrange(2)) for _ in range(t)]
        mid="ba"+''.join(rng.choice('ab') for _ in range(rng.randrange(6)))
        delta,e1,e2=[rng.randrange(2) for _ in range(3)]
        terms,P,Q,pp,qq=build(e1,e2,left,mid,delta,right,'b',0,0)
        R=add(pp,qq); v=(R[1],-R[0])
        IL=[0]*(1-e2)+[j for j,(_,r) in enumerate(left,1) if not r]
        JL=[j-1 for j,(d,_) in enumerate(left,1) if d]+[ell]*delta
        u,C,y,z=[rng.randrange(-5,6) for _ in range(4)]
        a0=(u,0); a=add(a0,mul(z,v)); b=(y,C)
        n=rng.randrange(5,11)
        def G(T):
            z=1
            for j in range(1,n+1):z*=100+j-T
            return z
        def value(a):return sum(c*G(dot(form(a=a,b=b),w)) for c,w in terms)
        lhs=value(a)-value(a0)
        rhs=sum(G(u+(R[1]-i*R[0])*z)-G(u) for i in IL)-sum(G(u+C+(R[1]-i*R[0])*z)-G(u+C) for i in JL)
        assert lhs==rhs
        assert all(R[1]-i*R[0]>0 for i in IL+JL)
        count+=1
    print("Opposed terminal-removal section:",count,"exact checks")
if __name__=="__main__":
    check_jets();check_sections()
