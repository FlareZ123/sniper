#!/usr/bin/env python3
"""Independent exact regression for odd rectangle deficit, interlace involution,
and weighted signed-loop formula. Python 3 standard library only.
"""
from itertools import product
from math import comb
from collections import defaultdict
from functools import lru_cache

# Ports 0,1,2,3=N,E,S,W. Pairings A=(0,1)(2,3), B=(0,3)(1,2).
PAIR=((1,0,3,2),(3,2,1,0))
@lru_cache(None)
def geometry(W,H):
    n=W*H
    port=[]
    for y in range(H):
        for x in range(W):
            for d,(dx,dy) in enumerate(((0,1),(1,0),(0,-1),(-1,0))):
                port.append(4*(((y+dy)%H)*W+(x+dx)%W)+(d+2)%4)
    assert all(port[port[i]]==i for i in range(4*n))
    return port

def circuits(W,H,mask,with_walk=False):
    # mask bit 0 chooses A, bit 1 chooses B.
    port=geometry(W,H)
    n=W*H;seen=set();cycles=[]
    for start in range(4*n):
        if start in seen:continue
        cur=start;walk=[]
        while cur not in seen:
            out=4*(cur//4)+PAIR[(mask>>(cur//4))&1][cur%4]
            assert out not in seen
            seen.update((cur,out));walk.append((cur,out))
            cur=port[out]
        assert cur==start
        cycles.append(walk)
    assert sum(map(len,cycles))==2*n
    return cycles if with_walk else len(cycles)

def base_euler(W,H):
    # All vertical arrows up; horizontal rows with signed sum 1 or 2.
    assert W%2 or H%2
    s=1 if H%2 else 2
    signs=[1]*((H+s)//2)+[-1]*((H-s)//2)
    # Adjacent incoming S,W if east -> B; S,E if west -> A.
    mask=sum(1<<(y*W+x) for y in range(H) for x in range(W) if signs[y]>0)
    loops=circuits(W,H,mask,True)
    assert len(loops)==1
    walk=loops[0];pos=[[] for _ in range(W*H)]
    for i,(p,q) in enumerate(walk):pos[p//4].append(i)
    assert all(len(p)==2 for p in pos)
    n=W*H;M=[]
    for i,(a,b) in enumerate(pos):
        row=1<<i # Alternative turn pairing reverses local orientation at every vertex.
        for j,(c,d) in enumerate(pos):
            if i!=j and ((a<c<b)!=(a<d<b)):row|=1<<j
        M.append(row)
    assert all(((M[i]>>j)^(M[j]>>i))&1==0 for i in range(n) for j in range(n))
    return mask,tuple(M)

def nullity(M,S):
    rows=[row&S for i,row in enumerate(M) if (S>>i)&1]
    rank=0
    while rows:
        p=rows.pop()
        if not p:continue
        rank+=1;low=p&-p
        rows=[r^p if r&low else r for r in rows]
    return S.bit_count()-rank

def smoothing_involution(M,S):
    """Keep original vertex labels during the Schur-complement recursion."""
    N=len(M);rows=list(M);active=(1<<N)-1
    while active:
        loop=next((v for v in range(N) if active>>v&1 and rows[v]>>v&1),None)
        if loop is None:
            return S^(active&-active)
        p=1<<loop;active^=p
        if S&p:
            neighbors=rows[loop]&active
            for u in range(N):
                if neighbors>>u&1:rows[u]^=neighbors
    return S

def direct_transfer(W,H,a,b):
    # Exact row trace; opposite local weights chosen as D and 1 because the
    # two opposite-incoming types occur equally often on a closed torus.
    D=a*a+b*b-a*b;n=1<<W
    transitions=[[] for _ in range(n)]
    for u in range(n):
        for v in range(n):
            if u.bit_count()!=v.bit_count():continue
            for seam in (0,1):
                l=seam;weight=1
                for i in range(W):
                    up=(u>>i)&1;vp=(v>>i)&1;r=l+up-vp
                    if r not in (0,1):break
                    incoming=(1-vp,1-r,up,l)
                    valid=[all(incoming[j]!=incoming[PAIR[p][j]] for j in range(4)) for p in range(2)]
                    if valid==[True,True]:weight*=D if incoming[0] and incoming[2] else 1
                    elif valid==[True,False]:weight*=a
                    elif valid==[False,True]:weight*=b
                    else:raise AssertionError(incoming)
                    l=r
                else:
                    assert l==seam
                    transitions[u].append((v,2*seam-1,weight))
    Z=Z3=0
    for u in range(n):
        state={(u,0):1}
        for _ in range(H):
            nxt=defaultdict(int)
            for (p,r),val in state.items():
                for q,s,w in transitions[p]:nxt[q,(r+s)%3]+=val*w
            state=nxt
        Z+=sum(state.get((u,r),0) for r in range(3))
        if (2*u.bit_count()-W)%3==0:Z3+=state.get((u,0),0)
    return Z,Z3

def face_coloring(W,H):
    rows=[r for r in product(range(3),repeat=W) if all(r[i]!=r[(i+1)%W] for i in range(W))]
    nbr=[[j for j,s in enumerate(rows) if all(a!=b for a,b in zip(r,s))] for r in rows]
    ans=0
    for i in range(len(rows)):
        state=[int(j==i) for j in range(len(rows))]
        for _ in range(H):state=[sum(state[j] for j in adj) for adj in nbr]
        ans+=state[i]
    return ans

def test(W,H):
    N=W*H;odd=bool(W%2 or H%2);sign_coeff=[0]*(N+1)
    if odd:
        base,M=base_euler(W,H);fixed=0
    for mask in range(1<<N):
        c=circuits(W,H,mask);sgn=(-1)**c
        sign_coeff[N-mask.bit_count()]+=sgn
        if odd:
            S=mask^base;nu=nullity(M,S)
            assert c==1+nu,(W,H,mask,c,nu)
            T=smoothing_involution(M,S)
            assert smoothing_involution(M,T)==S
            if T==S:
                fixed+=1;assert sgn==-1
            else:assert (nullity(M,T)-nu)%2==1
    coeff=[sum(sign_coeff[k]*comb(k,j) for k in range(j,N+1)) for j in range(N+1)]
    if odd:
        assert fixed==-sum(sign_coeff)
        assert all(c<=0 for c in coeff) and coeff[0]<0 and coeff[-1]==-1
    else:assert coeff==[0]*N+[1]
    for a,b in ((1,1),(2,1),(1,3),(0,1),(3,2)):
        Z,Z3=direct_transfer(W,H,a,b)
        value=sum(c*a**k*b**(N-k) for k,c in enumerate(sign_coeff))
        assert 3*Z3-Z==2*value
        if odd:assert Z-3*Z3>=2*(abs(a-b)**N+min(a,b)**N)
        else:assert 3*Z3-Z==2*(a-b)**N
        if a==b==1:
            colors=face_coloring(W,H);assert colors==3*Z3
            print(f'{W}x{H}: ice {Z}, colorings {colors}, deficit {Z-colors}, odd={odd}',flush=True)
    if odd:print('  nonnegative deficit-half coefficients in b,d:',[-x for x in coeff], 'unmatched',fixed,flush=True)
    else:print('  even identity all coefficient checks pass',flush=True)

if __name__=='__main__':
    for W,H in ((3,3),(3,4),(3,5),(4,4)):
        test(W,H)
    print('PASS: 4 shapes, 20 weighted arrow traces, 4 direct coloring traces; all smoothing signs, binary nullities, and involutions checked.')
