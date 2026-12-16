"""Exact diagnostics for the two-ear transfer theorem, not exhaustive.
Uses the repository's support_span99.py sampler and area_moments34.py.
Checks all pairs of distinct ears, even in branching dual trees.
"""
from area_moments34 import *
import sys

def canonical(p): return min(p,neg(p))
def triangle_graph(F):
    L=fan_order(F);a,b=L[0],L[-1]
    triangles=[frozenset(map(canonical,(p,q,add(p,q)))) for p,q in combinations(L,2) if abs(det(p,q))==1 and add(p,q) in F]
    triangles=list(set(triangles)); assert len(triangles)==len(F)-2
    graph=[[] for _ in triangles]
    for i,j in combinations(range(len(triangles)),2):
        if len(triangles[i]&triangles[j])==2:graph[i].append(j);graph[j].append(i)
    assert sum(map(len,graph))==2*(len(triangles)-1)
    return triangles,graph

def path(graph,s,t):
    parent={s:None};stack=[s]
    while t not in parent:
        i=stack.pop()
        for j in graph[i]:
            if j not in parent:parent[j]=i;stack.append(j)
    L=[t]
    while L[-1]!=s:L.append(parent[L[-1]])
    return L[::-1]

def coeff_on(v,indices):
    return tuple(sum(s*v[2*i+b] for i,s in indices) for b in (0,1))
def eq_form(a,b,k):return all(a[2*i+j]-a[j]==b[2*i+j]-b[j] for i in range(k) for j in (0,1))

def check_profile(z,F,h,stats):
    k=len(z);terms0=terms(F,z,h);Q=matrix(terms0,k,True)
    if len(F)==3:assert rank(Q)>=3;return
    T,G=triangle_graph(F); E=ears(F,z)
    assert len(E)==sum(len(g)==1 for g in G)
    stats['branching']+=len(E)>2
    for e1,e2 in combinations(E,2):
        r1,_,_,A,B=e1;r2,_,_,C,D=e2
        assert not(set(A+B)&set(C+D))
        i1=next(i for i,t in enumerate(T) if canonical(r1) in t)
        i2=next(i for i,t in enumerate(T) if canonical(r2) in t)
        P=path(G,i1,i2)
        tris=[]
        for i in P:
            a,b,c=T[i];found=None
            for p,q in [(a,b),(a,c),(b,c)]:
                for pp,qq in product((p,neg(p)),(q,neg(q))):
                    rr=add(pp,qq)
                    if canonical(rr) in T[i] and canonical(rr) not in (canonical(pp),canonical(qq)):
                        found=(pp,qq,rr);break
                if found:break
            assert found
            pp,qq,rr=found
            for s in (pp,qq):tris.append(coeff(F,(s,rr),z))
        for i,j,u,v in product(A,B,C,D):
            W=[(i,1),(j,1),(u,-1),(v,-1)]
            U=[(i,1),(j,-1)]
            tips=[coeff(F,(r,),z) for r in (r1,r2)]
            straddles=[coeff_on(t,W)!=(0,0) for t in tips]
            for s,a,f in terms0:
                c=coeff_on(f,W)
                if a==2:assert c==(0,0)
                if a==0 and not any(eq_form(f,t,k) for t in tips):assert c==(0,0)
            for f in tris:
                c=coeff_on(f,W)
                assert c!=(0,0) and det(c,r1)!=0 and det(c,r2)!=0,(z,F,r1,r2,c)
                stats['path_join_checks']+=1
            R=pair_matrix(Q,i,j,k)
            assert R[0][0]>0 and R[0][0]*R[1][1]>R[0][1]**2
            if all(straddles):
                assert det(*(coeff_on(t,W) for t in tips))!=0
                assert coeff_on(tips[0],U)==(0,0)
            stats['ear_pair_tests']+=1
            stats['straddles_'+str(sum(straddles))]+=1
    assert rank(Q)>=2

def main():
    rng=Random(341212);num=int(sys.argv[1]) if len(sys.argv)>1 else 1000
    for k in (5,6,7,8):
        stats=Counter()
        for _ in range(500000):
            h=rng.randrange(20,250);s=sample(k,h,rng)
            if s is None:continue
            z,P=s;F=minimum_fan(P,0)
            if len(F)<3:continue
            check_profile(z,F,h,stats);stats['profiles']+=1;stats['max_fan']=max(stats['max_fan'],len(F))
            if stats['profiles']>=num:break
        print(k,dict(stats),flush=True)
if __name__=='__main__':main()
