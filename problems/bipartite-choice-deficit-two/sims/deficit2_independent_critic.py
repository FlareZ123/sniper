"""Independent exact LP audit of the seven deficit-two support polytopes."""
from collections import defaultdict
from itertools import combinations_with_replacement, permutations
from fractions import Fraction
from math import comb
import json, sys
from pathlib import Path

def plus(*args):
    z=defaultdict(int)
    for coeff,p in args:
        for m,v in p.items(): z[m]+=coeff*v
    return {m:v for m,v in z.items() if v}
def prod(p,q):
    z=defaultdict(int)
    for m,c in p.items():
        for n,d in q.items(): z[tuple(sorted(m+n))]+=c*d
    return {m:v for m,v in z.items() if v}
def covers(supports, J):
    found=set()
    def go(chosen, covered):
        if covered & J == J:
            found.add(tuple(sorted(chosen)));return
        bit=(J & ~covered) & -(J & ~covered)
        for s in supports:
            if s & bit: go(chosen+(s,),covered|s)
    go((),0)
    minimal=[]
    for C in sorted(found,key=lambda C:(len(C),C)):
        if not any(set(D).issubset(C) for D in minimal): minimal.append(C)
    return {C:1 for C in minimal}
def rows(kind, edges):
    r=4 if kind=='T' else 5
    top=(1<<r)-1
    S=tuple(s for s in range(1,top+1) if (s&7!=7 if kind=='T' else s.bit_count()==1 or (s.bit_count()==2 and s not in edges) or (s.bit_count()==3 and top^s in edges)))
    one={():1}
    if kind=='S':
        obj=covers(S,top); scale=1
        valid=[]
        for J in range(1,top+1):
            if J.bit_count()==2: valid.append(plus((4,covers(S,J)),(-3,one)))
            if J.bit_count()==3 and not any(s&J==J for s in S): valid.append(plus((16,covers(S,J)),(-11,one)))
    else:
        P=tuple(s for s in S if s!=8)
        z={(8,):1}; z2=prod(z,z)
        w=covers(P,7); v=covers(P,15)
        obj=plus((10,v),(10,prod(w,z)),(5,prod(w,z2)),(-4,one),(-4,z),(-2,z2)); scale=10
        valid=[plus((16,w),(-11,one)),plus((2,v),(-1,prod(v,z)),(-1,w),(1,prod(w,z))),plus((1,w),(-1,v)),plus((1,one),(-1,w))]
    maps=[]
    for p in permutations(range(r)):
        if kind=='T' and p[3]!=3: continue
        d={s:sum(1<<p[i] for i in range(r) if s&(1<<i)) for s in S}
        if set(d.values())==set(S): maps.append(d)
    orbit={}; representatives=[]
    for deg in range(6):
        for a in combinations_with_replacement(S,deg):
            if a in orbit:continue
            j=len(representatives); representatives.append(a)
            for d in maps:orbit[tuple(sorted(d[s] for s in a))]=j
    assert len(orbit)==comb(len(S)+5,5)
    def row(poly,a=()):
        R=defaultdict(int)
        for m,c in poly.items(): R[orbit[tuple(sorted(a+m))]]+=c
        return tuple(sorted((i,c) for i,c in R.items() if c))
    def dedup(A):return list(dict.fromkeys(x for x in A if x))
    E=[plus((1,{(s,):1 for s in S if s&(1<<i)}),(-1,one)) for i in range(r)]
    eq=dedup([((0,1),)]+[row(p,a) for p in E for a in representatives if len(a)<=4])
    iq=dedup([row(p,a) for p in valid for a in representatives if len(a)+max(map(len,p))<=5])
    c=[0]*len(representatives)
    for i,k in row(obj):c[i]=k
    return c,scale,eq,iq

def solve(data):
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.optimize import linprog
    c,f,E,I=data
    def matrix(A):
        triples=[(i,j,v) for i,R in enumerate(A) for j,v in R]
        rr,cc,vv=zip(*triples)
        return coo_matrix((np.array(vv,dtype=float),(rr,cc)),shape=(len(A),len(c))).tocsc()
    b=np.zeros(len(E));b[0]=1
    result=linprog(np.array(c,dtype=float)/f,A_eq=matrix(E),b_eq=b,A_ub=-matrix(I),b_ub=np.zeros(len(I)),bounds=(0,None),method='highs-ipm',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
    assert result.success,result.message
    D=10**8*f
    return D,[(i,round(v*D)) for i,v in enumerate(result.eqlin.marginals) if round(v*D)],[(i,max(0,round(-v*D))) for i,v in enumerate(result.ineqlin.marginals) if round(-v*D)>0]

def verify(data, cert):
    c,f,E,I=data;D,q,h=cert
    assert isinstance(D,int) and D>0 and D%f==0
    R=[v*(D//f) for v in c]; k=0
    for rows,mult,nonnegative in [(E,q,False),(I,h,True)]:
        assert len({i for i,v in mult})==len(mult)
        for i,v in mult:
            assert type(i)==type(v)==int and 0<=i<len(rows) and (not nonnegative or v>=0)
            if rows is E and i==0:k=v
            for j,u in rows[i]:R[j]-=u*v
    return Fraction(k+sum(min(v,0) for v in R),D)

if __name__=='__main__':
    cases=[('S',x) for x in [(),(3,),(3,5),(3,5,9),(3,5,9,17),(3,5,6)]]+[('T',())]
    path=sys.argv[2]; certs={} if sys.argv[1]=='generate' else json.load(open(path))
    for kind,edges in cases:
        name=kind+':'+','.join(map(str,edges)); data=rows(kind,edges)
        if sys.argv[1]=='generate':
            pinned=Path(__file__).with_name('deficit2_s0_critic.json')
            certs[name]=json.loads(pinned.read_text()) if name=='S:' and pinned.exists() else solve(data)
        low=verify(data,certs[name]); assert low>=(Fraction(161,400) if kind=='S' else Fraction(7,400)),(name,low)
        print(name,len(data[0]),len(data[2]),len(data[3]),low,float(low),'nonzero',len(certs[name][1]),len(certs[name][2]),flush=True)
    if sys.argv[1]=='generate':json.dump(certs,open(path,'w'),separators=(',',':'),sort_keys=True)
    # The finite structure theorem uses an explicit two-star list assignment.
    for ell in range(161,400):
        m=ell//2
        t=Fraction(ell-2,ell)
        if ell%2==0:A=B=t**m
        else:A=Fraction(ell-3,ell)*t**(m-1);B=Fraction(ell-1,ell)*t**m
        assert (1-A)*(1-B)<Fraction(161,400),ell
    assert (Fraction(43,68)+Fraction(9,16*397))**2<Fraction(161,400)
    assert Fraction(55,128)>Fraction(161,400)
    print('PASS 239 finite two-star comparisons and analytic tail bounds')
