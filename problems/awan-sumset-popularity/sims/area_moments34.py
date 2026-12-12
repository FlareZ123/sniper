"""Exact seeded diagnostics for cyclic support-polygon area contractions.
Requires support_span99.py. These samples are not a classification.
"""
from support_span99 import sample, minimum_fan, rank, det, add, dot, wt
from itertools import combinations, product
from functools import cmp_to_key
from collections import Counter
from random import Random

def neg(p): return (-p[0],-p[1])
def sub(p,q): return add(p,neg(q))
def half(p): return 0 if p[1]>0 or (p[1]==0 and p[0]>=0) else 1
def cmp(p,q):
    if half(p)!=half(q):return half(p)-half(q)
    t=det(p,q);return -1 if t>0 else 1 if t<0 else 0

def cyclic(z):return sorted(range(len(z)),key=cmp_to_key(lambda i,j:cmp(z[i],z[j])))
def fan_order(F):
    L=sorted(F,key=cmp_to_key(cmp)); t=next(i for i in range(len(L)) if det(L[i],L[(i+1)%len(L)])<0)
    return L[t+1:]+L[:t+1]

def coeff(F,R,z):
    return tuple(v for j in range(len(z)) for v in max([(0,0)]+list(R),key=lambda p:dot(z[j],p)))

def terms(F,z,h):
    out=[(1,0,coeff(F,(p,),z)) for p in F];order=fan_order(F);a,b=order[0],order[-1]
    if len(F)==2:
        v=coeff(F,(a,b),z)
        if dot(v,[x for w in z for x in w])<=h:
            out.append((-1,None,v))
        return out
    for p,q in combinations(F,2):
        if abs(det(p,q))!=1 or {p,q}=={a,b}:continue
        v=coeff(F,(p,q),z)
        if dot(v,[x for w in z for x in w])<=h:out.append((-1,1,v))
    for p,q in combinations(F,2):
        if abs(det(p,q))!=1 or add(p,q) not in F or {p,q}=={a,b}:continue
        v=coeff(F,(p,q,add(p,q)),z)
        if dot(v,[x for w in z for x in w])<=h:out.append((1,2,v))
    return out

def area(v,order):
    C=[v[2*i:2*i+2] for i in order]
    return sum(det(a,b) for a,b in zip(C,C[1:]+C[:1]))

def matrix(T,k,kind=False):
    return [[sum(s*((1-a) if kind else 1)*v[i+2]*v[j+2] for s,a,v in T) for j in range(2*(k-1))] for i in range(2*(k-1))]

def pair_matrix(Q,i,j,k):
    V=[]
    for b in (0,1):
        v=[0]*(2*k);v[2*i+b]=1;v[2*j+b]=-1;V.append(v[2:])
    return [[sum(x*Q[t][u]*y for t,x in enumerate(v) if x for u,y in enumerate(w) if y) for w in V] for v in V]

def ears(F,z):
    L=fan_order(F);E=[]
    for t,r in enumerate(L):
        p=L[t-1] if t else neg(L[-1]);q=L[t+1] if t+1<len(L) else neg(L[0])
        if add(p,q)!=r:continue
        A=[j for j,s in enumerate(z) if dot(s,p)>0>dot(s,q)];B=[j for j,s in enumerate(z) if dot(s,p)<0<dot(s,q)]
        assert A and B
        E.append((r,p,q,A,B))
    return E

def main():
    rng=Random(1701);stat=Counter()
    for _ in range(200000):
        h=rng.randrange(20,250);s=sample(5,h,rng)
        if s is None:continue
        z,P=s;F=minimum_fan(P,0);base={min(p,neg(p)) for p in F}
        for i in range(5):assert {min(p,neg(p)) for p in minimum_fan(P,i)}==base
        stat['profiles']+=1
        if len(F)<3:continue
        T=terms(F,z,h);order=cyclic(z)
        for s,a,v in T:assert area(v,order)==a;stat['polygon_terms']+=1
        ntri=sum(a==1 for s,a,v in T);ne=sum(a==2 for s,a,v in T)
        assert ne==0 or ntri>=2*ne+2
        S2=matrix(T,5);Q=matrix(T,5,True);assert rank(S2)>=3;assert rank(Q)>=3
        stat['rank_diagnostics']+=1;stat['max_fan']=max(stat['max_fan'],len(F))
        if len(F)>=4:
            E=ears(F,z);assert len(E)==2
            _,_,_,A,B=E[0];_,_,_,C,D=E[1];assert not(set(A+B)&set(C+D))
            for i,j in list(product(A,B))+list(product(C,D)):
                R=pair_matrix(Q,i,j,5);assert R[0][0]>0 and R[0][0]*R[1][1]>R[0][1]**2
                stat['ear_pair_PD']+=1
        if stat['rank_diagnostics']>=2000:break
    print(dict(stat))
if __name__=='__main__':main()
