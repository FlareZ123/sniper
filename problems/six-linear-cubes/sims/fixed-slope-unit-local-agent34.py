#!/usr/bin/env python3
"""Exact finite replay for fixed-slope unit targets over Z_3."""
from itertools import product, combinations_with_replacement

def val3(a):
    assert a
    k=0
    while a%3==0: a//=3; k+=1
    return k

def minimum_certificate(w,eps,mask):
    W=min(w[i] for i in range(4) if mask>>i&1)
    for L in range(W+1):
        forced=sum(1<<i for i in range(4) if mask>>i&1 and w[i]==L)
        optional=sum(1<<i for i in range(4) if not(mask>>i&1) and L>=w[i]+2 and (L-w[i])%2==0)
        for s in range(1,16):
            if s&forced==forced and s&~(forced|optional)==0 and sum(eps[i] for i in range(4) if s>>i&1)%3==0:
                return L,s
    return None

def admissible_residues(A):
    assert len(A)==6 and all(A) and sum(a**3 for a in A)==0
    U=[a for a in A if a%3]; C=[a for a in A if not a%3]
    if len(U)==6:return set()
    if len(U)==4:return {1,2,7,8}
    assert len(U)==2
    m=min(map(val3,C)); alpha=[a//3**m for a in C]
    w=list(map(val3,alpha)); eps=[(a//3**v)%3 for a,v in zip(alpha,w)]
    out=set()
    for mask in range(1,16):
        if minimum_certificate(w,eps,mask):
            k=mask.bit_count()
            out|={s%9 for s in range(-k,k+1,2) if s%3}
    return out

def hensel(f,k):
    x=0; M=1
    for _ in range(k):
        roots=[x+j*M for j in range(3) if f(x+j*M,3*M)%(3*M)==0]
        assert len(roots)==1,(x,M,roots)
        x=roots[0]; M*=3
    return x

def witness(A,N,k):
    assert N%9 in admissible_residues(A) and k>=3
    a=[x for x in A if x%3]+[x for x in A if not x%3]; r=sum(x%3!=0 for x in a)
    M=3**k
    if r==4:
        a=sorted(a[:4],key=lambda x:x%3)+a[4:]
        target=next(t for t in product((-1,0,1),repeat=2) if sum(t)%9==N%9)
        base=[1,0,-1,0,*target]
        def data(z,P):
            b=base.copy(); b[0]+=3*z
            b[1]=-sum(a[i]**2*b[i] for i in (0,2,3,4,5))*pow(a[1],-2,P)%P
            return b
        def f(z,P):
            b=data(z,3*P)
            n=sum(x*y*y for x,y in zip(a,b))%(3*P)
            assert n%3==0
            return n//3
        b=data(hensel(f,k),M)
    else:
        assert r==2
        a1,a2,*C=a
        m=min(map(val3,C)); alpha=[x//3**m for x in C]
        w=list(map(val3,alpha)); eps=[(x//3**v)%3 for x,v in zip(alpha,w)]
        for v in product((-1,0,1),repeat=4):
            if sum(v)%9!=N%9:continue
            mask=sum(1<<i for i in range(4) if v[i]); cert=minimum_certificate(w,eps,mask)
            if cert:break
        else:raise AssertionError('no certificate')
        L,S=cert
        y=[v[i] if v[i] else 3**((L-w[i])//2) if S>>i&1 else 0 for i in range(4)]
        j=next(i for i in range(4) if S>>i&1)
        g=3**((L-w[j])//2); ybase=y[j]//g
        def diag(z,P):
            Y=y.copy(); Y[j]=g*z
            n=sum(x*t*t for x,t in zip(alpha,Y))
            assert n%3**L==0
            return n//3**L%P
        def lift(u,P):
            n=diag(ybase+3*u,3*P); assert n%3==0
            return n//3
        y[j]=g*(ybase+3*hensel(lift,k))
        assert sum(x*t*t for x,t in zip(alpha,y))%M==0
        sigma=sum(x**3 for x in alpha)
        def f(c,P):return (2*c+sigma*c*c-pow(3,3*m,P)*pow(a2,-3,P))%P
        def liftc(u,P):
            n=f(3*u,3*P); assert n%3==0
            return n//3
        c=3*hensel(liftc,k)%M
        assert f(c,M)==0
        dot=sum(x*x*t for x,t in zip(alpha,y))
        z=[(t-c*pow(1+c*sigma,-1,M)*dot*x)%M for x,t in zip(alpha,y)]
        assert all((t-vv)%3==0 for t,vv in zip(z,v))
        b=[0,(-3**(2*m)*sum(x*x*t for x,t in zip(alpha,z))*pow(a2,-2,M))%M]+z
    assert sum(x*x*y for x,y in zip(a,b))%M==0
    assert sum(x*y*y for x,y in zip(a,b))%M==0
    n0=sum(t**3 for t in b)%M
    assert n0%9==N%9
    ratio=N*pow(n0,-1,M)%M
    u=hensel(lambda u,P:(u+3*u*u+3*u**3-(ratio-1)//9)%P,k-2)
    b=[t*(1+3*u)%M for t in b]
    assert (sum(t**3 for t in b)-N)%M==0
    assert sum(x*x*y for x,y in zip(a,b))%M==0
    assert sum(x*y*y for x,y in zip(a,b))%M==0
    return b

def diagonal_census():
    count=0
    for tail in combinations_with_replacement(range(5),3):
        w=(0,)+tail; K=max(w)+1; P=3**K; full=(1<<P)-1
        values={(i,e,u):{e*3**i*x*x%P for x in range(P) if bool(x%3)==u} for i in set(w) for e in (-1,1) for u in (False,True)}
        for eps in product((-1,1),repeat=4):
            for mask in range(1,16):
                R=1
                for i in range(4):
                    T=0
                    for t in values[w[i],eps[i],bool(mask>>i&1)]:
                        T|=((R<<t)|(R>>(P-t)))&full
                    R=T
                assert bool(R&1)==bool(minimum_certificate(w,eps,mask)),(w,eps,mask)
                count+=1
    return count

def examples():
    E={
        (1,2,4,5,7,8):(1,-1,27,30,-3,-36),
        (1,2,7,8):(10,-1,3,9,-3,-12),
        (2,7):(10,-1,9,9,-9,-12),
        ():(10,-1,81,90,-12,-108),
        (1,8):(11,-2,6,6,-3,-12),
        (2,4,5,7):(82,-1,12,60,-48,-87),
    }
    for residues,A in E.items():assert admissible_residues(A)==set(residues)
    return E

if __name__=='__main__':
    print('diagonal valuations/mask exact finite checks:',diagonal_census())
    E=examples(); print('fixed slope examples:',E)
    As=list(E.values())+[(28,-1,15,87,-45,-84),(82,-1,9,66,-48,-90),(1,-1,3,-3,9,-9),(14,-14,39,-39,63,-63),(1,-1,2,-2,3,-3),(1,-1,2,-2,4,-4)]
    assert val3(28-1)==3 and val3(82-1)==4
    tests=0
    for A in As:
        for n in admissible_residues(A):
            for k in (3,5,10,20,40):
                for N in (n,n+9*123,-(9*123-n)):
                    witness(A,N,k); tests+=1
    print('fixed-slope original equations and target exact checks:',tests)
    print('PASS')
