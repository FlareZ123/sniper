"""Bounded exact order-20 9|11 cut-two cap classification.

This develops a new order after lowcut19. It does not assert that every
order-20 cap has a 9|11 cut, or settle cuts of size four/six.
"""
from __future__ import annotations
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
from fractions import Fraction as F
import json,time
import lowcut19 as q
OUT_DIR=Path(__file__).resolve().parent

def degrees(n,E):return q.deg(n,E)

@lru_cache(None)
def core_shapes():
    # Existing complete catalog through seven edges/eight vertices.
    shapes={(n,E) for n,E in q.uncolored_shapes() if max(degrees(n,E))<=4}
    trees8=[E for n,E in shapes if n==8 and len(E)==7]
    # The only extra disconnected component range needed is unicyclic order8.
    for E in trees8:
        for uv in combinations(range(8),2):
            if uv not in E:
                EE=E+(uv,)
                if max(degrees(8,EE))<=4:shapes.add((8,q.canonical(8,EE)[1]))
    trees={8:set(trees8)}
    for n in (9,10):
        nxt=set()
        for E in trees[n-1]:
            ds=degrees(n-1,E)
            for v in range(n-1):
                if ds[v]<4:nxt.add(q.canonical(n,E+((v,n-1),))[1])
        trees[n]=nxt
        shapes.update((n,E) for E in nxt)
    return tuple(sorted(shapes,key=lambda x:(len(x[1]),x[0],x[1])))

@lru_cache(None)
def residual_components():
    ans=set()
    for n,E in core_shapes():
        ds=degrees(n,E);leaves={i for i,d in enumerate(ds) if d==1}
        # R vertices have H-degree>=1; B vertices have H-degree>=2.
        # Total cross deficit = 2e-2v+#R is at most two.
        optional=[i for i,d in enumerate(ds) if 2<=d<=3]
        for extra in range(3):
            r=extra-2*len(E)+2*n
            take=r-len(leaves)
            if not 0<=take<=len(optional):continue
            for S in combinations(optional,take):
                R=leaves|set(S);cs=tuple(0 if i in R else 1 for i in range(n))
                cross=[ds[i]-2+(i in R) for i in range(n)]
                if min(cross)<0 or sum(cross)!=extra:continue
                ans.add(q.canonical(n,E,cs))
    return tuple(sorted(ans,key=lambda x:(len(x[1]),len(x[0]),x)))

@lru_cache(None)
def residual_graphs(edges,nR,nB):
    ss=[(cs,E,cs.count(0),cs.count(1)) for cs,E in residual_components()
        if cs.count(0)<=nR and cs.count(1)<=nB and len(E)<=edges]
    ans=[]
    def rec(start,e,r,b,parts):
        if e==0:
            if r==b==0:
                cs=[];es=[]
                for colors,E,_,_ in parts:
                    off=len(cs);cs.extend(colors);es.extend((u+off,v+off) for u,v in E)
                order=sorted(range(len(cs)),key=lambda i:(cs[i],i));idx={v:i for i,v in enumerate(order)}
                ans.append(tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in es)))
            return
        for j in range(start,len(ss)):
            colors,E,a,c=ss[j]
            if len(E)>e:break
            if a<=r and c<=b:rec(j,e-len(E),r-a,b-c,parts+[ss[j]])
    rec(0,edges,nR,nB,[])
    return tuple(sorted(set(ans)))

def rooted_eleven(k):
    for root_cross in range(3):
        r=10-k+root_cross
        if r>10:continue
        e=6+k//2-root_cross
        for H in residual_graphs(e,r,10-r):
            E=tuple((0,i+1) for i in range(r))+tuple((u+1,v+1) for u,v in H)
            ds=degrees(11,E);cross=[ds[0]-(10-k)]+[d-2 for d in ds[1:]]
            assert min(cross)>=0 and sum(cross)==2
            yield E,cross

def cycle_partitions(n,lo=3):
    if n==0:yield ()
    for x in range(lo,n+1):
        for tail in cycle_partitions(n-x,x):yield (x,)+tail

def attach_cycle(E,start,ell):
    E.extend(tuple(sorted((start+i,start+(i+1)%ell))) for i in range(ell))

