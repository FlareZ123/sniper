"""Degree-two grid-CSP and degree-three CNF compilers for 321 masks.
Run from the same directory as gridmask-agent11.py and satmask-agent11.py.
Matrices are in path direction and may be rectangular inside gadgets.
"""
from pathlib import Path
import importlib.util
from itertools import product
from collections import defaultdict
from random import Random
spec=importlib.util.spec_from_file_location('satmask',Path(__file__).with_name('satmask-agent11.py'))
s=importlib.util.module_from_spec(spec);spec.loader.exec_module(s)
g=s.g
G=('01','10'); I=('10','01')


def rectdiag(groups):
    groups=[[[int(x) for x in row] for row in M] for M in groups]
    nr=sum(len(M) for M in groups);nc=sum(len(M[0]) for M in groups)
    A=[[0]*nc for _ in range(nr)];r=c=0
    for M in groups:
        h,w=len(M),len(M[0])
        for i,row in enumerate(M):A[r+i][c:c+w]=row
        r+=h;c+=w
    return A


def local(m,k,w,M):
    return rectdiag([G]*k+[M]+[G]*(m-k-w))


def ex2(m,k,p):
    # Swap the two central positions (1,2 in 0-based indexing).
    # The inversion is forbidden exactly when input bits are (0,1).
    F=g.unary(m,[g.EQ if i not in (k,k+1) or p[i-k]==(0,1)[i-k]
                 else {(0,1),(1,0)} for i in range(m)])
    P=local(m,k,2,('1000','0010','0100','0001'))
    J=local(m,k,2,('1000','0100','0010','0001'))
    return [g.guard(m),F,P,J,P,J,F,g.guard(m)]


def relation2(m,k,R):
    return [M for p in sorted(g.ALL-set(R)) for M in ex2(m,k,p)]


def reset2(m,w,b=None):
    # Death: selected right element maps to first new position.
    # Birth: only the second new position is outgoing; choose fresh bit.
    D=local(m,w,1,('10','10'))
    B=local(m,w,1,('00','11' if b is None else '10' if b==0 else '01'))
    return [g.guard(m),D,B,g.guard(m)]


def initial_grid(h,w,H,V):
    """All grid sites are Boolean variables; H/V contain arbitrary relations."""
    assert h>=1 and w>=1
    m=2*w
    ts=[g.guard(m),g.unary(m,[g.EQ if i%2==0 else {(0,0)} for i in range(m)]),g.guard(m)]
    for r in range(h):
        a=r%2
        for k in range(w-1):
            # Current row data at indices 2k+a,2k+a+2. Copy the first
            # to the middle scratch, test relation, reset scratch.
            q=2*k+a
            R=H.get((r,k),g.ALL)
            if set(R)==g.ALL:continue
            ts+=reset2(m,q+1)+relation2(m,q,g.EQ)+relation2(m,q+1,R)+reset2(m,q+1,0)
        if r==h-1:break
        for k in range(w):
            old=2*k+a;new=2*k+1-a
            R=set(V.get((r,k),g.ALL))
            if a:R={(b,c) for c,b in R}
            ts+=reset2(m,new)+relation2(m,2*k,R)+reset2(m,old,0)
    if len(ts)%2:ts.append(g.guard(m))
    return m,ts


def ex3(m,k,excluded):
    # Split the middle-layer position 1 into vL,vR. The extra output
    # position z is inserted before old column 1 of the second matrix.
    flip=[g.EQ]*m
    for w,b in zip(range(k,k+3),excluded):
        if b==0:flip[w]={(0,1),(1,0)}
    F=g.unary(m,flip);Q=g.guard(m)
    A=[row[:2]+'0'+row[2:] for row in s.A3]
    B=[row[:1]+'0'+row[1:] for row in s.B3]
    B[1]=B[1][:1]+'1'+B[1][2:]
    B.insert(1,'0100000') # vL only connects to z
    C=list(g.guard(3));C.insert(1,[0]*6) # z never outgoing
    return [Q,F,Q,local(m,k,3,A),local(m,k,3,B),local(m,k,3,C),F,Q]


