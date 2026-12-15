#!/usr/bin/env python3
"""Exact two-port score separation for every nontrivial order-20 two-cut.
Reuses A57 missing-shore catalogues. No 20-vertex matrices; for a nine-shore
there is only one two-port matching up to its explicit port transposition.
Every Kirchhoff solve is fraction-free elimination with exact residual check.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import sys, json, time
sys.path.insert(0,str(Path(__file__).parent/'cap20_agent57'))
import lowcut19 as q
import cap20_catalog as catalog

def threshold(k):
    return 19*F(1674427,8769900)-F(k,2)*F(4172173,26309700)

def bareiss_solve(M,B):
    """Integer SPD matrix M, integer RHS columns B. Exact residual checks."""
    n=len(M);m=len(B[0]);A=[list(x)+list(y) for x,y in zip(M,B)]
    p=1
    for k in range(n-1):
        a=A[k][k];assert a>0
        for i in range(k+1,n):
            v=A[i][k]
            for j in range(k+1,n+m):
                num=a*A[i][j]-v*A[k][j]
                z,rem=divmod(num,p);assert rem==0
                A[i][j]=z
            A[i][k]=0
        p=a
    assert A[-1][-m-1]>0
    X=[[F(0)]*m for _ in range(n)]
    for i in range(n-1,-1,-1):
        for c in range(m):
            X[i][c]=(F(A[i][n+c])-sum(A[i][j]*X[j][c] for j in range(i+1,n)))/A[i][i]
    for i in range(n):
        for c in range(m):
            assert sum(M[i][j]*X[j][c] for j in range(n))==B[i][c]
    return X

@lru_cache(maxsize=40000)
def potentials(n,E,ports,ref,v,modified):
    """Ground 0. Return solutions to h=e_v-e_ref and d=e_p1-e_p2.
    v=None means h=0, no modification. Physical conductances 6/7 or 1.
    """
    scale=7 if modified else 1
    assert not modified or v is not None
    L=[[0]*n for _ in range(n)]
    for i,j in E:
        c=6 if modified and v in (i,j) else scale
        L[i][i]+=c;L[j][j]+=c;L[i][j]-=c;L[j][i]-=c
    h=[int(i==v)-int(i==ref) if v is not None else 0 for i in range(n)]
    d=[int(i==ports[0])-int(i==ports[1]) for i in range(n)]
    X=bareiss_solve([r[1:] for r in L[1:]],[[scale*h[i],scale*d[i]] for i in range(1,n)])
    hpot=(F(0),)+tuple(row[0] for row in X)
    dpot=(F(0),)+tuple(row[1] for row in X)
    R=dpot[ports[0]]-dpot[ports[1]];assert R>=0
    return hpot,dpot,R

class Shore:
    def __init__(self,n,k,missing,b):
        self.n=n;self.k=k;self.missing=tuple(tuple(e) for e in missing)
        self.b=tuple(b);self.ports=tuple(i for i,c in enumerate(b) for _ in range(c))
        assert len(self.ports)==2
        M=set(self.missing);assert len(M)==len(self.missing)
        self.E=tuple(e for e in combinations(range(n),2) if e not in M)
        assert tuple(q.deg(n,self.E)[i]+self.b[i] for i in range(n))==((k,)+(8,)*(n-1) if k else (8,)*n)
        self.connected=q.connected(n,self.E)
        self.adj=tuple(tuple(j if i==v else i for i,j in self.E if v in (i,j)) for v in range(n))
    def port_transposition(self):
        a,b=self.ports
        if a==b:return True
        if self.k and 0 in (a,b):return False
        def swap(v):return b if v==a else a if v==b else v
        return set(tuple(sorted((swap(i),swap(j)))) for i,j in self.E)==set(self.E)
    def pot(self,ports,ref,v=None,modified=False):
        return potentials(self.n,self.E,ports,ref,v,modified)
    def data(self):
        return dict(n=self.n,k=self.k,missing=self.missing,b=self.b)

def currents(S,ports,v,h,d,x,slot_flows,modified):
    c=F(6,7) if modified else F(1)
    values=[c*(h[v]-h[w]-x*(d[v]-d[w])) for w in S.adj[v]]
    values.extend(z for p,z in zip(ports,slot_flows) if p==v)
    # Conservation at the positive injection target, independent check.
    assert sum(values)==1
    return values

def target_currents(A,B,a,b,v,on_A,modified):
    if on_A:
        h,d,R=A.pot(a,0,v,modified)
        _,_,Rother=B.pot(b,b[1])
        r1,r2=(F(7,6) if modified and p==v else F(1) for p in a)
        x=(d[v]-d[0])/(R+Rother+r1+r2)
        return currents(A,a,v,h,d,x,(x,-x),modified)
    h,d,R=B.pot(b,b[1],v,modified)
    _,da,Ra=A.pot(a,0)
    r1,r2=(F(7,6) if modified and p==v else F(1) for p in b)
    x=(d[v]-d[b[1]]-(da[a[1]]-da[0])+r2)/(R+Ra+r1+r2)
    return currents(B,b,v,h,d,x,(x,1-x),modified)

def score(A,B,a,b):
    total=F(0);j0=F(0)
    for S,on_A in ((A,True),(B,False)):
        for v in range(int(on_A),S.n):
            u=target_currents(A,B,a,b,v,on_A,False)
            w=target_currents(A,B,a,b,v,on_A,True)
            total+=sum(x*y for x,y in zip(u,w));j0+=sum(x*x for x in u)
    assert total<=j0
    return total,j0

def catalog_for(n,k):
    if n==11:return catalog.rooted_eleven(k,2) if k else catalog.free_eleven(2)
    return q.rooted_missing(n,k,2) if k else q.free_missing(n,2)

@lru_cache(None)
def shores(n,k):
    arr=tuple(Shore(n,k,m,b) for m,b in catalog_for(n,k))
    return arr

def run(k,nr):
    st=time.time();As=shores(nr,k);Bs=shores(20-nr,0)
    pairs=0;matches=0;worst=None;worst_graph=None;fallback=0;disc=0;infeasible=0
    for A in As:
        for B in Bs:
            if not (A.connected and B.connected):disc+=1;continue
            a=A.ports;b=B.ports
            if len(set(zip(a,b)))<2:infeasible+=1;continue
            if nr==9:assert A.port_transposition()
            if 20-nr==9:assert B.port_transposition()
            # Swap of nine-shore ports is a root-preserving isomorphism.
            # For balanced shores retain both distinct matchings if necessary.
            variants=(b,) if nr!=10 or A.port_transposition() or B.port_transposition() else (b,b[::-1])
            seen=set();pairs+=1
            for bv in variants:
                es=tuple(sorted(zip(a,bv)))
                if es in seen:continue
                seen.add(es);matches+=1
                val,j0=score(A,B,a,bv)
                gap=threshold(k)-val
                if j0>=threshold(k):fallback+=1
                if worst is None or gap<worst:
                    worst=gap;worst_graph=dict(root=A.data(),free=B.data(),ports=(a,bv),Jcross=str(val),J0=str(j0))
                assert gap>0,(k,nr,gap,worst_graph)
    out=dict(k=k,nr=nr,rooted_shores=len(As),free_shores=len(Bs),pairs=pairs,matchings=matches,
             disconnected_pairs=disc,infeasible_pairs=infeasible,not_closed_by_J0=fallback,
             worst_gap=str(worst),worst_graph=worst_graph,seconds=time.time()-st)
    print('CUT2_RESULT',json.dumps(out,separators=(',',':')),flush=True)
    return out

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--k',type=int,choices=(2,4,6));args=p.parse_args()
    results=[run(k,nr) for k in ([args.k] if args.k else (2,4,6)) for nr in (9,10,11)]
    Path('cap20-cut2-separated-'+str(args.k or 'all')+'.json').write_text(json.dumps(results,separators=(',',':'))+'\n')
    print('CUT2_ALL_PASS',sum(x['pairs'] for x in results),sum(x['matchings'] for x in results),flush=True)
