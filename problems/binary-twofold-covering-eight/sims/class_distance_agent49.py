#!/usr/bin/env python3
"""Exact local class-distance Farkas exclusions, Agent49 2026-12-11."""
from functools import reduce, lru_cache
from math import gcd
from math import comb
from itertools import product
def histograms(M):
 E=9*M-512; maxz=M-58 # M62 max4; M63 max5
 out=[]
 for n in product(*[range(E//j+1) for j in range(2,maxz+1)]):
  a=E-sum(j*v for j,v in enumerate(n,2))
  if a<0:continue
  ns=(a,)+n
  Q=sum(j*j*v for j,v in enumerate(ns,1))
  s=sum(v for j,v in enumerate(ns,1) if j%2)
  T=sum((j+2)*v for j,v in enumerate(ns,1) if j%2)
  if Q%4!=M%4 or Q<(98 if M==62 else 79) or T<M or s<12:continue
  if sum(v for j,v in enumerate(ns,1) if j%3)<20:continue
  const=4*E-2*M-3*M*M+176*M+1024
  feasible=[]
  for w in ([0,2,4,6,8] if M%2==0 else [None]):
   F1=4*(9-w) if w is not None else 9
   F2=4*(comb(w,2)+comb(9-w,2)) if w is not None else 36
   for tau in range(M%2,E+1,2):
    if 8*Q>=3*M*M-440*M+16384+F1+F2+16*tau and 6*Q>=const+2*T-2*s+12*tau+3*F1:
     feasible.append((w,tau))
  if feasible:out.append((Q,ns,s,T,feasible))
 return sorted(out)

from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement
def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for r in compositions(n-i,k-1):
                yield (i,)+r

# linear feasibility builder, each row exact integers
class LP:
    def __init__(self):
        self.names=[];self.index={};self.eq=[];self.ub=[]
    def var(self,k):
        if k not in self.index:
            self.index[k]=len(self.names);self.names.append(k)
        return self.index[k]
    def row(self,terms,rhs,ineq=False,label=None):
        d=defaultdict(int)
        for k,v in terms:
            if v:d[self.var(k)]+=v
        (self.ub if ineq else self.eq).append((dict((i,v) for i,v in d.items() if v),rhs,label))
    def matrix(self,rows):
        import numpy as np, scipy.sparse as sp
        ri=[];ci=[];va=[]
        for i,(r,b,l) in enumerate(rows):
            for j,v in r.items():ri.append(i);ci.append(j);va.append(v)
        return sp.csr_matrix((va,(ri,ci)),shape=(len(rows),len(self.names)),dtype=float),np.array([b for r,b,l in rows],dtype=float)
    def solve(self,**kwargs):
        import numpy as np, scipy.optimize as so
        A,b=self.matrix(self.eq);C,d=self.matrix(self.ub)
        return so.linprog(np.zeros(len(self.names)),A_ub=C,b_ub=d,A_eq=A,b_eq=b,bounds=(0,None),method='highs',**kwargs)
def dualK(k,d,n=9):
    # actual difference parity extension Hamming weight d if d even else 9-d
    w=d if d%2==0 else n-d
    return sum((-1)**j*comb(w,j)*comb(n-w,k-j) for j in range(max(0,k-(n-w)),min(k,w)+1))

@lru_cache(None)
def graphical(d):
    d=sorted(d,reverse=True)
    if sum(d)%2:return False
    return all(sum(d[:k])<=k*(k-1)+sum(min(k,x) for x in d[k:]) for k in range(1,len(d)+1))

def add_square_consistency(lp,types,prof,tau):
    rows=defaultdict(list)
    for i in types:
        for jidx,j in enumerate(types):
            for k in types[jidx:]:
                # canonical neighbor type order
                pair=tuple(sorted((j,k)))
                for p,n in prof[i]:
                    val=n[j]*(n[k]-(j==k))//(2 if j==k else 1)
                    if val: rows[(i,*pair)].append((p,-val))
    # enumerate square words by sorting opposite type pairs and dihedral equivalence
    pairs=list(combinations_with_replacement(types,2))
    for ix,(a,c) in enumerate(pairs):
        for b,d in pairs[ix:]:
            # all four types, cyclic a b c d
            if tau==0 and ((a[0] and c[0] and (a[1]%2!=c[1]%2) and (not b[0] or not d[0])) or (b[0] and d[0] and (b[1]%2!=d[1]%2) and (not a[0] or not c[0]))):
                continue
            key=("square",a,b,c,d)
            for x,y,z in [(a,b,d),(b,a,c),(c,b,d),(d,a,c)]:
                rows[(x,*sorted((y,z)))].append((key,1))
    for key,terms in rows.items():lp.row(terms,0,label=("squareconsistency",*key))

def build_lp(M,ns,ins,w=None,profiles=True,squares=True,square_consistency=False):
    # ins counts in F for z>0; outside determined. 
    E=9*M-512; maxz=len(ns)
    N={(1,z):ins[z-1] for z in range(1,maxz+1)}
    N[(1,0)]=M-sum(ins)
    N.update({(0,z):ns[z-1]-ins[z-1] for z in range(1,maxz+1)})
    N[(0,0)]=256-M-sum(N[(0,z)] for z in range(1,maxz+1))
    assert all(v>=0 for v in N.values())
    N={k:v for k,v in N.items() if v}
    types=list(N); F=[i for i in types if i[0]]; U=[i for i in types if not i[0]]
    H=[i for i in types if i[1]%2]; HF=[i for i in F if i[1]%2]; HU=[i for i in U if i[1]%2]
    L=[i for i in F if not i[1]%2]
    tau=sum(i[1]*N[i] for i in U)
    lp=LP(); v=[comb(9,d) for d in range(5)]
    def A(d,i,j):return ("A",d,*sorted([i,j]))
    # d0 explicitly included, useful exact spectral rows
    for i,j in combinations(types,2):
        lp.row([(A(0,i,j),1)],0,label=("d0",i,j))
    for i in types:lp.row([(A(0,i,i),1)],N[i],label=("d0",i,i))
    for d in range(5):
      for i in types:lp.row([(A(d,i,j),1) for j in types],v[d]*N[i],label=("rowsum",d,i))
      for i in types:
        # G f =2+z recurrence with d
        terms=[(A(d,i,j),j[1]) for j in types]
        if d:terms += [(A(d-1,i,j),-(10-d)) for j in F]
        if d<4: terms += [(A(d+1,i,j),-(d+1)) for j in F]
        else:terms += [(A(4,i,j),-5) for j in F]
        lp.row(terms,-2*v[d]*N[i],label=("Gf",d,i))
    for iidx,i in enumerate(types):
        for j in types[iidx:]:lp.row([(A(d,i,j),1) for d in range(5)],N[i]*N[j],label=("sumd",i,j))
    def energy(weights,k):
        return [(A(d,i,j),dualK(k,d)*weights[i]*weights[j]*(1 if i==j else 2)) for d in range(5) for ix,i in enumerate(types) for j in types[ix:] if weights[i] and weights[j]]
    # nonnegativity Walsh energy of all type subsets, plus parity lower bound
    # pairwise difference and sums
    for mask in range(1,1<<len(types)):
        # only if <=2 or complement <=2 or selected sets f,h,z
        if mask.bit_count()>2 and mask.bit_count()<len(types)-2:continue
        ww={i:((mask>>ix)&1) for ix,i in enumerate(types)}
        nn=sum(N[i]*ww[i] for i in types)
        for k in range(1,5):lp.row([(a,-b) for a,b in energy(ww,k)],-(nn%2)*comb(9,k),True,label=("energy",mask,k))
    for i,j in combinations(types,2):
        ww={a:(1 if a==i else -1 if a==j else 0) for a in types}
        for k in range(1,5):lp.row([(a,-b) for a,b in energy(ww,k)],-((N[i]+N[j])%2)*comb(9,k),True,label=("diffenergy",i,j,k))
    for ww in [{i:i[0] for i in types},{i:i[1]%2 for i in types},{i:i[1] for i in types}]:
        for k in range(1,5):lp.row([(a,-b) for a,b in energy(ww,k)],-((sum(N[i]*ww[i] for i in types))%2)*comb(9,k),True)
    if w is not None:
        ww={i:i[0] for i in types}
        for k in range(1,5):
            minf=min(4*sum(comb(ww0,j)*comb(9-ww0,k-j) for j in range(max(0,k-(9-ww0)),min(k,ww0)+1) if j%2==0) for ww0 in (w if isinstance(w,list) else [w]))
            lp.row([(a,-b) for a,b in energy(ww,k)],-minf,True,label=("fenergy",k))
    # local exact parity and neighbor counts. Use all types if small. Full 10-type compositions expensive but only d<=6 selected and U<=7
    if not profiles:return lp,N
    prof={}
    dh=[];dl=[];mixout=[]
    for i in types:
        d=2+i[1]
        P=[]
        for fc in compositions(d,len(F)):
            if any(c>N[j]-(i==j) for c,j in zip(fc,F)):continue
            aa=sum(c for c,j in zip(fc,F) if j in HF);bb=d-aa
            # full outside composition
            for uc in compositions(9-d,len(U)):
                if any(c>N[j]-(i==j) for c,j in zip(uc,U)):continue
                uh=sum(c for c,j in zip(uc,U) if j in HU)
                if (aa+uh)%2!=i[0]:continue
                if tau==0 and squares and i[0] and (any(c and bb>1+j[1] for c,j in zip(fc,F) if j in HF) or any(c and aa>1+j[1] for c,j in zip(fc,F) if j in L)):continue
                nn=dict(zip(F+U,fc+uc))
                if square_consistency:
                    deg=tuple(sorted(2+j[1]-i[0] for j in types for _ in range(nn[j])))
                    if not graphical(deg):continue
                key=("p",i,fc,uc);P.append((key,nn))
                if i[0]:
                    dh.append((key,sum(c*max(0,bb-(1+j[1])) for c,j in zip(fc,F) if j in HF)))
                    dl.append((key,sum(c*max(0,aa-(1+j[1])) for c,j in zip(fc,F) if j in L)))
                else:mixout.append((key,aa*bb))
        prof[i]=P
        lp.row([(k,1) for k,n in P],N[i],label=("profilemass",i))
        for j in types:
            lp.row([(k,n[j]) for k,n in P]+[(A(1,i,j),-1)],0,label=("profileedge",i,j))
    if squares and tau>0:
        lp.row(dh+[(k,-b) for k,b in mixout],0,True,label="Hdef")
        lp.row(dl+[(k,-b) for k,b in mixout],0,True,label="Ldef")
    # count two-neighbor pairs (ordered) 2 common neighbors
    for ix,i in enumerate(types):
        for j in types[ix:]:
            lp.row([(k,n[i]*(n[j]-(i==j))) for P in prof.values() for k,n in P]+[(A(2,i,j),-2)],0,label=("pairs",i,j))
    if square_consistency:
        add_square_consistency(lp,types,prof,tau)
    return lp,N

def find_exact_cert(lp, weights=None):
    import numpy as np, scipy.sparse as sp, scipy.optimize as so, sympy as sy
    A,b=lp.matrix(lp.eq); C,d=lp.matrix(lp.ub)
    M=sp.hstack([A.T,-A.T,C.T],format='csr')
    cost=np.concatenate([b,-b,d])
    if weights is None:weights=np.ones(len(cost))
    r=so.linprog(weights,A_ub=-M,b_ub=np.zeros(M.shape[0]),A_eq=cost.reshape(1,-1),b_eq=[-1],bounds=(0,None),method='highs-ds')
    if r.status:return None
    for supp_tol in [1e-8,1e-10,1e-12,1e-6]:
        ix=np.flatnonzero(r.x>supp_tol)
        for tight_tol in [1e-8,1e-7,1e-6,1e-9,1e-10]:
            tight=np.flatnonzero(np.abs(r.ineqlin.residual)<tight_tol)
            aa=sy.Matrix(np.vstack([M[tight,:][:,ix].toarray(),cost[ix]]).astype(np.int64))
            bb=sy.Matrix([0]*len(tight)+[-1])
            try:sol,params=aa.gauss_jordan_solve(bb)
            except ValueError:continue
            if params.rows:
                sol=sol.subs({p:0 for p in params})
            if any(v<0 for v in sol):continue
            L=sy.ilcm(*[v.q for v in sol]); ints=[0]*len(cost)
            for i,v in zip(ix,sol):ints[i]=int(L*v)
            z=[ints[i]-ints[i+len(b)] for i in range(len(b))]+ints[2*len(b):]
            g=reduce(gcd,z); z=[x//g for x in z]
            cs=[0]*len(lp.names);rhs=0
            for a,(row,bb,label) in zip(z,lp.eq+lp.ub):
                rhs+=a*bb
                for j,c in row.items():cs[j]+=a*c
            if min(cs)>=0 and rhs<0 and min(z[len(lp.eq):],default=0)>=0:
                return z,rhs
    return None


def verify_certificate(lp, sparse):
    multipliers = dict(sparse)
    assert len(multipliers) == len(sparse)
    assert all(type(i) is int and 0 <= i < len(lp.eq)+len(lp.ub)
               and type(a) is int for i,a in sparse)
    assert all(a >= 0 for i,a in sparse if i >= len(lp.eq))
    coefs = [0]*len(lp.names)
    rhs = 0
    for i,a in sparse:
        row,b,_ = (lp.eq+lp.ub)[i]
        rhs += a*b
        for j,c in row.items():
            coefs[j] += a*c
    assert min(coefs) >= 0 and rhs < 0
    return rhs

def targets():
    hs = histograms(62)
    assert len(hs) == 37
    for idx,(Q,ns,s,T,feas) in enumerate(hs):
        for tau in sorted({t for w,t in feas}):
            if tau and Q > 106:
                continue
            ws = [w for w,t in feas if t == tau]
            for out in product(*(range(min(n,tau//j)+1) if j<4 else range(1)
                                for j,n in enumerate(ns,1))):
                if sum(j*n for j,n in enumerate(out,1)) != tau:
                    continue
                key = str(idx)+":"+",".join(map(str,out))
                yield key,ns,out,ws,Q,tau

def main():
    import argparse,json
    p=argparse.ArgumentParser()
    group=p.add_mutually_exclusive_group()
    group.add_argument("--write")
    group.add_argument("--verify")
    args=p.parse_args()
    saved=json.load(open(args.verify)) if args.verify else {}
    output={}
    counts=Counter()
    for key,ns,out,ws,Q,tau in targets():
        lp,N=build_lp(62,ns,tuple(a-b for a,b in zip(ns,out)),ws,
                      square_consistency=key in {"16:2,0,0,0","17:2,0,0,0","18:2,0,0,0","18:2,1,0,0"})
        if args.verify:
            sparse=saved[key]
        else:
            c=find_exact_cert(lp)
            if c is None:
                import numpy as np
                for seed in range(10):
                    weights=np.random.default_rng(seed).integers(1,8,2*len(lp.eq)+len(lp.ub)).astype(float)
                    c=find_exact_cert(lp,weights)
                    if c is not None:break
            assert c is not None,("certificate discovery failed",key)
            sparse=[[j,a] for j,a in enumerate(c[0]) if a]
        verify_certificate(lp,sparse)
        output[key]=sparse
        counts["tau0" if tau==0 else "low-Q positive tau"]+=1
    assert counts=={"tau0":37,"low-Q positive tau":55},counts
    if args.verify:
        assert set(saved)==set(output)
    if args.write:
        with open(args.write,"w") as f:json.dump(output,f,separators=(",",":"))
    print("PASS exact Farkas certificates",dict(counts))

if __name__=="__main__":
    main()
