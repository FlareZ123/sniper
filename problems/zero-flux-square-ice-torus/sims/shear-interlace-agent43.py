#!/usr/bin/env python3
"""Exact small checks of connected-loop positivity and general sheared torus parity."""
from itertools import combinations
from functools import lru_cache


def nullity(rows,mask):
    work=[r&mask for i,r in enumerate(rows) if mask>>i&1]
    rank=0
    while work:
        p=work.pop()
        if p:
            rank+=1
            b=p&-p
            work=[r^p if r&b else r for r in work]
    return mask.bit_count()-rank


def loop_components(rows):
    n=len(rows)
    todo=(1<<n)-1
    while todo:
        c=todo&-todo
        while True:
            nc=c
            for i,r in enumerate(rows):
                if c>>i&1:nc|=r
            if nc==c:break
            c=nc
        todo^=c
        yield any(c>>i&1 and r>>i&1 for i,r in enumerate(rows))


def matrix_check(max_n=5):
    count=0
    for n in range(1,max_n+1):
        pairs=list(combinations(range(n),2))
        for off in range(1<<len(pairs)):
            base=[0]*n
            for k,(i,j) in enumerate(pairs):
                if off>>k&1:base[i]|=1<<j;base[j]|=1<<i
            for diag in range(1<<n):
                rows=[r|((diag>>i&1)<<i) for i,r in enumerate(base)]
                q=sum((-1)**nullity(rows,s) for s in range(1<<n))
                assert q>=0 and (q>0)==all(loop_components(rows)),(rows,q)
                count+=1
    print('symmetric binary matrices',count,flush=True)

PAIR=((1,0,3,2),(3,2,1,0))

@lru_cache(None)
def geometry(w,h,s):
    def reduce(x,y):
        k,y=divmod(y,h)
        return y*w+(x-k*s)%w
    return tuple(4*reduce(x+dx,y+dy)+(d+2)%4
      for y in range(h) for x in range(w)
      for d,(dx,dy) in enumerate(((0,1),(1,0),(0,-1),(-1,0))))


def circuits(w,h,s,mask,walk=False):
    ports=geometry(w,h,s);n=w*h;seen=0;cycles=[]
    for i in range(4*n):
        if seen>>i&1:continue
        cur=i;cycle=[]
        while not seen>>cur&1:
            out=4*(cur//4)+PAIR[(mask>>(cur//4))&1][cur%4]
            assert not seen>>out&1
            seen|=(1<<cur)|(1<<out)
            cycle.append((cur,out));cur=ports[out]
        assert cur==i;cycles.append(cycle)
    return cycles if walk else len(cycles)


def euler_matrix(w,h,s):
    mask=0;cycles=circuits(w,h,s,mask,True)
    while len(cycles)>1:
        owner={p//4:i for i,cyc in enumerate(cycles) for p,q in cyc}
        v=next(p//4 for i,cyc in enumerate(cycles) for p,q in cyc if owner[p//4]!=i)
        mask^=1<<v
        new=circuits(w,h,s,mask,True)
        assert len(new)==len(cycles)-1
        cycles=new
    pos=[[] for _ in range(w*h)];incoming=[set() for _ in pos]
    for j,(p,q) in enumerate(cycles[0]):
        pos[p//4].append(j);incoming[p//4].add(p%4)
    rows=[]
    for i,(a,b) in enumerate(pos):
        # alternative orientation-inconsistent iff original two incoming ports adjacent
        row=(1<<i) if sum(incoming[i])%2 else 0
        for j,(c,d) in enumerate(pos):
            if i!=j and ((a<c<b)!=(a<d<b)):row|=1<<j
        rows.append(row)
    return mask,rows


def shear_check(max_n=15):
    count=states=0
    for w in range(1,max_n+1):
        for h in range(1,max_n//w+1):
            for s in range(w):
                n=w*h;even=w%2==0 and (s+h)%2==0
                b,rows=euler_matrix(w,h,s)
                assert bool(any(r>>i&1 for i,r in enumerate(rows)))!=even
                coeff=[0]*(n+1)
                for mask in range(1<<n):
                    c=circuits(w,h,s,mask);u=nullity(rows,b^mask)
                    assert c==1+u
                    coeff[mask.bit_count()]+=(-1)**c
                total=sum(coeff)
                assert (total==0)==even and total<=0,(w,h,s,total)
                count+=1;states+=1<<n

    print('sheared tori',count,'smoothing states',states,flush=True)

if __name__=='__main__':
    matrix_check()
    shear_check()