def anchored(m,ts):
    """Variable-size anchored alternating blocks; exact edge capacities."""
    L=len(ts)+2;assert L%2==0
    sizes=[m]+[len(M) for M in ts]+[2*m,m]
    assert len(sizes)==L+1
    for j,M in enumerate(ts):assert len(M)==sizes[j+1] and all(len(row)==sizes[j+2] for row in M)
    q=m
    for z in sizes[1:-1]:
        q=z-q;assert q>=0
    assert q==m
    rows=cols=0;data=[];anchors=[]
    for j,nd in enumerate(sizes):
        count=nd+(1 if j in (0,L) else 2)
        off=rows if j%2==0 else cols
        if j%2==0:rows+=count
        else:cols+=count
        if j==0:d=list(range(off,off+nd));a={1:off+nd}
        elif j==L:d=list(range(off+1,off+count));a={L:off}
        else:
            d=list(range(off+1,off+count-1))
            a={j:off+count-1,j+1:off} if j%2 else {j:off,j+1:off+count-1}
        data.append(d);anchors.append(a)
    assert rows==cols
    A=[set() for _ in range(rows)]
    def put(j,a,b):
        r,c=(a,b) if j%2 else (b,a);A[r].add(c)
    for j in range(1,L+1):
        put(j,anchors[j-1][j],anchors[j][j])
        if j==1:M=[[int(b//2==a) for b in range(2*m)] for a in range(m)]
        elif j==L:M=[[int(a//2==b) for b in range(m)] for a in range(2*m)]
        else:M=ts[j-2]
        for a,row in enumerate(M):
            for b,x in enumerate(row):
                if x:put(j,data[j-1][a],data[j][b])
    return A


def counts(m,ts,initial=None):
    split=[tuple(2*i+b for i,b in enumerate(bits)) for bits in product(range(2),repeat=m)]
    dp={s:1 for s in split} if initial is None else {initial:1}
    for M in ts:
        allowed=[tuple(j for j,x in enumerate(row) if x) for row in M]
        nxt=defaultdict(int)
        for S,cnt in dp.items():
            a=sorted(set(range(len(M)))-set(S))
            def visit(i,last,t):
                if i==len(a):nxt[t]+=cnt;return
                for j in allowed[a[i]]:
                    if j>last:visit(i+1,j,t+(j,))
            visit(0,-1,())
        dp=nxt
        if not dp:break
    return {s:dp[s] for s in split if dp.get(s)}


def degree(A):
    c=[0]*len(A)
    for row in A:
        for j in row:c[j]+=1
    return max(max(map(len,A),default=0),max(c,default=0))


def compile_cnf3(v,C):
    # Original serial compiler uses the same ex3 sequence boundaries.
    s.exclusion3=ex3
    return s.compile_cnf(v,C)


def crossing(sign):
    # Parallel compiler's local crossing; all subroutines use new ex3.
    s.exclusion3=ex3
    ts=[]
    if sign:
        ts+=s.reset(3,1)
        for p in sorted(s.TRIPLES):
            x,z,a=p;truth=1 if sign==2 else x if sign==1 else 1-x
            if z!=(a|truth):ts+=ex3(3,0,p)
        ts+=s.copy_bit(3,1,2)+s.reset(3,1,0)
    return ts+s.swap_data(3,0)


def compile_parallel3(v,C):
    c=len(C);L=v+c;m=2*L-1
    R=[g.EQ if i%2==0 and i//2<v else {(0,0)} for i in range(m)]
    ts=[g.guard(m)]+s.guard_unary(m,R)
    order=[('X',i) for i in range(1,v+1)]+[('C',j) for j in range(c)]
    sets=list(map(set,C));Gates={t:crossing(t) for t in (-1,0,1,2)}
    T=max(map(len,Gates.values()))
    for Q in Gates.values():Q.extend([g.guard(3)]*(T-len(Q)))
    rounds=pairs=0
    while True:
        active={}
        for i in range(L-1):
            a,b=order[i:i+2]
            if a[0]=='X' and b[0]=='C':
                x,j=a[1],b[1];pos=x in sets[j];neg=-x in sets[j]
                active[2*i]=2 if pos and neg else 1 if pos else -1 if neg else 0
        if not active:break
        for t in range(T):
            groups=[];i=0
            while i<m:
                if i in active:groups.append(Gates[active[i]][t]);i+=3
                else:groups.append(G);i+=1
            ts.append(rectdiag(groups))
        for i in active:
            j=i//2;order[j],order[j+1]=order[j+1],order[j]
        rounds+=1;pairs+=len(active)
    assert rounds<=L-1 and pairs==v*c
    ts+=s.guard_unary(m,[{(1,1)} if i%2==0 and i//2<c else g.EQ for i in range(m)])
    if len(ts)%2:ts.append(g.guard(m))
    return m,ts


if __name__=='__main__':
    import sys
    sys.setrecursionlimit(30000)
    rng=Random(513002)
    for p in g.ALL:
        ts=ex2(2,0,p)
        for b in g.ALL:
            S=(b[0],2+b[1]);assert counts(2,ts,S)==({S:1} if b!=p else {})
        A=anchored(2,ts);assert degree(A)<=2 and g.brute_mask(A)==3
    for b in (None,0,1):
        ts=reset2(1,0,b)
        for a in (0,1):assert counts(1,ts,(a,))=={(i,):1 for i in (0,1) if b is None or i==b}
        A=anchored(1,ts);assert degree(A)<=2 and g.brute_mask(A)==(4 if b is None else 2)
    gridtests=fulltests=0
    for h in range(1,4):
      for w in range(1,4):
        for _ in range(8):
            H={(r,k):{p for p in g.ALL if rng.randrange(2)} for r in range(h) for k in range(w-1)}
            V={(r,k):{p for p in g.ALL if rng.randrange(2)} for r in range(h-1) for k in range(w)}
            m,ts=initial_grid(h,w,H,V);want=g.brute_grid(h,w,H,V)
            assert sum(counts(m,ts).values())==want
            A=anchored(m,ts);assert degree(A)<=2
            if h<=2 and w<=2:assert g.brute_mask(A)==want;fulltests+=1
            gridtests+=1
    print('degree-two:',gridtests,'grid count and degree checks;',fulltests,'full-mask checks',flush=True)
    for p in sorted(s.TRIPLES):
        ts=ex3(3,0,p)
        for b in sorted(s.TRIPLES):
            S=tuple(2*i+x for i,x in enumerate(b));assert counts(3,ts,S)==({S:1} if b!=p else {})
        A=anchored(3,ts);assert degree(A)<=3 and g.brute_mask(A)==7
    print('degree-three: 64 local relation checks and 8 full-mask checks',flush=True)
    ctests=0
    for v in range(1,5):
      for c in range(0,4):
        for _ in range(4):
            C=[tuple(rng.choice((-1,1))*rng.randint(1,v) for _ in range(rng.randint(0,3))) for _ in range(c)]
            m,ts=compile_cnf3(v,C);want=s.brute_cnf(v,C)
            assert sum(counts(m,ts).values())==want
            assert degree(anchored(m,ts))<=3
            ctests+=1
    print('degree-three:',ctests,'serial formula comparisons and degree checks',flush=True)
    ptests=0
    for v in range(1,4):
      for c in range(0,4):
        if v+c>5:continue
        for _ in range(4):
            C=[tuple(rng.choice((-1,1))*rng.randint(1,v) for _ in range(rng.randint(0,4))) for _ in range(c)]
            m,ts=compile_parallel3(v,C);want=s.brute_cnf(v,C)
            assert sum(counts(m,ts).values())==want
            assert degree(anchored(m,ts))<=3
            ptests+=1
    print('degree-three:',ptests,'parallel formula comparisons and degree checks',flush=True)
