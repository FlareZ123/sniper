#!/usr/bin/env python3
"""Exact necessary model for disconnected exterior of golden quartic witness.
SciPy only proposes Farkas multipliers, verifier uses Python integers.
"""
import itertools as it, math, sys, json, os, time
from collections import defaultdict
from fractions import Fraction
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def add(a,b,m=1):
    z=dict(a)
    for i,c in b.items():
        x=z.get(i,0)+m*c
        if x:z[i]=x
        elif i in z:del z[i]
    return z
def mul(a,m):return {i:m*c for i,c in a.items() if m*c}
def sumd(a):
    z=defaultdict(int)
    for d in a:
        for i,c in d.items():z[i]+=c
    return {i:c for i,c in z.items() if c}
def xmul(v):a,b,c,d=v;return(-d,a,b-3*d,c)
def term(s,k):
    v=(1,0,0,0)
    for _ in range(s):v=xmul(v)
    for _ in range(k):v=tuple(a+b for a,b in zip(v,xmul(v)))
    return v
T={(s,k):term(s,k) for s in range(23) for k in range(23-s)}
def subsets(a):
    b=a
    while True:
        yield b
        if b==0:break
        b=(b-1)&a

def canon_codes(d):
    pairs=list(it.combinations(range(d),2));seen=set();out=[]
    for code in range(1<<len(pairs)):
        if code in seen:continue
        out.append(code); E={p for i,p in enumerate(pairs) if code>>i&1}
        for p in it.permutations(range(d)):
            seen.add(sum(1<<i for i,(a,b) in enumerate(pairs) if tuple(sorted((p[a],p[b]))) in E))
    return out

def matching_R(u,v,h,s,a):return sum(C(h,i)*C(u-h,s-i)*C(v-i,a) for i in range(h+1))
def matching_T(u,v,h,s,k):return sum(C(h,i)*C(u-h,s-i) for i in range(h+1) if v-i>=k)
def edge_loss(u,v,h,s,a):
    L=[0]
    for al,be in it.product(range(2),repeat=2):
        if al+be>h or (not al and u==h) or (not be and v==h):continue
        L.append(matching_R(u-1-be,v-1-al,h-al-be,s-1,a-1))
    return max(L)
def outer_residues(r,m,outer_edge=None):
    if m==0:return [(0,0,0,0)]
    if m==1:return [T[1,k] for k in range(r)]
    if m==2:
        out=set()
        for i in range(r):
            for j in range(i,r):
                b=tuple(a+c for a,c in zip(T[1,i],T[1,j]));
                if outer_edge is not True:out.add(b)
                if outer_edge is not False:
                    for h in range(max(0,i+j-r),min(i,j,r-2)+1):out.add(tuple(a+c for a,c in zip(b,T[2,h])))
        return sorted(out)
    raise ValueError(m)

class Model:
    def __init__(self):self.U=[];self.names=[];self.rows=[];self.bs=[]
    def var(self,name,U):
        if U==0:return {}
        i=len(self.U);self.U.append(U);self.names.append(name);return {i:1}
    def le(self,d,b=0):
        if not d and b>=0:return
        self.rows.append(d);self.bs.append(b)
    def eq(self,d,b=0):self.le(d,b);self.le(mul(d,-1),-b)
    def bound(self,d,lo,hi):self.le(d,hi);self.le(mul(d,-1),-lo)

