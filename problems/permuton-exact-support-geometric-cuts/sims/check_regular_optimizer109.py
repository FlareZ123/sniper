"""Finite exact diagnostics for regular-closing nested Cantor energy gates.
The infinite closure and oracle reductions are proved in the manuscript, not tested here.
"""
from fractions import Fraction as Q
from itertools import product
import random


def length(I): return I[1]-I[0]
def subdivide(I, alpha, level):
    """Homogeneous endpoint construction with total retained length b_s."""
    w=length(I); cells={():I}; levels=[cells]; gaps=[]
    for s,a in enumerate(alpha,1):
        b=w*Q(1,2**s)+(1-Q(1,2**s))*a
        L=b/2**s
        children={}; gs={}
        for k,(x,y) in cells.items():
            assert 2*L<y-x
            children[k+(0,)]=(x,x+L); children[k+(1,)]=(y-L,y)
            gs[k]=(x+L,y-L)
        gaps.append(gs); levels.append(children); cells=children
    return levels,gaps


def budget_ok(r,c,e,p):
    if p==Q(3,2): return r*r<=e*e*c
    return r<=e*c**(int(p)-1)


def pack_gap(g,j,d):
    x,y=g; slot=(y-x)/d
    return x+(j+Q(1,4))*slot, slot/2


def stage_fillers(F,G,fg,gg,n,p,w,k,s):
    pairs=[(i,j) for i,j in product(F,G) if i[:n]==j[:n]]
    degF={i:0 for i in F};degG={j:0 for j in G}
    for i,j in pairs:degF[i]+=1;degG[j]+=1
    seenF={i:0 for i in F};seenG={j:0 for j in G};out=[]
    rowbudget=w*Q(1,2**(s+3));ebudget=k*Q(1,2**(s+2))
    for i,j in pairs:
        x,r=pack_gap(fg[i],seenF[i],degF[i]);y,c=pack_gap(gg[j],seenG[j],degG[j])
        seenF[i]+=1;seenG[j]+=1
        while r>min(c,rowbudget/len(pairs)) or not budget_ok(r,c,ebudget/len(pairs),p):r/=2
        R=(x,x+r); C=(y,y+c)
        assert fg[i][0]<R[0]<R[1]<fg[i][1]
        assert gg[j][0]<C[0]<C[1]<gg[j][1]
        assert r<=c and budget_ok(r,c,ebudget/len(pairs),p)
        assert max(length(F[i]),length(G[j]))<=w/2**s
        assert F[i][0]<=R[0]<R[1]<=F[i][1] and G[j][0]<=C[0]<C[1]<=G[j][1]
        out.append((R,C))
    assert sum(length(R) for R,C in out)<=rowbudget
    return out


def disjoint(intervals):
    intervals=sorted(intervals)
    return all(a[1]<b[0] for a,b in zip(intervals,intervals[1:]))


def run():
    rng=random.Random(109261211); examples=rects=stages=0
    for p in (Q(3,2),Q(2),Q(3)):
        for i in range(12):
            w=Q(1,2**(i+5)); k=w/2
            a=w/2;b=w/2;aa=[];bb=[]
            for s in range(6):
                a*=Q(rng.randrange(1,4),4); b*=Q(rng.randrange(1,4),4)
                aa.append(a);bb.append(b)
            F,fg=subdivide((Q(0),w),aa,6);G,gg=subdivide((1-w,Q(1)),bb,6)
            ns=0;allfills=[]
            for s in range(6):
                if p<Q(2):ns=min(s,ns+rng.randrange(2))
                fill=stage_fillers(F[s],G[s],fg[s],gg[s],ns,p,w,k,s)
                allfills.extend(fill);stages+=1;rects+=len(fill)
            assert disjoint([R for R,C in allfills]) and disjoint([C for R,C in allfills])
            # Later active cylinders cannot meet any earlier gap patch.
            assert disjoint([R for R,C in allfills]+list(F[-1].values()))
            assert disjoint([C for R,C in allfills]+list(G[-1].values()))
            rho=sum(length(R) for R,C in allfills)
            assert rho<=w/4
            assert sum(length(R)*length(C) for R,C in allfills)<=rho
            # Half-filler witness leaves at least one half marginal in gaps.
            assert all(length(R)/length(C)<=1 for R,C in allfills)
            examples+=1
    return examples,stages,rects

if __name__=='__main__':print('exact gate examples / stages / filler rectangles:',*run())
