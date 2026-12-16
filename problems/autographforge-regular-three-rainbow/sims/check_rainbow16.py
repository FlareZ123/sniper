"""Independent exact checks for Agent 57's frozen proofs and Agent 16 witnesses.

Python 3.10+ standard library only.  No optimizer, random choices or floating
point.  The unbounded linear-algebra and counting arguments are in the note.
"""
from itertools import combinations


def mask(xs):
    return sum(1 << x for x in set(xs))


def rainbow(A, C):
    colored = [v for c in C for v in c]
    return len(colored) == len(set(colored)) and all(
        v in colored or all(A[v] & mask(c) for c in C) for v in range(len(A)))


def graph_checks(A, d):
    n = len(A)
    assert all(a.bit_count() == d and not (a >> i & 1) for i, a in enumerate(A))
    assert all((A[i] >> j & 1) == (A[j] >> i & 1) for i in range(n) for j in range(n))
    seen = {0}
    while True:
        new = seen | {v for u in seen for v in range(n) if A[u] >> v & 1}
        if new == seen:
            break
        seen = new
    assert len(seen) == n


def bipartite_lift(d, shifts):
    m = 2*d+2
    L = [mask((i+s)%(2*d) for s in shifts) | (1 << (2*d+i//d))
         for i in range(2*d)] + [(1 << d)-1, ((1 << d)-1) << d]
    R = [mask(i for i in range(m) if L[i] >> j & 1) for j in range(m)]
    A = [a << m for a in L] + R
    graph_checks(A, d)
    C = [m-2,m-1,2*m-2,2*m-1]
    cm = mask(C)
    assert all((A[v] & cm).bit_count() == (0 if v in C else 1) for v in range(2*m))
    assert all(A[v] & ~cm for v in range(2*m) if v not in C)
    return L,R,A


def review20():
    A = [mask((i+s)%18 for s in (1,2,3,8,10,15,16,17)) | (1 << (18+i%2))
         for i in range(18)] + [mask(range(0,18,2)),mask(range(1,18,2))]
    graph_checks(A,9)
    assert rainbow(A,[[12,15],[3,8,14],[1,6,13]])
    full = (1 << 20)-1
    pairs = [(p,mask(p),A[p[0]]|A[p[1]]) for p in combinations(range(20),2)]
    count = 0
    for i,(p,P,NP) in enumerate(pairs):
        for q,Q,NQ in pairs[i+1:]:
            if P&Q:
                continue
            # Any vertex outside the two pairs which lacks either color
            # must be colored with the third color.
            required = full & ~(P|Q) & ~(NP&NQ)
            if required.bit_count()>3:
                continue
            optional = [v for v in range(20) if not ((P|Q|required)>>v&1)]
            for k in range(4-required.bit_count()):
                for extra in combinations(optional,k):
                    T=required|mask(extra)
                    C=[v for v in range(20) if T>>v&1]
                    count+=1
                    assert not rainbow(A,[p,q,C])
    print('A57 order 20: exact r3=8; third-color completions checked',count)


def review92():
    S=[1,3,4,5,8,11,14,15,16,21,24,26,28,29,30,35,37,38,39,42,43]
    L,R,A=bipartite_lift(22,S)
    mm=[];mc=[]
    for X in (L,R):
        mm.append(min((X[i]&X[j]&((1<<44)-1)).bit_count() for i,j in combinations(range(44),2)))
        mc.append(min((X[i]&X[j]).bit_count() for i in range(44) for j in (44,45)))
    assert min(mm)>=9 and min(mc)>=8
    assert 4*23-9<84 and 4*23-8<87 and 2*21-9<39
    print('A57 order 92: same-shore overlap minima',mm,mc)


def pairs36():
    L,R,A=bipartite_lift(8,[2,4,5,9,11,13,14])
    assert rainbow(A,[[6,12,24,30],[0,5,13,20,31,32]])
    assert rainbow(A,[[3,8,18,29],[4,10,22,27,28],[1,12,15,20,33]])
    for side,X in enumerate((L,R)):
        assert len(set(X))==18
        full=(1<<18)-1
        pairs=[(mask((i,j)),full^(X[i]|X[j])) for i,j in combinations(range(18),2)]
        m2=18;m3=18;n2=0;n3=0;pruned=0
        for i,(P,M) in enumerate(pairs):
            for j in range(i+1,len(pairs)):
                Q,N=pairs[j]
                if P&Q:continue
                union=M|N
                n2+=1
                m2=min(m2,union.bit_count())
                # Need exact minimum 8.  If union already exceeds 8,
                # all triples extending it exceed 8 by monotonicity.
                if union.bit_count()>8:
                    pruned+=1
                    continue
                for T,O in pairs[j+1:]:
                    if (P|Q)&T:continue
                    n3+=1
                    m3=min(m3,(union|O).bit_count())
        assert (m2,m3)==(6,8)
        print('new order 36 side',side,'pair count',len(pairs),'2-pair cases',n2,
              '3-pair cases examined',n3,'prefixes pruned',pruned,'minima',m2,m3)


def rank_arithmetic():
    assert all(a+b>=16 for a in range(16) for b in range(16)
               if b>=2**max(0,11-a)-1 and a>=2**max(0,11-b)-1)
    assert min(2**(8-r)-1+r-(8-r) for r in range(9) if 8-r<=r)==7
    absent=lambda a:2**max(0,8-a)-1
    assert [min(absent(a)+absent(b)+absent(w-a-b) for a in range(w+1)
                for b in range(w-a+1)) for w in (7,8)]==[157,125]
    def symp(x,y):
        return ((x & 0x55 & (y>>1)).bit_count()+(y & 0x55 & (x>>1)).bit_count())%2
    A=[mask(y-1 for y in range(1,256) if symp(x,y)) for x in range(1,256)]
    graph_checks(A,128)
    assert all((A[i]&A[j]).bit_count()==64 for i,j in combinations(range(255),2))
    assert 2*510<1046 and 132*255==33660
    print('A57 original rank obstruction and new symplectic lift arithmetic checked')


if __name__=='__main__':
    review20();review92();pairs36();rank_arithmetic()
