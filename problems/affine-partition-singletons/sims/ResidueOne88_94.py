#!/usr/bin/env python3
"""Exact residue-one exclusion for mass 88 over F_11. Requires NumPy only.
All finite tests use integer arithmetic; no optimization solver or external data.
"""
import collections as C
import itertools as I
import math
import numpy as np

p=11
SQ={1,3,4,5,9}

def inv(x): return pow(x%p,-1,p)
def poly(a,x): return sum(c*pow(x,i,p) for i,c in enumerate(a))%p
def translate(a,h):
    return tuple(sum(a[j]*math.comb(j,i)*pow(h,j-i,p) for j in range(i,len(a)))%p for i in range(len(a)))
def reps(b,heavy=False):
    seen=set(); out=[]
    for T in I.combinations(range(p),b):
        for h in T if heavy else [-1]:
            if (T,h) in seen: continue
            out.append((T,h))
            for a in range(1,p):
                for c in range(p):
                    seen.add((tuple(sorted((a*t+c)%p for t in T)),(a*h+c)%p if heavy else -1))
    assert len(seen)==math.comb(p,b)*(b if heavy else 1)
    return out

def weights(T): return [inv(math.prod(t-u for u in T if t!=u)) for t in T]
def interp(T,k):
    return [[math.prod((t-T[j])*inv(T[i]-T[j]) for j in range(k) if j!=i)%p for i in range(k)] for t in T[k:]]