def build(r,d,code,strength=2,box=None,outer_edge=None,signature=None):
    q=7;m=22-r-q-d; assert m in (1,2)
    M=Model(); B=1<<d; E=list(it.combinations(range(d),2));
    cl=[all(not(A>>a&1 and A>>b&1) or code>>i&1 for i,(a,b) in enumerate(E)) for A in range(B)]
    om=[max(a.bit_count() for a in subsets(A) if cl[a]) for A in range(B)]
    X={};Y={};F={};WT={};WS={};EE={};
    for A in range(B):
        z=om[A]
        for s in range(q-z+1):
            for k in range(r-z-s+1):
                X[A,s,k]=M.var(('X',A,s,k),C(q-z,s))
        for a in range(r-z+1):
            for j in range(min(q-z,r-z-a)+1):
                Y[A,a,j]=M.var(('Y',A,a,j),C(r-z,a))
        for s in range(q+1):
            for a in range(r+1):
                xx=sumd(mul(X.get((A,s,k),{}),C(k,a)) for k in range(r+1))
                yy=sumd(mul(Y.get((A,a,j),{}),C(j,s)) for j in range(q+1))
                M.eq(add(xx,yy,-1));F[A,s,a]=xx
        M.eq(F[A,0,0],1)
        # Every mark belongs to the distinguished component: only global at least
        # one mark-Q edge if d>0. We can assume no component separation in D.
        if A==0:
            M.eq(X[A,0,r],1);M.eq(Y[A,0,q],1)
        # Retained matched pairs and extra cross nonedges.
        states=[]
        if A==0: uvps=[(q,r,q)]
        else:uvps=[(u,v,p) for u in range(q-z+1) for v in range(r-z+1) for p in range(max(0,u+v-r),min(u,v)+1)]
        for u,v,p in uvps:
            h=max(p,u+v-(r-z));
            if h>min(u,v):continue
            if box and A==box[0] and not(box[1]<=u<=box[2] and box[3]<=v<=box[4]):continue
            w=M.var(('W',A,u,v,p),1);e=M.var(('e',A,u,v,p),u*v-h)
            if e:M.le(add(e,mul(w,-(u*v-h))))
            states.append((u,v,p,h,w,e))
        WS[A]=states;M.eq(sumd(w for u,v,p,h,w,e in states),1)
        for u in range(q-z+1): M.eq(add(Y[A,0,u],sumd(w for U,v,p,h,w,e in states if U==u),-1))
        for v in range(r-z+1): M.eq(add(X[A,0,v],sumd(w for u,V,p,h,w,e in states if V==v),-1))
        M.eq(add(F[A,1,1],sumd(add(mul(w,u*v-h),e,-1) for u,v,p,h,w,e in states),-1))
        WT[A]=[sumd(mul(w, val) for u,v,p,h,w,e in states) for val in []]
        for s in range(1,q-z+1):
            for k in range(1,r-z-s+1):
                tt=sumd(X.get((A,s,j),{}) for j in range(k,r+1))
                upp=sumd(mul(w,matching_T(u,v,h,s,k)) for u,v,p,h,w,e in states)
                M.le(add(tt,upp,-1))
                # Any subset initially good and later bad loses >=1 edge.
                if strength>=1:
                    low=sumd(add(mul(w,matching_T(u,v,h,s,k)),mul(e,-C(u-1,s-1))) for u,v,p,h,w,e in states)
                    M.le(add(low,tt,-1))
        for a in range(1,r-z+1):
            for j in range(1,min(q-z,r-z-a)+1):
                tt=sumd(Y.get((A,a,k),{}) for k in range(j,q+1))
                upp=sumd(mul(w,matching_T(v,u,h,a,j)) for u,v,p,h,w,e in states)
                M.le(add(tt,upp,-1))
                if strength>=1:
                    low=sumd(add(mul(w,matching_T(v,u,h,a,j)),mul(e,-C(v-1,a-1))) for u,v,p,h,w,e in states)
                    M.le(add(low,tt,-1))
        for s in range(1,q-z+1):
            for a in range(1,r-z-s+1):
                if s==a==1:continue
                upp=sumd(mul(w,matching_R(u,v,h,s,a)) for u,v,p,h,w,e in states)
                M.le(add(F[A,s,a],upp,-1))
                low=sumd(add(mul(w,matching_R(u,v,h,s,a)),mul(e,-edge_loss(u,v,h,s,a))) for u,v,p,h,w,e in states)
                M.le(add(low,F[A,s,a],-1))
    # Full joint population of matched-pair mark adjacency types.
    P={(a,b):M.var(('P',a,b),q) for a,b in it.product(range(B),repeat=2)};U={a:M.var(('U',a),r-q) for a in range(B)}
    M.eq(sumd(P.values()),q);M.eq(sumd(U.values()),r-q)
    for A in range(B):
        st=WS[A]
        u=sumd(mul(w,u) for u,v,p,h,w,e in st);v=sumd(mul(w,v) for u,v,p,h,w,e in st);p=sumd(mul(w,p) for u,v,p,h,w,e in st)
        M.eq(add(u,sumd(P[a,b] for a,b in P if b&A==A),-1))
        M.eq(add(v,sumd([P[a,b] for a,b in P if a&A==A]+[U[a] for a in U if a&A==A]),-1))
        M.eq(add(p,sumd(P[a,b] for a,b in P if (a&b)&A==A),-1))
    # Connectivity of Q+D: every nonempty D subset separated from D\S
    # by zero D edges must have at least one adjacency to Q.
    for A in range(1,B):
        if all(not(code>>i&1) or bool(A>>a&1)==bool(A>>b&1) for i,(a,b) in enumerate(E)):
            M.le(mul(sumd(F[1<<a,1,0] for a in range(d) if A>>a&1),-1),-1)
    # Threshold and shadow constraints.
    def tx(A,s,k):return sumd(X.get((A,s,j),{}) for j in range(max(0,k),r+1))
    def ty(A,a,k):return sumd(Y.get((A,a,j),{}) for j in range(max(0,k),q+1))
    for A in range(B):
        z=om[A]
        for s in range(q-z):
            for k in range(r-z-s+1):M.le(add(mul(tx(A,s+1,k),s+1),mul(tx(A,s,k),q-z-s),-1))
        for a in range(r-z):
            for j in range(min(q-z,r-z-a)+1):M.le(add(mul(ty(A,a+1,j),a+1),mul(ty(A,a,j),r-z-a),-1))
        for i in range(d):
            if A>>i&1:continue
            D=A|1<<i
            for s in range(q-z+1):
                for k in range(r-z-s+1):M.le(add(tx(D,s,k),tx(A,s,k),-1))
            for a in range(r-z+1):
                for j in range(min(q-z,r-z-a)+1):M.le(add(ty(D,a,j),ty(A,a,j),-1))
        for s in range(q+1):
            for a in range(r+1):
                M.le(mul(sumd(mul(F[D,s,a],(-1)**((D^A).bit_count())) for D in range(B) if D&A==A),-1))
    if strength>=2:
        # Joint intersection cuts for all incomparable mark sets.
        for A in range(1,B):
            for D in range(A+1,B):
                I=A&D;J=A|D
                if I==A or I==D:continue
                for s in range(min(q-om[A],q-om[D])+1):
                    cap=r-om[I]-s
                    for k in range(1,r-om[A]-s+1):
                        for l in range(max(1,cap-k),r-om[D]-s+1):
                            M.le(add(add(tx(A,s,k),tx(D,s,l)),add(tx(I,s,0),tx(J,s,k+l-cap)),-1))
                for a in range(min(r-om[A],r-om[D])+1):
                    cap=min(q-om[I],r-om[I]-a)
                    for k in range(1,min(q-om[A],r-om[A]-a)+1):
                        for l in range(max(1,cap-k),min(q-om[D],r-om[D]-a)+1):
                            M.le(add(add(ty(A,a,k),ty(D,a,l)),add(ty(I,a,0),ty(J,a,k+l-cap)),-1))
    # Outer residue exact convex hull; use all vertices (nonnegative weights).
    R=outer_residues(r,m,outer_edge);Z=[M.var(('outer',i),1) for i in range(len(R))];M.eq(sumd(Z),1)
    for h in range(4):
        rr=sumd(mul(xx,T[s+A.bit_count(),k][h]) for (A,s,k),xx in X.items() if cl[A])
        rr=add(rr,sumd(mul(Z[i],v[h]) for i,v in enumerate(R)));M.eq(rr)
    if signature is not None:
        for s in range(q+1):M.eq(X.get((0,s,r-s),{}),signature[s] if s<len(signature) else 0)
    return M

