"""Exact disjoint outer blocks for the q=23 alternating-band construction."""
from collections import Counter
from math import gcd
from functools import reduce

Q = 23
L = 384

def frames(u):
    a,b,c,d = u
    return ((2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d))

U, V = frames((2,4,1,8)), frames((1,3,4,5))
F = tuple(tuple(Q*x for x in f) for f in U) + V

def colored(f):
    D = max(map(abs,f))
    return { (D+s*x)//2 : i//2 for i,x in enumerate(f) for s in (-1,1)}

A, B = tuple(map(colored,U)), tuple(map(colored,V))
assert all(len(p)==8 for p in A+B)
assert reduce(gcd,(abs(x) for f in F for x in f))==1
assert max(abs(x) for f in F for x in f)==368
assert sum(x*x for x in (Q*2,Q*4,Q,Q*8,1,3,4,5))%8==0
assert set(A[0]).isdisjoint(x+11 for x in A[0])
assert (set(x+1 for x in A[1]) | set(A[2])) == set(range(16))
assert not set(x+1 for x in A[1]) & set(A[2])

# Tile records: type, flattened minimum, orientation.
def full(t, anchor):
    return [(t,anchor,0),(t,anchor,1)]

def prod(i,j,r,c,kind):
    # Full product has one orientation pair at each column (V) or row (H).
    # Mixed VH/HV: half product alpha(y)^beta(x) assigned to first letter,
    # complementary half to second letter.
    P = [(i,(r*Q+c+x),beta) for x,beta in B[j].items()]
    R = [(j+3,(r+y)*Q+c,alpha) for y,alpha in A[i].items()]
    swap = lambda ts:[(t,k,o^1) for t,k,o in ts]
    if kind=='V': return P+swap(P)
    if kind=='H': return R+swap(R)
    if kind=='VH': return P+swap(R)
    if kind=='HV': return R+swap(P)
    raise ValueError(kind)

# We partition scalar cells into vertical/horizontal Cartesian products,
# reserved all-horizontal products, and filler placements.
# A reserved product can transfer 8 counts to a vertical type; an existing
# vertical product can transfer 8 back to the horizontal type.
def block(flow=None):
    flow = {} if flow is None else dict(flow)
    assert all(x in (-1,0,1) for x in flow.values())
    edges={(0,0),(1,0),(2,0),(0,1),(0,2)}
    assert set(flow)<=edges
    out=[]; used=set();done=set()
    def add_product(i,j,r,c,base,exchange=False):
        rows={r+y for y in A[i]};cols={c+x for x in B[j]}
        p={y*Q+x for y in rows for x in cols}
        assert len(p)==64 and not used&p
        used.update(p)
        assert max(rows)<L and max(cols)<Q
        mode=base
        if exchange:
            sign=flow.get((i,j),0)
            if (sign==1 and base=='H') or (sign==-1 and base=='V'):
                assert (i,j) not in done
                done.add((i,j));mode='VH'
        out.extend(prod(i,j,r,c,mode))
    for band,j,c,n in [(0,1,11,10),(192,2,7,11)]:
        C0=set(B[0]); Cj={c+x for x in B[j]}
        assert not C0&Cj and len(C0|Cj)==16
        for k in range(n):add_product(0,0,band+11*k,0,'V',exchange=(band==0 and k==0))
        add_product(1,0,band+129,0,'V',exchange=band==0)
        add_product(2,0,band+128,0,'V',exchange=band==0)
        # Reserve three disjoint transfer regions across the two bands.
        if band==0:
            add_product(0,0,band+144,0,'H',True)
            add_product(1,0,band+162,0,'H',True)
        else:
            add_product(2,0,band+144,0,'H',True)
        add_product(0,j,band,c,'V',True)
        add_product(0,j,band+17,c,'H',True)
        for r in range(band,band+192):
            for k,cc,cols in [(0,0,C0),(j,c,Cj)]:
                cells={r*Q+x for x in cols}
                if cells<=used:continue
                assert not cells&used
                used.update(cells);out.extend(full(k+3,r*Q+cc))
        for c0 in sorted(set(range(Q))-(C0|Cj)):
            for r in range(band,band+192,16):
                for i,shift in [(1,1),(2,0)]:
                    cells={(r+shift+y)*Q+c0 for y in A[i]}
                    assert not cells&used
                    used.update(cells);out.extend(full(i,(r+shift)*Q+c0))
    assert used==set(range(Q*L))
    assert done=={e for e,v in flow.items() if v}
    expected=[368]*6
    for (i,j),v in flow.items():expected[i]+=8*v;expected[3+j]-=8*v
    assert Counter(t for t,_,_ in out)==dict(enumerate(expected))
    verify(out,Q*L)
    return out

def verify(tiles,N):
    counts=Counter();seen=set()
    for t,k,o in tiles:
        f=F[t];D=max(map(abs,f));C=2*k+D+1
        assert C>D and (C+f[0])%2==1
        labels={((-1)**(i//2^o))*(C+s*x) for i,x in enumerate(f) for s in (-1,1)}
        assert len(labels)==8 and not labels&seen
        seen.update(labels);counts[t]+=1
    assert seen==set(range(-2*N+1,2*N,2))
    return tuple(counts[i] for i in range(6))

def balance(d,m):
    assert len(d)==6 and sum(d)==0
    e={(0,0):d[0]+d[4]+d[5],(1,0):d[1],(2,0):d[2],(0,1):-d[4],(0,2):-d[5]}
    assert m>=max(map(abs,e.values()))
    out=[]
    for k in range(m):
        f={ij:(1 if v>0 else -1) for ij,v in e.items() if k<abs(v)}
        out.extend((t,a+k*Q*L,o) for t,a,o in block(f))
    actual=verify(out,m*Q*L)
    assert actual==tuple(368*m+8*x for x in d)
    return actual

if __name__=='__main__':
    print('base',verify(block(),Q*L),'width',Q*L)
    for d,m in [((1,-1,0,0,0,0),1),((1,1,1,-1,-1,-1),1),((3,-2,4,-1,-2,-2),4),((-4,3,-2,0,1,2),3)]:
        print('d',d,'m',m,'counts',balance(d,m))
    print('PASS: exact signed labels, counts, no overlaps, all 5 transfer edges')