def profiles():
    """All centered nonconstant polynomials of exact degree d<=6.
    Coefficient d-1 is zero, leading coefficient nonzero. d-1 free digits.
    Records are (ascending coefficient tuple, variance, has-negative-digit).
    """
    R=C.defaultdict(list)
    for d in range(1,7):
        n=p**(d-1)
        idx=np.arange(n,dtype=np.int64)
        A=np.stack([(idx//p**j)%p for j in range(d-1)],axis=1) if d>1 else np.zeros((1,0),dtype=np.int64)
        P=np.array([[pow(x,j,p) for x in range(p)] for j in range(d-1)],dtype=np.int64).reshape(d-1,p)
        base=A@P; top=np.array([pow(x,d,p) for x in range(p)],dtype=np.int64)
        for c in range(1,p):
            v=(base+c*top)%p
            valid=(v!=9).all(axis=1)&((v==10).sum(axis=1)<=1)
            v=np.where(v==10,-1,v); mass=v.sum(axis=1)
            for k in (1,2):
                if k==2 and d>5: continue
                for i in np.flatnonzero(valid&(mass==p*k)):
                    a=tuple(int(x) for x in A[i])+(0,c)
                    q=tuple(int(x) for x in v[i])
                    R[d,k,c].append((a,sum((x-k)**2 for x in q),int(-1 in q)))
    assert all(not R[d,1,c] for d in range(1,5) for c in range(1,p))
    assert all(not R[d,2,c] for d in (1,2) for c in range(1,p))
    assert sum(len(R[5,1,c]) for c in range(1,p))==14
    assert sum(len(R[6,1,c]) for c in range(1,p))==230
    return R

def couple(T,lists,d,w):
    """Require coefficient i / w_t to interpolate in degree <= b-1-i.
    Higher coefficients are already fixed by caller; constant unconstrained.
    """
    b=len(T); out=[]; winv=[inv(x) for x in w]
    mats={i:interp(T,b-i) for i in range(1,d+1)}
    def dfs(j,L):
        if j==0:
            out.extend(I.product(*L)); return
        k=b-j; M=mats[j]; buckets=[]
        for i,rec in enumerate(L):
            z=C.defaultdict(list)
            for a,v,n in rec: z[a[j]*winv[i]%p].append((a,v,n))
            buckets.append(z)
        for x in I.product(*(list(z) for z in buckets[:k])):
            tail=tuple(sum(a*c for a,c in zip(row,x))%p for row in M)
            if all(c in z for c,z in zip(tail,buckets[k:])):
                dfs(j-1,[z[c] for c,z in zip(x+tail,buckets)])
    if all(lists): dfs(d,lists)
    return out

def top_arrays(R,T,h,lam):
    d=len(T)-1; w=weights(T)
    lists=[R[d,2 if t==h else 1,z*lam%p] for t,z in zip(T,w)]
    return couple(T,lists,d-2,w)

def lower_arrays(R,T):
    # degree<=5 with seven rich coordinates; Q5 is affine. All translations.
    rec=C.defaultdict(list); rec[0]=[((1,0,0,0,0,0),0,0)]
    for c in range(1,p):
        for a,v,n in R[5,1,c]:
            for h in range(p): rec[c].append((translate(a,h),v,n))
    w=weights(T); out=set()
    for a,c in I.product(range(p),repeat=2):
        lists=[rec[z*(a+c*t)%p] for t,z in zip(T,w)]
        for x in couple(T,lists,4,w): out.add(tuple((v,n) for _,v,n in x))
    assert all(v%10==0 and n==0 for x in out for v,n in x)
    return out

def six(R):
    nrep=ntypes=0
    for T,h in reps(6,True):
        nrep+=1; types=set()
        for l in range(1,6):
            types.update(tuple(v for _,v,n in x) for x in top_arrays(R,T,h,l))
        ntypes+=len(types); j=T.index(h)
        for n in range(1,13):
            for a in I.combinations_with_replacement(sorted(types),n):
                sums=[sum(x[i] for x in a) for i in range(6)]
                assert not (sums[j]<=220 and all(sums[i] in (110,132) for i in range(6) if i!=j)),(T,h,a)
    print('six: representatives',nrep,'distinct variance types',ntypes)

def distributions():
    P=[[pow(x,i,p) for i in range(5)] for x in range(p)]
    S=set()
    for a in I.product(range(p),repeat=5):
        if not any(a): continue
        v=[sum(x*y for x,y in zip(a,row))%p for row in P]+[a[-1]]
        S.add((v.count(0),sum(x in SQ for x in v),sum(x!=0 and x not in SQ for x in v)))
    assert len(S)==31
    return S

def variance_leaves(types,dist):
    # Class 0/1/2 = zero/square/nonsquare quartic value. Variances halved.
    groups=[sorted([(v,mask) for c,v,mask in types if c==z],key=lambda t:-sum(t[0])) for z in range(3)]
    assert all(groups)
    low=[[min(v[i] for v,m in g) for i in range(7)] for g in groups]
    lt=[min(sum(v) for v,m in g) for g in groups]
    order=sorted(range(3),key=lambda z:dist[z]*len(groups[z])); rem=list(dist)
    ans=[]
    def dfs(k,start,s,mask,chosen):
        if sum(s)+sum(rem[z]*lt[z] for z in range(3))>462: return
        if any(s[i]+sum(rem[z]*low[z][i] for z in range(3))>66 for i in range(7)): return
        if k==3:
            if any(x not in (55,66) for x in s): return
            dirty=sum((x==66)<<i for i,x in enumerate(s))
            if dirty and (dirty&mask)==mask: ans.append((dirty,chosen))
            return
        z=order[k]
        if rem[z]==0: dfs(k+1,0,s,mask,chosen); return
        rem[z]-=1
        for i in range(start,len(groups[z])):
            v,m=groups[z][i]; t=tuple(a+b for a,b in zip(s,v))
            if max(t)<=66: dfs(k,i,t,mask|m,chosen+((z,v,m),))
        rem[z]+=1
    dfs(0,0,(0,)*7,0,())
    return ans

def seven(R):
    D=distributions(); N=0; residual=[]
    for T,_ in reps(7):
        types=set(); lower=lower_arrays(R,T)
        def add(c,x): types.add((c,tuple(v//2 for v,n in x),sum(n<<i for i,(v,n) in enumerate(x))))
        for x in lower: add(0,x)
        for c in (1,2):
            for x in top_arrays(R,T,-1,c): add(c,tuple((v,n) for a,v,n in x))
        leaves=[]
        for d in sorted(D):
            for dirty,a in variance_leaves(types,d):
                assert dirty==127 and d[0]==4
                assert all(not any(v) for z,v,m in a if z==0)
                leaves.append((d,a))
        print('seven:',T,'types',len(types),'residual multisets',len(leaves))
        N+=len(leaves)
        if leaves: residual.append(T)
    assert N==13
    return residual

def local_sets(c):
    """All 12-point positive sets with signed constant-one projections
    on x,y,x+y,x+c*y after subtracting the negative origin.
    """
    out=[]
    for a,b in I.combinations(range(1,p),2):
        cnt=[[2]+[1]*(p-1) for _ in range(3)]; H=[(0,a),(0,b)]
        def ix(x,y): return (y,(x+y)%p,(x+c*y)%p)
        def put(x,y,sign):
            for z,k in enumerate(ix(x,y)): cnt[z][k]-=sign
        def allowed(x,y): return all(cnt[z][k]>0 for z,k in enumerate(ix(x,y)))
        put(0,a,1); put(0,b,1)
        def dfs(todo):
            if not todo:
                assert all(not any(v) for v in cnt)
                out.append(tuple(H)); return
            ysets=[(sum(allowed(x,y) for y in range(p)),x) for x in todo]
            n,x=min(ysets)
            if n==0:return
            for y in range(p):
                if allowed(x,y):
                    put(x,y,1); H.append((x,y)); dfs(todo-{x}); H.pop(); put(x,y,-1)
        dfs(set(range(1,p)))
    assert len(out)==len(set(tuple(sorted(H)) for H in out))
    return out

def lift(T,local):
    # For moments of spatial degree j=4,5,6 the scaled sequences have
    # interpolation degree <= j-4. Already four slices suffice for exclusion.
    w=weights(T); L=[]
    for z in w:
        g=C.defaultdict(list)
        for a in local:
            v=tuple(tuple(x*inv(z)%p for x in m) for m in a)
            g[v[0]].append(v)
        L.append(g)
    common=set.intersection(*(set(g) for g in L)); cnt=[0]*5
    mats={d:interp(T,d-3) for d in (5,6)}
    def dfs(lis,arr):
        i=len(arr); cnt[i]+=1
        if i==4:return
        want={}
        for d in (5,6):
            k=d-3
            if i>=k:
                row=mats[d][i-k]; want[d]=tuple(sum(row[j]*arr[j][d-4][a] for j in range(k))%p for a in range(d+1))
        for v in lis[i]:
            if all(v[d-4]==val for d,val in want.items()): dfs(lis,arr+[v])
    for q in common: dfs([g[q] for g in L],[])
    assert cnt[4]==0,(T,cnt)
    return cnt

def main():
    R=profiles(); six(R); Tlist=seven(R)
    nloc=0
    for c in range(2,p):
        S=local_sets(c); nloc+=len(S); loc=[]
        for H in S:
            assert len(H)==len(set(H))==12 and (0,0) not in H
            M=tuple(tuple(sum(pow(x,i,p)*pow(y,d-i,p) for x,y in H)%p for i in range(d+1)) for d in range(1,7))
            assert all(not any(m) for m in M[:3]);
            if any(M[3]): loc.append(M[3:])
        for T in Tlist: print('lift',T,'c',c,lift(T,loc))
    assert nloc==450
    print('PASS: residue one excluded')
if __name__=='__main__':main()
