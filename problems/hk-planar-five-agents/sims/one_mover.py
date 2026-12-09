from fractions import Fraction as Q
from math import gcd
from functools import reduce
from itertools import combinations, permutations
import time
perms=list(permutations(range(3)))
def allowed(a,b):
    return a.bit_count()>=3 or (a&b)==a
def perm4mask(m,p):
    return sum(((m>>i)&1)<<p[i] for i in range(3)) | (m&8)
def canonical_one(w):
    return w==min(tuple(perm4mask(m,p) for m in w[k:]+w[:k]) for p in perms for k in range(len(w)))
def wordgen_one(q):
    def rec(w,un):
        if len(w)==q:
            if len(set(w))>1 and allowed(w[-1],w[0]) and canonical_one(tuple(w)):
                yield tuple(w)
            return
        for m in range(1,16):
            if w and (m<w[0] or not allowed(w[-1],m)):continue
            yield from rec(w+[m],un|m)
    yield from rec([],0)
def coef_word(w):
    # update in full barycentric coords, common composition denominator
    s=1;N=[0]*4
    for m in w:
        N=[N[i]+s*((m>>i)&1) for i in range(4)]
        s*=1+m.bit_count()
    den=s-1;pos=N[:];V=[];U=[]
    for m in w:
        for i in range(4):
            d=[(den if i==j else 0)-pos[j] for j in range(1,4)]
            d=tuple(d)
            if next((z for z in d if z),1)<0:d=tuple(-z for z in d)
            (V if m>>i&1 else U).append(d)
        num=[pos[i]+den*((m>>i)&1) for i in range(4)]
        k=1+m.bit_count()
        assert all(z%k==0 for z in num)
        pos=[z//k for z in num]
    assert pos==N
    return tuple(sorted(set(V)-{(0,0,0)})),tuple(sorted(set(U))),den
def lfdet(v,w):
    # coefficient (constant,p,q)
    a,b,c=v;d,e,f=w
    return (a*e-b*d,c*e-b*f,a*f-c*d)
def lfadd(a,b,s=1,t=1):return tuple(s*x+t*y for x,y in zip(a,b))
def lfval(a,p):return a[0]+a[1]*p[0]+a[2]*p[1]
def norm_lf(a,sign=False):
    g=reduce(gcd,(abs(x) for x in a),0)
    if not g:return a
    z=tuple(x//g for x in a)
    if sign and next((x for x in z if x),1)<0:z=tuple(-x for x in z)
    return z
def clip(poly,a):
    # returns positive-area closed polygon cut by a>=0, interior has >0 if a not identically zero.
    if not any(a):return []
    val=[lfval(a,p) for p in poly]
    if max(val)<=0:return []
    if min(val)>=0:return poly
    out=[]
    for i,p in enumerate(poly):
        q=poly[(i+1)%len(poly)];v=val[i];w=val[(i+1)%len(poly)]
        if v>=0 and (not out or out[-1]!=p):out.append(p)
        if v*w<0:
            s=v/(v-w);z=(p[0]+s*(q[0]-p[0]),p[1]+s*(q[1]-p[1]))
            if not out or out[-1]!=z:out.append(z)
    if len(out)>1 and out[0]==out[-1]:out.pop()
    if len(out)<3:return []
    if sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(out,out[1:]+out[:1]))==0:return []
    return out
tri=[(Q(-1),Q(1)),(Q(1),Q(-1)),(Q(1),Q(1))]
def feasible_one(w, verbose=False):
    V,U,den=coef_word(w)
    if (0,0,0) in U:return None,0
    # necessary proportional singleton
    for u in U:
        for v in V:
            if not any(lfdet(u,v)):
                k=next(i for i,x in enumerate(v) if x)
                if abs(u[k])<=abs(v[k]):return None,0
    # build constraints; dedup by normalized coefficient triples canonical D,A+B,A-B
    con=set()
    for v,z in combinations(V,2):
        D=lfdet(v,z)
        if not any(D):continue
        for u in U:
            A=lfdet(u,z);B=lfdet(v,u)
            P=lfadd(A,B);R=lfadd(A,B,1,-1)
            g=reduce(gcd,(abs(x) for f in (D,P,R) for x in f),0)
            D1=tuple(x//g for x in D)
            P1=tuple(x//g for x in P);R1=tuple(x//g for x in R)
            def sg(a):return a if next((x for x in a if x),1)>0 else tuple(-x for x in a)
            d1=sg(D1);pr=sorted([sg(P1),sg(R1)])
            con.add((d1,*pr))
    # prioritize constraints with least branches passing initial triangle
    opts=[]
    for D,P,R in con:
        branches=[]
        for F in (P,R,tuple(-x for x in P),tuple(-x for x in R)):
            aa=norm_lf(lfadd(F,D,1,-1));bb=norm_lf(lfadd(F,D))
            if not any(aa) or not any(bb):continue
            if max(lfval(aa,p) for p in tri)<=0 or max(lfval(bb,p) for p in tri)<=0:continue
            branches.append((aa,bb))
        if not branches:return None,0
        # skip constraints true throughout triangle interior
        if any(all(lfval(a,p)>=0 and lfval(b,p)>=0 for p in tri) for a,b in branches):continue
        opts.append((len(branches),tuple(branches)))
    opts.sort(key=lambda x:(x[0],x[1]))
    polys=[tri];maxpolys=1
    for _,branches in opts:
        out=[]
        for poly in polys:
            # if a branch holds everywhere interior, retain polygon once
            if any(all(lfval(a,p)>=0 and lfval(b,p)>=0 for p in poly) for a,b in branches):
                out.append(poly);continue
            for a,b in branches:
                pa=clip(poly,a)
                if pa:
                    pb=clip(pa,b)
                    if pb:out.append(pb)
        polys=out
        maxpolys=max(maxpolys,len(polys))
        if not polys:return None,maxpolys
        if len(polys)>10000:raise RuntimeError("polygon explosion")
    # Full-dimensional feasible region: avoid exceptional determinant lines.
    if polys:
        return polys[0],maxpolys
    return None,maxpolys
if __name__=="__main__":
    for q in range(2,5):
        ws=list(wordgen_one(q));t=time.time();counts=0;mp=0
        for w in ws:
            po,n=feasible_one(w);mp=max(mp,n)
            if po:
                counts+=1;print("FOUND",q,w,po)
        print("q",q,"words",len(ws),"feasible",counts,"maxpolys",mp,"seconds",time.time()-t)
