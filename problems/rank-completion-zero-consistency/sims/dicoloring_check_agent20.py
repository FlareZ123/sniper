"""Independent exact finite diagnostics for one-full-column rank-two reduction.
No finite computation is used as a premise of the analytic theorems.
"""
from fractions import Fraction as F
from itertools import permutations, product, combinations
from random import Random

ZERO=(F(0),F(0)); ONE=(F(1),F(0)); EPS=(F(0),F(1))
def affine(p,a,b=0,e=0): return (a*p[0]+b,a*p[1]+e)

def feasible(n, arcs, strict=False):
    """Exact ordered lower-envelope solver with a symbolic positive infinitesimal.
    arcs are (low-value row, high-value row, ratio >1).
    """
    for order in permutations(range(n)):
        v=[ZERO]*n; done=set(); last=ZERO
        for i in order:
            z=last
            for u,w,r in arcs:
                if w==i and u in done:
                    z=max(z,affine(v[u],r,e=int(strict)),affine(v[u],1,e=1))
                elif u==i and w in done:
                    z=max(z,affine(v[w],1/r,1-1/r,int(strict)),affine(v[w],1,e=1))
            v[i]=last=z;done.add(i)
            if z>ONE: break
        else: return True
    return False

def acyclic(vertices, edges):
    vs=set(vertices)
    while vs:
        sources={v for v in vs if not any(w==v and u in vs for u,w in edges)}
        if not sources: return False
        vs-=sources
    return True

def colorable(n,edges):
    for c in product(range(2),repeat=n):
        if c[0] or not all(acyclic([i for i in range(n) if c[i]==j],edges) for j in range(2)): continue
        return c
    return None

def midpoint(n,edges):
    for c in product(range(3),repeat=n):
        if not all(acyclic([i for i in range(n) if c[i]==j],edges) for j in (0,2)): continue
        if any(c[u]==c[v]==1 for u,v in edges): continue
        if any(c[u]==1 and c[v]!=1 and any(w==v and c[z]==c[v] for z,w in edges) for u,v in edges): continue
        return True
    return False

def constructive(n,arcs,c):
    B=max([r for _,_,r in arcs]+[F(1)])+1; ep=1/(2*(1+B)); x=[None]*n
    for a in range(2):
        vs={v for v in range(n) if c[v]==a}; m=len(vs); order=[]
        while vs:
            z=min(v for v in vs if not any(w==v and u in vs for u,w,_ in arcs))
            order.append(z);vs.remove(z)
        for k,v in enumerate(order):
            t=ep*B**(k+1-m);x[v]=t if a==0 else 1-t
    for i,j,r in arcs:
        assert x[i]!=x[j]
        slope=(r-1)/(x[j]-x[i]); a=1-slope*x[i]; b=a+slope
        assert a>0 and b>0 and a+slope*x[j]==r
    return x

if __name__=='__main__':
    count=0;mid_only=0
    for n in range(1,5):
        pairs=[(i,j) for i in range(n) for j in range(n) if i!=j]
        for mask in range(1<<len(pairs)):
            E=[ij for k,ij in enumerate(pairs) if mask>>k&1]; c=colorable(n,E); good=c is not None
            assert feasible(n,[(i,j,F(3)) for i,j in E])==good,(n,mask,'r3')
            assert feasible(n,[(i,j,F(2)) for i,j in E],True)==good,(n,mask,'r2strict')
            m=midpoint(n,E)
            assert feasible(n,[(i,j,F(2)) for i,j in E])==m,(n,mask,'midpoint')
            count+=1;mid_only+=m and not good
            if good: constructive(n,[(i,j,F(3)) for i,j in E],c)
    print('All labelled digraphs through four vertices:',count,'; midpoint-only nonnegative cases:',mid_only,flush=True)
    # Check symmetric ratio threshold for all labelled graphs through five vertices.
    total=0
    for R in [F(3,2),F(9,5),F(2),F(3)]:
        levels=[F(0)]
        while (v:=max(R*levels[-1],(levels[-1]+R-1)/R))<=1: levels.append(v)
        q=len(levels); qs=q-int(levels[-1]==1)
        for n in range(1,5):
            P=list(combinations(range(n),2))
            for mask in range(1<<len(P)):
                E=[ij for k,ij in enumerate(P) if mask>>k&1]
                arcs=[(u,v,R) for i,j in E for u,v in ((i,j),(j,i))]
                for Q,st in [(q,False),(qs,True)]:
                    good=any(all(c[i]!=c[j] for i,j in E) for c in product(range(Q),repeat=n))
                    assert feasible(n,arcs,st)==good,(R,n,mask,st)
                total+=1
        print('Ratio',R,'nonnegative/positive color thresholds',q,qs,flush=True)
    rng=Random(20261204);rnd=0
    for n in range(2,31):
        for _ in range(20):
            c=tuple(rng.randrange(2) for _ in range(n)); order=list(range(n));rng.shuffle(order);pos={v:k for k,v in enumerate(order)}
            E=[(i,j,F(rng.randrange(2,100),rng.randrange(1,2))) for i in range(n) for j in range(n) if i!=j and (c[i]!=c[j] or pos[i]<pos[j]) and rng.randrange(8)==0]
            constructive(n,E,c);rnd+=1
    print('Exact symmetric graph comparisons:',total,'; rational constructed positive completions:',rnd,'PASS',flush=True)
