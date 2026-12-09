"""Independent A63 exact polygon intersection replay for Fano Remark 9."""
from fractions import Fraction as F
from itertools import combinations
P=[(-2,-2),(-2,2),(-1,1),(-1,-1),(3,-2),(0,-1),(1,0)]
L=[(1,2,3),(1,4,5),(1,6,7),(2,4,6),(2,5,7),(3,4,7),(3,5,6)]

def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def add(a,b):return(a[0]+b[0],a[1]+b[1])
def mul(t,a):return(t*a[0],t*a[1])
def orient(a,b,c):return cross(sub(b,a),sub(c,a))
def inside(p,T):
    a,b,c=T;ss=[orient(a,b,p),orient(b,c,p),orient(c,a,p)]
    return all(x>=0 for x in ss) or all(x<=0 for x in ss)
def intersect(a,b,c,d):
    u=sub(b,a);v=sub(d,c);w=sub(c,a);D=cross(u,v)
    if D:
        t=F(cross(w,v),D);s=F(cross(w,u),D)
        return {add(a,mul(t,u))} if 0<=t<=1 and 0<=s<=1 else set()
    if cross(w,u):return set()
    return {p for p in (a,b,c,d) if all(min(q[i],r[i])<=p[i]<=max(q[i],r[i]) for q,r in [(a,b),(c,d)]for i in [0,1])}
T=[tuple(P[i-1]for i in l)for l in L]
assert all(orient(*t) for t in T)

def common(tris):
    cand=set(p for t in tris for p in t)
    seg=[(a,b)for t in tris for a,b in combinations(t,2)]
    for (a,b),(c,d) in combinations(seg,2):cand.update(intersect(a,b,c,d))
    return {p for p in cand if all(inside(p,t)for t in tris)}

found=[]
for j in combinations(range(1,8),3):
    v=common([T[i-1]for i in j])
    if v:found.append(j);print(''.join(map(str,j)),sorted(v))
assert found==sorted(L)
assert all(sum(i in l and j in l for l in L)==1 for i,j in combinations(range(1,8),2))
print('PASS: independently enumerated all 35 triangle intersections')
s=F(1001,1000)
Tp=[]
for tri in T:
    c=tuple(F(sum(p[i] for p in tri),3)for i in range(2));Tp.append(tuple(add(c,mul(s,sub(p,c)))for p in tri))
found2=[j for j in combinations(range(1,8),3)if common([Tp[i-1]for i in j])]
assert found2==sorted(L)
assert all(all(orient(a,b,P[j-1])!=0 for a,b in combinations(Tp[i-1],2)) and inside(P[j-1],Tp[i-1]) for j,l in enumerate(L,1) for i in l)
print('PASS: rational 1001/1000 homothetic expansion, every allowed witness strictly interior')
