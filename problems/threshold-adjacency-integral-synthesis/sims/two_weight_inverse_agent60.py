"""Exact threshold two-weight quotient spectral synthesis (Agent 60).
Requires sympy. alpha and beta are distinct nonzero rational weights.
Word is alternating (a1,b1,...,am,bm), all positive integers.
"""
from itertools import product
from math import isqrt
import sympy as sp

t,y=sp.symbols('t y')

def poly(z,x=t):
    return sp.Poly(z,x,domain=sp.QQ)

def exact_div(a,b,x=t):
    q,r=poly(a,x).div(poly(b,x))
    if not r.is_zero: raise ValueError('inexact polynomial division')
    return q.as_expr()

def decompose(z,alpha,beta):
    """Unique E(y)+t*O(y), y=(t+alpha)(t+beta)."""
    p=poly(z); E=O=0; yt=(t+alpha)*(t+beta)
    while not p.is_zero:
        d=p.degree(); k=d//2; c=p.LC()
        if d%2: O+=c*y**k
        else: E+=c*y**k
        p-=poly(c*yt**k*(t if d%2 else 1))
    return E,O

def as_y(z,alpha,beta):
    E,O=decompose(z,alpha,beta)
    if O!=0: raise ValueError('not reflection-invariant')
    return E

def forward(word,alpha,beta):
    """Direct determinant of equitable quotient (independent of inverse)."""
    weights=[alpha,beta]*(len(word)//2)
    Q=sp.Matrix(len(word),len(word),lambda i,j: weights[i]*(word[i]-1) if i==j else weights[max(i,j)]*word[j])
    return poly(Q.charpoly(t).as_expr()).as_expr()

def norm_factors(N,alpha,beta):
    p=poly(N)
    if p.is_zero:
        yield sp.Integer(0); return
    if p.degree()%2: return
    d=p.degree()//2; c2=p.LC()*(-1)**d
    if c2<=0: return
    num,den=map(int,c2.as_numer_denom()); u,v=isqrt(num),isqrt(den)
    if u*u!=num or v*v!=den:return
    refl=lambda z: poly(z.subs(t,-alpha-beta-t)).monic().as_expr()
    fs={q.monic().as_expr():r for q,r in p.factor_list()[1]}
    families=[]
    while fs:
        q,r=fs.popitem(); qr=refl(q)
        if qr==q:
            if r%2:return
            families.append([q**(r//2)])
        else:
            if fs.pop(qr,None)!=r:return
            families.append([q**e*qr**(r-e) for e in range(r+1)])
    for factors in product(*families):
        K=sp.prod(factors)*sp.Rational(u,v)
        yield sp.expand(K); yield sp.expand(-K)

def synthesize(f,alpha,beta):
    """All positive integer alternating words with prescribed quotient f."""
    alpha,beta=map(sp.Rational,(alpha,beta)); delta=alpha-beta
    if alpha*beta*delta==0: raise ValueError('weights must be nonzero and distinct')
    f=poly(f)
    if f.degree()<2 or f.degree()%2 or f.LC()!=1:return []
    m=f.degree()//2; f=f.as_expr(); tp=-alpha-beta-t
    yt=(t+alpha)*(t+beta); w=2*t+alpha+beta
    E,O=decompose(f*delta,alpha,beta)
    E=E.subs(y,yt) if hasattr(E,'subs') else E
    O=O.subs(y,yt) if hasattr(O,'subs') else O
    F=E-alpha*O; H=-delta*F+2*yt*O
    N=sp.expand(-4*yt*(delta**2*f*f.subs(t,tp)+alpha*beta*w**2*yt**(2*m-1)))
    answers=set()
    for K in norm_factors(N,alpha,beta):
        try:
            Kr=K.subs(t,tp); Y=exact_div(K-Kr,2*w); L=(K+Kr)/2
            B=exact_div(L-H,alpha*w**2); X=F-alpha*delta*B
            A=(Y+X)/(2*alpha); D=(Y-X)/(2*beta); G=(O+alpha*B)/beta
            A,B,C,D=(as_y(v,alpha,beta) for v in (A,B,yt*G,D))
            A,B,C,D=map(sp.sympify,(A,B,C,D)); rev=[]
            for _ in range(m):
                b0=B.subs(y,0)
                if b0==0:raise ValueError('zero peeling denominator')
                b=-D.subs(y,0)/(delta*b0)
                if not (b.is_Integer and b>0):raise ValueError('invalid b')
                Cp=exact_div(C+b*delta*A,y,y); Dp=exact_div(D+b*delta*B,y,y)
                d0=Dp.subs(y,0)
                if d0==0:raise ValueError('zero peeling denominator')
                a=b0/(delta*d0)
                if not (a.is_Integer and a>0):raise ValueError('invalid a')
                Ap=exact_div(A-a*delta*Cp,y,y); Bp=exact_div(B-a*delta*Dp,y,y)
                A,B,C,D=Ap,Bp,Cp,Dp; rev.append((int(a),int(b)))
            if (A,B,C,D)!=(1,0,0,1):continue
            word=tuple(v for pair in reversed(rev) for v in pair)
            if forward(word,alpha,beta)!=f: raise AssertionError('internal reconstruction error')
            answers.add(word)
        except ValueError:pass
    return sorted(answers)

if __name__=='__main__':
    from random import Random
    rng=Random(60159)
    cases=[(1,1),(2,3,2,2),(3,2,1,3),(7,4,3,8),(6,3,8,7)]
    cases += [tuple(rng.randint(1,6) for _ in range(2*m)) for m in range(1,6) for _ in range(4)]
    for alpha,beta in [(1,-1),(2,1),(3,-2)]:
        for word in cases:
            f=forward(word,alpha,beta); ans=synthesize(f,alpha,beta)
            assert word in ans,(word,alpha,beta,f,ans)
        print(alpha,beta,len(cases),'exact round trips passed',flush=True)
    print('Seidel example:',synthesize(forward((2,3,2,2),1,-1),1,-1))
