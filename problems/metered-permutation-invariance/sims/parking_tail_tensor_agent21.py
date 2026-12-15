#!/usr/bin/env python3
"""Exact shared hidden moment tensors for arbitrary common-completion horizon.
Visible sites are literal singletons; H is their anonymous contiguous tail.
All arithmetic affecting the verification is exact Python integer arithmetic.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from random import Random
import argparse

C,A,H=0,1,2

@lru_cache(None)
def words(k):
    return tuple(product(range(3),repeat=k))

@lru_cache(None)
def tensor(G, holes, releases, k):
    """Track first k holes (or all when fewer), then shrink after every step.
    releases is a tuple of hidden offsets or -1, length k-1.
    Returned coordinates are in lexicographic C,A,H word order.
    """
    if not k: return (1,)
    x=releases[0] if k>1 else -1
    rr=releases[1:]
    def nxt(h):
        if x>=0:
            assert x not in h
            h=tuple(sorted(h+(x,)))
        return h[:k-1]
    z=holes[0] if holes else G
    v=tensor(G,nxt(holes),rr,k-1)
    a=tuple(z*y for y in v)
    out=[0]*len(v)
    for i,y in enumerate(holes):
        # If i=k-1, all parking outcomes at or beyond this hole
        # have the same truncated continuation; their total mass is G-y.
        last=i==len(holes)-1
        w=(G if last else holes[i+1])-y
        h=holes[:i]+holes[i+1:]
        v1=tensor(G,nxt(h),rr,k-1)
        for j,q in enumerate(v1):out[j]+=w*q
    return v+a+tuple(out)

@lru_cache(None)
def literal_tensor(G,holes,releases,k):
    """Independent untruncated hidden-only recurrence."""
    if not k:return (1,)
    x=releases[0] if k>1 else -1
    rr=releases[1:]
    def nxt(h):return tuple(sorted(h+(x,))) if x>=0 else h
    z=holes[0] if holes else G
    v=literal_tensor(G,nxt(holes),rr,k-1)
    out=[0]*len(v)
    for i,y in enumerate(holes):
        w=(holes[i+1] if i+1<len(holes) else G)-y
        v1=literal_tensor(G,nxt(holes[:i]+holes[i+1:]),rr,k-1)
        for j,q in enumerate(v1):out[j]+=w*q
    return v+tuple(z*y for y in v)+tuple(out)

@lru_cache(None)
def profiles(G,u,flags,k):
    """Feasible first min(k,G-u) holes and exact early hidden releases.
    flags[j] says the jth initially occupied departing age is hidden.
    Only the first k-1 flags matter to the count.
    """
    d=G-u; b=min(k,d); r=sum(flags)
    assert len(flags)==k-1 and 0<=u<=G
    if r>u:return ()
    out=[]
    for holes in combinations(range(G),b):
        rem=tuple(x for x in range(G) if x not in holes)
        for xs in permutations(rem,r):
            if d>b and G-1-holes[-1]-sum(x>holes[-1] for x in xs)<d-b:continue
            xi=iter(xs)
            releases=tuple(next(xi) if f else -1 for f in flags)
            out.append((holes,releases))
    return tuple(out)

@lru_cache(None)
def tensors(G,u,flags,k):
    # Distinct exact row moment vectors. Sort makes replay deterministic.
    return tuple(sorted({tensor(G,h,r,k) for h,r in profiles(G,u,flags,k)}))

def visible_coefficients(L,q,k,score):
    """q is a full projected FIFO queue, with hidden sentinel L.
    Compute B_omega from visible-only paths and expanded boundary factors.
    q may have anonymous hidden entries but visible positions are exact.
    """
    assert 1<=k<=len(q)
    out=[0]*(3**k)
    occupied=set(q)-{L}
    def dfs(j,occ,arr,code,wt):
        if j==k:
            out[code]+=wt*score(q[k:]+arr)
            return
        x=q[j]
        def after(o):
            if x!=L:return o-{x}
            return o
        # H event: hidden successful parking; its entire weight is in tensor.
        dfs(j+1,after(occ),arr+(L,),3*code+H,wt)
        vac=[y for y in range(L) if y not in occ]
        for i,y in enumerate(vac):
            z=vac[i+1] if i+1<len(vac) else L
            o=after(occ|{y})
            dfs(j+1,o,arr+(y,),3*code+C,wt*(z-y))
            if i+1==len(vac):dfs(j+1,o,arr+(y,),3*code+A,wt)
    dfs(0,occupied,(),0,1)
    return tuple(out)

def literal_row(n,L,q,k,score):
    """Independent full FIFO recurrence on physical sites."""
    @lru_cache(None)
    def rec(q,k):
        if not k:return score(tuple(min(L,x) for x in q))
        vac=tuple(y for y in range(n) if y not in q)
        return sum(((vac[i+1] if i+1<len(vac) else n)-y)*rec(q[1:]+(y,),k-1) for i,y in enumerate(vac))
    return rec(q,k)

def projected_queues(n,t,L):
    out=[]
    for b in range(max(0,t-(n-L)),min(t,L)+1):
        for slots in combinations(range(t),b):
            for ys in permutations(range(L),b):
                q=[L]*t
                for i,y in zip(slots,ys):q[i]=y
                out.append(tuple(q))
    return tuple(sorted(out))

def literal_completions(n,L,q):
    for xs in permutations(range(L,n),q.count(L)):
        xi=iter(xs)
        yield tuple(next(xi) if x==L else x for x in q)

def dot(a,b):return sum(x*y for x,y in zip(a,b))

def exact_min(n,L,q,k,score):
    B=visible_coefficients(L,q,k,score)
    # Visible paths can have impossible hidden capacity, but then W=0 for
    # every such path. The score function must extend arbitrarily to them.
    return min(dot(B,W) for W in tensors(n-L,q.count(L),tuple(x==L for x in q[:k-1]),k))

def oracle():
    rng=Random(2163); hidden_cases=rows=0
    for G in range(1,8):
        for k in range(1,5):
            for u in range(G+1):
                for flags in product((False,True),repeat=k-1):
                    if sum(flags)>u:continue
                    explicit=set()
                    for h in combinations(range(G),G-u):
                        for xs in permutations(tuple(x for x in range(G) if x not in h),sum(flags)):
                            it=iter(xs); r=tuple(next(it) if f else -1 for f in flags)
                            th=h[:k]; w=tensor(G,th,r,k)
                            assert w==literal_tensor(G,h,r,k),(G,k,h,r)
                            explicit.add((th,r)); hidden_cases+=1
                    assert explicit==set(profiles(G,u,flags,k)),(G,u,flags,k)
    for n,t,L,k in [(4,2,1,2),(5,3,2,3),(6,3,3,3),(7,4,2,4),(7,4,5,3),(8,4,1,4)]:
        Q=projected_queues(n,t,L)
        for sign in (-1,0,1):
            scores={q:rng.randrange(1,101)*sign if sign else rng.randrange(-100,101) for q in Q}
            score=lambda q:scores.get(q,0)
            for q in Q:
                B=visible_coefficients(L,q,k,score)
                vals=[]
                for p in literal_completions(n,L,q):
                    occ=set(p)
                    hh=tuple(x-L for x in range(L,n) if x not in occ)
                    rr=tuple(x-L if x>=L else -1 for x in p[:k-1])
                    raw=dot(B,tensor(n-L,hh[:k],rr,k))
                    want=literal_row(n,L,p,k,score)
                    assert raw==want,(n,t,L,k,q,p,raw,want)
                    vals.append(want);rows+=1
                assert exact_min(n,L,q,k,score)==min(vals)
    print('PASS',hidden_cases,'literal hidden tensors;',rows,'literal full FIFO rows')

def endpoint_profiles(G,u,flags,k,verify=False):
    p=profiles(G,u,flags,k)
    if k==1 or not flags[-1]:return p
    groups=defaultdict(list)
    for h,r in p:groups[h,r[:-1]].append(r[-1])
    out=[];discarded=0
    for (h,pre),xs in groups.items():
        # Every discontinuity of min(z,y) lies at an earlier initial hole or release.
        cuts=tuple(sorted(set(h)|{x for x in pre if x>=0}))
        buckets=defaultdict(list)
        for x in xs:
            j=sum(c<x for c in cuts)
            buckets[j].append(x)
        for vals in buckets.values():
            a,b=min(vals),max(vals)
            out.append((h,pre+(a,)))
            if a!=b:out.append((h,pre+(b,)))
            if verify:
                wa=tensor(G,h,pre+(a,),k);wb=tensor(G,h,pre+(b,),k)
                for x in vals:
                    w=tensor(G,h,pre+(x,),k)
                    if a==b:assert w==wa
                    else:assert all((b-a)*c==(b-x)*d+(x-a)*e for c,d,e in zip(w,wa,wb))
            discarded+=len(vals)-(1 if a==b else 2)
    return tuple(out)

def arcs(G,u,flags,verify=False):
    p=profiles(G,u,flags,3)
    if not flags[0]:return tuple((0,tensor(G,h,r,3),(),()) for h,r in endpoint_profiles(G,u,flags,3))
    # Fix holes and the gap of x; if y exists fix its gap and its order to x.
    # For each x only the two possible endpoints of the allowed y gap matter.
    groups=defaultdict(lambda:defaultdict(list))
    for h,(x,y) in p:
        gx=sum(c<x for c in h)
        gy=sum(c<y for c in h) if y>=0 else -1
        groups[h,gx,gy,y>x if y>=0 else False][x].append(y)
    out=set()
    for (h,_,gy,_),d in groups.items():
        xx=sorted(d);M=len(xx)-1
        assert xx==list(range(xx[0],xx[-1]+1))
        for pick in (min,max) if gy>=0 else (min,):
            yy=[pick(d[x]) for x in xx]
            if M>=1:assert all(y==yy[0]+i*(yy[1]-yy[0]) for i,y in enumerate(yy))
            w=[tensor(G,h,(x,y),3) for x,y in zip(xx,yy)]
            z=w[0]
            if M==0:out.add((0,z,(),()));continue
            v=tuple(b-a for a,b in zip(w[0],w[1]))
            if M==1:
                out.add((0,w[0],(),()));out.add((0,w[1],(),()));continue
            a=tuple(c-2*b+d for c,b,d in zip(w[2],w[1],w[0]))
            if verify:assert all(q==tuple(zi+i*vi+i*(i-1)//2*ai for zi,vi,ai in zip(z,v,a)) for i,q in enumerate(w))
            if not any(a):
                out.add((0,w[0],(),()));out.add((0,w[-1],(),()));continue
            # Reverse parameter to deduplicate equal arcs generated in both directions.
            rev=(M,w[-1],tuple(-vi-(M-1)*ai for vi,ai in zip(v,a)),a)
            out.add(min((M,z,v,a),rev))
    return tuple(sorted(out))

def arcmin(arc,B):
    M,z,v,a=arc;c=dot(z,B)
    if not M:return c
    d=dot(v,B);e=dot(a,B)
    f=lambda i:c+d*i+e*i*(i-1)//2
    best=min(c,f(M))
    if e>0:
        j=max(0,min(M,-(d//e))) # ceil(-d/e)
        best=min(best,f(j))
    return best

def endpoint_check():
    N=0;discarded=0
    for G in range(1,9):
        for k in range(2,5):
            for u in range(G+1):
                for flags in product((False,True),repeat=k-1):
                    if sum(flags)>u:continue
                    p=profiles(G,u,flags,k);q=endpoint_profiles(G,u,flags,k,True)
                    N+=len(p);discarded+=len(p)-len(q)
    print('PASS exact endpoint interpolation',N,'profiles;',discarded,'discarded')
    for G in (11,12,13,20):
        for u in (7,8,9,10,11):
            if u>G:continue
            for flags in ((False,True),(True,True)):
                p=profiles(G,u,flags,3);q=endpoint_profiles(G,u,flags,3,True)
                old=len(tensors(G,u,flags,3));new=len({tensor(G,h,r,3) for h,r in q})
                print('G,u,flags',G,u,flags,'profiles',len(p),'endpoint',len(q),'unique before/after',old,new)
def arc_check():
    rng=Random(2183);N=0
    for G in range(1,9):
        for u in range(G+1):
            for flags in product((False,True),repeat=2):
                if sum(flags)>u:continue
                A=arcs(G,u,flags,True);W=tensors(G,u,flags,3)
                for i in range(6):
                    B=tuple(rng.randrange(-100,101) for _ in range(27))
                    assert min(arcmin(a,B) for a in A)==min(dot(w,B) for w in W)
                    N+=1
    print('PASS',N,'signed exact quadratic support minima')
    for G in (11,12,13,20):
        for u in (4,7,8,9,10,11):
            if u>G:continue
            for flags in ((True,False),(True,True)):
                A=arcs(G,u,flags,True);W=tensors(G,u,flags,3)
                q=sum(bool(a[0]) for a in A)
                print('G,u,flags',G,u,flags,'points',len(W),'arcs',len(A),'quad',q,'dotcost',len(A)+2*q)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--oracle',action='store_true');p.add_argument('--support',action='store_true');a=p.parse_args()
    if a.oracle:oracle()
    if a.support:endpoint_check();arc_check()
