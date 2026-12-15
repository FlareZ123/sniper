"""Independent exact Wronskian and derivative-lift checks (stdlib only)."""
from itertools import permutations
from math import comb
from fractions import Fraction

def add(a,b):
    c = [0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i] += v
    for i,v in enumerate(b): c[i] += v
    return c

def mul(a,b):
    if not a or not b: return []
    c = [0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j] += u*v
    return c

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def derivative(a):
    return [i*a[i] for i in range(1,len(a))]

def wronskian(d,ms):
    n=len(ms)
    rows=[[[comb(d,j) for j in range(m+1)] for m in ms]]
    for _ in range(n-1): rows.append([derivative(a) for a in rows[-1]])
    s=[]
    for p in permutations(range(n)):
        term=[(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))]
        for i,j in enumerate(p): term=mul(term,rows[i][j])
        s=add(s,term)
    return trim(s)

def ev(a,x):
    return sum(c*x**i for i,c in enumerate(a))

def proportional(a,b):
    return len(a)==len(b) and bool(a) and all(x*b[-1]==y*a[-1] for x,y in zip(a,b))

w3=wronskian(9,[1,2,3])
w4=wronskian(9,[1,2,3,5])
w5=wronskian(9,[1,2,3,5,9])
assert w3==[0,0,18144,54432]
assert w4==[0,0,0,18289152,109734912,164602368]
assert w5==[0]*5+[221225582592*comb(5,i) for i in range(6)]
x=Fraction(-1,3)
assert ev(w3,x)==ev(w4,x)==ev(derivative(w4),x)==0
assert ev(derivative(w3),x)!=0 and ev(derivative(derivative(w4)),x)!=0
assert ev(w5,x)!=0
print("d=9, N=4:",w3,w4,w5, "exact witness passed")
for q in range(1,4):
    ms=list(range(q))+[q+1,q+2,q+3,q+5,q+9]
    for k,target in [(3,w3),(4,w4),(5,w5)]:
        assert proportional(wronskian(9+q,ms[:q+k]),target)
    print("q=",q,"derivative-lift exact checks passed")
