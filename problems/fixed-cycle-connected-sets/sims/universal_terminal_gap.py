#!/usr/bin/env python3
"""Exact local-parameter certificate for the universal terminal validity gap.
Only Python standard library. All bounds are proved in the companion manuscript.
The eight support graphs exhaust simple graphs with one to three edges and
no isolated vertices, up to isomorphism. Multiplicities are unrestricted except
for the analytically derived z<=20, W<=23 cutoff. No graph on r vertices is
enumerated; the certificate checks a finite relaxation of every obstruction.
"""
from collections import Counter
from fractions import Fraction as F

SUPPORTS = (
    ((0,1),),
    ((0,1),(0,2)), ((0,1),(2,3)),
    ((0,1),(0,2),(0,3)), ((0,1),(1,2),(2,3)),
    ((0,1),(1,2),(2,0)), ((0,1),(1,2),(3,4)),
    ((0,1),(2,3),(4,5)),
)


def compositions(t,k):
    if k==1:
        if t>=1: yield (t,)
        return
    for a in range(1,t-k+2):
        for b in compositions(t-a,k-1): yield (a,)+b


def support_probability(edges, mults):
    """Probability at least one private center selected with both ends absent."""
    h=1+max(max(e) for e in edges);z=sum(mults)
    no=0
    for s in range(1<<h):
        active=sum(m for (a,b),m in zip(edges,mults) if (s>>a&1) and (s>>b&1))
        no += 1 << (z-active)
    return 1-F(no,1<<(h+z))


def build_q():
    # q[z,W] is a lower bound allowing endpoint excess at most W.
    q={};support_count=0;small_count=0
    for z in range(4):
        for w in range(24): q[z,w]=F(1,4)*(1-F(1,2)**z)
    for edges in SUPPORTS:
        h=1+max(max(e) for e in edges)
        for z in range(4,21):
            for ms in compositions(z,len(edges)):
                support_count+=1
                degrees=[0]*h
                for (a,b),m in zip(edges,ms):
                    degrees[a]+=m;degrees[b]+=m
                w=sum(max(0,d-3) for d in degrees)
                p=support_probability(edges,ms)
                if p>=F(1,3): continue
                small_count+=1
                for ww in range(w,24):q[z,ww]=min(p,q.get((z,ww),F(1)))
    print('weighted support cases',support_count,'with q<1/3',small_count,
          'lower-bound table entries',len(q),flush=True)
    return q


def access(a,x,rmin):
    # One-root no-access loss: x singly marked leaves at that root,
    # a-x other root-neighbors. Use r>=rmin.
    return F(1,2)**(a-x)*F(3,4)**x-F(1,2)**(rmin-x)


def leaf_increment(q,n):
    return (1-F(1,2)**n)*(F(1,2)-q)


def main():
    qtable=build_q();total=0
    for delta in range(1,7):
        target=1-F(3,4)*F(1,2)**delta
        minimum=None;arg=None;ct=Counter()
        # a<=b by exchanging terminals. (a-2)(b-2)<=6-delta;
        # if a=2, the leaf-parent packing gives b<=106.
        for a in range(2,9):
            for b in range(a,107):
                if (a-2)*(b-2)>6-delta:continue
                for x in range(a+1):
                    for y in range(b+1):
                        need=delta+a*b-a-b+2-x-y
                        if need>4:continue
                        rmin=a*b+delta
                        au=access(a,x,rmin);bv=access(b,y,rmin)
                        # W<=z-need; increasing W only weakens the q lower bound.
                        for z in range(max(0,need),21):
                            w=min(z-need,23)
                            q=qtable.get((z,w),F(1))
                            if q>=F(1,3):continue
                            ct['tuples']+=1
                            loss=q+max(au,q+leaf_increment(q,y))+max(bv,q+leaf_increment(q,x))
                            assert loss>=target,(delta,a,b,x,y,z,w,q,loss,target)
                            if minimum is None or loss<minimum:
                                minimum=loss;arg=(a,b,x,y,z,w,q)
        total+=ct['tuples']
        print('delta',delta,'cases',ct['tuples'],'minimum',minimum,
              'target',target,'witness parameters',arg,flush=True)
    print('TOTAL',total,'PASS',flush=True)

if __name__=='__main__':main()
