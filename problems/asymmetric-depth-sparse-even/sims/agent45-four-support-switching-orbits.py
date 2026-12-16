#!/usr/bin/env python3
"""Exact finite checks and witness producer for Agent45's partial theorem.
No numerical linear algebra or third-party packages.
"""
from itertools import combinations, permutations

def paley_square(p):
    r = next(i for i in range(1, p) if pow(i, (p-1)//2, p) == p-1)
    squares = {((a*a+r*b*b)%p, 2*a*b%p)
               for a in range(p) for b in range(p) if a or b}
    points = [(a,b) for a in range(p) for b in range(p)]
    rows = [sum(1<<j for j,(c,d) in enumerate(points)
                if ((a-c)%p,(b-d)%p) in squares) for a,b in points]
    return rows+[0], squares

def switch(rows, chosen):
    mask = sum(1<<i for i in chosen)
    full = (1<<len(rows))-1
    return [r ^ (full^mask) if mask>>i&1 else r^mask
            for i,r in enumerate(rows)]

def line_switch(p, squares):
    x,y = next((x,y) for x in range(p) for y in range(p)
               if (x or y) and (x,y) not in squares)
    return [i*p+j for i in range(p) for j in range(p)
            if (x*j-y*i)%p < (p-1)//2]

def adj(rows,u,v):
    return rows[u]>>v&1

def srg(rows):
    n=len(rows)
    k=rows[0].bit_count()
    assert all(r.bit_count()==k for r in rows)
    assert all(not adj(rows,u,u) for u in range(n))
    assert all(adj(rows,u,v)==adj(rows,v,u) for u,v in combinations(range(n),2))
    vals={(adj(rows,u,v),(rows[u]&rows[v]).bit_count())
          for u,v in combinations(range(n),2)}
    assert len(vals)==2, vals
    lam=next(x for e,x in vals if e)
    mu=next(x for e,x in vals if not e)
    a=k-mu
    assert lam==mu-1 and k*k==mu*(n-1)
    assert all(((rows[u]^rows[v])&~((1<<u)|(1<<v))).bit_count()==2*a
               for u,v in combinations(range(n),2))
    return n,k,lam,mu

def verify_partial(rows, pairs):
    assert len(set(u for u,v in pairs))==len(pairs)
    assert len(set(v for u,v in pairs))==len(pairs)
    assert any(u!=v for u,v in pairs)
    for (u,v),(w,z) in combinations(pairs,2):
        assert adj(rows,u,w)==adj(rows,v,z)

def double_witness(rows, first, second):
    u,v=first; w,z=second
    moved={u,v,w,z}
    assert len(moved)==4
    if adj(rows,u,w)!=adj(rows,v,z) or adj(rows,u,z)!=adj(rows,v,w):
        return None
    pairs=[(u,v),(v,u),(w,z),(z,w)]
    pairs.extend((i,i) for i in range(len(rows)) if i not in moved
                 and adj(rows,i,u)==adj(rows,i,v)
                 and adj(rows,i,w)==adj(rows,i,z))
    verify_partial(rows,pairs)
    return pairs

def collisions(rows):
    seen=[{},{}]
    ans=[]
    for u,v in combinations(range(len(rows)),2):
        e=adj(rows,u,v)
        sig=rows[u]^rows[v]^(0 if e else (1<<u)|(1<<v))
        if sig in seen[e]:
            ans.append((e,seen[e][sig],(u,v)))
        else:
            seen[e][sig]=(u,v)
    return ans

def check_four(rows,a):
    n=len(rows)
    improved=False
    for e,first,second in collisions(rows):
        pairs=double_witness(rows,first,second)
        assert pairs is not None
        assert len(pairs)==n-2*a+2
        improved=True
    if n<=50:
        # Independent literal four-set and double-swap search.
        count0=count2=0
        direct=False
        for C in combinations(range(n),4):
            u,v,w,z=C
            mask=sum(1<<i for i in C)
            t=((rows[u]^rows[v]^rows[w]^rows[z])&~mask).bit_count()
            if t==0:
                deg=[(rows[i]&mask).bit_count() for i in C]
                assert deg in ([0]*4,[1]*4,[2]*4,[3]*4)
                count0+=1
                direct |= deg[0] in (1,2)
            elif t==2:
                count2+=1
            if t<=2:
                for first,second in (((u,v),(w,z)),((u,w),(v,z)),((u,z),(v,w))):
                    wit=double_witness(rows,first,second)
                    if wit and len(wit)>n-2*a:
                        assert improved
        assert direct==improved
        assert not count2 or improved
        print("  parity-zero / parity-two sets:",count0,count2)
    return improved

def round_welch(d,m):
    assert m>d
    # L^2 (m-1) >= 4 d(m-d), L=2 mod 4.
    return next(L for L in range(2,2*d+1,4)
                if L*L*(m-1)>=4*d*(m-d))

def translation_witness(rows, chosen, p):
    n=len(rows)
    d=n//2
    r=round_welch(d,p*p)
    selected=set(chosen)
    best=[]
    for h in range(p):
        for j in range(p):
            if h==j==0:
                continue
            pi=[((i//p+h)%p)*p+(i%p+j)%p for i in range(p*p)]+[p*p]
            classes=[[],[]]
            for i in range(n):
                b=(i in selected)^(pi[i] in selected)
                classes[b].append((i,pi[i]))
            assert len(classes[1])%2==0
            major=max(classes,key=len)
            verify_partial(rows,major)
            if len(major)>len(best):
                best=major
    assert len(best)>=d+r//2,(p,len(best),d,r)
    print("  translation certificate rank",len(best),
          "depth <=",n-len(best),"Welch upper bound",d-r//2)
    return best

def brute_small_support(rows,a):
    """Literal partial maps on <=4 moved vertices; complete the fixed part."""
    n=len(rows)
    for s in range(2,min(4,n)+1):
        for U in combinations(range(n),s):
            outside=set(range(n))-set(U)
            for m in range(1,s+1):
                for sources in combinations(U,m):
                    for images in permutations(U,m):
                        if set(sources)|set(images)!=set(U):
                            continue
                        moved=list(zip(sources,images))
                        if any(u==v for u,v in moved):
                            continue
                        if any(adj(rows,u,w)!=adj(rows,v,z)
                               for (u,v),(w,z) in combinations(moved,2)):
                            continue
                        fixed=[(i,i) for i in outside
                               if all(adj(rows,i,u)==adj(rows,i,v) for u,v in moved)]
                        if m+len(fixed)>n-2*a:
                            verify_partial(rows,moved+fixed)
                            return True
    return False

def small_uniform_check():
    count=0
    for n in range(3,7):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            rows=[0]*n
            for k,(u,v) in enumerate(edges):
                if mask>>k&1:
                    rows[u]|=1<<v
                    rows[v]|=1<<u
            ds={((rows[u]^rows[v])&~((1<<u)|(1<<v))).bit_count()
                for u,v in edges}
            if len(ds)!=1:
                continue
            delta=ds.pop()
            if delta==0 or delta%2:
                continue
            a=delta//2
            direct=False
            for u,v,w,z in combinations(range(n),4):
                for first,second in (((u,v),(w,z)),((u,w),(v,z)),((u,z),(v,w))):
                    pairs=double_witness(rows,first,second)
                    if pairs and len(pairs)>n-2*a:
                        direct=True
            assert brute_small_support(rows,a)==direct
            count+=1
    print("small uniform-discrepancy graphs checked:",count)

def main():
    small_uniform_check()
    for p in (3,5,7,11,13):
        base,squares=paley_square(p)
        chosen=line_switch(p,squares)
        patterns=[chosen]
        if p==7:
            patterns.extend([
                [0,3,6,8,11,12,14,17,19,23,26,27,28,31,32,36,37,39,43,44,48],
                [0,5,6,8,12,13,14,16,17,22,24,25,30,32,33,37,38,41,42,43,46],
                [2,5,6,8,10,11,15,17,19,21,24,27,29,30,33,35,37,39,42,46,48]])
        for i,chosen in enumerate(patterns):
            rows=switch(base,chosen)
            n,k,lam,mu=srg(rows)
            a=k-mu
            assert n==4*a+2 and a%2==0
            print("p=",p,"pattern",i,"parameters",(n,k,lam,mu))
            bad=check_four(rows,a)
            print("  XOR rejection:",bad)
            if p==3:
                assert bad==brute_small_support(rows,a)
            if p==7:
                assert not bad
            translation_witness(rows,chosen,p)
            comp=[((1<<n)-1)^row^(1<<j) for j,row in enumerate(rows)]
            assert srg(comp)==(n,n-1-k,n-2-2*k+mu,n-2*k+lam)
            assert bool(collisions(comp))==bad
    print("all exact checks passed")

if __name__=="__main__":
    main()
