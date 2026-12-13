from fractions import Fraction as Q
from functools import lru_cache

def weights(n,a,b):
    return [None]+[Q(d)**a for d in range(1,n)], [None]+[Q(e)**b for e in range(1,n)]

def max_index(n,Dmax,a,b):
    dweight,eweight=weights(n,a,b)
    if Dmax==2:
        return 2*eweight[n-1]+sum(dweight[2]*eweight[max(i,n-1-i)] for i in range(1,n-1))
    c=Dmax-2
    best=None
    for D in range((n+c-1+c)//(c+1),n-c):
        K=n-D-1
        q,r=divmod(K,c)
        z=2*eweight[D]
        for i in range(1,D):
            x=c if i<=q else r if i==q+1 else 0
            e=D-(i+1)//2
            z+=dweight[x+2]*eweight[e]+(x*eweight[e+1] if x else 0)
        if best is None or z>best:
            best=z
    return best

def min_index(n,Dmax,a,b):
    dweight,eweight=weights(n,a,b)
    if Dmax==2:
        return max_index(n,Dmax,a,b)
    C=Dmax-1
    def balanced(k,l):
        v,u=divmod(l,k)
        return (k-u)*dweight[1+v]+(u*dweight[2+v] if u else 0)
    @lru_cache(None)
    def costs(k,l):
        base=balanced(k,l)
        forced=dweight[Dmax]+balanced(k-1,l-C) if l>=C+1 else None
        return base,forced
    best=None
    # Candidate centers: even D=2R, odd D=2R+1.
    for D in range(2,n):
        R=D//2
        w=(D+1)//2
        @lru_cache(None)
        def tail(t,k,m,need):
            # k is current layer size; m is count left AFTER current layer.
            if t==R:
                return k*eweight[D] if m==0 and not need else None
            rem=R-t-1
            out=None
            for l in range(2,min(C*k,m-2*rem)+1):
                cost,forced=costs(k,l)
                for force,v in ((False,cost),(True,forced)):
                    if v is None or force and not need:
                        continue
                    sub=tail(t+1,l,m-l,need and not force)
                    if sub is not None:
                        z=eweight[w+t]*v+sub
                        if out is None or z<out:
                            out=z
            return out
        if D%2:
            z=tail(0,2,n-2,True)
            if z is not None and (best is None or z<best):
                best=z
        else:
            for k in range(2,min(Dmax,n-1)+1):
                z=tail(1,k,n-1-k,k!=Dmax)
                if z is not None:
                    z+=dweight[k]*eweight[R]
                    if best is None or z<best:
                        best=z
        tail.cache_clear()
    return best

if __name__=='__main__':
    import networkx as nx
    import sys
    m=int(sys.argv[1]) if len(sys.argv)>1 else 12
    pairs=[(-1,1),(-2,1),(-1,2),(-3,4),(-4,1)]
    count=0
    for n in range(3,m+1):
        extrema={}
        for T in nx.nonisomorphic_trees(n):
            deg=dict(T.degree()); D=max(deg.values());ecc=nx.eccentricity(T)
            for a,b in pairs:
                z=sum(Q(deg[v])**a*Q(ecc[v])**b for v in T)
                key=(D,a,b)
                lo,hi=extrema.get(key,(z,z));extrema[key]=(min(lo,z),max(hi,z))
        for (D,a,b),(lo,hi) in extrema.items():
            assert min_index(n,D,a,b)==lo,(n,D,a,b,'min',lo,min_index(n,D,a,b))
            assert max_index(n,D,a,b)==hi,(n,D,a,b,'max',hi,max_index(n,D,a,b))
            count+=1
        print(n,len(extrema),'PASS')
    print('PASS',count,'(n,Delta,a,b) exact comparisons')
