"""Exact low-degree coefficient identities for central-zero five-spine PS4.
Python 3 + SymPy. Symbolic in every unrestricted leaf count.
"""
from functools import lru_cache
from itertools import combinations, product
import sympy as s
N=9
I=(0,1,3,4)
a,b,d,e=syms=s.symbols('a b d e')
X=a+e; Y=b+d; S=X+Y
@lru_cache(None)
def power(i,colors,l,n):
    p=[1]+[0]*n
    if i==0:
        assert isinstance(l,int)
        t=[int(j in colors and j!=0) for j in range(n+1)]
        for _ in range(l):
            p=[sum(p[j]*t[k-j] for j in range(k+1)) for k in range(n+1)]
        return p
    js=[j for j in colors if j!=0 and j!=i]
    for k in range(1,n+1):
        for v in product(range(k+1),repeat=len(js)):
            if sum(vv*j for vv,j in zip(v,js))!=k:continue
            p[k]+=s.prod(l-j for j in range(sum(v)))/s.prod(s.factorial(vv) for vv in v)
        p[k]=s.expand(p[k])
    return p
@lru_cache(None)
def states(Z,K):
    out=[]
    for colors in combinations(range(4),K):
        if 0 not in colors:continue
        for cs in product(colors,repeat=5):
            if any(x==y for x,y in zip(cs,cs[1:])) or any((cs[i]==0)!=(i in Z) for i in I):continue
            sm=sum(cs)
            if sm<=N:out.append((colors,cs,sm))
    return out

def calc(Z,vals,K):
    L=dict(zip(I,syms));L.update(zip(Z,vals));R=[0]*(N+1)
    for colors,cs,sm in states(Z,K):
        if sm+sum(vals)>N:continue
        p=[1]+[0]*(N-sm)
        for i in I:
            pp=power(cs[i],colors,L[i],N-sm)
            p=[s.expand(sum(p[j]*pp[k-j] for j in range(k+1))) for k in range(N-sm+1)]
        for j in range(sm,N+1):R[j]+=p[j-sm]
    return [s.expand(x) for x in R]

# Universal tuple (r4,r5,r6,f7,f8); q<=8, hence no omitted positive palettes.
low={
    ((),()):(0,0,4,8,4*S+10),
    ((0,),(1,)):(0,2,d+e+6,10,8*b+10*d+10*e+16),
    ((0,),(2,)):(0,0,2,0,14),
    ((1,),(1,)):(0,0,1,0,10),
    ((3,),(1,)):(0,0,1,0,10),
    ((4,),(1,)):(0,2,a+b+6,10,10*a+10*b+8*d+16),
    ((4,),(2,)):(0,0,2,0,14),
    ((0,3),(1,1)):(0,0,2,0,14),
    ((1,4),(1,1)):(0,0,2,0,14),
    ((0,4),(1,1)):(2,4,2*Y+11,12,14*Y+22),
    ((0,4),(1,2)):(0,2,5,0,20),
    ((0,4),(2,1)):(0,2,5,0,20),
    ((0,4),(1,3)):(0,0,2,0,0),
    ((0,4),(2,2)):(0,0,2,0,0),
    ((0,4),(3,1)):(0,0,2,0,0),
    ((1,3),(1,1)):(0,2,5,0,20),
    ((1,3),(1,2)):(0,0,2,0,0),
    ((1,3),(2,1)):(0,0,2,0,0),
}
# High-region tuple (r7,f9) for endpoints>=3, inner counts>=2.
P=a*e;Q=b*d;T=a*d+b*e
base=X**2+Y**2-P-Q+T+X+2*Y+5
high={
    ((),()):(2*S+1,2*base+12*S+10),
    ((0,),(3,)):(2,18),
    ((4,),(3,)):(2,18),
    ((1,),(2,)):(1,12),
    ((3,),(2,)):(1,12),
    ((1,3),(2,2)):(2,0),
}
mins={0:3,1:2,3:2,4:3};checked=set();high_checked=set()
for k in range(5):
    for Z in combinations(I,k):
        ss=states(Z,4)
        if not ss:continue
        m=min(sm for _,_,sm in ss)
        for vals in product(range(1,N-m+1),repeat=k):
            if sum(vals)>N-m:continue
            R2,R3,R4=[calc(Z,vals,K) for K in (2,3,4)]
            F4=[R4[j]-R3[j]+R2[j] for j in range(N+1)]
            key=Z,vals
            got=(R3[4],R3[5],R3[6],F4[7],F4[8]);want=low.get(key,(0,)*5)
            assert all(s.expand(x-y)==0 for x,y in zip(got,want)),(key,got,want)
            checked.add(key)
            if all(v>=mins[i] for i,v in zip(Z,vals)):
                got=(R3[7],F4[9]);want=high.get(key,(0,0))
                assert all(s.expand(x-y)==0 for x,y in zip(got,want)),(key,got,want)
                high_checked.add(key)
assert set(low)<=checked and set(high)<=high_checked
print('PASS central-zero coefficient identities:',len(checked),'universal cases,',len(high_checked),'high-region cases')

# Check algebraic formulas used in the reconstruction argument.
J=Q+X+T; L=6*(X+T)-5*P
assert s.expand(base-(X**2+Y**2-P-2*Q+J+2*Y+5))==0
x,y=s.symbols('x y')
assert s.expand(x*x+y*y+2*y-((y+1)**2+(x-1)**2+2*(x-1)))==0
r,bb,xx,yy=s.symbols('r bb xx yy')
jj=bb*(yy-bb)+xx+r*(yy-bb)+bb*(xx-r)
ll=6*(xx+r*(yy-bb)+bb*(xx-r))-5*r*(xx-r)
assert s.expand(jj-(r*(xx+yy)-(r-1)*xx+bb*(xx+yy-2*r-bb)))==0
assert s.expand(ll-(6*r*(xx+yy)+(6-11*r+6*bb)*xx-12*r*bb+5*r*r))==0
print('PASS exact algebraic identities')
