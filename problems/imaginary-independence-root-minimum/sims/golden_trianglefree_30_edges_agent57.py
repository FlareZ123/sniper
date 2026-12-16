#!/usr/bin/env python3
"""Fixed solver-free certificate for sharp order-30 triangle-free exterior edge minimum."""
import base64,zlib,json,hashlib
from collections import Counter
from golden_split_chordal_agent57 import ONE,mul_u,require
DATA="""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"""
def mul_z(R): return tuple(x-y for x,y in zip(mul_u(R),R))
U=[ONE]
for _ in range(30): U.append(mul_u(U[-1]))
X=[mul_z(v) for v in U]; XX=[mul_z(v) for v in X]
def neg(a): return tuple(-x for x in a)
def make(r,c):
    n=2*r-1; rows=[]; rhs=[]
    def le(a,b): rows.append(tuple(a)); rhs.append(b)
    def eq(a,b): le(a,b);le(neg(a),-b)
    for i in range(4): eq(tuple(v[i] for v in X[:r]+XX[:r-1]),-U[r][i])
    eq((1,)*r+(0,)*(r-1),c)
    E=min(61,c*c//4)
    le((0,)*r+(1,)*(r-1),E)
    le((1,)*n,c+E)
    for k in range(1,r-1):
        le((0,)*k+(-c,)*(r-k)+(0,)*k+(4,)*(r-1-k),0)
    return rows,rhs
def replay(r,j):
    c=30-r; n=2*r-1; rows,b=make(r,c); it=iter(j); stats=[0,0,0,0]
    def rec(rows,b):
        stats[0]+=1
        typ,*args=next(it)
        if typ=="L":
            stats[1]+=1; lam=dict(args[0])
            require(len(lam)==len(args[0]) and all(0<=i<len(rows) and type(z)==int and z>0 for i,z in lam.items()),"ray entries")
            require(all(sum(z*rows[i][k] for i,z in lam.items())>=0 for k in range(n)),"dual columns")
            require(sum(z*b[i] for i,z in lam.items())<0,"dual contradiction")
        elif typ=="M":
            stats[2]+=1;k,t=args
            require(type(k)==type(t)==int and 1<=k<r-1 and 0<=t<=c,"Mantel branch")
            ar=(0,)*k+(1,)*(r-k)+(0,)*(r-1)
            er=(0,)*r+(0,)*k+(1,)*(r-1-k)
            rec(rows+[ar,er],b+[t,t*t//4])
            rec(rows+[neg(ar)],b+[-t-1])
        elif typ=="V":
            stats[3]+=1;k,t=args
            require(type(k)==type(t)==int and 0<=k<n,"coordinate branch")
            a=tuple(int(i==k) for i in range(n))
            rec(rows+[a],b+[t])
            rec(rows+[neg(a)],b+[-t-1])
        else: raise ValueError(typ)
    rec(rows,b)
    require(next(it,None) is None and stats[0]==2*stats[1]-1,"complete tree")
    return stats
def witness():
    r=13
    masks=[3330,2819,2498,2882,482,2571,2882,4029,7669,1023,7613,8124,6109,4991,5885,6013,6907]
    side=[0,0,0,1,1,1,1,0,0,0,0,0,1,1,1,1,1]
    want={6:8,7:2,11:2,12:35,13:15}
    require(len(masks)==len(side)==17 and all(0<x<1<<r for x in masks),"masks")
    ed=[]
    for k,v in want.items():
        p=[(i,j) for i in range(17) for j in range(i) if side[i]!=side[j] and (masks[i]|masks[j]).bit_count()==k]
        require(len(p)>=v,"edge capacity")
        ed+=p[:v]
    require(len(ed)==len(set(ed))==62,"exterior edges")
    require(Counter(x.bit_count() for x in masks)=={4:1,5:6,10:10},"vertex histogram")
    require(Counter((masks[i]|masks[j]).bit_count() for i,j in ed)==want,"edge histogram")
    require(all(side[i]!=side[j] and (masks[i]|masks[j]).bit_count()>=2 for i,j in ed),"maximum clique and bipartite")
    terms=[U[r]]+[X[r-x.bit_count()] for x in masks]+[XX[r-(masks[i]|masks[j]).bit_count()] for i,j in ed]
    require(all(sum(v[i] for v in terms)==0 for i in range(4)),"root residue")
def main():
    raw=zlib.decompress(base64.b64decode(DATA))
    require(hashlib.sha256(raw).hexdigest()=="f8906dd68aca81fadf86df9f6dab16c2231f8a94d15f47934f496be7553c794b","journal hash")
    J=json.loads(raw)
    require(set(J)==set(map(str,range(4,30))),"all clique sizes")
    stats=[replay(r,J[str(r)]) for r in range(4,30)]
    total=tuple(map(sum,zip(*stats)))
    require(total==(118,72,26,20),"certificate totals")
    witness()
    print("PASS",total,"sharp exterior minimum 62 at order 30")
if __name__=="__main__": main()
