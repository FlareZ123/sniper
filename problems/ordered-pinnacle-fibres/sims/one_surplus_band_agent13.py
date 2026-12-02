"""Exact four-track static band checker; ordinary groups tagged 1, pending regions 0."""
from itertools import product
from functools import lru_cache

def test(blocks,d):
    @lru_cache(None)
    def moves(s):
        out=[];a=0
        for i,((g,b),l) in enumerate(zip(blocks,s)):
            ns=s[:i]+(l-1,)+s[i+1:]
            if g:out.extend((a+j,ns) for j in range(l))
            elif l>b:out.extend(((a,ns),(a+l-1,ns)))
            a+=l
        return tuple(out)
    init=[tuple(b+(j==i) for j,(_,b) in enumerate(blocks)) for i in range(len(blocks))]
    S={(init[p],init[q],init[min(p,q)],init[u]) for p in range(len(init)) for q in range(p,len(init)) for u in range(p+1)}
    for t in range(d):
        N=set()
        for p,q,g,u in S:
            for (x,p1),(y,q1) in product(moves(p),moves(q)):
                z=max(x,y)
                gg=[(v,w) for v,w in moves(g) if v>=z]
                if not gg:return False
                r,g1=gg[0]
                for v,u1 in moves(u):
                    if v<z:continue
                    if v<r:return False
                    N.add((p1,q1,g1,u1))
        S=N
    return True

def expected(blocks,d):
    return d<=1 or (all(L>=d for g,L in blocks) and not any(not a[0] and not b[0] for a,b in zip(blocks,blocks[1:])))

def check(blocks,d):
    a=test(tuple(blocks),d);b=expected(blocks,d)
    assert a==b,(blocks,d,a,b)
    return int(a)
if __name__=='__main__':
    cnt=good=0
    for B in (1,2,3,4,5,7):
        for d in range(1,B+3):
            good+=check([(1,d),(0,B),(1,d)],d);cnt+=1
    for L,M,R in [(1,1,1),(2,1,2),(2,2,2),(3,1,3),(3,2,3),(3,3,3),(2,3,3)]:
        for B,C in [(1,3),(3,3),(3,5)]:
            for d in range(1,min(L,R)+1):
                good+=check([(1,L),(0,B),(1,M),(0,C),(1,R)],d);cnt+=1
    for Bs in [(1,1),(3,3),(3,5),(5,3),(3,3,3),(3,5,7)]:
        for d in range(1,5):
            good+=check([(1,d)]+[(0,b) for b in Bs]+[(1,d)],d);cnt+=1
    print('abstract',cnt,'cases',good,'lattices PASS')
