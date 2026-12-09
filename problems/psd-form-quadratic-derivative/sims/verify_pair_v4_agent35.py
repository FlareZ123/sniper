"""Exact standard-library verification of the degree-eight pair-V4 lemma."""
from itertools import permutations, product, combinations
from fractions import Fraction as F

REPS = ('10325476 23016745 45670123', '10325476 23016745 45671032',
        '10325476 23016745 45760132', '10325476 23106754 45672310',
        '10325476 23106754 45761023', '01235476 01324576 10234576 23016745 45670132')
C = frozenset((0,15,51,60,195,204,240,255))
def mul(p,q): return tuple(p[q[i]] for i in range(8))
def inv(p): return tuple(p.index(i) for i in range(8))
def word(p): return tuple(map(int,p))
def act(p,w): return sum(1<<p[i] for i in range(8) if w>>i&1)
def group(gs):
    seen={tuple(range(8))}; todo=list(seen)
    for p in todo:
        for g in gs:
            h=mul(g,p)
            if h not in seen: seen.add(h); todo.append(h)
    return seen

def census():
    gs=[tuple(j+k if i<=j<i+k else j-k if i+k<=j<i+2*k else j for j in range(8))
        for k in (1,2,4) for i in range(0,8,2*k)]
    P=sorted(group(gs)); D={p:i for i,p in enumerate(P)}; assert len(P)==128 and P[0]==tuple(range(8))
    T=[[D[mul(p,q)] for q in P] for p in P]
    def close(H,g):
        L=set(H); q=list(H)
        for x in q:
            z=T[g][x]
            if z not in L:
                for h in H:
                    y=T[h][z]
                    if y not in L: L.add(y); q.append(y)
        return frozenset(L)
    subs={frozenset([0])}; todo=list(subs)
    for H in todo:
        rem=set(range(128))-H
        while rem:
            g=min(rem); rem.difference_update(T[h][g] for h in H); K=close(H,g)
            if K not in subs: subs.add(K); todo.append(K)
    trans=[H for H in todo if len({P[h][0] for h in H})==8]; minimal=[]
    for H in sorted(trans,key=len):
        if not any(K<=H for K in minimal): minimal.append(H)
    assert (len(subs),len(trans),len(minimal))==(576,85,35)
    rem=set(minimal)
    for words,k in zip(REPS,(2,10,14,4,2,3)):
        g0=[word(w) for w in words.split()]; orb=set()
        for p in permutations(range(8)):
            ip=inv(p); G=[D.get(mul(mul(p,g),ip)) for g in g0]
            if None in G: continue
            H=frozenset([0])
            for g in G: H=close(H,g)
            orb.add(H)
        assert len(orb)==k and orb<=rem; rem-=orb
    assert not rem
    G=group([word(w) for w in REPS[-1].split()]); assert len(G)==32
    assert all(frozenset((p[2*i],p[2*i+1])) in [frozenset((2*j,2*j+1)) for j in range(4)] for p in G for i in range(4))
    N=[p for p in G if all(p[2*i]//2==i for i in range(4))]
    assert len(N)==8 and all(sum(p[2*i]%2 for i in range(4))%2==0 for p in N)
    assert {tuple(p[2*i]//2 for i in range(4)) for p in G}=={tuple(i^d for i in range(4)) for d in range(4)}
    # Any weight-four word in an invariant doubly-even code generates an orbit span.
    valid=set()
    for w in range(256):
        if w.bit_count()!=4: continue
        K={0}
        for p in G: K|={v^act(p,w) for v in K}
        if all(v.bit_count() in (0,4,8) for v in K): valid.add(w)
    assert valid==set(C)-{0,255}
    print('group and code census:',len(subs),len(trans),len(minimal),'six types; H32 code cover')

DATA = '''0 0 0 0 0 0 0;128:00000001 8:00000011 16:00000101 16:00010001 16:00010100
0 1/2 0 0 0 0 0;128:00000001 32:00000101 2:0000111a 2:00001111 8:01010101
0 1/2 1/2 1/2 0 0 0;32:00000001 16:00000101 16:00010001 16:00010100 32:00010101 1/2:111a1a11 1/2:111a111a 1/2:11111a1a 1/2:11111111
1 0 0 0 0 0 0;128:00000001 32:00000011 2:0000111a 2:00001111 2:0011001a 2:00110011 2:00111a00 2:00111100
1 1 0 0 1 0 0;32:00000011 64:00000101 8:00001111 1:11111a1a 1:11111111
1 1 1 1 1 1 1;8:00000011 4:00001111 4:00110011 4:00111100 8:00111111 32:01010101'''

def solve(rows):
    A=[list(r) for r in rows]; n=len(A); prev=1
    for k in range(n-1):
        j=next((j for j in range(k,n) if A[j][k]),None)
        if j is None:return None
        A[k],A[j]=A[j],A[k]; p=A[k][k]
        for j in range(k+1,n):
            t=A[j][k]
            for l in range(k+1,n+1):
                x=A[j][l]*p-t*A[k][l]; assert x%prev==0; A[j][l]=x//prev
            A[j][k]=0
        prev=p
    if not A[-1][-2]:return None
    z=[F(0)]*n
    for i in range(n-1,-1,-1):z[i]=(F(A[i][-1])-sum(A[i][j]*z[j] for j in range(i+1,n)))/A[i][i]
    return tuple(z)

def certificates():
    signs=[s for s in product((-1,1),repeat=3) if s[0]*s[1]*s[2]==1]
    H=[(-1,0,0,0,0,0,0,0),(1,0,0,0,0,0,0,1)]
    for d in range(3):
        b=[0]*3;b[d]=-1;H.append((0,*b,0,0,0,0))
        for s in (-1,1):
            e=[0]*3;e[d]=s; H.append((0,*b,*e,0))
    for s in signs:
        H.extend([(-1,0,0,0,*(-x for x in s),0),(-1,*(-2*x for x in s),0,0,0,1)])
    V=set()
    for rows in combinations(H,7):
        v=solve(rows)
        if v is not None and all(sum(a*b for a,b in zip(row,v))<=row[-1] for row in H): V.add(v)
    W=group([tuple(2*(i//2^d)+i%2 for i in range(8)) for d in (1,2)]+[tuple(j^1 if j//2==i else j for j in range(8)) for i in range(4)])
    assert len(W)==64
    def exps(n,k):
        if n==1:yield (k,);return
        for i in range(k+1):
            for e in exps(n-1,k-i):yield (i,*e)
    todo={e for e in exps(8,6) if sum((a%2)<<i for i,a in enumerate(e)) in C}; B=[]
    while todo:
        e=min(todo); O={tuple(e[p[i]] for i in range(8)) for p in W}; assert O<=todo;todo-=O;B.append(O)
    assert len(B)==15
    def q(e,v):
        a,*b=v; odd=[i for i,t in enumerate(e) if t%2]; sup=[i for i,t in enumerate(e) if t]
        if len(odd)==4:return b[3+(odd[0]//2^odd[-1]//2)-1]
        if len(sup)==1:return 1
        i,j=sup; d=i//2^j//2;return a if d==0 else b[d-1]
    def lap(O,v):
        z=0
        for e in O:
            for i,a in enumerate(e):
                if a>=2:
                    t=list(e);t[i]-=2;z+=a*(a-1)*q(t,v)
        return z
    def ev(O,x):
        return sum(prod(xi**a for xi,a in zip(x,e)) for e in O)
    def prod(xs):
        v=1
        for x in xs:v*=x
        return v
    covered=set(); atoms=0
    for row in DATA.splitlines():
        lhs,rhs=row.split(';');v=tuple(map(F,lhs.split())); assert v in V
        pairs=[(F(w),tuple(-1 if c=='a' else int(c) for c in x)) for w,x in (s.split(':') for s in rhs.split())]
        assert all(w>0 for w,x in pairs);atoms+=len(pairs)
        for O in B:assert lap(O,v)==sum(w*ev(O,x) for w,x in pairs)
        a,*b=v
        for p in permutations(range(3)):
            for s in signs:covered.add((a,*(b[i] for i in p),*(s[j]*b[3+i] for j,i in enumerate(p))))
    assert V==covered and len(V)==16
    print('moment certificate:',len(V),'vertices,',len(B),'orbits,',atoms,'positive atoms, 90 exact identities')
if __name__=='__main__':census();certificates()
