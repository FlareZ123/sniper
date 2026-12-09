"""Exact necessary clique-vector bounds for alpha=5, mult(-1)=2.
Python 3 standard library only. Run: python3 strict_bound_agent87.py.
Graph-to-arithmetic proof is in strict-bound-agent87.md; no graph sample.
"""
from itertools import combinations, combinations_with_replacement
from functools import lru_cache as memo
from bisect import bisect_right
from math import prod, isqrt
from fractions import Fraction

INF = 10**6
@memo(None)
def shadows(r,k,cap):
    faces=[]; n=0
    while len(faces)<cap:
        n+=1
        faces += [(*s,n) for s in combinations(range(1,n),k-1)
                  if len({x%r for x in (*s,n)})==k]
    faces.sort(key=lambda t:t[::-1]); sets={j:set() for j in range(1,k)}
    tab={j:[0] for j in sets}
    for f in faces[:cap]:
        for j in sets:
            sets[j].update(combinations(f,j)); tab[j].append(len(sets[j]))
    return tab
S5=shadows(5,5,1500); S4=shadows(5,4,3000); S3=shadows(5,3,5000)
A=shadows(4,3,2500); B=shadows(3,3,2500); C=shadows(4,4,3000)

def inv(table,x):
    assert 0<=x<table[-1], (x,table[-1])
    return bisect_right(table,x)-1
