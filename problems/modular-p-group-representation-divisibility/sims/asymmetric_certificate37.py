"""Exact Laurent telescoping certificate for the asymmetric length-three algebra.
Python 3 + sympy. All arithmetic is over integers; no external data required.
"""
from collections import defaultdict
from functools import lru_cache
from sympy.polys.rings import ring
from sympy import ZZ

REC = {
 0:{0:[(50,-1)],1:[(45,1),(50,1)],2:[(41,1),(45,-1)],3:[(36,-1),(41,-1)],4:[(36,1)]},
 1:{1:[(47,1)],2:[(43,1),(44,-1),(45,-1),(46,-1),(48,1)],3:[(37,-1),(38,-1),(39,1),(42,-1),(44,1)],4:[(35,1),(36,1),(37,1),(38,-1),(39,-1)]},
 2:{2:[(44,1),(46,-1),(47,-2),(48,-1)],3:[(38,-1),(39,-1),(40,1),(41,1),(42,1),(44,1),(45,1)],4:[(36,2),(37,1),(39,-1),(41,1)],5:[(33,-1),(34,-1),(35,-1)]},
 3:{2:[(45,1),(46,1),(47,1)],3:[(39,-1),(40,-1),(44,-1)],4:[(36,1),(37,1),(38,-1),(39,-2),(40,-2)],5:[(35,1),(36,1),(37,1)]},
 4:{3:[(40,-1),(41,-1),(43,1)],4:[(36,1),(37,1),(40,-1)],5:[(35,1)],6:[(30,-1)]},
 5:{3:[(41,-1),(42,-1)],4:[(36,1),(37,1),(38,1),(39,1)],6:[(28,-1),(29,-1),(30,-1),(31,-1)],7:[(25,1),(26,1)]},
 6:{4:[(36,1)],5:[(33,-1)],6:[(26,-1),(27,-1),(30,1)],7:[(22,1),(23,1),(25,-1)]},
 7:{5:[(31,-1),(32,-1),(33,-1)],6:[(24,-1),(25,-1),(26,1),(27,2),(28,2)],7:[(19,1),(20,1),(24,1)],8:[(17,-1),(18,-1),(19,-1)]},
 8:{5:[(27,1),(28,1),(29,1)],6:[(22,-2),(23,-1),(25,1),(27,-1)],7:[(16,1),(17,1),(18,-1),(19,-1),(20,-1),(22,-1),(23,-1)],8:[(14,-1),(16,1),(17,2),(18,1)]},
 9:{6:[(19,-1),(20,-1),(21,-1),(22,1),(23,1)],7:[(13,1),(14,1),(15,-1),(18,1),(20,-1)],8:[(11,-1),(12,1),(13,1),(14,1),(16,-1)],9:[(7,-1)]},
 10:{6:[(18,-1)],7:[(10,1),(15,1)],8:[(7,-1),(11,1)],9:[(3,-1),(8,-1)],10:[(0,1)]}
}
SUP0 = [(0,2),(1,4),(2,6),(3,8),(4,10),(5,12),(6,14),(7,15),(8,17),
 (10,18),(12,20),(14,21),(16,23),(17,24),(19,26),(21,27),(23,29),
 (25,30),(27,32),(29,33),(31,35),(33,36),(35,38),(38,39),(39,41)]
SUP1 = {0:[0,1],1:[0,1,2,3],2:[1,2,3,4,5],3:[2,3,4,5,6,7],
 4:[3,4,5,8,9],5:[4,5,6,10,11],6:[5,6,7,12,13],7:[6,7,8,14],
 8:[7,8,9,16],9:[8,9,10],10:[10,11],11:[12],12:[14],13:[16],14:[18],
 15:[20],16:[22],17:[24],18:[26],20:[30]}
COLS = [(a,b,0) for a,(lo,hi) in enumerate(SUP0) for b in range(lo,hi+1)] + [(26,44,0)] + [(a,b,1) for a,bs in SUP1.items() for b in bs]

ONE={(0,0):1}
def mon(a=0,b=0,c=1):return {(a,b):c} if c else {}
def add(a,b,m=1):
    out=a.copy()
    for k,v in b.items():
        vv=out.get(k,0)+m*v
        if vv:out[k]=vv
        elif k in out:del out[k]
    return out
def mul(a,b):
    if not a or not b:return {}
    out={}
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            t=(i+k,j+l);out[t]=out.get(t,0)+v*w
    return {k:v for k,v in out.items() if v}
def divmon(a,b):
    assert len(b)==1
    (i,j),v=next(iter(b.items()));assert abs(v)==1
    return {(k-i,l-j):w*v for (k,l),w in a.items()}
R,q,z=ring('q,z',ZZ)
def divide_exact(a,b):
    if not a:return {}
    assert b
    if len(b)==1 and abs(next(iter(b.values())))==1:return divmon(a,b)
    a0=min(k[0] for k in a);a1=min(k[1] for k in a)
    b0=min(k[0] for k in b);b1=min(k[1] for k in b)
    aa=R.from_dict({(i-a0,j-a1):v for (i,j),v in a.items()})
    bb=R.from_dict({(i-b0,j-b1):v for (i,j),v in b.items()})
    quot,rem=divmod(aa,bb)
    if rem:return None
    return {(i+a0-b0,j+a1-b1):int(v) for (i,j),v in quot.items()}
def sparse_prod(a,b):
    out={}
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            t=(i+k,j+l);out[t]=add(out.get(t,{}),mul(v,w))
    return {k:v for k,v in out.items() if v}
def fac(m,aa,bb,start=0):
    out={(0,0):ONE}
    for i in range(start,start+m):
        out=sparse_prod(out,{(0,0):ONE,(aa,bb):mon(i,1,-1)})
    return out
