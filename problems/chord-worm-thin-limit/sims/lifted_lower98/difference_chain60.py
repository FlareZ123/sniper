#!/usr/bin/env python3
"""A60: exact monotone difference-body chain cuts, with finer vertical partitions.

A difference point is encoded by two original vertex indices (i,j). A cut
is ['d', P, R] where q_k=p[P[k]]-p[R[k]], q_last=-q_first, and the x
coordinates are provably nondecreasing on the entire current rational box.
Then -sum det(q_k,q_{k+1}) <= area(K-K) <= (2+8*T)*area(K).
The first inequality follows by integration of the upper boundary of K-K
over the symmetric interval of chain abscissae. No polygon convexity
test, numerical ordering assumption, or interpolation of a product is used.
"""
from fractions import Fraction as F
import argparse, hashlib
from pathlib import Path
import vertical_tree68 as driver
import coupled_vertical60 as old
from anchor68 import Lin

class DifferenceChainBoxLP(old.CoupledBoxLP):
    def __init__(self,T,ids,B,S,cuts=()):
        super().__init__(T,ids,B,S,())
        T=F(T)
        if T<=F(3,8):
            q=2*T+8*T*T-F(5,3)-F(217,400000)
            if q<0:
                self.impossible60()
            else:
                rhs=F(9,8)*q*q
                k=0
                while F(k,10000)**3<rhs:
                    k+=1
                D=min(4*T-1,F(k,10000))
                for i in range(len(self.s)):
                    for j in range(i):
                        self.row(self.s[i]-self.s[j]-D)
                        self.row(self.s[j]-self.s[i]-D)
        for cut in cuts:
            self.add_cut(cut)

    def dcross(self,p,q):
        i,j=p;k,l=q
        return self.cross(i,k)-self.cross(i,l)-self.cross(j,k)+self.cross(j,l)

    def dx(self,p,q):
        i,j=p;k,l=q
        return self.x[k]-self.x[l]-self.x[i]+self.x[j]

    def add_cut(self,cut):
        kind,P,R=cut
        if kind!='d':
            return super().add_cut(cut)
        P,R=tuple(P),tuple(R)
        key=(kind,P,R)
        if key in self.seen:
            return False
        assert len(P)==len(R)>=2
        # The auxiliary origin is not a selected vertex; exclude it.
        assert all(type(i) is int and 0<=i<min(self.O,len(self.x)) for i in P+R)
        Q=tuple(zip(P,R))
        assert Q[-1]==Q[0][::-1]
        assert all(self.dx(p,q).range(self.bounds)[0]>=0 for p,q in zip(Q,Q[1:]))
        S=sum((self.dcross(p,q) for p,q in zip(Q,Q[1:])),Lin())
        self.row(-2*S-(2+8*self.T60)*self.A)
        self.seen.add(key)
        self.cuts.append([kind,list(P),list(R)])
        return True

    def separate_chain(self,x):
        import numpy as np
        from scipy.spatial import ConvexHull
        X,Y,C,A=self.numerical(x)
        n=min(self.O,len(self.x))
        if n<3:
            return 0
        pairs=[(i,j) for i in range(n) for j in range(n) if i!=j]
        xx=np.array([X[i]-X[j] for i,j in pairs])
        yy=np.array([Y[i]-Y[j] for i,j in pairs])
        # Heuristic candidate pool, with all subsequent order checks exact.
        # The upper hull and several high points per abscissa bin cover both
        # actual convex chains and possible violations of lifted products.
        try:
            H=ConvexHull(np.c_[xx,yy])
            hv=list(map(int,H.vertices))
        except Exception:
            hv=[]
        pool=set(hv)
        mn,mx=float(xx.min()),float(xx.max())
        if mx-mn<1e-10:
            return 0
        bins=np.minimum(15,np.maximum(0,((xx-mn)/(mx-mn)*16).astype(int)))
        for k in range(16):
            ii=np.flatnonzero(bins==k)
            pool.update(map(int,ii[np.argsort(yy[ii])[-3:]]))
        # Prefer the largest provable span, plus a fixed-span intrinsic pair.
        ends=[]
        for i in sorted(range(len(pairs)),key=lambda i:-xx[i]):
            p=pairs[i]
            if self.dx(p[::-1],p).range(self.bounds)[0]>0:
                ends.append(p)
                if len(ends)>=2:
                    break
        for i in sorted(range(len(pairs)),key=lambda i:-xx[i]):
            p=pairs[i];lo,hi=self.dx(p[::-1],p).range(self.bounds)
            if lo==hi and lo>=2:
                if p not in ends:
                    ends.append(p)
                break
        proposals=[]
        for end in ends:
            start=end[::-1]
            w=X[end[0]]-X[end[1]]
            def val(p):
                return X[p[0]]-X[p[1]]
            mids=[pairs[i] for i in pool if pairs[i] not in (start,end) and -w-1e-10<=xx[i]<=w+1e-10]
            Q=[start]+sorted(set(mids),key=lambda p:(val(p),p))+[end]
            # Longest path in an exactly ordered DAG. The lifted score is
            # used only to propose the cut, never to certify its validity.
            best=[-float('inf')]*len(Q);prev=[-1]*len(Q);best[0]=0.
            for j in range(1,len(Q)):
                k,l=Q[j]
                for i in range(j):
                    if prev[i]<0 and i!=0:continue
                    a,b=Q[i]
                    v=best[i]-2*(C[a,k]-C[a,l]-C[b,k]+C[b,l])
                    if v<=best[j]+1e-12:continue
                    if self.dx(Q[i],Q[j]).range(self.bounds)[0]>=0:
                        best[j]=v;prev[j]=i
            if prev[-1]<0 or best[-1]<=(2+8*float(self.T60))*A+1e-8:
                continue
            i=len(Q)-1;path=[]
            while i>=0:
                path.append(Q[i]);i=prev[i]
            path.reverse()
            P,R=zip(*path);key=('d',tuple(P),tuple(R))
            if key not in self.seen:
                proposals.append((best[-1],key))
        return sum(self.add_cut(key) for _,key in sorted(proposals,reverse=True))

    def separate(self,x,triangle=True,paths=True,nadd=12):
        # Try the previously validated cheaper separator first. A chain
        # is useful precisely when those inequalities no longer separate.
        q=super().separate(x,triangle,paths,nadd)
        return q if q or not triangle else self.separate_chain(x)