@memo(None)
def T(r,v,k):
    return sum(prod(x) for x in combinations([(v+i)//r for i in range(r)],k))
def u(e):return inv(A[2],e)
def U(t):return inv(S4[3],t)
def U4(t):return inv(C[3],t)

def candidates(n):
    assert n<=78 and S5[2][800]>2*n-4
    for p in range(1,800):
        for D in range(1,2*n-2):
            e=2*n-3-D;t=n-2-2*D+p;q=2*p-D
            if e<0 or t<0 or q<=0:continue
            if (S5[4][p]>q or S5[3][p]>t or S4[3][q]>t or
                S5[2][p]>e or S4[2][q]>e or S3[2][t]>e):continue
            if max(S5[1][p],S4[1][q],S3[1][t])>n:continue
            yield p,D,e,t,q

@memo(None)
def min_order(e,t):
    return max(A[1][t],next(v for v in range(1,2*e+1) if T(4,v,2)>=e))

def tri_bound(d,l):
    if d==0:return 0
    a,r=divmod(2*l,d)
    g=max(0,((d-r)*a*a+r*(a+1)**2-d*l+2)//3)
    if l==T(3,d,2):return T(3,d,3)
    if 4*l<=d*d:return g
    k=d*d-3*l;assert k>=0
    return max(g,(9*d*l-2*d**3-isqrt(4*k**3)+26)//27)

@memo(None)
def lower(e,t):
    if t==0:return 0
    if t>u(e):return INF
    if t<=inv(B[2],e):return 0
    ans=INF
    for d in range(1,2*e//min_order(e,t)+1):
        for l in range(max(0,t-u(e-d)),min(t,T(3,d,2))+1):
            ans=min(ans,tri_bound(d,l)+lower(e-d,t-l))
    return ans

@memo(None)
def near_turan(v,e,t):
    if e==T(4,v,2):return T(4,v,4) if t==T(4,v,3) else INF
    if v<9 or e<T(4,v,2)-v//4+2:return None
    ans=INF
    for parts in combinations_with_replacement(range(v+1),4):
        if sum(parts)!=v:continue
        pp=[i for i,s in enumerate(parts) for _ in range(s)]
        edges=[(i,j) for i in range(v) for j in range(i+1,v) if pp[i]!=pp[j]]
        if len(edges)<e:continue
        for rem in combinations(edges,len(edges)-e):
            E=set(edges)-set(rem)
            tc=sum(all(uv in E for uv in combinations(S,2)) for S in combinations(range(v),3))
            if tc==t:
                qc=sum(all(uv in E for uv in combinations(S,2)) for S in combinations(range(v),4))
                ans=min(ans,qc)
    return ans

def dense_lb(v,e):
    if 3*e<=v*v:return 0
    k0=3*v*v-8*e;assert k0>=0
    z2=Fraction(k0,3)
    zupper=Fraction(isqrt(k0*3*10**6)+1,3000)
    x=(v**4-6*v*v*z2-8*v*z2*zupper-3*z2*z2)/256
    return max(0,-(-x.numerator//x.denominator))

@memo(None)
def lower_n(e,t,v,lo):
    if t==0:return 0
    if v<min_order(e,t) or v*lo>2*e or v>2*e or t>T(4,v,3) or e>T(4,v,2) or t>u(e):return INF
    if t<=inv(B[2],e):return 0
    near=near_turan(v,e,t)
    if near is not None:return near
    ans=INF
    for d in range(lo,2*e//v+1):
        for l in range(max(0,t-u(e-d),t-T(4,v-1,3)),min(t,T(3,d,2))+1):
            if d==1:
                rest=min(lower_n(e-d,t-l,v-1,1),lower_n(e-d,t-l,v-2,1))
            else:rest=lower_n(e-d,t-l,v-1,d-1)
            ans=min(ans,tri_bound(d,l)+rest)
    return max(ans,dense_lb(v,e))

@memo(None)
def lower2(e,t):
    baseline=lower(e,t)
    if baseline==0 or baseline>=INF:return baseline
    ans=INF
    for v in range(min_order(e,t),2*e+1):
        ans=min(ans,lower_n(e,t,v,1))
        if ans==baseline:break
    return ans

@memo(None)
def global_lower(t,q):
    if q==0:return 0
    if q>U(t):return INF
    if q<=U4(t):return 0
    vmin=max(S4[1][q],S3[1][t]);ans=INF
    for l in range(1,3*t//vmin+1):
        for x in range(max(0,q-U(t-l)),min(q,u(l))+1):
            ans=min(ans,lower2(l,x)+global_lower(t-l,q-x))
    return ans

def main():
    expected={66:(3,129),67:(31,107),68:(66,105),69:(101,99),70:(158,95),71:(242,13),72:(354,12),73:(516,7),74:(693,2)}
    for n in range(5,79):
        cs=list(candidates(n));gap=min((global_lower(t,q)-p for p,D,e,t,q in cs),default=None)
        survivors=[(p,D,e,t,q) for p,D,e,t,q in cs if global_lower(t,q)<=p]
        if n<66:assert not cs
        elif n<=74:assert (len(cs),gap)==expected[n] and not survivors
        else:assert len(survivors)=={75:5,76:18,77:27,78:41}[n]
        if n>=66:print(n,len(cs),gap,len(survivors),flush=True)
    print('PASS: all n<=74 excluded; 75<=n_min<=79, subject to analytic bridge.')

def review_checks():
    assert S5[2][577]==133
    assert all(S5[2][p]+S5[3][p]>p+1 for p in range(1,577))
    assert all(S5[4][p]>=p for p in range(1,128))
    assert [p for p in range(1,256) if S5[4][p]<2*p and S5[4][p]<=p+128]==[132]
    assert S5[4][132]==260
    def multi(offset,parts):
        groups=[]
        for size in parts:groups.append(range(offset,offset+size));offset+=size
        return {(u,v) for P,Q in combinations(groups,2) for u in P for v in Q}
    core=multi(0,(2,2,3,3,4));core.remove((4,10))
    edges=core|multi(14,(1,3,17))|set(sorted(multi(35,(10,11)))[:106])
    adj=[set() for _ in range(130)]
    for u,v in edges:adj[u].add(v)
    ct=[1,0,0,0,0,0,0]
    def dfs(S,k):
        for v in S:
            ct[k]+=1
            if k<6:dfs(S&adj[v],k+1)
    dfs(set(range(130)),1)
    assert ct==[1,130,253,252,260,132,0]
    print('PASS: independent colex shadow checks and literal 130-vertex graph')
if __name__=='__main__':main();review_checks()
