#!/usr/bin/env python3
"""A116 versioned vertical-only proof: A60 coupled cuts plus A87's exact 369/1000 directional-width cap.

All row coefficients, interval endpoints, box restrictions, seed partition and
literal dual verification use Fraction. SciPy only proposes cuts, weights and
branch choices. See ../../im-results/coupled-vertical-agent60.md.
"""
import argparse
import hashlib
import json
from pathlib import Path
from functools import lru_cache
from fractions import Fraction as F
import vertical_tree68 as driver
from reflected_anchor21 import ReflectedAnchorBoxLP, Lin
from anchor68 import graph_data, hull

VERSION = 'A116-A87-directional-cap-v1'

def frozen(g):
    return tuple(tuple(p) for p in g)

@lru_cache(maxsize=1024)
def edges(g):
    q = tuple(hull(g))
    return tuple((v[0]-u[0],v[1]-u[1]) for u,v in zip(q,q[1:]+q[:1]))

def envelope(lines):
    best = {}
    for a,b in lines:
        best[a] = max(best.get(a,b),b)
    st = []
    for a,b in sorted(best.items()):
        while st:
            c,d,l = st[-1]
            x = (d-b)/(a-c)
            if l is None or x > l:
                break
            st.pop()
        st.append((a,b,x if st else None))
    return st

@lru_cache(maxsize=100000)
def interval(g,h,T):
    """Exact A11 mixed-area sublevel interval, with all ties retained."""
    es,vs = edges(g),tuple(hull(h))
    fs = [envelope([(-dx*x,dy*x-dx*y) for x,y in vs])
          for dx,dy in es]
    lo,hi,cap = -4*T,4*T,2*T
    bp = sorted({lo,hi}|{x for f in fs for a,b,x in f
                         if x is not None and lo<x<hi})
    val = [sum(max(a*x+b for a,b,_ in f) for f in fs) for x in bp]
    good = []
    for i,x in enumerate(bp):
        if val[i] <= cap:
            good.append(x)
        if i and (val[i-1]<cap<val[i] or val[i]<cap<val[i-1]):
            good.append(bp[i-1]+(x-bp[i-1])*(cap-val[i-1])/(val[i]-val[i-1]))
    return None if not good else (min(good),max(good))

def width_cap(T):
    """A11 spread bound, strengthened by Agent34's exact coupled-slice dual."""
    d = 4*T-1
    if T<=F(3,8):
        q = 2*T+8*T*T-F(5,3)
        if q<0:
            return F(-1)
        rhs = F(9,8)*q*q
        k = 0
        while F(k,1000)**3 < rhs:
            k += 1
        d = min(d,F(k,1000))
    # Exact 80-cell/five-pair certificate: area(K)<=37/100 forces
    # half-width(K-K)<6581/5000, hence translation spread <1581/5000.
    if T<=F(37,100):
        d = min(d,F(1581,5000))
    # A87's exact directional-width certificate gives spread <=149/500
    # whenever area <=369/1000. This is deliberately isolated in a versioned
    # driver so A60's historical seeds and row ordering remain reproducible.
    if T<=F(369,1000):
        d = min(d,F(149,500))
    return d

@lru_cache(1)
def pool():
    a,arr = graph_data()
    return frozen(a),tuple(tuple(frozen(g) for g in ors) for ors in arr)

# These are the nonanchor witness indices of the completed A89 .368 tree.
# They are valid test functions, not imported proof exclusions.
PROBE = (0,1,5,7,11,13,14,15,23,24,25,26,27,28,31,33,38,74)

