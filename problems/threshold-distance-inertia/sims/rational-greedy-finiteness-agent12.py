#!/usr/bin/env python3
"""Exact diagnostics for the rational-greedy finiteness companion; stdlib only.
The all-q proof uses Siegel, not this finite computation.
"""
from fractions import Fraction
from math import gcd, isqrt


def trim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


def add(a, b):
    c = [0] * max(len(a), len(b))
    for i, v in enumerate(a): c[i] += v
    for i, v in enumerate(b): c[i] += v
    return trim(c)


def scale(a, k): return trim([k*v for v in a])


def mul(a, b):
    c = [0] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): c[i+j] += x*y
    return trim(c)


def power(a, n):
    out = [1]
    for _ in range(n): out = mul(out, a)
    return out


def affine(a, c, k):
    out = [0]
    for v in reversed(a): out = add(mul(out, [c,k]), [v])
    return out


def scaled_discriminant(q, r, delta):
    # z=2q*h; scaled pivots are 2q*x; digit offsets e are integers.
    a,b,c,d = [1],[0],[0],[1]
    for i in range(q):
        e = q*(((i+1)*r+q-1)//q-(i*r+q-1)//q)-r
        u, v = [2*e,2], [delta,0,-1]
        a,b,c,d = add(mul(u,a),mul(v,c)), add(mul(u,b),mul(v,d)), a,b
    tr=add(a,d)
    return add(mul(tr,tr), scale(power([-delta,0,1],q),-4))


def orientation(q,r):
    B=A=0
    for i in range(q):
        Z=2*((-i*r)%q)-q+1
        B-=2*Z*A
        A+=q*q-1-3*Z*Z
    assert A==0
    return B


def symbolic_checks():
    lower=upper=0
    for q in range(3,81):
        if q%3==0: continue
        for r in range(1,q):
            if gcd(q,r)>1: continue
            if (3*r*r+1)%q==0:
                B=orientation(q,r)
                if B>0:
                    D=scaled_discriminant(q,r,(q*q-1)//3)
                    assert len(D)-1==2*q-3 and 3*D[-1]==4*q*B,(q,r,B,D[-1])
                    lower+=1
            if (3*r*r-2)%q==0:
                D=scaled_discriminant(q,r,(q*q+2)//3)
                assert len(D)-1==2*q-2 and D[-1]==4*q*q,(q,r,D[-1])
                upper+=1
    for r,sign in [(3,-1),(4,1)]:
        quartic=[1600,1728*sign,672,112*sign,7]
        D=scaled_discriminant(7,r,16)
        assert D==scale(mul(power([-4*sign,1],6),quartic),256)
        # Modulo 3 the derivative is z^3 and constant coefficient is 1.
        assert quartic[0]%3==1
        assert [(i*quartic[i])%3 for i in range(1,5)]==[0,0,0,1]
    F=mul([1,22,125],[49,750,3125])
    D=affine(scaled_discriminant(5,3,9),3,50)
    assert D==scale(mul([0,0,0,0,1],F),10**10)
    assert add(F,scale(power([7,130,625],2),-1))==[0,8,100]
    assert add(F,scale(power([8,130,625],2),-1))==[-15,-252,-1150]
    print('symbolic leading coefficients: lower',lower,'upper',upper)
    print('q7 quartic squarefree and q5 strict square-gap identities: PASS')


def transfer(w,P,q):
    a,b,c,d=1,0,0,1
    for i in range(q):
        e=((i+1)*P+q-1)//q-(i*P+q-1)//q
        a,b,c,d=e*a-w*c,e*b-w*d,a,b
    return a,b,c,d


def finite_checks():
    n=squares=admissible=0
    for q in range(3,61):
        for P in range(1,isqrt((1+4*3000)*q*q)+1):
            if gcd(P,q)>1: continue
            w=P*P//(4*q*q)
            if not (1<=w<=3000) or P*P>q*q*(1+4*w): continue
            n+=1
            a,b,c,d=transfer(w,P,q)
            D=(a+d)**2-4*w**q
            if D<0 or isqrt(D)**2!=D: continue
            squares+=1
            root=isqrt(D)
            if c==0:
                # Scalar return would require a separate interval test; none occur.
                assert a!=d or b!=0,(w,P,q)
                xs=[Fraction(b,d-a)] if d!=a else []
            else: xs=[Fraction(a-d+root,2*c),Fraction(a-d-root,2*c)]
            for x in xs:
                y=x
                for i in range(q):
                    if y<=0 or y*(y+1)<w or y*(y-1)>w: break
                    e=((i+1)*P+q-1)//q-(i*P+q-1)//q
                    y=e-Fraction(w,y)
                else:
                    assert y==x
                    admissible+=1
                    print('rational greedy orbit',w,P,q,x)
    assert admissible==0
    print('bounded exact candidate triples:',n,'square discriminants:',squares,'admissible rational returns:',admissible)


if __name__=='__main__':
    symbolic_checks()
    finite_checks()
