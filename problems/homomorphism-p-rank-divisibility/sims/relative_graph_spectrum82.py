"""Finite checks for the relative graph formula and Newton normal form.
No finite enumeration is used in the proof.
"""
from itertools import product
from math import gcd, prod

def graph(p, highdim, lowdim, ks, alphas, padding, exclusive, oldcount):
    V = list(product(range(p), repeat=lowdim))
    W = [v for v in V if not any(v[highdim:])]
    zero = (0,)*lowdim
    def dep(a,b):
        return all((a[i]*b[j]-a[j]*b[i])%p==0
                   for i in range(lowdim) for j in range(i))
    labels = [i for i,k in enumerate(ks) for _ in range(k)]
    lowers = [i for i,a in enumerate(alphas) for _ in range(a)] + [-1]*padding
    # Old graph can have a nontrivial dependence constraint. Its count
    # is not assumed to be a monomial.
    old = [v for v in product(V, repeat=oldcount)
           if oldcount<2 or dep(v[0],v[1])]
    count=0
    for top in product(W,repeat=len(labels)):
        if any(labels[i]!=labels[j] and
               ((any(top[i]) and any(top[j])) if exclusive else not dep(top[i],top[j]))
               for i in range(len(top)) for j in range(i)):
            continue
        a = sum(all(dep(w,v) for w in top for v in o) for o in old)
        b = prod(sum(all(dep(w,v) for w,i in zip(top,labels) if i!=j)
                     for v in V) for j in lowers)
        count += a*b
    X,Y=len(W),len(V)
    C=sum(alphas)+padding
    L=sum(ks)
    S=lambda k:(p**k-1)//(p-1)
    rank2=sum((X**k-1-S(k)*(X-1))*Y**a for k,a in zip(ks,alphas))
    baseline=len(old)*Y**C
    if exclusive:
        rank1=(X-1)*sum(S(k)*p**(C+oldcount-a)*Y**a for k,a in zip(ks,alphas))
    else:
        rank1=(X-1)*(S(L)*p**(C+oldcount)+sum(
            S(k)*p**(C+oldcount-a)*(Y**a-p**a) for k,a in zip(ks,alphas)))
    assert count==baseline+rank2+rank1, (p,highdim,lowdim,ks,alphas,padding,exclusive,count)
    return 1

def normal(p,M,t,closed,commutes):
    # Small principal-unit cases: compare both parameterizations pointwise.
    B=[]; x=1
    while x not in B:
        B.append(x);x=x*p%M
    m=len(B); A=range(1,M,gcd(M,p-1))
    h=len(list(A))//m
    pts=list(product(range(m), repeat=t))
    def val(q,n):
        return prod(prod((p**ni-p**i) for i in range(qi))
                    for ni,qi in zip(n,q))%M
    qs=[q for q in product(range(m),repeat=t) if any(q)]
    qs.sort(key=lambda q:(sum(q),q))
    os=[M//gcd(M,val(q,q)) for q in qs]
    active=[(q,o) for q,o in zip(qs,os) if o>1]
    addsize=prod(o for q,o in active)
    if addsize>200000:
        return None
    def polynomial_ok(f):
        D=dict(zip(pts,f))
        for i in range(t):
            e=tuple(int(j==i) for j in range(t))
            if closed[i] and D[e] not in B:
                return False
            if commutes[i][i] and any(
                D[tuple(k if j==i else 0 for j in range(t))]!=pow(D[e],k,M)
                for k in range(m)):
                return False
        for n in pts:
            s=[i for i,x in enumerate(n) if x]
            if len(s)>1 and commutes[s[0]][s[-1]]:
                a=s[0]
                u=tuple(n[i] if i==a else 0 for i in range(t))
                v=tuple(0 if i==a else n[i] for i in range(t))
                if D[n]!=D[u]*D[v]%M:
                    return False
        return True
    vs=[tuple(val(q,n) for n in pts) for q,o in active]
    target=set()
    for c in product(*(range(o) for q,o in active)):
        f=tuple((1+sum(a*v[j] for a,v in zip(c,vs)))%M for j in range(len(pts)))
        if polynomial_ok(f):
            target.add(f)
    generators=[]
    for i in range(t):
        generators.append((tuple(pow(p,n[i],M) for n in pts),m))
        if not closed[i]:
            generators.append((tuple((2*pow(p,n[i],M)-1)%M for n in pts),h))
    for (q,o),v in zip(active,vs):
        s=[i for i,x in enumerate(q) if x]
        if sum(q)>=2 and not commutes[s[0]][s[-1]]:
            generators.append((tuple((1+x)%M for x in v),o))
    got={tuple(prod(pow(v[j],a,M) for (v,o),a in zip(generators,c))%M
               for j in range(len(pts))) for c in product(*(range(o) for v,o in generators))}
    assert got==target
    assert len(got)==prod(o for v,o in generators)
    return len(got)

if __name__=="__main__":
    n=0
    for p in (2,3):
        for hd,ld in ((1,1),(1,2),(2,2)):
            for ks,aa,pad,old in [((1,1),(1,0),1,2),((2,1),(1,1),0,1),((2,),(0,),1,2)]:
                for excl in (False,True):
                    n+=graph(p,hd,ld,ks,aa,pad,excl,old)
    print("relative graph cases",n)
    for p,M in ((3,8),(3,16),(5,16),(7,9),(7,27)):
        for t in (1,2):
            for cut in range(t+1):
                # Heights below cut centralize the others; high heights
                # can all have noncommuting and nonclosed root sets.
                C=[[i<cut or j<cut for j in range(t)] for i in range(t)]
                for nonclosed in (False,True):
                    z=normal(p,M,t,[i<cut or not nonclosed for i in range(t)],C)
                    if z is not None:
                        print("normal form",p,M,t,cut,nonclosed,z)
    print("PASS")
