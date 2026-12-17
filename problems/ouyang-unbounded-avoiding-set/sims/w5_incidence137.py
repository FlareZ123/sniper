#!/usr/bin/env python3
"""Exact incidence relaxation for W5, no floating-point or solver dependency."""
from itertools import combinations, combinations_with_replacement, permutations, product

CELLS=tuple(range(9))
TRI=tuple((u,v) for u,v in combinations(CELLS,2) if u//3==v//3 or u%3==v%3)
TRIMASK=(1<<len(TRI))-1

def bit(u): return 1<<u

def rectangle(i,j):return tuple(3*k+l for k in range(3) if k!=i for l in range(3) if l!=j)

def lows(signs):
    out=[]
    for u in CELLS:
        i,j=divmod(u,3)
        if all(signs[3*(3-i-k)+(3-j-l)]*((i-k)*(j-l))<=0
               for k in range(3) for l in range(3) if k!=i and l!=j):out.append(u)
    return tuple(out)

def sign(x):return (x>0)-(x<0)

def patterns():
    """All rectangle-sign patterns allowed by the equal parity totals."""
    P=list(permutations(range(3)))
    def parity(p):return sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2
    EV=[p for p in P if parity(p)==0];OD=[p for p in P if parity(p)==1]
    D=[]
    for i,j in product(range(3),repeat=2):
        rows=[k for k in range(3) if k!=i];cols=[k for k in range(3) if k!=j]
        p=[0]*3;p[i]=j;p[rows[0]]=cols[0];p[rows[1]]=cols[1]
        q=p.copy();q[rows[0]],q[rows[1]]=q[rows[1]],q[rows[0]]
        D.append((tuple(p),tuple(q)))
    T=list(combinations_with_replacement(range(6),3))
    out=set()
    for E,O in product(T,T):
        c=[sum(x>j for x in E)-sum(x>j for x in O) for j in range(5)]
        if any(c) and not min(c)<0<max(c):continue
        for e,o in product(set(permutations(E)),set(permutations(O))):
            v=dict(zip(EV,e))|dict(zip(OD,o))
            out.add(tuple(sign(v[p]-v[q]) for p,q in D))
    return out

def canonical(p):
    """Relabel the incidence grid (no geometric label-weight assumption)."""
    P=list(permutations(range(3)))
    variants=[]
    for pr,pc,tr in product(P,P,[False,True]):
        v=[]
        for i,j in product(range(3),repeat=2):
            rr,cc=(pr[j],pc[i]) if tr else (pr[i],pc[j])
            ri=[k for k in range(3) if k!=i];cj=[k for k in range(3) if k!=j]
            if tr:sg=sign((pr[cj[1]]-pr[cj[0]])*(pc[ri[1]]-pc[ri[0]]))
            else:sg=sign((pr[ri[1]]-pr[ri[0]])*(pc[cj[1]]-pc[cj[0]]))
            v.append(sg*p[3*rr+cc])
        variants.append(tuple(v))
    return min(variants)

def options(support, low, maxcost, maxslack):
    """Possible (cost, cover, marked, capped local incidences) after normalization."""
    cells,sg=support
    same=len(cells)==3
    full=sum(bit(u) for u in cells)
    lowmask=sum(bit(u) for u in low)
    # rectangle diagonals
    if not same:
        da=bit(cells[0])|bit(cells[3]);db=bit(cells[1])|bit(cells[2])
        high=da if sg>0 else db
        lower=db if sg>0 else da
    tri=tuple((t,bit(u)|bit(v)) for t,(u,v) in enumerate(TRI) if u in cells and v in cells)
    trim=sum(bit(t) for t,_ in tri)
    # We keep one full right when present; no missing-cell incidence from this right.
    # Same supports have cost sum(4-m)-1; cross supports sum(4-m).
    base=2 if sg else 0
    offset=1 if same else 0
    masks=[]
    for m in range(1,1<<len(cells)):
        v=sum(bit(cells[j]) for j in range(len(cells)) if (m>>j)&1)
        if v==full:continue
        n=v.bit_count()
        if not same:
            if sg and v&lower==lower:continue
            if not sg and (v&da==da or v&db==db):continue
        cov=sum(bit(t) for t,tm in tri if v&tm==tm)
        # Only m=2 rights on a shared pair can make a triangle bad.
        marked=cov if n==2 else 0
        # All rights m<=2 are pessimistically off-edge in every low cell they meet.
        # For a failed rectangle, m=3 is on-edge in every low cell (A123).
        inc=tuple(int(n<=2 and bool(v&bit(u))) for u in low)
        w=4-n
        masks.append((v,cov,marked,inc,w,w-sum(inc)))
    # any single incidence pattern need appear at most three times to preserve 3-defect threshold
    ans={}
    for full_present in (False,True):
        if sg and full_present:continue
        initial_cost=(4-len(cells)) if full_present else 0
        initial_cover=trim if full_present else 0
        initial_cells=full if full_present else 0
        def rec(i,raw,slack,cm,cov,marked,inc):
            if raw>maxcost+offset or slack>maxslack+base+offset:return
            if i==len(masks):
                if cm!=full:return
                cost=raw-offset
                if cost<base or cost-base-sum(inc)>maxslack:return
                key=(cov,marked,inc)
                if cost<ans.get(key,10**9):ans[key]=cost
                return
            v,c,m,iv,w,d=masks[i]
            for k in range(4):
                r=raw+k*w;s=slack+k*d
                if r>maxcost+offset or s>maxslack+base+offset:break
                new=tuple(min(3,x+k*y) for x,y in zip(inc,iv))
                rec(i+1,r,s,cm|v if k else cm,cov|c if k else cov,marked|m if k else marked,new)
        rec(0,initial_cost,initial_cost,initial_cells,initial_cover,0,(0,)*len(low))
    return trim,tuple(sorted((c,cov,mark,inc) for (cov,mark,inc),c in ans.items()))

def solve(signs,bound,verbose=False):
    low=lows(signs);r=sum(bool(x) for x in signs);L=len(low)
    # d2+d3>=3L+2r for r>0; D>=18+2r+d2+3d3 (A123).
    # Therefore d2<=bound-18-2r and (d2-2r)+d3-3L<=bound-18-4r-3L.
    budget=bound-18-2*r
    slack=bound-18-4*r-3*L
    if slack<0:return None,0,[]
    supports=[(tuple(3*i+j for j in range(3)),0) for i in range(3)]+[(tuple(3*i+j for i in range(3)),0) for j in range(3)]
    supports += [(rectangle(i,j),signs[3*i+j]) for i in range(3) for j in range(3)]
    data=[]
    for cells,sg in supports:
        bs=2 if sg else 0
        tm,op=options((cells,sg),low,budget-2*r+bs,slack)
        data.append((cells,sg,tm,op,bs))
    # Fail-first based on number of options; prefer incidence constraints shared by next support.
    data.sort(key=lambda t:len(t[3]))
    if verbose:print('low',low,'budget',budget,'slack',slack,'opts',[(x[0],x[1],len(x[3])) for x in data],flush=True)
    rest=[0]*(len(data)+1)
    for i in range(len(data)-1,-1,-1):rest[i]=rest[i+1]+data[i][4]
    seen=set();nodes=0;best=None;witness=None
    def rec(i,cost,slackused,yes,no,mark,inc,chosen):
        nonlocal nodes,best,witness
        # Required d3 from incidence threshold at termination. Bound on slack throughout.
        if cost+rest[i]>budget or slackused>slack:return False
        key=(i,cost,slackused,yes,no,mark,inc)
        if key in seen:return False
        seen.add(key);nodes+=1
        if i==len(data):
            assert yes|no==TRIMASK and not yes&no
            good=TRIMASK&~(no|mark)
            # b3 charge: per-facet 3-defect obstruction only.
            req=0
            for u,b in zip(low,inc):
                d=max(0,3-b)
                req+=d
            q=good.bit_count()
            D=2*cost+3*req+q
            if D<=bound:
                best=(D,cost,req,q,good.bit_count(),no.bit_count(),inc)
                witness=list(chosen);return True
            return False
        cells,sg,tm,ops,bs=data[i]
        for c,cov,m,iv in ops:
            if cov&no or (tm^cov)&yes:continue
            if rec(i+1,cost+c,slackused+c-bs-sum(iv),yes|cov,no|(tm^cov),mark|m,
                   tuple(min(3,x+y) for x,y in zip(inc,iv)),chosen+[(cells,sg,c,cov,m,iv)]):return True
        return False
    rec(0,0,0,0,0,0,(0,)*L,[])
    return best,nodes,witness

if __name__=='__main__':
    P=patterns()
    assert len(P)==493
    C={canonical(p) for p in P}
    assert len(C)==19
    selected=sorted(p for p in C if sum(bool(x) for x in p)==4 and len(lows(p))==4)
    assert selected==[(-1,-1,0,0,0,0,1,1,0)]
    for p in selected:
        witness,nodes,_=solve(p,48,True)
        assert witness is None, witness
        print('EXCLUDED D <= 48:',p,'states',nodes,flush=True)
    print('PASS: 493 rectangle-sign patterns, 19 incidence symmetry classes; four-low-cell exclusion')
