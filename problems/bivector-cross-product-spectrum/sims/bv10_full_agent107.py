from itertools import combinations, product, permutations
from collections import defaultdict
from math import gcd
from functools import reduce

N=9
P=list(combinations(range(N),2))
Q=list(combinations(range(N),4))
L=[[(0,1,2),(3,4,5),(6,7,8)],[(0,3,6),(1,4,7),(2,5,8)],[(0,4,8),(1,5,6),(2,3,7)],[(0,5,7),(1,3,8),(2,4,6)]]
ZERO=(0,0,0,0)
ONE={ZERO:1}
U=[tuple(int(i==j) for i in range(4)) for j in range(4)]

def add(p,q,c=1):
    p=p.copy()
    for t,v in q.items():
        p[t]=p.get(t,0)+c*v
        if p[t]==0: del p[t]
    return p

def mul(p,q):
    r={}
    for i,a in p.items():
        for j,b in q.items():
            k=tuple(x+y for x,y in zip(i,j))
            r[k]=r.get(k,0)+a*b
    return {k:v for k,v in r.items() if v}

def sgn(t):
    return 0 if len(set(t))!=len(t) else (-1)**sum(a>b for i,a in enumerate(t) for b in t[i+1:])

def scale(p,c):return {k:c*v for k,v in p.items() if c*v}

def make_beta(active,sign=0):
    beta={t:({U[i]:1} if not sign else {ZERO:(sign if i==1 else 1)}) for i,ls in enumerate(L) if i<active for t in ls}
    return lambda t:scale(beta.get(tuple(sorted(t)),{}),sgn(t))

def D(beta,i,j,k,cols):
    row={}
    for p,q in P:
        t=(j,k,p,q); st=sgn(t); T=tuple(sorted(t))
        if st and T in cols:
            v=scale(beta((i,p,q)),st)
            if v:row[T]=add(row.get(T,{}),v)
    return {k:v for k,v in row.items() if v}

def radd(r,s):
    t=r.copy()
    for k,v in s.items():
        z=add(t.get(k,{}),v)
        if z:t[k]=z
        elif k in t:del t[k]
    return t

def norm(r):
    if not r:return r
    terms=[(t,c) for p in r.values() for t,c in p.items()]
    g=reduce(gcd,(abs(c) for t,c in terms))
    sh=tuple(min(t[i] for t,c in terms) for i in range(4))
    return {k:{tuple(a-b for a,b in zip(t,sh)):c//g for t,c in p.items()} for k,p in r.items()}

def elim(rows):
    rows=[norm(r) for r in rows if r]
    pivots=[]
    while True:
        # Prefer sparsest original equation and reverse-lex coordinate, not A34's ordering.
        opts=[(len(r),sum(len(p) for p in r.values()),i,k) for i,r in enumerate(rows) for k,p in r.items() if len(p)==1]
        if not opts:break
        _,_,i,k=min(opts,key=lambda x:(x[0],x[1],tuple(-v for v in x[3]),x[2]))
        pivot=rows.pop(i); p=pivot[k]; pivots.append(k)
        new=[]
        for r in rows:
            if k not in r:new.append(r); continue
            c=r[k]; s={}
            for col in set(r)|set(pivot):
                v=add(mul(p,r.get(col,{})),mul(c,pivot.get(col,{})),-1)
                if v:s[col]=v
            if s:new.append(norm(s))
        rows=new
    assert len(set(pivots))==len(pivots)
    return pivots,rows

def sigma(beta,t):
    i,j,k,l=t; out={}
    for m in range(N):
        for a,b,c,d in ((i,j,k,l),(i,k,l,j),(i,l,j,k)):
            out=add(out,mul(beta((a,b,m)),beta((c,d,m))))
    return out

def dot(r,vec):
    out={}
    for k,p in r.items():out=add(out,mul(p,vec[k]))
    return out

def bianchi(beta,S):
    def E(pair1,pair2,part):
        i,j=pair1; k,l=pair2
        if part==0:
            terms=(mul(beta((i,j,m)),beta((k,l,m))) for m in range(N))
        else:
            terms=(mul(S((i,j,p,q)),S((k,l,p,q))) for p,q in P)
        return reduce(add,terms,{})
    def contrast(part):
        return add(add(scale(E((0,1),(5,8),part),2),E((0,5),(8,1),part),-1),E((0,8),(1,5),part),-1)
    return contrast(0),contrast(1)

def run(active,sign=0):
    b=make_beta(active,sign)
    cols=set(Q)
    if active==2:
        cols={q for q in Q if all(0<len(set(q)&set(l))<3 for ls in L[:2] for l in ls)}
        assert len(cols)==45
    # all first-two antisymmetry equations; last-two antisymmetry is built in
    rows=[]
    for i in range(N):
        for j in range(i,N):
            for k in range(N):
                r=radd(D(b,i,j,k,cols),D(b,j,i,k,cols))
                if r:rows.append(r)
    sv={q:sigma(b,q) for q in Q}
    assert all(not sv[q] for q in set(Q)-cols)
    assert all(not dot(r,sv) for r in rows)
    p,rs=elim(rows)
    free=sorted(cols-set(p)); print('stratum',active,sign,'cols',len(cols),'rows',len(rows),'pivots',len(p),'residual',len(rs),'free',free)
    if active==3:
        # Normalize monomial factors: residual singleton rows must force three coordinates for non-equal squares.
        forced=[]
        for q in free:
            coeff=[r[q] for r in rs if set(r)=={q}]
            pairs=[]
            for i,j in combinations(range(3),2):
                t=tuple(2*x for x in U[i]); u=tuple(2*x for x in U[j])
                if any(c=={t:1,u:-1} or c=={t:-1,u:1} for c in coeff):pairs.append((i,j))
            if len(pairs)==3:forced.append(q)
        print('forced unless equal',forced)
        assert len(p)==122 and len(forced)==3
    else:assert len(p)==len(cols)-1 and not rs
    assert sv[(0,1,5,8)]
    X,Y=bianchi(b,lambda t:sigma(b,t))
    assert X==scale(mul(b((0,1,2)),b((2,5,8))),2),(X,Y)
    assert not Y,(X,Y)


def equal3():
    # Fix all sign patterns on the nine coordinates. The three vector supports are missing-direction lines.
    loc={x:i for i,l in enumerate(L[3]) for x in l}
    for signs in product((-1,1),repeat=3):
        terms=[(t,signs[i]*sgn(tuple(loc[x] for x in t))) for i,ls in enumerate(L[:3]) for t in ls]
        vals=[abs(sum(c*s[t[0]]*s[t[1]]*s[t[2]] for t,c in terms)) for s in product((-1,1),repeat=9)]
        print(signs,max(vals));assert 2*max(vals)**2>81

if __name__=='__main__':
    for active,sign in [(4,0),(3,0),(2,1),(2,-1)]:run(active,sign)
    equal3();print('PASS independent all-stratum certificate')
