"""Exact first/second-moment tests for labelled permutation lifts; stdlib only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, permutations, combinations
from math import factorial as fac, comb


def binary(n,a,b,l):
    if max(0,a+b-n)<=l<=min(a,b):
        return F(comb(a,l)*comb(n-a,b-l),comb(n,b))
    return F(0)


def assignments(counts):
    return set(permutations(tuple(i for i,c in enumerate(counts) for _ in range(c))))


def local_dist(n,a,b):
    aa=(n-sum(a),)+tuple(a);bb=(n-sum(b),)+tuple(b)
    A=tuple(i for i,c in enumerate(aa) for _ in range(c))
    perms=assignments(bb); tables=Counter();diags=Counter()
    r=len(aa)
    for B in perms:
        table=tuple(sum(x==i and y==j for x,y in zip(A,B)) for i in range(r) for j in range(r))
        tables[table]+=1;diags[tuple(table[i*r+i] for i in range(1,r))]+=1
    for table,ct in tables.items():
        p=F(1,fac(n))
        for c in aa+bb:p*=fac(c)
        for c in table:p/=fac(c)
        assert p==F(ct,len(perms)), (n,a,b,table,p,ct)
    dist={l:F(c,len(perms)) for l,c in diags.items()}
    # Check all covariance entries directly from the exact law.
    mean=[sum(p*l[i] for l,p in dist.items()) for i in range(len(a))]
    for i in range(len(a)):
        x,y=F(a[i],n),F(b[i],n)
        assert mean[i]==n*x*y
        for j in range(len(a)):
            u,v=F(a[j],n),F(b[j],n)
            cov=sum(p*(l[i]-mean[i])*(l[j]-mean[j]) for l,p in dist.items())
            target=F(n*n,n-1)*(x*(1-x)*y*(1-y) if i==j else x*y*u*v)
            assert cov==target,(n,a,b,i,j,cov,target)
    return dist,len(tables)


def exact_first(base,n,m):
    val=F(1)
    for a in m:val*=comb(n,a)
    for v in set().union(*map(set,base)):
        idx=[i for i,e in enumerate(base) if v in e]
        a=sum(m[i] for i in idx)
        if a>n:return F(0)
        val*=F(fac(n),fac(n-a))
        for i in idx:val*=F(fac(n-m[i]),fac(n))
    return val


def exact_cross_ratio(base,n,m,b):
    k=len(base[0]); vertices=sorted(set().union(*map(set,base)))
    neighborhoods=[tuple(i for i,e in enumerate(base) if v in e) for v in vertices]
    probs=[local_dist(n,tuple(m[i] for i in I),tuple(b[i] for i in I))[0] for I in neighborhoods]
    ed=[{l:binary(n,m[i],b[i],l) for l in range(max(0,m[i]+b[i]-n),min(m[i],b[i])+1)} for i in range(len(m))]
    ans=F(0)
    for l in product(*(tuple(p) for p in ed)):
        val=F(1)
        for I,p in zip(neighborhoods,probs):val*=p.get(tuple(l[i] for i in I),0)
        for i,e in enumerate(ed):val/=e[l[i]]**(k-1)
        ans+=val
    return ans


def enumerate_lifts(base,n):
    incid=[(i,v) for i,e in enumerate(base) for v in e]
    vertices=sorted(set().union(*map(set,base)));vid={v:i for i,v in enumerate(vertices)}
    allm=list(product(range(n+1),repeat=len(base)))
    feasible=[m for m in allm if exact_first(base,n,m)>0]
    # Precompute all selected label subsets and their edge-type counts.
    subsets=[]
    for m in feasible:
        for ss in product(*(tuple(combinations(range(n),a)) for a in m)):
            subsets.append((m,tuple(i*n+j for i,s in enumerate(ss) for j in s)))
    perms=list(permutations(range(n)));L=0;first=Counter();second=Counter()
    for pp in product(perms,repeat=len(incid)):
        P=dict(zip(incid,pp))
        edges=[sum(1<<(vid[v]*n+P[i,v][j]) for v in e) for i,e in enumerate(base) for j in range(n)]
        vals=Counter()
        for m,s in subsets:
            used=0
            for i in s:
                if used&edges[i]:break
                used|=edges[i]
            else:vals[m]+=1
        first.update(vals)
        for m,a in vals.items():
            for b,c in vals.items():second[m,b]+=a*c
        L+=1
    for m in feasible:assert F(first[m],L)==exact_first(base,n,m)
    for m,b in product(feasible,repeat=2):
        assert F(second[m,b],L)==exact_first(base,n,m)*exact_first(base,n,b)*exact_cross_ratio(base,n,m,b),(base,n,m,b)
    return L,len(feasible),len(feasible)**2


if __name__=='__main__':
    # Triangle and K4 dual: cycles, nontrivial overlap correlations.
    tri=[(0,1),(1,2),(2,0)]
    pairs=list(combinations(range(4),2));dual=[tuple(i for i,p in enumerate(pairs) if v in p) for v in range(4)]
    total=[0,0,0]
    for base,n in [(tri,2),(dual,2),([(0,1),(1,2)],3)]:
        r=enumerate_lifts(base,n);print('literal ensemble:',r);total=[a+b for a,b in zip(total,r)]
    local=0
    for n in range(2,7):
        margins=[a for a in product(range(n+1),repeat=3) if sum(a)<=n]
        for a,b in product(margins,repeat=2):local+=local_dist(n,a,b)[1]
    print('PASS literal lifts, first moments, cross moments:',tuple(total),'local table probabilities and covariance cases:',local)