def matrix(M):
    import numpy as np
    from scipy.sparse import coo_matrix
    a=[];b=[];c=[]
    for i,row in enumerate(M.rows):
        for j,x in row.items():a.append(i);b.append(j);c.append(x)
    return coo_matrix((np.array(c,dtype=float),(a,b)),shape=(len(M.rows),len(M.U))).tocsr()
def verify(M,w):
    L=defaultdict(int); rhs=0
    for i,v in w:
        assert 0<=i<len(M.rows) and isinstance(v,int) and v>=0
        rhs+=v*M.bs[i]
        for j,c in M.rows[i].items():L[j]+=v*c
    gap=sum(min(0,v)*M.U[j] for j,v in L.items())-rhs
    return gap

def solve(M,limit=60):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import vstack,eye,csr_matrix
    A=matrix(M);b=np.array(M.bs,float);n=len(M.U);R=len(M.rows)
    t=time.time()
    p=linprog(np.zeros(n),A_ub=A,b_ub=b,bounds=list(zip([0]*n,M.U)),method='highs',options={'time_limit':limit})
    print('primal',p.status,p.message[:80], 'time',round(time.time()-t,2),flush=True)
    if p.status!=2:return None,p
    # Include bounded-variable upper constraints in dual. Since variables are
    # nonnegative, w A >= 0 and w b < 0 is an ordinary Farkas ray.
    AA=vstack([A,eye(n,format='csr')],format='csr');bb=np.r_[b,np.array(M.U,float)]
    # normalize by requiring b^T w=-1 rather than sum w=1, avoiding tiny gaps.
    dp=linprog(np.ones(R+n),A_ub=-AA.T,b_ub=np.zeros(n),A_eq=csr_matrix(bb.reshape(1,-1)),b_eq=[-1.0],bounds=(0,None),method='highs',options={'time_limit':limit})
    print('dual',dp.status,dp.message[:80], 'time',round(time.time()-t,2),flush=True)
    if dp.status!=0:return None,p
    for scale in [10**5,10**7,10**9,10**11,10**13,10**15]:
        w=[(i,max(0,int(round(x*scale)))) for i,x in enumerate(dp.x[:R]) if x*scale>=.5]
        gap=verify(M,w)
        if gap>0:
            g=math.gcd(*(v for i,v in w));w=[(i,v//g) for i,v in w];return w,p
    print('rounding failed',gap,flush=True);return None,p

if __name__=='__main__':
    if sys.argv[1]=='verify':
        data=json.load(open(sys.argv[2]));
        for item in data:
            M=build(item['r'],item['d'],item['code'],item['strength'],item.get('box'))
            g=verify(M,item['weights']); assert g>0 and g==item['gap'];print('PASS',item['r'],item['d'],item['code'],len(item['weights']),g)
        sys.exit()
    r,d,code=map(int,sys.argv[1:4]);strength=int(sys.argv[4]) if len(sys.argv)>4 else 2
    M=build(r,d,code,strength);print('model',r,d,code,len(M.U),len(M.rows),flush=True)
    w,p=solve(M,45)
    if w:
        g=verify(M,w);item=dict(r=r,d=d,code=code,strength=strength,weights=w,gap=g);json.dump([item],open(f'cert-{r}-{d}-{code}-{strength}.json','w'));print('EXACT PASS',g,len(w),flush=True)
    elif p.status==0:
        print('FEASIBLE LP',flush=True)
        for n,x in zip(M.names,p.x):
            if n[0]=='W' and x>1e-5 and (n[1]==0 or n[1].bit_count()==1):print(n,round(x,4))
