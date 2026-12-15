"""Exact low-degree coefficient identities for multiple-zero five-spine PS4.
Python 3 + SymPy. Symbolic in every unrestricted leaf count.
"""
from functools import lru_cache
from itertools import combinations, product
import sympy as s
N=8
a,b,c,d,e=s.symbols('a b c d e')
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

# Tuple (r3,r5,r6,f7,f8). Use only r3,r5,f7 for adjacent/triple zeros.
# Omitted entries are identically zero at the selected degrees.
adj={
    ((),()):(0,1,16),
    ((0,),(1,)):(0,2,10),
    ((3,),(1,)):(0,4,12),
    ((3,),(2,)):(0,2,0),
    ((4,),(1,)):(0,4,20),
    ((0,4),(1,1)):(0,4,12),
    ((0,4),(1,2)):(0,2,0),
    ((0,4),(2,1)):(0,2,0),
}
S=a+c+e
sep={
    ((),()):(2,2*(S+4),(a*a+c*c+e*e+11*S+16)/2,10*S+16,4*S*S+a*a+c*c+e*e+15*S+2*c+18),
    ((0,),(1,)):(0,2,c+6,10,10*c+8*e+16),
    ((0,),(2,)):(0,0,2,0,14),
    ((2,),(1,)):(0,0,0,0,8),
    ((4,),(1,)):(0,2,c+6,10,8*a+10*c+16),
    ((4,),(2,)):(0,0,2,0,14),
    ((0,2),(1,1)):(0,0,2,0,14),
    ((0,4),(1,1)):(0,0,1,0,10),
    ((2,4),(1,1)):(0,0,2,0,14),
    ((0,2,4),(1,1,1)):(0,2,5,0,20),
    ((0,2,4),(1,1,2)):(0,0,2,0,0),
    ((0,2,4),(1,2,1)):(0,0,2,0,0),
    ((0,2,4),(2,1,1)):(0,0,2,0,0),
}
triple={
    ((),()):(2,2*(a+e+4),10*(a+e)+24),
    ((0,),(1,)):(0,4,20),
    ((4,),(1,)):(0,4,20),
    ((0,4),(1,1)):(0,4,12),
    ((0,4),(1,2)):(0,2,0),
    ((0,4),(2,1)):(0,2,0),
}
for I,syms,tab,full in [((0,3,4),(a,d,e),adj,False),((0,2,4),(a,c,e),sep,True),((0,4),(a,e),triple,False)]:
    states.cache_clear();checked=set()
    for k in range(len(I)+1):
        for Z in combinations(I,k):
            ss=states(Z,4)
            if not ss:continue
            m=min(sm for _,_,sm in ss)
            for vals in product(range(1,N-m+1),repeat=k):
                if sum(vals)>N-m:continue
                R2,R3,R4=[calc(Z,vals,K) for K in (2,3,4)]
                F4=[R4[j]-R3[j]+R2[j] for j in range(N+1)]
                key=Z,vals
                got=(R3[3],R3[5],R3[6],F4[7],F4[8]) if full else (R3[3],R3[5],F4[7])
                want=tab.get(key,(0,)*len(got))
                assert all(s.expand(x-y)==0 for x,y in zip(got,want)),(I,key,got,want)
                checked.add(key)
    assert set(tab)<=checked
    print('PASS pattern',I,len(checked),'symbolic cases')

# Exact independent ordinary polynomial enumeration; includes all palettes.
def poly(T,K,limit):
    p=[0]*(limit+1)
    for C in combinations(range(4),K):
        for cs in product(C,repeat=5):
            if any(x==y for x,y in zip(cs,cs[1:])):continue
            w=sum(cs)
            if w>limit:continue
            v=[0]*(limit+1);v[w]=1
            for i,l in enumerate(T):
                for _ in range(l):v=[sum(v[j-z] for z in C if z!=cs[i] and j>=z) for j in range(limit+1)]
            p=[x+y for x,y in zip(p,v)]
    return tuple(p)
# Two residual exceptional pairs; their R3[q^6] differ by six.
for A,B in [((2,0,6,0,11),(4,0,11,0,4)),((2,0,7,0,12),(3,0,12,0,6))]:
    assert poly(A,3,6)[6]-poly(B,3,6)[6]==6
# All five-spine trees with S<=4: no reliance on a larger historical census.
count=0
for S0 in range(2,5):
    seen={}
    for T in product(range(S0+1),repeat=5):
        if sum(T)!=S0 or T[0]==0 or T[-1]==0 or T>T[::-1]:continue
        signature=tuple(poly(T,K,3*(S0+5)) for K in (2,3,4))
        assert signature not in seen,(T,seen.get(signature))
        seen[signature]=T;count+=1
print('PASS two exceptional pairs and',count,'small-order trees')
