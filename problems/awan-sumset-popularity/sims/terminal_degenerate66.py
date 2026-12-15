"""Exact regression of degenerate terminal charts and lower-moment jet transfer."""
from fractions import Fraction as F
from random import Random
from terminal_separation66 import G, literal, add, dot


def grad(a,b,c,e1,e2,steps,n):
    """c-gradient of S_n, divided by n, evaluated at c=0."""
    m=n-1
    p,q=(1,0),(0,1)
    out=[-e1*b[1]**m, e2*a[0]**m]
    for side,d,jd,jr in steps:
        r=add(p,q); D=dot(p,a)+dot(q,b)
        if side==0:
            h=-jd*D**m+jr*dot(r,a)**m
            out=add(out,tuple(h*x for x in q)); p=r
        else:
            h=jd*D**m-jr*dot(r,b)**m
            out=add(out,tuple(h*x for x in p)); q=r
    return tuple(out)


def opposed(ell,v,u,t,e1,e2,left,right,delta,fd,fr):
    L=ell+v; N=u+t; M=N+1
    mid=[0]*v+[1]*u
    steps=[(0,0,d,r) for d,r in left]
    steps += [(a,1-int(i==0 and delta),1,1) for i,a in enumerate(mid)]
    steps += [(1,0,d,r) for d,r in right]+[(0,0,fd,fr)]
    IL=([0] if not e2 else [])+[i+1 for i,(_,r) in enumerate(left) if not r]
    JL=[i for i,(d,_) in enumerate(left) if d]+([ell] if delta else [])
    IR=[j+1 for j,(_,r) in enumerate(right) if not r]
    JR=[j for j,(d,_) in enumerate(right) if d]+([t] if fd else [])
    return L,N,M,IL,JL,IR,JR,steps


def sep_opp(ell,v,u,t,e1,e2,left,right,delta,fd,fr,A,C,x,y,K,h,n):
    L,N,M,IL,JL,IR,JR,steps=opposed(ell,v,u,t,e1,e2,left,right,delta,fd,fr)
    gg=lambda z:G(z,h,n)
    a=(A+L*x,-x); b=(y-L*C,C)
    expected=gg(0)+(1-e1)*gg(C)
    expected+=sum(gg(A+(L-i)*x) for i in IL)-sum(gg(A+C+(L-i)*x) for i in JL)
    expected+=sum(gg(C+(u+j)*y) for j in IR)-sum(gg(A+C+(u+j)*y) for j in JR)
    expected+=(1-fr)*gg(M*A-x)
    assert literal(a,b,(0,0),e1,e2,steps,h,n)==expected
    ret=fr and bool(IR)==False
    line=empty=positive=0
    if ret:
        # D fixed: all left singletons collapse, independent y member.
        C=K-A; a=(A,0); b=(y-L*C,C)
        expected=len(IL)*gg(A)+(1-e1)*gg(K-A)-len(JL)*gg(K)+gg(0)
        expected-=sum(gg(K+(u+j)*y) for j in JR)
        assert literal(a,b,(0,0),e1,e2,steps,h,n)==expected
        if not IL and e1:
            # Every retained diagonal vanishes, and all R joins cancel on c=0.
            a=(1,0); b=(L,-1)
            assert literal(a,b,(0,0),e1,e2,steps,h,n)==literal((0,0),(0,0),(0,0),e1,e2,steps,h,n)
            qprime=(N,1+L*N); P=(1,L); m=n-1
            expected=tuple((L+1)*int(i==1)-(int(i==0)+N*P[i])*(-1)**m+qprime[i]*M**m for i in range(2))
            assert grad(a,b,(0,0),e1,e2,steps,n)==expected and expected[0]>0
            line=1
        if not any(u+j for j in JR):
            a=(0,0); b=(1,0)
            assert literal(a,b,(0,0),e1,e2,steps,h,n)==literal((0,0),(0,0),(0,0),e1,e2,steps,h,n)
            m=n-1; scalar=-(u**m+sum(j**m for j in range(u+1,N+1)))
            assert grad(a,b,(0,0),e1,e2,steps,n)==(scalar,L*scalar) and scalar<0
            empty=1
    if not fr and IR and not any(u+j for j in JR):
        # The zero-slope right negative, if present, migrates to the left.
        J=JL+[L for j in JR if u+j==0]
        # Terminal fixed on its perpendicular: all left slopes strictly positive.
        z=x; B=A; Ry=1+L*M
        a=(B+Ry*z,-M*z); b=(y-L*C,C)
        slopes=lambda i:Ry-i*M
        expected=gg(0)+(1-e1)*gg(C)+gg(M*B)
        expected+=sum(gg(B+slopes(i)*z) for i in IL)-sum(gg(B+C+slopes(i)*z) for i in J)
        expected+=sum(gg(C+(u+j)*y) for j in IR)
        assert literal(a,b,(0,0),e1,e2,steps,h,n)==expected
        assert all(slopes(i)>0 for i in IL+J)
        positive=1
    return ret,line,empty,positive


