"""Exact maximum all-lag centered-rank-one constant-weight block codes.

Use integer coefficient vectors up to sign and gcd to represent rational
one-dimensional subspaces. Search all references and all compatible cliques;
complement symmetry permits weights <=m/2. No floating-point rank test.
Default certified lengths 1..9.
"""
import itertools, math, sys, time

def norm(v):
    if not any(v):return None
    g=math.gcd(*v)
    if next(x for x in v if x)<0:g=-g
    return tuple(x//g for x in v)

def merge(a,b):
    if a is False or b is False:return False
    if any(x is not None and y is not None and x!=y for x,y in zip(a,b)):return False
    return tuple(x if x is not None else y for x,y in zip(a,b))

def sig(a,b,c,m,t):
    # a,b,c are prefix count tuples at residues 0,...,m-1.
    ans=[]
    for l in range(m):
        ds=[]
        for carry,rr in [(0,range(m-l)),(1,range(m-l,m))]:
            v=[0]*(4*t+1); o=2*t+carry*t
            for r in rr:
                s=(r+l)%m
                if a[r]==c[r] or b[s]==c[s]:continue
                v[o+b[s]-a[r]]+=1
                v[o+c[s]-a[r]]-=1
                v[o+b[s]-c[r]]-=1
                v[o+c[s]-c[r]]+=1
            ds.append(norm(v))
        if ds[0] is not None and ds[1] is not None and ds[0]!=ds[1]:return False
        ans.append(ds[0] if ds[0] is not None else ds[1])
    return tuple(ans)

def main(m):
    best=[(0,)*m];start=time.time();totalnodes=0
    for t in range(1,m//2+1):
        words=[tuple(int(i in p) for i in range(m)) for p in itertools.combinations(range(m),t)]
        prefs=[tuple(itertools.accumulate((0,)+w[:-1])) for w in words]
        for ci,c in enumerate(prefs):
            selfsig={}
            for i,a in enumerate(prefs):
                if i==ci:continue
                s=sig(a,a,c,m,t)
                if s is not False:selfsig[i]=s
            if len(selfsig)+1<=len(best):continue
            inds=list(selfsig)
            edges={i:{} for i in inds}
            for ii,i in enumerate(inds):
                for j in inds[ii+1:]:
                    s=merge(selfsig[i],selfsig[j])
                    if s is False:continue
                    s=merge(s,sig(prefs[i],prefs[j],c,m,t))
                    if s is False:continue
                    s=merge(s,sig(prefs[j],prefs[i],c,m,t))
                    if s is False:continue
                    edges[i][j]=edges[j][i]=s
            # Keep a common signature for every lag across all chosen pairs.
            def rec(chosen, remaining, sig0):
                nonlocal best,totalnodes
                totalnodes+=1
                if len(chosen)+1>len(best):
                    best=[words[ci]]+[words[i] for i in chosen]
                while remaining:
                    if len(chosen)+len(remaining)+1<=len(best):return
                    i=remaining.pop()
                    s=merge(sig0,selfsig[i])
                    for j in chosen:
                        s=merge(s,edges[i][j])
                        if s is False:break
                    if s is False:continue
                    rem=[j for j in remaining if j in edges[i] and merge(s,edges[i][j]) is not False]
                    rec(chosen+[i],rem,s)
            rec([],sorted(inds,key=lambda i:len(edges[i])),(None,)*m)
    print('FINAL',m,len(best),math.log2(len(best))/m,totalnodes,time.time()-start,flush=True)
    return len(best)

if __name__=='__main__':
    sizes=list(map(int,sys.argv[1:])) or list(range(1,10))
    expected=(0,1,2,3,4,6,9,12,16,27)
    for m in sizes:
        r=main(m)
        if 1<=m<=9:assert r==expected[m]
