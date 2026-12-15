"""Exact coefficient and residual-family checks for off-center-zero PS4.
Run with Python 3 and SymPy. All expansions use rational arithmetic.
"""
from functools import lru_cache
from itertools import combinations, product
from fractions import Fraction
from math import comb
import sympy as s
from sympy.polys.rings import ring

N = 8
I = (0, 2, 3, 4)
a, c, d, e = syms = s.symbols('a c d e')

@lru_cache(None)
def power(i, colors, l, n):
    if i == 0:
        assert isinstance(l, int)
        t = [int(j in colors and j != 0) for j in range(n+1)]
        p = [1]+[0]*n
        for _ in range(l):
            p = [sum(p[j]*t[k-j] for j in range(k+1)) for k in range(n+1)]
        return p
    p = [1]+[0]*n
    js = [j for j in colors if j != 0 and j != i]
    for k in range(1, n+1):
        for v in product(range(k+1), repeat=len(js)):
            if sum(vv*j for vv,j in zip(v,js)) != k:
                continue
            m = sum(v)
            p[k] += s.prod(l-j for j in range(m))/s.prod(s.factorial(vv) for vv in v)
        p[k] = s.expand(p[k])
    return p

@lru_cache(None)
def states(Z, K):
    out = []
    for colors in combinations(range(4), K):
        if 0 not in colors:
            continue  # order >=9; positive palettes contribute nothing through q^8
        for cs in product(colors, repeat=5):
            if any(x == y for x,y in zip(cs,cs[1:])) or any((cs[i] == 0) != (i in Z) for i in I):
                continue
            sm = sum(cs)
            if sm <= N:
                out.append((colors,cs,sm))
    return out

def calc(Z, vals, K):
    L = dict(zip(I, syms)); L.update(zip(Z, vals))
    R = [0]*(N+1)
    for colors,cs,sm in states(Z,K):
        if sm+sum(vals) > N:
            continue
        p = [1]+[0]*(N-sm)
        for i in I:
            pp = power(cs[i],colors,L[i],N-sm)
            p = [s.expand(sum(p[j]*pp[k-j] for j in range(k+1))) for k in range(N-sm+1)]
        for j in range(sm,N+1):
            R[j] += p[j-sm]
    return [s.expand(x) for x in R]

# Tuple = (R3[q^4],R3[q^5],R3[q^6],F4[q^7],F4[q^8]).
# All omitted Z/zero-count choices must give the zero tuple.
H=a+c+e
expected = {
    ((),()):(0,1,d+3,8,4*a+6*c+6*e+8*d+10),
    ((0,),(1,)):(0,0,0,0,6),
    ((2,),(1,)):(0,0,0,0,8),
    ((3,),(1,)):(2,4,2*H+11,12,14*H+22),
    ((3,),(2,)):(0,2,5,0,20),
    ((3,),(3,)):(0,0,2,0,0),
    ((4,),(1,)):(0,2,c+d+6,10,8*a+10*c+10*d+16),
    ((4,),(2,)):(0,0,2,0,14),
    ((0,2),(1,1)):(0,0,2,0,14),
    ((0,3),(1,1)):(0,0,2,0,14),
    ((0,4),(1,1)):(0,0,1,0,10),
    ((2,4),(1,1)):(0,0,2,0,14),
    ((0,2,4),(1,1,1)):(0,2,5,0,20),
    ((0,2,4),(1,1,2)):(0,0,2,0,0),
    ((0,2,4),(1,2,1)):(0,0,2,0,0),
    ((0,2,4),(2,1,1)):(0,0,2,0,0),
}
checked=set()
for k in range(5):
    for Z in combinations(I,k):
        ss=states(Z,4)
        if not ss:
            continue
        minimum=min(sm for _,_,sm in ss)
        for vals in product(range(1,N-minimum+1),repeat=k):
            if sum(vals)>N-minimum:
                continue
            R2,R3,R4=[calc(Z,vals,K) for K in (2,3,4)]
            F4=[R4[j]-R3[j]+R2[j] for j in range(N+1)]
            got=(R3[4],R3[5],R3[6],F4[7],F4[8])
            want=expected.get((Z,vals),(0,)*5)
            assert all(s.expand(x-y)==0 for x,y in zip(got,want)),(Z,vals,got,want)
            checked.add((Z,vals))
assert set(expected)<=checked
print('PASS coefficient identities:',len(checked),'zero-set/count cases')

# Exact fourth moment: uniform palette of size 3, uniform proper tree coloring.
R,A,C,D,E=ring('a,c,d,e',s.QQ)
L=(A,R.zero,C,D,E)
M=R.zero; ct=0
for colors in combinations((-3,-1,1,3),3):
    leaf={}
    for color in colors:
        xs=[s.QQ(x) for x in colors if x!=color]
        mu=sum(xs)/2; v=sum((x-mu)**2 for x in xs)/2
        w=sum((x-mu)**3 for x in xs)/2
        f=sum((x-mu)**4 for x in xs)/2-3*v*v
        leaf[color]=(mu,v,w,f)
    for cs in product(colors,repeat=5):
        if any(x==y for x,y in zip(cs,cs[1:])):
            continue
        ct+=1
        m=sum(cs)+sum(L[i]*leaf[z][0] for i,z in enumerate(cs))
        v=sum(L[i]*leaf[z][1] for i,z in enumerate(cs))
        w=sum(L[i]*leaf[z][2] for i,z in enumerate(cs))
        f=sum(L[i]*leaf[z][3] for i,z in enumerate(cs))
        M+=m**4+6*m*m*v+4*m*w+3*v*v+f
assert ct==comb(4,3)*3*2**4
M=(M/ct).as_expr()
def delta(T,Tp):
    return s.expand(M.subs(dict(zip(syms,T)),simultaneous=True)-M.subs(dict(zip(syms,Tp)),simultaneous=True))
assert delta((1,2,4,6),(2,1,4,6))==-24
finite=[]
for A in range(2,33):
    for E in range(2,6):
        if A+6*E>32 or E>A+4:
            continue
        b=20*(E-A-4); k=A+6*E-32
        if k==0:
            assert b!=0
            continue
        x=Fraction(b,k)
        if x.denominator!=1 or x<1:
            continue
        x=int(x); ep=E+x-4; D=Fraction(x*(A+E-3),4)
        if ep>=2 and (E==2)==(ep==2) and D.denominator==1 and D>=1:
            T=(A,x+1,int(D),E); Tp=(A+4,1,int(D),ep)
            diff=delta(T,Tp); assert diff<0
            finite.append((T,Tp,int(diff)))
assert len(finite)==10
assert [z[2] for z in finite]==[-11952,-10830,-104624,-7029204,-125397776,-1944432,-6153850,-78882140,-411955882,-4910905902]
t=s.symbols('t')
families=[((8*t+4,3,15*t+7,22*t+13),(8*t+8,1,15*t+7,22*t+11),-2*(36250*t**3+46819*t**2+20184*t+2848)),
          ((8*t+6,4,75*t+48,92*t+61),(8*t+10,1,75*t+48,92*t+60),-3*(183100*t**3+365826*t**2+242246*t+53169))]
for T,Tp,want in families:
    assert s.expand(delta(T,Tp)-want)==0
    assert all(v<0 for v in s.Poly(want,t).coeffs())
print('PASS fourth moment:',ct,'palette/spine states;',len(finite)+1,'isolated pairs; two all-order polynomial families')
