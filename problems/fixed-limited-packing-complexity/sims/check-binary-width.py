"""Exact small-instance regression for complement-pair bounded-width reduction."""
from itertools import product
import random

def reduce_ss(a,T,free=False):
    assert a and all(x>0 for x in a) and 0<=T<=sum(a)
    U=max(a); bounds=[]; cap=[]; edges=set(); bags=[]; active=set(); total=0; pairs=[]
    def vertex(u,b):
        v=len(bounds); bounds.append(u); cap.append(b); active.add(v); bags.append(frozenset(active)); return v
    def forget(*vs):
        active.difference_update(vs); bags.append(frozenset(active))
    def edge(v,w):
        assert v in active and w in active
        edges.add(tuple(sorted((v,w))))
    def constrain(vs,b):
        c=vertex(0,b)
        for v in vs: edge(v,c)
        if free:
            h=vertex(U,0); edge(c,h); forget(h)
        forget(c)
    def pair(M):
        nonlocal total
        v=vertex(U,M); w=vertex(U,M); total+=M
        constrain((v,w),M); pairs.append((v,w,M)); return (v,w,M)
    def eq(L,R):
        constrain([v[0] for v in L]+[v[1] for v in R],sum(v[2] for v in R))
        constrain([v[1] for v in L]+[v[0] for v in R],sum(v[2] for v in L))
    gp=vertex(0,T); gm=vertex(0,sum(a)-T)
    if free:
        for g in (gp,gm):
            h=vertex(U,0); edge(h,g); forget(h)
    for ai in a:
        x=pair(1); old=pair(0)
        for d in map(int,bin(ai)[2:]):
            c=pair(old[2]); new=pair(2*old[2]+d)
            eq([c],[old]); eq([new],[old,c]+([x] if d else []))
            forget(*old[:2],*c[:2]); old=new
        edge(old[0],gp); edge(old[1],gm); forget(*old[:2],*x[:2])
    forget(gp,gm)
    if free: bounds=[U]*len(bounds)
    return bounds,cap,edges,bags,total,pairs

def verify_bags(n,edges,bags):
    seen=set(); forgotten=set(); prev=set(); covered=set()
    for bag in bags:
        assert not bag & forgotten
        forgotten |= prev-bag; seen |= bag; prev=bag
        covered |= {e for e in edges if set(e)<=bag}
    assert seen==set(range(n)) and covered==edges
    return max(map(len,bags))-1

def feasible(u,b,E,target,pairs):
    n=len(u); N=[{i} for i in range(n)]
    for i,j in E: N[i].add(j); N[j].add(i)
    def search(lo,hi):
        changed=True
        while changed:
            changed=False
            for i,ns in enumerate(N):
                s=sum(lo[j] for j in ns)
                if s>b[i]: return False
                for j in ns:
                    h=min(hi[j],b[i]-s+lo[j])
                    if h<lo[j]: return False
                    if h<hi[j]: hi[j]=h; changed=True
            for i,j,m in pairs:
                for x,y in ((i,j),(j,i)):
                    l=max(lo[x],m-hi[y]); h=min(hi[x],m-lo[y])
                    if l>h: return False
                    if l!=lo[x] or h!=hi[x]:lo[x],hi[x]=l,h;changed=True
            s=sum(hi)
            if s<target: return False
            for j in range(n):
                l=max(lo[j],target-s+hi[j])
                if l>hi[j]: return False
                if l>lo[j]: lo[j]=l; changed=True
        if sum(lo)>=target: return True
        j=min((i for i in range(n) if hi[i]>lo[i]),key=lambda i: hi[i]-lo[i])
        for v in range(lo[j],hi[j]+1):
            l=lo.copy(); h=hi.copy(); l[j]=h[j]=v
            if search(l,h):return True
        return False
    return search([0]*n,[min(x,y) for x,y in zip(u,b)])

def main():
    rng=random.Random(51002); counts=[0,0]; widths=[0,0]
    for k in range(125):
        a=[rng.randint(1,15) for _ in range(rng.randint(1,6))]; T=rng.randrange(sum(a)+1)
        expected=any(sum(x*y for x,y in zip(a,bits))==T for bits in product([0,1],repeat=len(a)))
        for free in (False,True):
            u,b,E,bags,C,pairs=reduce_ss(a,T,free)
            widths[free]=max(widths[free],verify_bags(len(u),E,bags))
            assert feasible(u,b,E,C,pairs)==expected,(a,T,free)
            counts[free]+=1
    print(f'instances={counts} max_pathwidth={widths}')
if __name__=='__main__':main()
