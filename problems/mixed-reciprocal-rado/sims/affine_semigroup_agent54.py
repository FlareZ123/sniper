"""Exact replay of two strict extensions of near-harmonic grid rounding."""
from fractions import Fraction as F
from math import gcd,isqrt

def divisors(n):
    lo=[];hi=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            lo.append(d)
            if d*d!=n:hi.append(n//d)
    return lo+hi[::-1]

def affine(q,p):
    out={0:(),1:('split',)}
    for h in divisors(p*p):
        m=h//p+1;s=m*p-h;d=m*(p*p//h)
        for j in range(1,min(p//s,q)+1):
            a=j*s*pow(p,-1,q)%q
            if a not in out or (out[a] and out[a][0]!='split' and j*m<out[a][0]):
                out[a]=(j*m,d,j*s)
    return out

def rep(q,p,t,cert):
    if not cert:return ((t,t*p//q),)
    if cert==('split',):
        assert (t-1)*p%q==0
        y=(t-1)*p//q;return ((t-2,y),(2,2*y))
    M,d,S=cert
    assert (t*p-S)%q==0 and ((t-M)*d+M*p)%q==0
    return ((M,((t-M)*d+M*p)//q),(t-M,(t*p-S)//q))

def check(q,p,t,blocks):
    assert all(m>=0 and x>0 for m,x in blocks)
    assert sum(m for m,x in blocks)==t
    assert sum((F(m,x) for m,x in blocks),F(0))==F(q,p)
    assert all(q*x>=(t-1)*p for m,x in blocks if m)

def main():
    q,p=5,33
    assert {-p%q}.isdisjoint(d%q for d in divisors(p*p))
    cert=affine(q,p);assert len(cert)==q
    for t in range(7,507):check(q,p,t,rep(q,p,t,cert[t%q]))
    print('5/33: 500 exact identities PASS; no two-unit split')
    q,p,g,B=23,624,12,52
    assert gcd(q,p)==1 and p==g*B
    assert sorted(set(d%q for d in divisors(p*p)))==[1,2,3,4,6,8,9,12,13,16,18]
    assert -p%q not in set(d%q for d in divisors(p*p))
    assert sorted(set(range(q))-set(affine(q,p)))==[5,7,10,14,17,19]
    A=[0,4,8,12,13,16,17,20,21,24,25,26,28,29,30,32,33,34,37,38,41,42,45]
    assert len(set(a%q for a in A))==q
    paths={}
    for a in A:
        assert 0<=a<=B
        i,j=next((i,j) for i in range(14) for j in range(5) if 4*i+13*j==a)
        paths[a%q]=(a,[13]*i+[4]*j)
    for t in range(14,1014):
        a,cs=paths[t*B%q]
        assert (t*p-g*a)%q==0
        y=(t*p-g*a)//q;assert y%g==0
        assert all(c*y%(c-1)==0 for c in cs)
        check(q,p,t,[(t-len(cs),y)]+[(1,c*y//(c-1)) for c in cs])
    print('23/624: 1000 exact identities PASS; affine and two-unit tests fail')

if __name__=='__main__':main()