def lhs():
    out={}
    factors=[sparse_prod(fac(a,2,3),fac(10-a,1,1,a)) for a in range(11)]
    for j,d in REC.items():
        for a,terms in d.items():
            v={(k+a*j,j):c for k,c in terms}
            for (u,w),f in factors[a].items():
                t=(u+a,w+2*a);out[t]=add(out.get(t,{}),mul(f,v))
    return {k:v for k,v in out.items() if v}
def col(a,b,w):
    if w==0:
        d={(a+u,b+v):mul(mon(a,1),c) for (u,v),c in fac(2,2,3).items()}
        e=sparse_prod({(0,0):mon(c=-1),(1,0):ONE},{(0,0):ONE,(1,1):mon(9,1,-1)})
    else:
        d={(a+u,b+v+1):mul(mon(b,2,-1),c) for (u,v),c in fac(3,2,3).items()}
        e=sparse_prod({(0,0):mon(c=-1),(0,1):ONE},{(0,0):ONE,(1,1):mon(9,1,-1)})
    for (u,v),c in e.items():
        t=(a+u,b+v);d[t]=add(d.get(t,{}),c)
    return {k:v for k,v in d.items() if v}
def solve(cols):
    ds=[col(*c) for c in cols];rhs=lhs();keys=sorted(set(rhs).union(*map(set,ds)))
    rows={k:{} for k in keys};r={k:rhs.get(k,{}) for k in keys};adj=defaultdict(set)
    for j,d in enumerate(ds):
        for k,v in d.items():rows[k][j]=v;adj[j].add(k)
    stored=[]
    while True:
        choices=[]
        for k,row in rows.items():
            if not row:
                assert not r[k], ('inconsistent',k)
                continue
            for j,v in row.items():
                if len(v)==1 and abs(next(iter(v.values())))==1:
                    choices.append(((len(row)-1)*(len(adj[j])-1),sum(len(w) for w in row.values()),len(r[k]),k,j))
        if not choices:break
        _,_,_,k,j=min(choices);row=rows.pop(k);b=r.pop(k);v=row.pop(j)
        target=list(adj[j]-{k})
        for l in row:adj[l].remove(k)
        adj.pop(j,None)
        prow={l:divmon(w,v) for l,w in row.items()};pb=divmon(b,v);stored.append((j,prow,pb))
        for k2 in target:
            row2=rows[k2];coeff=row2.pop(j)
            if pb:r[k2]=add(r[k2],mul(coeff,pb),-1)
            for l,w in prow.items():
                val=add(row2.get(l,{}),mul(coeff,w),-1)
                if val:row2[l]=val;adj[l].add(k2)
                elif l in row2:del row2[l];adj[l].remove(k2)
    ans={}
    while any(rows.values()):
        choices=sorted([(len(v),len(r[k]),k,j,v) for k,row in rows.items() if len(row)==1 for j,v in row.items()],key=lambda x:x[:2])
        for _,_,k,j,v in choices:
            val=divide_exact(r[k],v)
            if val is not None:
                ans[j]=val
                for k2,row in rows.items():
                    if j in row:r[k2]=add(r[k2],mul(row.pop(j),val),-1)
                break
        else:raise AssertionError('no exact singleton')
    assert all(not x for x in r.values())
    for j,row,b in reversed(stored):
        v=b
        for l,w in row.items():
            if l in ans:v=add(v,mul(w,ans[l]),-1)
        if v:ans[j]=v
    ans={cols[j]:v for j,v in ans.items() if v}
    check=lhs()
    for (a,b,w),v in ans.items():
        for k,c in col(a,b,w).items():check[k]=add(check.get(k,{}),mul(c,v),-1)
    assert all(not p for p in check.values())
    assert len(ans)==215 and sum(map(len,ans.values()))==31267
    print('FULL LAURENT IDENTITY PASS: 215 coefficient polynomials, 31267 Laurent monomials')
    return ans
def check_barrier():
    @lru_cache(None)
    def G(n,r):
        if r<0 or r>n:return {}
        if r==0 or r==n:return ONE
        return add(G(n-1,r-1),mul(mon(r),G(n-1,r)))
    @lru_cache(None)
    def gl(r):
        a=ONE
        for i in range(r):a=mul(a,add(mon(r),mon(i),-1))
        return a
    base=[]
    for n in range(10):
        v={}
        for r in range(n//2+1):
            for s in range(n//2+1):
                term=ONE
                for f in (G(n,r),G(n-r,s),G(n-s,s),G(n-r,r),gl(r),gl(s)):
                    term=mul(term,f)
                v=add(v,term)
        k=min(v);base.append((k[0],v[k]))
    assert base==[(0,1),(0,1),(1,-1),(3,-1),(4,1),(6,-1),(9,-1),(13,1),(19,1),(22,-1)]
    leads=[(0,50,-1),(1,47,1),(2,44,1),(2,45,1),(3,40,-1),(3,41,-1),
           (4,36,1),(5,31,-1),(5,27,1),(6,19,-1),(6,18,-1)]
    for j,d in REC.items():
        a,k,c=leads[j]
        assert (k,c) in d[a]
        for aa,terms in d.items():
            for kk,cc in terms:
                if (aa,kk)==(a,k):assert cc==c
                else: assert aa>=a and 10*aa+kk>10*a+k
    L=lambda n:(3*n*(n-1)+9)//10
    for n in range(10,15):
        for j,(a,k,c) in enumerate(leads[1:],1):
            g=a*n+k-50+L(n-j)-L(n)
            assert (g==0 if j==5 else g>=1)
            assert 5*a>=3*j
    print('EXACT BASE AND PERIODIC BARRIER PASS',base)
if __name__ == '__main__':
    solve(COLS)
    check_barrier()
