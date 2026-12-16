"""Exact rational checks for the normalized-irreducible colored top-rank proof."""
from fractions import Fraction as Q
from math import prod

def logb(x, terms=64):
    x=Q(x)
    assert x>0
    if x<1:
        lo,hi=logb(1/x,terms)
        return -hi,-lo
    z=(x-1)/(x+1)
    s=Q(0)
    p=z
    for j in range(terms):
        s += 2*p/(2*j+1)
        p *= z*z
    return s,s+2*p/((2*terms+1)*(1-z*z))

def Cbounds(q):
    l,h=logb(Q(q+1,q))
    return 1/(q*(q+1)*h),1/(q*(q+1)*l)

def derivative_poly_bounds(q,c,x):
    l,h=Cbounds(q)
    v=(x-q)*(x-q-1)
    z=[(C*x-1)*v-c*x*x*(2*x-2*q-1) for C in (l,h)]
    return min(z),max(z)

def lower_F(q,c,a,b):
    C=Cbounds(q)
    log=logb(a/q)
    L=min(t*v for t in C for v in log)
    pp=max(abs(a-q),abs(b-q))*max(abs(a-q-1),abs(b-q-1))
    return 1/b-Q(1,q)+L-c*logb(pp)[1]

def box_shadow(d,N):
    q=1
    while (q+1)**d<=N: q+=1
    s=0
    while q**(d-s-1)*(q+1)**(s+1)<=N:s+=1
    b=[q]*(d-s)+[q+1]*s
    M=prod(b)
    R=N-M
    P=1
    sh=sum(M//x for x in b)
    for x in b[1:]:
        u=R%(x*P)
        sh+=(R-u)//x+min(P,u)
        P*=x
    return q,s,M,sh

def main():
    for q,c,ints,delta in [
        (1,Q(2,25),[(8380,8382),(14608,14610),(29100,29102)],Q(1,16)),
        (2,Q(1,50),[(17422,17424),(24801,24803),(37420,37422)],Q(9,500))]:
        assert Cbounds(q)[0]>2*c
        for j,(aa,bb) in enumerate(ints):
            a,b=Q(aa,10000),Q(bb,10000)
            al,ah=derivative_poly_bounds(q,c,a)
            bl,bh=derivative_poly_bounds(q,c,b)
            assert (ah<0 and bl>0) if j%2==0 else (al>0 and bh<0)
            assert lower_F(q,c,a,b)>delta
        if q==2:
            assert Q(ints[0][0],10000)>1
            assert lower_F(q,c,Q(1),Q(1))>Q(1,5)
    assert 12*(logb(Q(31,20))[0]-Q(11,31))-logb(Q(190,81))[1]>Q(1,10)
    assert 2*logb(2)[1]<Q(7,5)
    assert logb(4)[0]>Q(13,10)
    assert logb(3)[1]<Q(9,8)
    for b in (2,3):
        for c in (2,3):
            assert max(min(1,k%b)-Q(k%b,b)+min(b,k)-Q(k,c)
                       for k in range(b*c+1))<=Q(b*c-1,3)
    shadows=[]
    for N in range(1,8):
        q,s,M,sh=box_shadow(3,N)
        assert q==1
        theta=logb(Q(N,M))[1]/logb(2)[0]
        E=Q(sh,N)-(3-Q(s,2)-theta/2)
        assert E<Q(3,16)
        shadows.append(sh)
    assert shadows==[3,5,7,8,10,11,12]
    print("PASS six stationary brackets, endpoint, four log bounds, four radix pairs, seven small shadows")

if __name__=="__main__":
    main()
