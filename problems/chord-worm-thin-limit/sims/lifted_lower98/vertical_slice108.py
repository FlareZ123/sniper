"""Shift-free vertical-slice LP: exact rational rows and dual check.
SciPy is optional and used only to propose duals.
"""
from fractions import Fraction as F
from itertools import product

def corner_heights(graph, box):
    a,b,c,d=map(F,box)
    assert a<=b and c<=d
    return [tuple(y+(1-t)*u+t*v for t,y in graph)
            for u,v in product((a,b),(c,d))]

def guaranteed_slices(graph, box, levels):
    """For every guaranteed crossing at z, x-shift lies in [lo,hi].
    Aggregate into U>=s+max(lo), L<=s+min(hi).
    """
    ys=corner_heights(graph,box)
    lo=[min(v) for v in zip(*ys)]; hi=[max(v) for v in zip(*ys)]
    ts=[t for t,y in graph]
    out={}
    for z in sorted(levels):
        witnesses=[]
        for i,t in enumerate(ts):
            if lo[i]==hi[i]==z:
                witnesses.append((t,t))
        for i,j in product(range(len(ts)),repeat=2):
            if i==j or hi[i]>z or lo[j]<z:
                continue
            if any(y[i]==y[j] for y in ys):
                # Tied corner: the entire horizontal segment is safe.
                a,b=sorted((ts[i],ts[j]))
            else:
                xs=[ts[i]+(ts[j]-ts[i])*(z-y[i])/(y[j]-y[i]) for y in ys]
                a,b=min(xs),max(xs)
            witnesses.append((a,b))
        if witnesses:
            out[z]=(max(a for a,b in witnesses),min(b for a,b in witnesses))
    return out

class SliceLP:
    def __init__(self, graphs, boxes, shifts, D, levels=None):
        assert len(graphs)==len(boxes)==len(shifts) and len(graphs)>0
        self.D=F(D); assert self.D>=0 and shifts[0]==(F(0),F(0))
        assert all(F(a)<=F(b) and -self.D<=F(a)<=F(b)<=self.D for a,b in shifts)
        self.graphs=graphs; self.boxes=boxes; self.shifts=shifts
        if levels is None:
            levels=set()
            for g,b in zip(graphs,boxes):
                ys=corner_heights(g,b)
                levels.update(y for row in ys for y in row)
                levels.update(sum(v,F(0))/4 for v in zip(*ys))
        data=[guaranteed_slices(g,b,levels) for g,b in zip(graphs,boxes)]
        self.z=sorted(set().union(*(d.keys() for d in data)))
        assert len(self.z)>=2
        n=len(self.z); self.n=2*n+1; self.r=2*n
        self.bounds=[(-self.D,1+self.D)]*(2*n)+[(-self.D,F(0))]
        self.c=[F(0)]*self.n; self.rows=[]
        ix={z:i for i,z in enumerate(self.z)}
        def row(terms,rhs):
            d={}
            for j,k in terms:
                d[j]=d.get(j,F(0))+k
            self.rows.append((tuple(sorted((j,F(v)) for j,v in d.items() if v)),F(rhs)))
        for j in range(n-1):
            h=(self.z[j+1]-self.z[j])/2
            self.c[j]-=h; self.c[j+1]-=h
            self.c[n+j]+=h; self.c[n+j+1]+=h
        for j in range(1,n-1):
            a=self.z[j]-self.z[j-1]; b=self.z[j+1]-self.z[j]
            # L convex, U concave.
            row([(j-1,-b),(j,a+b),(j+1,-a)],0)
            row([(n+j-1,b),(n+j,-a-b),(n+j+1,a)],0)
        for j in (0,n-1):row([(j,1),(n+j,-1)],0)
        # Intersect every lower and upper shift bound. Only the single
        # common range-window variable r remains, no graph translation.
        for d,(a,b) in zip(data,shifts):
            lower=[([],F(a)), ([(self.r,1)],F(0))]
            upper=[([],F(b)), ([(self.r,1)],self.D)]
            for z,(u_low,l_high) in d.items():
                j=ix[z]
                lower.append(([(j,1)],-l_high))
                upper.append(([(n+j,1)],-u_low))
            for (p,c),(q,e) in product(lower,upper):
                row(p+[(j,-k) for j,k in q],e-c)

    def dual(self, weights):
        """Exact lower bound using any nonnegative rational row weights."""
        res=self.c.copy(); val=F(0); prev=-1
        for i,v in weights:
            assert type(i) is int and prev<i<len(self.rows)
            v=F(v); assert v>0; prev=i
            d,b=self.rows[i]; val-=v*b
            for j,k in d:res[j]+=v*k
        return val+sum(min(r*a,r*b) for r,(a,b) in zip(res,self.bounds))

    def solve(self, Q=10**10):
        import numpy as np
        from scipy.optimize import linprog
        from scipy.sparse import csr_matrix
        ii=[]; vv=[]; ptr=[0]; rhs=[]
        for d,b in self.rows:
            ii.extend(j for j,k in d); vv.extend(float(k) for j,k in d)
            ptr.append(len(ii)); rhs.append(float(b))
        R=linprog(np.array(self.c,float),A_ub=csr_matrix((np.array(vv),ii,ptr),shape=(len(self.rows),self.n)),b_ub=np.array(rhs),bounds=[(float(a),float(b)) for a,b in self.bounds],method='highs')
        if not R.success:return R,None,None
        w=[(i,F(round(-float(v)*Q),Q)) for i,v in enumerate(R.ineqlin.marginals) if v<0]
        w=[(i,v) for i,v in w if v>0]
        return R,self.dual(w),w

def midpoint_model(graphs,boxes,shifts,D):
    b=[((a+b)/2,(a+b)/2,(c+d)/2,(c+d)/2) for a,b,c,d in boxes]
    rad=max(max(b-a,d-c)/2 for a,b,c,d in boxes)
    return SliceLP(graphs,b,shifts,D),rad
