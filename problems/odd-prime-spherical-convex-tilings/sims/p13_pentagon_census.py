from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from functools import lru_cache

S=5
P=13
ROWS=tuple(tuple(t.count(i) for i in range(S)) for t in combinations_with_replacement(range(S),3))

def rref(rows):
    a=[list(map(F,r)) for r in rows]
    k=0
    for j in range(S):
        u=next((i for i in range(k,len(a)) if a[i][j]),None)
        if u is None: continue
        a[k],a[u]=a[u],a[k]
        v=a[k][j];a[k]=[x/v for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                v=a[i][j];a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        k+=1
    if any(row[-1] for row in a[k:]):return None
    return tuple(tuple(row) for row in a[:k])

def implied(basis,row):
    a=list(map(F,(*row,1)))
    for r in basis:
        j=next(j for j in range(S) if r[j])
        if a[j]:
            v=a[j];a=[x-v*y for x,y in zip(a,r)]
    return not any(a)

def solutions(rows,target):
    # Exact recursive integer feasibility.
    rows=tuple(sorted(rows,key=lambda r:(sum(x!=0 for x in r),r)))
    cover=[]
    for i in range(len(rows)+1):
        cover.append(tuple(any(r[j] for r in rows[i:]) for j in range(S)))
    @lru_cache(None)
    def go(i,rem):
        if not any(rem):return ((),)
        if i==len(rows) or any(x and not c for x,c in zip(rem,cover[i])):return ()
        row=rows[i]
        out=[]
        for k in range(min(rem[j]//x for j,x in enumerate(row) if x)+1):
            rr=tuple(a-k*b for a,b in zip(rem,row))
            for sol in go(i+1,rr):out.append(((row,k),)*bool(k)+sol)
        return tuple(out)
    return go(0,target)

def run():
    result=[]
    for t in [(2,0,0,0,0),(1,1,0,0,0)]:
        fixed=[(1,)*S+(F(22,13),),t+(1,)]
        seen=set();counts={};survivors=[]
        for k in range(4):
            for rr in combinations(ROWS,k):
                bas=rref(fixed+[r+(1,) for r in rr])
                if bas is None or bas in seen:continue
                seen.add(bas)
                rank=len(bas)
                counts[rank]=counts.get(rank,0)+1
                if rank==S:
                    ang=tuple(row[-1] for row in bas)
                    if any(not (0<a<F(11,13)) for a in ang):continue
                    if (t[0]==1 and ang[0]>ang[1]) or tuple(sorted(ang[2 if t[0]==1 else 1:]))!=ang[2 if t[0]==1 else 1:]:continue
                    available=tuple(r for r in ROWS if sum(a*b for a,b in zip(r,ang))==1)
                else:
                    ang=None
                    available=tuple(r for r in ROWS if implied(bas,r))
                if any(not any(r[j] for r in available) for j in range(S)):continue
                sols=solutions(available,tuple(P-x for x in t))
                if sols:
                    survivors.append((ang,bas,sols))
                    result.append((t,ang,bas,sols))
        print('T',t,'bases',counts,'survivors',len(survivors),'solutions',sum(len(x[2]) for x in survivors),flush=True)
        for ang,bas,sols in survivors:
            print(' DEFICITS',ang if ang is not None else bas,'MULTISETS',sols,flush=True)
    return result
if __name__=='__main__':
    out=run()
    assert len(out)==1
    t,ang,bas,sols=out[0]
    assert t==(1,1,0,0,0)
    assert ang==tuple(F(x,13) for x in (6,7,1,3,5))
    expected={
        (0,0,0,1,2):3,
        (0,1,0,2,0):5,
        (2,0,1,0,0):6,
        (0,1,1,0,1):7,
    }
    assert len(sols)==1 and dict(sols[0])==expected
    print('PASS: unique full-rank incidence pattern; no deficient survivor')
