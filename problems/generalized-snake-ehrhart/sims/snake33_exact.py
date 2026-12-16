#!/usr/bin/env python3
"""Independent exact calculations for regular/generalized snake Ehrhart roots.
Only Python standard library needed for finite disk census; SymPy for Q(sqrt2)
branch interpolation. A word consists of its actual L/R letters (epsilon omitted).
Polynomials use ascending coefficients.
"""
from functools import lru_cache, reduce
from itertools import product
from math import comb, gcd


def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return tuple(z)


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)


def scale(a,c): return tuple(c*x for x in a)


def trimmed(a):
    a=list(a)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a)

@lru_cache(None)
def gamma_ladder(r):
    return tuple(comb(r,2*i)*(comb(2*i,i)//(i+1)) for i in range(r//2+1))

@lru_cache(None)
def gamma_word(w):
    if len(set(w))<=1:return gamma_ladder(len(w)+1)
    b=1
    while b<len(w) and w[-b-1]==w[-1]:b+=1
    p=w[:-b]
    return trimmed(add(mul(gamma_word(p),gamma_ladder(b)),
        mul(gamma_word(p[:-1]),add(gamma_ladder(b+1),scale(gamma_ladder(b),-1)))))


def hstar(w):
    r=len(w)+1
    h=[0]*(r+1)
    for i,g in enumerate(gamma_word(w)):
        for j in range(r-2*i+1):h[i+j]+=g*comb(r-2*i,j)
    return tuple(h)


def delannoy(a,b):
    return sum(comb(a,j)*comb(b,j)*2**j for j in range(min(a,b)+1))


def qpoly(h):
    r=len(h)-1
    q=(0,)*(r+1)
    for j,c in enumerate(h):
        p=(1,)
        for i in range(j):p=mul(p,(-r-3-2*i,1))
        for i in range(r-j):p=mul(p,(r+3+2*i,1))
        q=add(q,scale(p,c))
    assert len(q)==r+1 and all(q[i]==0 for i in range(1-r%2,r+1,2))
    return q


def primitive(a):
    d=reduce(gcd,a)
    if not d:return tuple(a)
    return tuple(v//d for v in a)


def schur(a):
    """Strict inside / strictly outside / boundary-inconclusive; exact integers."""
    a=primitive(a);steps=[]
    while len(a)>1:
        n=len(a)-1;lo,hi=a[0],a[-1]
        steps.append((n,abs(lo),abs(hi)))
        if abs(lo)>abs(hi):return 'outside',steps
        if abs(lo)==abs(hi):return 'boundary',steps
        a=primitive(tuple(hi*a[i]-lo*a[n-i] for i in range(1,n+1)))
    return 'inside',steps


def disk(h):
    r=len(h)-1;q=qpoly(h)
    # remove y^epsilon, then set Z=(y/(r+1))^2
    return schur(tuple(q[2*k+r%2]*(r+1)**(2*k) for k in range(r//2+1)))


def census(max_r=12):
    first=None
    for r in range(1,max_r+1):
        words=[''] if r==1 else ('L'+''.join(t) for t in product('LR',repeat=r-2))
        counts={key:0 for key in ('inside','outside','boundary')};out=[]
        for w in words:
            h=hstar(w)
            status,steps=disk(h);counts[status]+=1
            if status=='outside':out.append(w)
        print('r=',r,'words up to L/R flip:',counts,'first outside:',out[:6],flush=True)
        if out and first is None:first=(r,out)
    print('minimal violating rank/words:',first)
    print('regular family:')
    for r in range(1,17):
        h=tuple(delannoy(r-j,j) for j in range(r+1))
        w=''.join('LR'[i%2] for i in range(r-1))
        assert hstar(w)==h
        status,steps=disk(h)
        print(r,status,steps[-1] if steps else None)


def branch_check():
    from sympy import QQ, sqrt, symbols, expand
    K=QQ.algebraic_field(sqrt(2));q=K.from_sympy(sqrt(2));one=K.one;zero=K.zero
    M=8
    # sqrt(8+8w+w^2) from the identity s(w)^2=8+8w+w^2.
    root=[2*q]
    for k in range(1,M+1):
        v=K.convert(8 if k==1 else 1 if k==2 else 0)
        root.append((v-sum((root[i]*root[k-i] for i in range(1,k)),zero))/(2*root[0]))
    lam=tuple((root[k]+K.convert(2 if k==0 else 1 if k==1 else 0))/2 for k in range(M+1))
    norm=tuple(v/lam[0] for v in lam)
    den=tuple(v/root[0] for v in root)
    inv=[one]
    for k in range(1,M+1):inv.append(-sum((den[i]*inv[k-i] for i in range(1,k+1)),zero))
    def tmul(a,b):return mul(a,b)[:M+1]
    def tp(a,n):
        p=(one,)
        while n:
            if n&1:p=tmul(p,a)
            a=tmul(a,a);n//=2
        return p
    def eplus(r):
        f=tmul(tp(norm,r+1),inv)
        # For each j, e_m(J=j) = coefficient of X^(r-m).
        rows=[]
        for j in range(M+1):
            v=(1,)
            for i in range(j):v=mul(v,(1,-r-3-2*i))[:M+1]
            for i in range(r-j):v=mul(v,(1,r+3+2*i))[:M+1]
            rows.append(v)
        ans=[]
        for m in range(1,M+1):
            y=[K.convert(rows[j][m]) for j in range(m+1)]
            val=zero
            for k in range(m+1):
                val+=y[0]*f[k]
                y=[b-a for a,b in zip(y,y[1:])]
            ans.append(val)
        return ans
    R=symbols('R');rs=range(8,25)
    vals=[eplus(r) for r in rs]
    assert all(v[m]==zero for v in vals for m in (0,2,4,6))
    def interpolate(values):
        a=list(values);p=0;b=1
        for k in range(len(values)):
            p+=K.to_sympy(a[0])*b
            b=b*(R-8-k)/(k+1)
            a=[v-u for u,v in zip(a,a[1:])]
        return expand(p)
    e=[interpolate([v[m-1] for v in vals]) for m in (2,4,6,8)]
    a,b,c,d=e
    p8=expand(2*a**4-8*a*a*b+4*b*b+8*a*c-8*d)
    print('e2,e4,e6,e8 (dominant branch):')
    for m,z in zip((2,4,6,8),e):print(m,z)
    print('p8 leading branch polynomial:',p8)
    # Independent degree bounds <=2m for e_m, <=16 for p8; r>=8
    # 17 exact rows suffice to certify the interpolations.
    # Check A16's exact p8 coefficient table (ascending r-degree).
    # Print machine-readable rational pairs for exact comparison in review.
    from sympy import Poly
    for i in range(9,-1,-1):
        z=expand(p8).coeff(R,i)
        print('p8',i,z)
    from sympy import Rational as Q
    expected=[(Q(177,8),-Q(33,2)),(Q(50741,120),-Q(2529,8)),(Q(10461,4),-Q(29293,16)),(Q(344189,36),-Q(321839,48)),(Q(97467,4),-Q(276251,16)),(Q(1205821,30),-Q(453433,16)),(38935,-Q(54975,2)),(Q(62648,3),-Q(29673,2)),(5738,-4035),(Q(5551,9),-Q(1315,3))]
    assert expand(p8-sum((a+b*sqrt(2))*R**i for i,(a,b) in enumerate(expected)))==0
    low,high=Q(141421356237309,10**14),Q(141421356237310,10**14)
    assert low**2<2<high**2
    def bounds(z):
        a=z.coeff(sqrt(2),0);b=z.coeff(sqrt(2),1)
        return (a+min(b*low,b*high),a+max(b*low,b*high))
    shifted=expand(p8+R*(R+1)**8).subs(R,R+17).expand()
    assert all(bounds(shifted.coeff(R,i))[1]<0 for i in range(10))
    assert bounds(shifted.coeff(R,0))[1]<-800000000
    print('all shifted p8+r(r+1)^8 coefficients negative, constant < -8e8')
    for k,P,C in zip(range(1,5),e,[5,5,5,5]):
        assert Poly(P,R).degree()==3*k
        total=Q(0)
        for i in range(3*k+1):
            v=expand(P).coeff(R,i)
            # Bound both algebraic conjugates by coefficientwise triangle.
            total+=(abs(v.coeff(sqrt(2),0))+high*abs(v.coeff(sqrt(2),1)))/17**(3*k-i)
        print('conjugate e bound',2*k,float(total),'<=',C)
        assert total<=C
    # For |eta|<5^(-r-1), normalized coefficients <=6, changes <=11|eta|.
    # Termwise product telescoping, all degrees have normalized factor r^12.
    Cs=[5]*4;weights=[11]*4;B=[6]*4
    terms=[(2,[4,0,0,0]),(8,[2,1,0,0]),(4,[0,2,0,0]),(8,[1,0,1,0]),(8,[0,0,0,1])]
    error=0
    for coeff,powers in terms:
        for j,k in enumerate(powers):
            if k:
                term=coeff*k*weights[j]
                for i,pow_ in enumerate(powers):term*=B[i]**(pow_-(i==j))
                error+=term
    print('error bound constant:',error)
    assert error<40000
    assert 40000*17**12<10000000*5**18
    assert Q(18,17)**12<5
    print('PASS all r>=17 from monotonicity of r^12/5^(r+1)')

if __name__=='__main__':
    census()
    branch_check()