class CoupledBoxLP(ReflectedAnchorBoxLP):
    def __init__(self,T,ids,B,S,cuts=()):
        self.T60=F(T)
        # Deterministic rows must precede EVERY dynamic cut in both generator
        # and literal replay. Do not pass retained cuts to the parent yet.
        super().__init__(T,ids,B,S,())
        self.coupled_rows()
        for cut in cuts:
            self.add_cut(cut)

    def impossible60(self):
        self.row(self.A-self.A+F(1))

    def coupled_rows(self):
        T=self.T60
        anchor,arr=pool()
        gs=[anchor]+[arr[i][o] for i,o in self.ids]
        n=len(gs)
        assert n==len(self.z)==len(self.s)==len(self.B)
        D=width_cap(T)
        if D<0:
            self.impossible60()
            return
        for i in range(n):
            for j in range(i):
                self.row(self.s[i]-self.s[j]-D)
                self.row(self.s[j]-self.s[i]-D)
        # U[i,j] is a proved upper bound for z_i-z_j.
        U=[[F(0) if i==j else self.B[i][3]-self.B[j][2]
            for j in range(n)] for i in range(n)]
        for i in range(n):
            for j in range(i):
                q=interval(gs[j],gs[i],T)
                if q is None:
                    self.impossible60()
                    return
                lo,hi=q
                U[i][j]=min(U[i][j],hi)
                U[j][i]=min(U[j][i],-lo)
        # Difference-bound closure. Negative diagonal proves infeasibility.
        def close():
            for k in range(n):
                for i in range(n):
                    for j in range(n):
                        U[i][j]=min(U[i][j],U[i][k]+U[k][j])
            return all(U[i][i]>=0 for i in range(n))
        if not close():
            self.impossible60()
            return
        used={g for g,o in self.ids}
        # For each unplaced witness orbit, some orientation must admit ONE
        # slope simultaneously compatible with every currently placed hull.
        # An orientation is dropped only by an exact negative cycle or an
        # empty pairwise mixed-area interval. Project its feasible interval
        # intersection onto every slope difference, then take the union
        # (maximum, not minimum) over all surviving orientations.
        for _ in range(2):
            changed=False
            for k in PROBE:
                if k in used or k>=len(arr):
                    continue
                choices=[]
                for h in arr[k]:
                    iv=[interval(g,h,T) for g in gs]
                    if any(q is None for q in iv):
                        continue
                    lo=[q[0] for q in iv]
                    hi=[q[1] for q in iv]
                    # Add virtual slope z to a copy of the exact DBM;
                    # x-z_i in [lo_i,hi_i].
                    V=[row[:]+[-lo[i]] for i,row in enumerate(U)]
                    V.append(hi[:]+[F(0)])
                    for a in range(n+1):
                        for i in range(n+1):
                            for j in range(n+1):
                                V[i][j]=min(V[i][j],V[i][a]+V[a][j])
                    if all(V[i][i]>=0 for i in range(n+1)):
                        choices.append(V)
                if not choices:
                    self.impossible60()
                    return
                for i in range(n):
                    for j in range(n):
                        u=max(V[i][j] for V in choices)
                        if u<U[i][j]:
                            U[i][j]=u
                            changed=True
                if not close():
                    self.impossible60()
                    return
            if not changed:
                break
        for i in range(n):
            for j in range(n):
                if i!=j:
                    self.row(self.z[i]-self.z[j]-U[i][j])

    def add_cut(self,cut):
        k,P,R=cut
        if k!='b':
            return super().add_cut(cut)
        P,R=tuple(P),tuple(R)
        key=k,P,R
        if key in self.seen:
            return False
        assert len(P)==len(R)>=3
        assert all(type(i) is int and 0<=i<len(self.V) for i in P+R)
        assert self.robust_convex(P[::-1])
        S=sum((self.cross(a,p)+self.cross(p,b)
               for a,b,p in zip(P,P[1:]+P[:1],R)),Lin())
        # V(-Q,K) <= V(-K,K) <= 4 area(K)^2 <= 4 T area(K).
        self.row(S-4*self.T60*self.A)
        self.seen.add(key)
        self.cuts.append([k,list(P),list(R)])
        return True

    def separate_difference_anchor(self,x):
        import numpy as np
        from scipy.spatial import ConvexHull
        X,Y,C,A=self.numerical(x)
        vv=C[:,:,None]+C[None,:,:]
        E,W=vv.max(axis=1),vv.argmax(axis=1)
        # Work CCW, but score clockwise support (no area subtraction).
        score=lambda P:sum(E[b,a] for a,b in zip(P,P[1:]+P[:1]))
        try:
            H=list(map(int,ConvexHull(np.c_[X,Y]).vertices))
        except Exception:
            return 0
        proposals={}
        for rule in range(3):
            P=H[:]
            while len(P)>=3:
                bad=[(a,b,c) for a,b in zip(P,P[1:]+P[:1])
                     for c in P if c!=a and c!=b and self.triangle_range(a,b,c)[0]<=0]
                if not bad:
                    rev=P[::-1]
                    j=rev.index(min(rev))
                    Q=tuple(rev[j:]+rev[:j])
                    R=tuple(int(W[a,b]) for a,b in zip(Q,Q[1:]+Q[:1]))
                    key=('b',Q,R)
                    gap=score(P)-4*float(self.T60)*A
                    if gap>1e-8 and key not in self.seen:
                        proposals[key]=gap
                    break
                cnt={v:sum(v in t for t in bad) for v in P}
                def cost(v):
                    j=P.index(v)
                    a,b=P[j-1],P[(j+1)%len(P)]
                    loss=E[v,a]+E[b,v]-E[b,a]
                    return (loss/cnt[v],-cnt[v]+loss,loss)[rule]
                P.remove(min((v for v in P if cnt[v]),key=cost))
        return sum(self.add_cut(k) for k,v in sorted(proposals.items(),key=lambda z:-z[1]))

    def separate(self,x,triangle=True,paths=True,nadd=12):
        if triangle:
            b=self.separate_difference_anchor(x)
            if b:
                return b
        return super().separate(x,triangle,paths,nadd)

