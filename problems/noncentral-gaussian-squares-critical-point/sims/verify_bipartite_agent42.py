from fractions import Fraction as F
from itertools import product
from math import factorial, prod


def comps(k, n):
    if n == 1:
        if k >= 1:
            yield (k,)
        return
    for i in range(1, k-n+2):
        for t in comps(k-i, n-1):
            yield (i,)+t


def weight(v, z):
    return F(factorial(sum(v))) * prod(F(x)**m / (factorial(m)*factorial(m-1)) for m,x in zip(v,z))


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def shifted(v,i,d):
    return v[:i]+(v[i]+d,)+v[i+1:]


def pair_factor(v, r):
    m=sum(v)
    if m<2:
        return F(0)
    return F(dot(v,r)**2-dot(v,tuple(t*t for t in r)),m*(m-1))


def check(a,b,u,v,K):
    p,q=len(a),len(b); A0=sum(a); bm=max(b); count=0
    for k in range(max(p,q),K+1):
        for g in comps(k,q):
            B=dot(g,b)
            if k==1:
                for al in comps(k,p):
                    assert dot(al,a)*B <= A0*bm
                    count+=1
                continue
            D=F(max(B-bm,0),k-1)
            C2=pair_factor(g,b)
            assert C2>=D*D
            plus={}; minus={}
            for al in comps(k,p):
                A=dot(al,a); w=weight(al,u)*weight(g,v)
                paid=F(0)
                for i,ai in enumerate(a):
                    if ai==0 or al[i]<2: continue
                    ap=shifted(al,i,1); am=shifted(al,i,-1)
                    wp=weight(ap,u)*weight(g,v); wm=weight(am,u)*weight(g,v)
                    P=wp*F(ap[i]*ai*A,k*(k+1))
                    M=wm*C2*F(am[i]*ai,A-ai)
                    assert P==w*F(ai*A,k*al[i])*u[i]
                    assert M==w*C2*F(al[i]*(al[i]-1)**2*ai,k*(A-ai))/u[i]
                    target=w*F((al[i]-1)*ai,k)*D
                    assert P*M>=target*target
                    paid+=target
                    plus[ap]=plus.get(ap,F(0))+P
                    minus[am]=minus.get(am,F(0))+M
                assert paid==w*F(A-A0,k)*D
                assert w*F(A0*bm,k)+paid>=w*F(A*B,k*k)
                count+=1
            for ap,mass in plus.items():
                assert mass<=weight(ap,u)*weight(g,v)*pair_factor(ap,a)
            for am,mass in minus.items():
                assert mass<=weight(am,u)*weight(g,v)*C2
    return count


if __name__=='__main__':
    n=0
    # Includes zeros, heterogeneous source ratios, singleton parts, unequal parts.
    for p,q in product(range(1,4),repeat=2):
        for a,b in product(product(range(2),repeat=p),product(range(3),repeat=q)):
            n+=check(a,b,tuple(F(i+1,i+2) for i in range(p)),tuple(F(j+2,j+1) for j in range(q)),5)
    print('PASS', n, 'balanced occupation payment certificates')