def child(T,seed,parent,depth,sub):
    node=old.shard(T,seed,parent)
    if node is None:return None
    ids,B,S=driver.box_data(node)
    assert 0<=depth<=8 and 0<=sub<2**depth
    for bit in format(sub,'0%db'%depth) if depth else '':
        width,j,k=max((b-a,j,k) for j in range(1,len(B))
                      for k,(a,b) in enumerate((B[j][:2],B[j][2:])))
        if width:
            B=list(driver.split(B,j,k))[int(bit)]
    return dict(graphs=ids,center_slope_boxes=[[str(x) for x in b] for b in B],
                shift_boxes=[[str(x) for x in s] for s in S],cuts=node['cuts'])

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--target',default='37/100')
    ap.add_argument('--seed',required=True)
    ap.add_argument('--parent',type=int,required=True)
    ap.add_argument('--depth',type=int,default=2)
    ap.add_argument('--sub',type=int,required=True)
    ap.add_argument('--out',default='certificate.jsonl')
    ap.add_argument('--rounds',type=int,default=8)
    ap.add_argument('--limit',type=int,default=100000)
    ap.add_argument('--tight',type=int,default=2)
    ap.add_argument('--verify',action='store_true')
    a=ap.parse_args();T=F(a.target)
    driver.Model=DifferenceChainBoxLP
    node=child(T,a.seed,a.parent,a.depth,a.sub)
    if node is None:
        print('ROOT LEAF PASS',flush=True)
        return
    if a.verify:
        driver.verify(T,a.sub,node,a.out)
        print('SUBSHARD PASS',a.parent,a.depth,a.sub,hashlib.sha256(Path(a.out).read_bytes()).hexdigest(),flush=True)
    else:
        driver.run(T,a.sub,node,a.out,a.rounds,a.limit,a.tight,None)

if __name__=='__main__':main()