def same(ell,v,t,e1,e2,left,right,delta,fd,fr,x,y,C,Z,h,n):
    N=ell+v+t
    steps=[(0,0,d,r) for d,r in left]
    steps += [(0,1-int(i==0 and delta),1,1) for i in range(v)]
    steps += [(0,0,d,r) for d,r in right]+[(1,0,fd,fr)]
    I=([0] if not e2 else [])+[i+1 for i,(_,r) in enumerate(left) if not r]+[ell+v+i+1 for i,(_,r) in enumerate(right) if not r]
    J=[i for i,(d,_) in enumerate(left) if d]+([ell] if delta else [])+[ell+v+i for i,(d,_) in enumerate(right) if d]+([N] if fd else [])
    gg=lambda z:G(z,h,n)
    a=(x,y); b=(Z-(N+1)*C,C)
    expected=gg(0)+(1-e1)*gg(C)+(1-fr)*gg(Z)
    expected+=sum(gg(x+i*y) for i in I)-sum(gg(x+j*y+C) for j in J)
    assert literal(a,b,(0,0),e1,e2,steps,h,n)==expected
    orig=literal((0,0),(0,0),(0,0),e1,e2,steps,h,n)
    if fr:
        assert literal((0,0),(1,0),(0,0),e1,e2,steps,h,n)==orig
        assert grad((0,0),(1,0),(0,0),e1,e2,steps,n)==(-1,-N)
    elif not I and not J and e1:
        b=(-N-1,1)
        assert literal((0,0),b,(0,0),e1,e2,steps,h,n)==orig
        assert grad((0,0),b,(0,0),e1,e2,steps,n)==(-1,-sum(jd for _,_,jd,_ in steps[:-1]))
    return fr,not fr and not I and not J and bool(e1)


def double_cancel(n,t,x,y,h):
    # Two actual-shape double cancellations with p=1, u=0, ell=1.
    # odd: U_n=1,V_n=0; even: U_n=0,V_n=1.
    e1=1; e2=int(n%2==0)
    left=[(int(n%2==0),1)]
    right=[(1,0)]*t
    L,N,M,IL,JL,IR,JR,steps=opposed(1,0,0,t,e1,e2,left,right,0,1,0)
    U=lambda r:sum((L-i)**r for i in IL)
    V=lambda r:sum((L-i)**r for i in JL)
    W=lambda r:sum(j**r for j in IR)
    Z=lambda r:sum(j**r for j in JR)
    assert U(n)-V(n)+(-1)**n==W(n)-Z(n)==0
    m=n-1
    assert (U(m)-V(m)+(-1)**m)==(2 if n%2 else -2)
    assert W(m)==Z(m)>0
    # Evaluate moments by using pure powers in the literal chart independently.
    def moment(A,C,j):
        a=(A+L*x,-x); b=(y-L*C,C)
        p,q=(1,0),(0,1)
        out=dot(p,a)**j+dot(q,b)**j-e1*dot(q,b)**j-e2*dot(p,a)**j
        for side,d,jd,jr in steps:
            r=add(p,q); D=dot(p,a)+dot(q,b)
            R=dot(r,a if side==0 else b)
            out+=(1-jr)*R**j+(d-jd)*D**j
            if side==0:p=r
            else:q=r
        return out
    assert moment(0,0,n)==0
    assert moment(0,0,m)==(U(m)-V(m)+(-1)**m)*x**m
    # Exact first derivative by interpolation in the normal variables.
    from math import prod
    def linear_coeff(vals):
        acc=F(0)
        for i,vv in enumerate(vals):
            poly=[F(1)]
            for k in range(n+1):
                if k==i:continue
                nxt=[F(0)]*(len(poly)+1)
                for j,v in enumerate(poly):
                    nxt[j]-=v*k; nxt[j+1]+=v
                poly=nxt
            acc+=F(vv,prod(i-k for k in range(n+1) if k!=i))*poly[1]
        return acc
    dA=linear_coeff([moment(A,0,n) for A in range(n+1)])
    dC=linear_coeff([moment(0,C,n) for C in range(n+1)])
    assert dA==n*((U(m)-V(m)+M*(-1)**m)*x**m-Z(m)*y**m)
    assert dC==n*(-V(m)*x**m+(W(m)-Z(m))*y**m)


def main():
    rng=Random(661216); opp=[0]*4; sam=[0]*2
    for case in range(5000):
        ell,v,u,t=rng.randrange(6),rng.randrange(6),rng.randrange(6),rng.randrange(1,7)
        e1,e2,fd,fr=[rng.randrange(2) for _ in range(4)]
        delta=rng.randrange(2) if v+u else 0
        left=[(rng.randrange(2),rng.randrange(2)) for _ in range(ell)]
        right=[(rng.randrange(2),1 if fr else rng.randrange(2)) for _ in range(t)]
        if case%7==0:
            e1=e2=1;left=[(d,1) for d,_ in left]
        if case%9==0:
            fd=0;right=[(0,r) for _,r in right]
        if fd:right=[(1,r) for _,r in right]
        A,C,x,y,K=[rng.randrange(-5,6) for _ in range(5)]
        h,n=rng.randrange(1,21),rng.randrange(5,15)
        z=sep_opp(ell,v,u,t,e1,e2,left,right,delta,fd,fr,A,C,x,y,K,h,n)
        opp=[a+b for a,b in zip(opp,z)]
        if case%11==0:
            e1=e2=1;left=[(0,1)]*ell;right=[(0,1)]*t;fd=fr=0;delta=0
        z=same(ell,v,t,e1,e2,left,right,delta if v else 0,fd,fr,A,x,C,y,h,n)
        sam=[a+b for a,b in zip(sam,z)]
    dc=0
    for n in range(5,17):
        for t in (1,2,5):
            for x,y in ((2,3),(-1,4),(0,2)):
                double_cancel(n,t,x,y,10);dc+=1
    print(f'PASS opposed=5000 same=5000 opposed_retained,line,empty,positive={opp} same_retained,empty={sam} double_cancel={dc}')

if __name__=='__main__':main()
