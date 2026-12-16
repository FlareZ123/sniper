"""Eventual rotation denominator orientation criterion, exact diagnostics."""
from fractions import Fraction as F
from math import gcd

def raw_B(q,r,upper):
    z=[2*((-i*r)%q)-q+(not upper) for i in range(q)]
    A=B=0
    for zi in z:
        B-=2*zi*A
        A+=q*q+(2 if upper else -1)-3*zi*zi
    assert A==0
    return B

def accept_tail(q,p):
    if gcd(p,q)!=1:return False
    delta=p*p%(4*q*q)
    if 3*delta==q*q-1:
        return q in (2,7) or raw_B(q,p%q,False)>0
    if 3*delta==q*q+2:
        return raw_B(q,p%q,True)<0
    return False

def factor(n):
    out=[];p=2
    while p*p<=n:
        if n%p==0:
            a=0
            while n%p==0:n//=p;a+=1
            out.append((p,a))
        p+=1
    if n>1:out.append((n,1))
    return out

def tail_count(q):
    f=factor(q); k=len(f)
    lower=all((p==2 and a==1) or p%3==1 for p,a in f)
    upper=all(p%24 in (1,5,19,23) for p,a in f)
    return (2 if q in (2,7) else 2**(k-1))*int(lower)+2**(k-1)*int(upper)

def third_order(q,r):
    z=[F(2*((-i*r)%q)-(q-1),2*q) for i in range(q)]
    v=F(q*q-1,12*q*q);a=[v-x*x for x in z]
    A=[];Z=[];aa=zz=F(0)
    for ai,zi in zip(a,z):A.append(aa);Z.append(zz);aa+=ai;zz+=zi
    assert aa==zz==0
    y=-sum(A)/q
    C=sum(ai*ai for ai in a)/2-sum((y+Ai)**2 for Ai in A)+sum(Zi*Zi*(ai+a[i-1]) for i,(Zi,ai) in enumerate(zip(Z,a)))
    return y,C

def main():
    congruences=0
    for q in range(2,201):
        if q%3==0:continue
        d=q
        while d%2==0:d//=2
        for r in range(1,q):
            if gcd(r,q)!=1:continue
            for upper in (False,True):
                B=raw_B(q,r,upper)
                assert B==-raw_B(q,q-r,upper)
                if d>1:
                    c=F(15*r*B,q)-2*(r**4+3)
                    assert gcd(c.denominator,d)==1 and c.numerator%d==0,(q,r,upper,c)
                    congruences+=1
    print('localized congruences checked:',congruences)
    for q in range(2,81):
        candidates=[p for p in range(2*q*q) if accept_tail(q,p)]
        assert len(candidates)==tail_count(q),(q,candidates,tail_count(q))
    print('CRT tail counts checked: q=2..80')
    for r in (3,4):
        y,C=third_order(7,r);print('q=7, r=',r,'y=',y,'C=',C);assert C==F(4,2401)
    from weighted_rotation_rational_agent12 import all_weight_census
    _,families,_,unresolved=all_weight_census(20)
    assert not unresolved
    expected={(q,p) for q in range(2,21) for p in range(2*q*q) if accept_tail(q,p)}
    assert expected=={(q,p) for q,p,_,_ in families}
    print('all-weight q<=20 symbolic tails agree')

if __name__=='__main__':main()
