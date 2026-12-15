"""Exact no-terminal-switch chart, gradient certificates, and sextic identity."""
from random import Random
from math import comb
from fractions import Fraction as F
from terminal_separation66 import G, literal
from terminal_degenerate66 import grad


def chart(ell,v,u,t,e1,e2,left,right,delta):
    L,N=ell+v,u+t
    mid=[0]*v+[1]*u
    steps=[(0,0,d,r) for d,r in left]
    steps += [(a,1-int(i==0 and delta),1,1) for i,a in enumerate(mid)]
    steps += [(1,0,d,r) for d,r in right]
    IL=([0] if not e2 else [])+[i+1 for i,(_,r) in enumerate(left) if not r]
    JL=[i for i,(d,_) in enumerate(left) if d]+([ell] if delta else [])
    IR=[j+1 for j,(_,r) in enumerate(right) if not r]
    JR=[j for j,(d,_) in enumerate(right) if d]
    return L,N,IL,JL,IR,JR,steps


def check(ell,v,u,t,e1,e2,left,right,delta,h,n,A,C,x,y,K):
    L,N,IL,JL,IR,JR,steps=chart(ell,v,u,t,e1,e2,left,right,delta)
    gg=lambda z:G(z,h,n)
    def evaluate(A,C,x,y):
        return literal((A+L*x,-x),(y-L*C,C),(0,0),e1,e2,steps,h,n)
    assert evaluate(A,C,x,y)==gg(0)+(1-e1)*gg(C)+sum(gg(A+(L-i)*x) for i in IL)-sum(gg(A+C+(L-i)*x) for i in JL)+sum(gg(C+(u+j)*y) for j in IR)-sum(gg(A+C+(u+j)*y) for j in JR)
    origin=evaluate(0,0,0,0)
    m=n-1; counts=[0]*5
    if not IR:
        C1=K-A
        assert evaluate(A,C1,0,y)==gg(0)+(1-e1)*gg(K-A)+len(IL)*gg(A)-len(JL)*gg(K)-sum(gg(K+(u+j)*y) for j in JR)
        counts[0]=1
        if not IL and e1:
            assert evaluate(1,-1,0,0)==origin
            assert grad((1,0),(L,-1),(0,0),e1,e2,steps,n)==(-(N+1)*(-1)**m,L+1-N*L*(-1)**m)
            counts[1]=1
        if not any(u+j for j in JR):
            assert evaluate(0,0,0,1)==origin
            scalar=-(u**m+sum(j**m for j in range(u+1,N+1)))
            assert grad((0,0),(1,0),(0,0),e1,e2,steps,n)==(scalar,L*scalar) and scalar<0
            counts[2]=1
    if not any(L-i for i in IL+JL):
        assert not IL
        assert evaluate(0,0,1,0)==origin
        if ell:
            scalar=sum((L-j)**m for j in range(ell))
            assert grad((L,-1),(0,0),(0,0),e1,e2,steps,n)==(0,scalar) and scalar>0
            counts[3]=1
        else:
            assert delta==0 and e1==e2==1
    if IR and not any(u+j for j in JR):
        J=JL+[L for j in JR if u+j==0]
        assert evaluate(A,C,0,y)==gg(0)+(1-e1)*gg(C)+len(IL)*gg(A)-len(J)*gg(A+C)+sum(gg(C+(u+j)*y) for j in IR)
        counts[4]=1
    return counts


def moment_cancellation():
    rng=Random(661217)
    for _ in range(2000):
        p=rng.randrange(1,30); U,V,W,Z=[F(rng.randrange(1,200),rng.randrange(1,20)) for _ in range(4)]
        assert p*((-V)*(W-Z)-(W-Z)/p*(U-V))==-(W-Z)*(U+(p-1)*V)
        if W==Z: assert V*Z>0
    # Concrete simultaneous cancellations: left IL=JL={0}; right IR=1..t-1, JR=0..t-1.
    # This synthetic mask tests the algebra independently of geometric realizability.
    for n in range(5,15):
        ell,v,u,t=1,0,0,4
        L,N,IL,JL,IR,JR,steps=chart(ell,v,u,t,0,0,[(1,1)],[(1,0),(1,0),(1,0),(1,1)],0)
        U=lambda r:sum((L-i)**r for i in IL)
        V=lambda r:sum((L-i)**r for i in JL)
        W=lambda r:sum(j**r for j in IR)
        Z=lambda r:sum(j**r for j in JR)
        assert U(n)==V(n) and W(n)==Z(n)>0
        m=n-1
        assert U(m)==V(m)>0 and W(m)==Z(m)>0


def main():
    rng=Random(661218); counts=[0]*5; tested=0
    while tested<10000:
        ell,v,u,t=[rng.randrange(0,8) for _ in range(4)]
        if ell+v==0 or u+t==0: continue
        e1,e2=rng.randrange(2),rng.randrange(2)
        d0,r0=rng.randrange(ell+1),rng.randrange(ell+1)
        if e1:d0=0
        if e2:r0=0
        left=[(int(i>=d0),int(i>=r0)) for i in range(ell)]
        D,R=rng.randrange(t+1),rng.randrange(t+1)
        right=[(int(i<D),int(i<R)) for i in range(t)]
        delta=rng.randrange(2) if v+u else 0
        if v+u and not (all(left[-1]) if left else e1 and e2):delta=1
        h,n=rng.randrange(1,20),rng.randrange(5,15)
        z=check(ell,v,u,t,e1,e2,left,right,delta,h,n,*[rng.randrange(-5,6) for _ in range(5)])
        counts=[a+b for a,b in zip(counts,z)];tested+=1
    moment_cancellation()
    for s in range(1000):
        X=2*s+7;U=3*X*X-35
        assert 1244160*comb(s+6,6)==U**3-1344*U-10240
    print(f'PASS one_switch={tested}, negative_only,line,zero_right,zero_left,positive_only={counts}; 2000 determinant and 10 cancellation checks; 1000 sextic checks')


if __name__=='__main__':main()