def free_eleven():
    """All min-degree-two 11-vertex missing graphs with12edges."""
    cores=[]
    # One degree-four vertex: two cycles sharing it.
    for a in range(3,10):
        for b in range(a,10):
            n=a+b-1
            if n>11:continue
            E=[];off=1
            for ell in (a,b):
                path=[0]+list(range(off,off+ell-1))+[0];off+=ell-1
                E.extend(tuple(sorted((u,v))) for u,v in zip(path,path[1:]))
            cores.append(('figure8',(a,b),n,E))
    # Two degree-three vertices: theta or two cycles joined by a path.
    for a in range(1,11):
        for b in range(max(2,a),11):
            for c in range(b,11):
                n=a+b+c-1
                if n>11:continue
                E=[];off=2
                for ell in (a,b,c):
                    path=[0]+list(range(off,off+ell-1))+[1];off+=ell-1
                    E.extend(tuple(sorted((u,v))) for u,v in zip(path,path[1:]))
                cores.append(('theta',(a,b,c),n,E))
    for a in range(3,10):
        for b in range(a,10):
            for p in range(1,10):
                n=a+b+p-1
                if n>11:continue
                E=[];off=2
                for root,ell in ((0,a),(1,b)):
                    path=[root]+list(range(off,off+ell-1))+[root];off+=ell-1
                    E.extend(tuple(sorted((u,v))) for u,v in zip(path,path[1:]))
                path=[0]+list(range(off,off+p-1))+[1]
                E.extend(tuple(sorted((u,v))) for u,v in zip(path,path[1:]))
                cores.append(('dumbbell',(a,b,p),n,E))
    for kind,params,n,E in cores:
        for parts in cycle_partitions(11-n):
            out=list(E);off=n
            for ell in parts:attach_cycle(out,off,ell);off+=ell
            assert off==11 and len(out)==12 and len(set(out))==12
            cross=[d-2 for d in degrees(11,out)]
            assert min(cross)>=0 and sum(cross)==2
            yield tuple(sorted(out)),cross,(kind,params,parts)

def assemble(nr,R,rd,A,ad):
    er=[e for e in combinations(range(nr),2) if e not in R]
    nf=20-nr;ea=[(u+nr,v+nr) for u,v in combinations(range(nf),2) if (u,v) not in A]
    for X in q.cross_graphs(rd,ad):yield er+ea+[(u,v+nr) for u,v in X]

def fraction_solve(matrix,rhs):
    """Solve one exact rational system, checking its original equations."""
    n=len(rhs);A=[[F(x) for x in row]+[F(b)] for row,b in zip(matrix,rhs)]
    for i in range(n):
        pivot=next(j for j in range(i,n) if A[j][i])
        A[i],A[pivot]=A[pivot],A[i]
        z=A[i][i];A[i]=[x/z for x in A[i]]
        for j in range(n):
            if j!=i:
                z=A[j][i]
                if z:A[j]=[x-z*y for x,y in zip(A[j],A[i])]
    x=[row[-1] for row in A]
    assert all(sum(a*b for a,b in zip(row,x))==b for row,b in zip(matrix,rhs))
    return x

def cross_exact(n,E):
    """Direct Kirchhoff solves; target-star conductance changes from1 to6/7.

    No spectral inequality or target-star contraction identity is required.
    Each exact solution is verified against its rational Laplacian equation.
    """
    answer=F(0);j0=F(0)
    for v in range(1,n):
        potentials=[]
        for modified in (False,True):
            L=[[F(0) for _ in range(n-1)] for _ in range(n-1)]
            for a,b in E:
                c=F(6,7) if modified and v in (a,b) else F(1)
                if a:L[a-1][a-1]+=c
                if b:L[b-1][b-1]+=c
                if a and b:L[a-1][b-1]-=c;L[b-1][a-1]-=c
            potentials.append([F(0)]+fraction_solve(L,[int(i==v) for i in range(1,n)]))
        P,W=potentials
        for a,b in E:
            if v not in (a,b):continue
            u=b if a==v else a
            base=P[v]-P[u];modified=F(6,7)*(W[v]-W[u])
            j0+=base*base;answer+=base*modified
    return answer,j0

def run():
    start=time.time();counts={};fail=[];exact=[]
    for k in (2,4,6):
        for nr in (9,11):
            count=0;bad=0;best=None
            if nr==11:
                roots=list(rooted_eleven(k));free=list(q.free_missing(9,2))
            else:
                roots=list(q.rooted_missing(9,k,2));free=[(E,d) for E,d,_ in free_eleven()]
            print('START20',k,nr,'shapes',len(roots),len(free),'time',time.time()-start,flush=True)
            for R,rd in roots:
                for A,ad in free:
                    for E in assemble(nr,R,rd,A,ad):
                        L=q.graph_check(20,k,0,E)
                        if not q.connected(20,E):bad+=1;continue
                        gap=q.target(20,k)-q.j0_upper(20,k,0,E,L)
                        if gap<=0:
                            value,j0=cross_exact(20,E);margin=q.target(20,k)-value
                            record=dict(k=k,nr=nr,J0=str(j0),Jcross=str(value),margin=str(margin),edges=E)
                            exact.append(record)
                            if margin<=0:fail.append(record)
                        if best is None or gap<best:best=gap
                        count+=1
            counts[f'{k},{nr}']=dict(connected=count,disconnected=bad,rooted_shapes=len(roots),free_shapes=len(free),minimum_J0_gap=str(best))
            print('DONE20',k,nr,counts[f'{k},{nr}'],flush=True)
    out=dict(complete=True,scope='Order20 cuts of size2 with shores9 and11',counts=counts,cross_certificates=exact,failures=fail,seconds=time.time()-start)
    (OUT_DIR/'cap20_cut2_unbalanced_results.json').write_text(json.dumps(out,indent=2)+'\n')
    print('PASS20' if not fail else 'UNRESOLVED20',sum(v['connected'] for v in counts.values()),'fails',len(fail),'seconds',time.time()-start,flush=True)

if __name__=='__main__':run()
