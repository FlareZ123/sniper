"""Exact all-parameter integer-polynomial certificate. No external dependencies."""
from itertools import product

def norm(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return p
def add(p,q):
    return norm([(p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q)))])
def scale(c,p): return norm([c*x for x in p])
def mul(p,q):
    r=[0]*(len(p)+len(q))
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return norm(r)
def summ(ps):
    s=[]
    for p in ps: s=add(s,p)
    return s
def mon(k): return [0]*k+[1]
def power(p,k):
    q=[1]
    for _ in range(k): q=mul(q,p)
    return q
def interval(p,a,b):
    return summ(scale(c,mul(power([a,b],i),power([1,1],len(p)-1-i))) for i,c in enumerate(p))
def shift(p,a):
    return summ(scale(c,power([a,1],i)) for i,c in enumerate(p))
def nonneg(p): return all(c>=0 for c in p)
def nu(i): return int(i in [0,2])
d=[[0,1],[0,-1],[-2,2],[-3,2,-1],[2,-2],[0,-1],[0,-1]]
ts=[]
for k in range(15):
    ts.append(add(scale(nu(k),mon(k)),scale(-1,summ(mul(mul(d[j],mon(j-1)),ts[k-j]) for j in range(1,min(6,k)+1)))))
base=[]
for i in range(6):
    row=[]
    for j in range(6):
        raw=add(summ(mul(mul(mul(d[r],d[s]),mon(r+s)),ts[i+j+4-r-s]) for r in range(i+1) for s in range(j+1)),scale(-nu(i)*nu(j),mon(i+j+6)))
        assert all(x==0 for x in raw[:i+j+3])
        row.append(raw[i+j+3:])
    base.append(row)
assert all(base[i][j]==base[j][i] for i,j in product(range(6),repeat=2))
q1=[[1],[1]]
q2=[[0,10],[0,10],[20,-10],[0,1],[-20,10]]
q3=[[0,0,1],[0,0,1],[0,2,-1],[0,-2,2],[-2,1,-3,1]]
def wmul(p,q):
    return [summ(mul(p[i],q[k-i]) for i in range(len(p)) if 0<=k-i<len(q)) for k in range(len(p)+len(q)-1)]
def transformed(q,i,j):
    return summ(mul(mul(q[r],q[s]),base[i-r][j-s]) for r,s in product(range(len(q)),repeat=2) if 0<=i-r<6 and 0<=j-s<6)
for q,regions in [(q1,[(1,2)]),(q2,[(2,3),(3,6)]),(q3,[(6,None)])]:
    for a,b in regions:
        tr=lambda p: interval(p,a,b) if b is not None else shift(p,a)
        assert all(nonneg(tr(scale(-1,p))) for p in wmul(d,q)[1:])
        assert all(nonneg(tr(p)) for p in wmul([[1],[],[1]],q))
    for a,b in ([(2,6)] if q==q2 else regions):
        tr=lambda p: interval(p,a,b) if b is not None else shift(p,a)
        K=len(q)+5
        assert all(nonneg(tr(transformed(q,i,j))) for i in range(K) for j in range(i,K))
        print("region",a,b,"supermultiplicativity cells",K*(K+1)//2,"PASS")