def root(T):
    M=2*T
    D=width_cap(T)
    assert D>=0
    return {'graphs':[[0,0],[1,1]],
            'center_slope_boxes':[[0,0,0,0],[str(-M),str(M),str(-M),str(M)],
                                  [str(-M),str(M),str(-M),str(M)]],
            'shift_boxes':[[0,0],[str(-D),str(D)],[str(-D),str(D)]],
            'cuts':[]}

def make_seed(T,filename,rounds,depth):
    ids,B,S=driver.box_data(root(T))
    lp=CoupledBoxLP(T,ids,B,S,())
    R,v,w,phase,it=lp.certify(rounds)
    rec={'version':VERSION,'target':str(T),'depth':depth,'cuts':lp.cuts}
    if w:
        rec['leaf']={'w':w,'phase':phase,'value':str(v)}
    elif R.success:
        B2,S2,c=driver.tighten(lp)
        assert driver.exact_tighten(lp,c)==(B2,S2)
        rec['tight']=c
    else:
        rec['tight']=[]
    Path(filename).write_text(json.dumps(rec,separators=(',',':')))
    print('SEED',rec['target'],'root leaf',bool(w),'cuts',len(lp.cuts),flush=True)

def read_seed(T,filename):
    rec=json.loads(Path(filename).read_text())
    assert rec.get('version')==VERSION
    assert F(rec['target'])==T
    depth=rec['depth']
    assert type(depth) is int and 0<=depth<=8
    ids,B,S=driver.box_data(root(T))
    lp=CoupledBoxLP(T,ids,B,S,rec['cuts'])
    if 'leaf' in rec:
        q=rec['leaf']
        v=lp.exact(q['w'],Lin() if q['phase'] else lp.A)
        assert v==F(q['value']) and (v>0 if q['phase'] else v>=T)
        return depth,None
    B,S=driver.exact_tighten(lp,rec['tight'])
    return depth,(ids,B,S,rec['cuts'])

def shard(T,seed,i):
    depth,data=read_seed(T,seed)
    assert 0<=i<2**depth
    if data is None:
        return None
    ids,B,S,cuts=data
    # Deterministic closed dyadic bisection. All 2^depth indices cover
    # the exact tightened seed box, including every shared boundary.
    for bit in format(i,'0%db'%depth) if depth else '':
        width,j,k=max((b-a,j,k) for j in range(1,len(B))
                      for k,(a,b) in enumerate((B[j][:2],B[j][2:])))
        if width:
            B=list(driver.split(B,j,k))[int(bit)]
    return {'graphs':ids,'center_slope_boxes':[[str(x) for x in b] for b in B],
            'shift_boxes':[[str(x) for x in s] for s in S],'cuts':cuts}

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--target',default='37/100')
    ap.add_argument('--seed',required=True)
    ap.add_argument('--make-seed',action='store_true')
    ap.add_argument('--depth',type=int,default=4)
    ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--rounds',type=int,default=8)
    ap.add_argument('--limit',type=int,default=100000)
    ap.add_argument('--tight',type=int,default=2)
    ap.add_argument('--out',default='certificate.jsonl')
    ap.add_argument('--verify',action='store_true')
    a=ap.parse_args()
    T=F(a.target)
    assert width_cap(F(369,1000))==F(149,500)
    assert width_cap(F(37,100))==F(1581,5000)
    driver.Model=CoupledBoxLP
    if a.make_seed:
        make_seed(T,a.seed,a.rounds,a.depth)
        return
    node=shard(T,a.seed,a.shard)
    if node is None:
        print('ROOT LEAF PASS',flush=True)
        return
    if a.verify:
        driver.verify(T,a.shard,node,a.out)
        digest=hashlib.sha256(Path(a.out).read_bytes()).hexdigest()
        print('SHARD PASS',a.shard,digest,flush=True)
    else:
        driver.run(T,a.shard,node,a.out,a.rounds,a.limit,a.tight,None)

if __name__=='__main__':
    main()
