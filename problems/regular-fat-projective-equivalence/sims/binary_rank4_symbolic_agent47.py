"""Exact all-field binary rank-four recognition certificate. Python 3, stdlib only.
Polynomials over F2 in x,y are sets of monomial exponent pairs; operations are exact.
"""
from itertools import combinations
from collections import Counter

Z=frozenset(); O=frozenset({(0,0)}); X=frozenset({(1,0)}); Y=frozenset({(0,1)})
def add(*ps):
    out=set()
    for p in ps: out.symmetric_difference_update(p)
    return frozenset(out)
def mul(*ps):
    out=O
    for p in ps:
        a=set()
        for i,j in out:
            for k,l in p:
                m=(i+k,j+l)
                if m in a: a.remove(m)
                else: a.add(m)
        out=frozenset(a)
    return out
def powp(p,n):
    return mul(*([p]*n))
def poly(*terms):
    return frozenset(terms)
def det(p,q):
    return add(mul(p[0],q[1]),mul(p[1],q[0]))
def coeffs(forms,p,q,skip):
    out=[O]
    for j,(a,b) in enumerate(forms):
        if j in skip: continue
        u=add(mul(a,q[0]),mul(b,q[1]))
        v=add(mul(a,p[0]),mul(b,p[1]))
        assert u and v
        nxt=[Z]*(len(out)+1)
        for k,c in enumerate(out):
            nxt[k]=add(nxt[k],mul(c,v))
            nxt[k+1]=add(nxt[k+1],mul(c,u))
        out=nxt
    return out

def verify_pair():
    A=[O,X,add(O,X)]; B=[O,Y,add(O,Y)]
    forms=[(O,Z),(Z,O)]+[(a,b) for a in A for b in B]
    bad={det(a,b) for a,b in combinations(forms,2)}
    assert Z not in bad
    xy=mul(X,Y); xp=add(X,O); yp=add(Y,O); delta=add(X,Y); dp=add(delta,O)
    b1=add(xy,O); b2=add(xy,Y,O); b3=add(xy,X,O); b4=add(xy,X,Y)
    e=poly((4,2),(4,1),(4,0),(2,4),(2,2),(2,0),(1,4),(1,1),(0,4),(0,2))
    g=poly(*[(0,j) for j in range(7)])
    cases=[
        ((Z,O),(O,O), {4:(mul(X,xp),g),8:(mul(delta,dp),e)},
         {4:poly((4,0),(2,2),(2,1),(1,2),(1,1),(1,0),(0,2),(0,1)),8:poly((0,4),(0,2),(0,0))},
         [b1,b2,b3,b4]),
        ((O,O),(Y,O), {1:(mul(delta,dp),e),
          4:(powp(yp,2),poly((6,3),(6,2),(5,3),(5,2),(4,3),(4,2),(3,3),(3,2),(2,6),(2,5),(2,4),(2,1),(2,0),(1,6),(1,5),(1,4),(1,1),(1,0),(0,3),(0,2))),
          5:(powp(yp,2),poly((6,4),(6,3),(5,4),(5,3),(4,4),(4,3),(3,4),(3,3),(2,6),(2,5),(2,2),(2,1),(2,0),(1,6),(1,5),(1,2),(1,1),(1,0),(0,4),(0,3))),
          8:(mul(Y,Y,b1,b2),poly((4,4),(4,3),(4,2),(2,4),(2,2),(2,0),(1,3),(1,0),(0,2),(0,0)))},
         {1:poly((2,4),(2,2),(1,4),(1,2)),4:O,5:poly((0,2)),8:poly((0,4),(0,3),(0,2),(0,1))},
         [yp,yp,b3,b4]),
        ((O,O),(Y,X), {1:(mul(delta,dp),e),
          4:(powp(delta,3),poly((5,3),(5,2),(4,4),(4,2),(3,5),(3,2),(2,5),(2,4),(2,3),(2,1),(2,0),(1,2),(1,0),(0,2),(0,1))),
          5:(powp(delta,3),poly((5,4),(5,3),(4,5),(4,3),(3,5),(3,4),(3,2),(3,1),(3,0),(2,3),(2,0),(1,3),(1,1),(0,3),(0,2))),
          8:(mul(X,X,Y,Y,delta,b4),poly((4,2),(4,0),(3,3),(3,0),(2,4),(2,2),(2,0),(0,4),(0,3),(0,2)))},
         {1:poly((2,1),(2,0),(1,2),(1,0),(0,2),(0,1),(0,0)),4:dp,5:O,8:poly((2,0),(1,1),(0,2),(0,0))},
         [delta,b1,b2,b3])]
    # Each divisor factor is nonzero at an admissible specialization; they
    # are explicit products of pair determinants, checked below by division.
    factorlists=[{4:[X,xp],8:[delta,dp]},
                 {1:[delta,dp],4:[yp,yp],5:[yp,yp],8:[Y,Y,b1,b2]},
                 {1:[delta,dp],4:[delta,delta,delta],5:[delta,delta,delta],8:[X,X,Y,Y,delta,b4]}]
    for k,(p,q,eqs,ms,hf) in enumerate(cases):
        skip=[j for j,(a,b) in enumerate(forms) if not add(mul(a,p[0]),mul(b,p[1])) or not add(mul(a,q[0]),mul(b,q[1]))]
        assert len(skip)==2
        cs=coeffs(forms,p,q,skip); assert len(cs)==10
        for j,(d,e0) in eqs.items():
            assert all(f in bad for f in factorlists[k][j])
            assert d==mul(*factorlists[k][j])
            assert cs[j]==mul(d,e0)
        assert all(f in bad for f in hf)
        assert add(*(mul(eqs[j][1],m) for j,m in ms.items()))==mul(*hf)
        print('two-block symbolic identity',k+1,'PASS')

def univar(p):
    assert all(j==0 for i,j in p)
    return sum(1<<i for i,j in p)
def rem(a,b):
    assert b
    while a and a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return a
def quo(a,b):
    q=0
    while a and a.bit_length()>=b.bit_length():
        k=a.bit_length()-b.bit_length();q^=1<<k;a^=b<<k
    assert not a
    return q

def verify_single():
    A=[O,X,add(O,X)]
    fs=[(O,Z),(Z,O),(O,O)]+[(a,b) for a in A for b in A if a!=b]
    pts=[(b,a) for a,b in fs]; bad=univar(mul(*(det(a,b) for a,b in combinations(fs,2))))
    assert bad
    results=Counter()
    for tri in combinations(range(9),3):
        if tri==(0,1,2):continue
        p,r,q=[pts[j] for j in tri]
        a=det(p,r);b=det(q,r)
        Q=tuple(mul(a,f) for f in q);P=tuple(mul(b,f) for f in p)
        cs=coeffs(fs,P,Q,tri);assert len(cs)==7
        h=0
        for i in (1,4,5,8):
            c=add(*(cs[i-j] for j in range(4) if 0<=i-j<len(cs)))
            h=gcd(h,univar(c))
        assert h
        while (d:=gcd(h,bad))!=1:h=quo(h,d)
        results[h]+=1
    assert results=={0b1111111:83}
    print('one-block all 83 replacement triples: gcd after nondegenerate saturation = x^6+...+1 PASS')

if __name__=='__main__':
    verify_pair();verify_single()
