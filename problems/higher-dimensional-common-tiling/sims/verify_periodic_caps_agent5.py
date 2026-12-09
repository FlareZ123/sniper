"""Independent integer-only checks of the periodic-cap construction, Agent 5."""
from itertools import product

def add(p,q): return tuple(a+b for a,b in zip(p,q))
def sub(p,q): return tuple(a-b for a,b in zip(p,q))
def match(S,d):
    R=set(S); starts=set()
    for p in sorted(S,key=lambda p:sum(a*b for a,b in zip(p,d))):
        if p in R:
            q=add(p,d); assert q in R,(p,d)
            R.remove(p); R.remove(q); starts.add(p)
    assert not R
    return starts

def planar(b):
    intervals={-1:[(2,4)],0:[(0,None)],1:[(0,None)],2:[(1,7)],3:[(1,None)],4:[(2,4),(7,None)]}
    def occupied(x,y):
        return any(l*b<=y and (r is None or y<r*b) for l,r in intervals.get(x,[]))
    for x,ints in intervals.items():
        for l,r in ints:
            if r is not None: assert (r-l)*b%2==0
    for slope in (0,b):
        for y in range(-4*b,11*b+1):
            X={x for x in intervals if occupied(x,y+slope*x)}
            while X:
                x=min(X); assert x+1 in X; X.remove(x); X.remove(x+1)
    return True

CAP='0 1980 19980 19800 199800 198000 0 600 7f80 7ff80 67fe00 7ff800 7f8000 600000 1e00 199fe00 19ffe00 1e7fe00 1ffe000 1fe0000 1e00000 1800 1fff800 1fff800 1879800 1ff8000 1f80000 1800000 0 666000 666000 60000 660000 600000 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0'
TAIL='0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 9 9 0 9 9 0 0 f f 0 f f 0 0 6 6 0 6 6 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0'
def decode(s,h):
    v=[int(x,16) for x in s.split()]; assert len(v)==49
    return {(x,y,z) for x,z in product(range(7),repeat=2) for y in range(h) if v[7*x+z]>>y&1}

def verify_control():
    H=25; period=4; L=61; Ds=[(1,0,0),(0,1,0),(0,0,1),(1,2,0),(0,4,1)]
    A=decode(CAP,H); B=decode(TAIL,period); assert len(A)==224 and len(B)==32
    def mod(p): x,y,z=p; return x,y%period,z
    def flip(p,L): x,y,z=p; return 6-x,L-y,6-z
    def finite(L):
        return A|{flip(p,L) for p in A}|{p for p in product(range(7),range(H,L-H+1),range(7)) if mod(p) in B}
    S=finite(L); assert len(S)==544
    starts=[match(S,d) for d in Ds]
    V=[{mod(p) for p in U if H<=p[1]<H+period} for U in starts]
    def occ(p): return p in A if p[1]<H else mod(p) in B
    def edge(p,k): return p in starts[k] if p[1]<H else mod(p) in V[k]
    for p in product(range(-1,8),range(-4,H+period+4),range(-1,8)):
        for k,d in enumerate(Ds):
            assert int(edge(p,k))+int(edge(sub(p,d),k))==int(occ(p)),(p,k)
    for p in product(range(7),range(period),range(7)):
        assert (p in B)==(mod(flip(p,L)) in B)
        for k,d in enumerate(Ds):
            assert (p in V[k])==(mod(flip(add(p,d),L)) in V[k])
    for n in range(5):
        S=finite(L+n*period); assert len(S)==544+32*n
        for d in Ds: match(S,d)
    return len(A),len(B),len(finite(L))
if __name__=='__main__':
    for b in range(1,21): assert planar(b)
    print('planar scaled cap b=1..20 PASS')
    print('periodic control cap, cell, initial mass:',verify_control())
