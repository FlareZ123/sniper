"""Polynomial-time structural rank injection Av(321)^{+1} -> Av(231)^{+1}.
No external dependencies. Constants in the finite 231 grammar can be large.
Run this file to check all source permutations of lengths 0..7.
"""
from bisect import bisect_left
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations
from math import comb

@lru_cache(None)
def tableau_count(shape, counts):
    if counts == shape: return 1
    return sum(tableau_count(shape, nxt) for i in range(len(shape))
               if (nxt := inc(shape, counts, i)) is not None)

def inc(shape, counts, i):
    if counts[i] == shape[i] or (i and counts[i] == counts[i-1]): return None
    return counts[:i] + (counts[i]+1,) + counts[i+1:]

def row_rank(shape, w):
    c=(0,)*len(shape); rank=0
    for a in w:
        for i in range(a):
            v=inc(shape,c,i)
            if v is not None: rank+=tableau_count(shape,v)
        c=inc(shape,c,a)
        assert c is not None
    assert c==shape
    return rank
def row_unrank(shape, rank):
    c=(0,)*len(shape); w=[]
    assert 0<=rank<tableau_count(shape,c)
    while c!=shape:
        for i in range(len(shape)):
            v=inc(shape,c,i)
            if v is None:continue
            k=tableau_count(shape,v)
            if rank<k:
                c=v;w.append(i);break
            rank-=k
        else:raise AssertionError('bad rank')
    assert rank==0
    return tuple(w)

def rsk(p):
    P=[];Q=[]
    for t,x in enumerate(p,1):
        i=0
        while i<len(P):
            j=bisect_left(P[i],x)
            if j==len(P[i]):
                P[i].append(x);Q[i].append(t);break
            x,P[i][j]=P[i][j],x;i+=1
        else:P.append([x]);Q.append([t])
    def word(T):
        w=[0]*len(p)
        for i,row in enumerate(T):
            for k in row:w[k-1]=i
        return tuple(w)
    return tuple(map(len,P)),word(P),word(Q)

def inv_rsk(pw,qw):
    h=max(pw,default=-1)+1;P=[[] for _ in range(h)]
    for k,i in enumerate(pw,1):P[i].append(k)
    out=[]
    for i in reversed(qw):
        x=P[i].pop()
        for j in range(i-1,-1,-1):
            k=bisect_left(P[j],x)-1
            assert k>=0
            x,P[j][k]=P[j][k],x
        out.append(x)
    return tuple(reversed(out))

def shapes(n):
    return [(n-1-b,b,1) for b in range(1,(n-1)//2+1)]

def source_rank(shape,pw,qw):
    rank=0
    for sh in shapes(sum(shape)):
        k=tableau_count(sh,(0,0,0))
        if sh==shape:return rank+row_rank(sh,pw)*k+row_rank(sh,qw)
        rank+=k*k
    raise ValueError('not a source nonavoider')

def source_unrank(n,rank):
    for sh in shapes(n):
        k=tableau_count(sh,(0,0,0))
        if rank<k*k:return inv_rsk(row_unrank(sh,rank//k),row_unrank(sh,rank%k))
        rank-=k*k
    raise ValueError('outside source ranks')

def source_nonavoiders(n):
    return sum(tableau_count(sh,(0,0,0))**2 for sh in shapes(n))

def dyck_to_perm(w):
    if not w:return ()
    h=0
    for i,step in enumerate(w):
        h+=1 if step==0 else -1
        if h==0:break
    L=dyck_to_perm(w[1:i]);R=dyck_to_perm(w[i+1:])
    return L+(len(L)+len(R)+1,)+tuple(x+len(L) for x in R)

def perm_to_dyck(p):
    if not p:return ()
    i=p.index(len(p));L=p[:i];R=tuple(x-i for x in p[i+1:])
    assert set(L)==set(range(1,i+1))
    return (0,)+perm_to_dyck(L)+(1,)+perm_to_dyck(R)

# Colors are 4*i+j, and profiles are two integer presence bitsets (S,E).
COLORS=range(16);EMPTY=(0,0)
CX=tuple(c//4 for c in COLORS); CY=tuple(c%4 for c in COLORS)
@lru_cache(None)
def bits(s):return tuple(i for i in COLORS if s>>i&1)
def edge(c,d,inc):return 1<<(2*(16*c+d)+inc)
@lru_cache(None)
def merge(A,B,c):
    L,R=bits(A[0]),bits(B[0])
    if any(CX[l]>CX[c] or CY[l]>CY[c] for l in L):return None
    if any(CX[r]<CX[c] or CY[r]>CY[c] for r in R):return None
    if L and R and max(CY[l] for l in L)>min(CY[r] for r in R):return None
    E=A[1]|B[1]
    for l in L:
        E|=edge(l,c,1)
        for r in R:E|=edge(l,r,1)
    for r in R:E|=edge(c,r,0)
    return A[0]|B[0]|(1<<c),E

# A triple entry is (position key, value key, mark bit).
# Key coordinates are pairs so two unmarked entries in one cell can be ordered.
MARKS=tuple(((2*i,0),(2*v,0),1<<(i-1)) for i,v in enumerate((2,3,1),1))
FIRST=tuple(e[0] for e in MARKS)
def entry(c,pt=0,vt=0):return ((2*CX[c]+1,pt),(2*CY[c]+1,vt),0)
@lru_cache(None)
def accepting(P):
    S,E=P;common=7
    def hit(t):
        nonlocal common
        a,b,c=sorted(t)
        if c[1]<a[1]<b[1]:
            if (a[0],b[0],c[0])<FIRST:return False
            common&=a[2]|b[2]|c[2]
        return bool(common)
    for u in bits(S):
        for a,b in combinations(MARKS,2):
            if not hit((a,b,entry(u))):return False
    while E:
        b=E&-E;k=b.bit_length()-1;E-=b
        a,c=divmod(k//2,16);inc=k&1
        for m in MARKS:
            if not hit((m,entry(a,0,0 if inc else 1),entry(c,1,1 if inc else 0))):return False
    return bool(common)

# Size-indexed deterministic grammar. Only realizable profiles are stored.
G=[{EMPTY:1}];TRANS=[{}]
def extend(m):
    while len(G)<=m:
        n=len(G);counts=defaultdict(int);trans=defaultdict(list)
        for a in range(n):
            for A,na in G[a].items():
                for B,nb in G[n-1-a].items():
                    for c in COLORS:
                        P=merge(A,B,c)
                        if P is not None:
                            counts[P]+=na*nb;trans[P].append((c,a,A,B,na*nb))
        G.append(dict(counts));TRANS.append({P:tuple(sorted(t)) for P,t in trans.items()})

def choices(m,P):
    return TRANS[m][P]

def colored_unrank(m,P,rank):
    if not m:
        assert P==EMPTY and rank==0
        return None
    for c,a,A,B,k in choices(m,P):
        if rank<k:
            nr=G[m-1-a][B];L=colored_unrank(a,A,rank//nr);R=colored_unrank(m-1-a,B,rank%nr)
            return c,L,R
        rank-=k
    raise ValueError('outside profile ranks')

def colored_rank(T):
    if T is None:return 0,EMPTY,0
    c,L,R=T;a,A,rL=colored_rank(L);b,B,rR=colored_rank(R);m=a+b+1
    P=merge(A,B,c);rank=0
    assert P is not None
    for cc,aa,AA,BB,k in choices(m,P):
        if (cc,aa,AA,BB)==(c,a,A,B):return m,P,rank+rL*G[b][B]+rR
        rank+=k
    raise AssertionError('missing tree transition')

def reconstruct(T):
    def ids(T):
        if T is None:return [],[]
        c,L,R=T;ident=object();a,b=ids(L);d,e=ids(R);root=(ident,c)
        return a+[root]+d,b+e+[root]
    pos,val=ids(T)
    marks=[object() for _ in range(3)]
    def interleave(w,coord,ordered_marks):
        out=[];j=0
        for u,c in w:
            gap=coord[c]
            while j<gap:out.append(ordered_marks[j]);j+=1
            out.append(u)
        return out+ordered_marks[j:]
    pos=interleave(pos,CX,marks);val=interleave(val,CY,[marks[2],marks[0],marks[1]])
    vr={u:i for i,u in enumerate(val,1)}
    return tuple(vr[u] for u in pos)

def forbidden231(p):
    return [t for t in combinations(range(len(p)),3) if p[t[2]]<p[t[0]]<p[t[1]]]

def core_tree(p,marks):
    ms=sorted(p[i] for i in marks);u=[(p[i],4*bisect_left(marks,i)+bisect_left(ms,p[i])) for i in range(len(p)) if i not in marks]
    def go(a):
        if not a:return None
        i=max(range(len(a)),key=lambda i:a[i][0]);return a[i][1],go(a[:i]),go(a[i+1:])
    return go(u)

def target_nonavoiders(n):
    if n<3:return 0
    extend(n-3);return sum(k for P,k in G[n-3].items() if accepting(P))

@lru_cache(None)
def intervals(m):
    extend(m); starts=[];profiles=[];s=0
    for P in sorted(G[m]):
        if accepting(P):starts.append(s);profiles.append(P);s+=G[m][P]
    return starts,profiles,{P:a for a,P in zip(starts,profiles)},s

def target_unrank(n,rank):
    from bisect import bisect_right
    a,ps,_,T=intervals(n-3)
    if not 0<=rank<T:raise ValueError('outside target ranks')
    j=bisect_right(a,rank)-1
    return reconstruct(colored_unrank(n-3,ps[j],rank-a[j]))

def target_rank(p):
    E=forbidden231(p);assert E
    m=len(p)-3;extend(m)
    k,P,r=colored_rank(core_tree(p,E[0]));assert k==m and accepting(P)
    return r+intervals(m)[2][P]

def inject(p):
    sh,pw,qw=rsk(p)
    if len(sh)<=2:return dyck_to_perm(pw+tuple(1-s for s in reversed(qw)))
    assert len(sh)==3 and sh[2]==1
    return target_unrank(len(p),source_rank(sh,pw,qw))

def inverse(q):
    E=forbidden231(q)
    if not E:
        w=perm_to_dyck(q);n=len(q)
        return inv_rsk(w[:n],tuple(1-s for s in reversed(w[n:])))
    if not set(E[0]).intersection(*E):raise ValueError('not a target')
    return source_unrank(len(q),target_rank(q))

def test():
    for n in range(8):
        expected=set();src=set()
        for p in permutations(range(1,n+1)):
            E=forbidden231(p)
            if E and set(E[0]).intersection(*E):expected.add(p)
            sh,pw,qw=rsk(p)
            if len(sh)<=2 or (len(sh)==3 and sh[2]==1):src.add(p)
        T=target_nonavoiders(n);S=source_nonavoiders(n)
        assert T==len(expected)
        assert S+comb(2*n,n)//(n+1)==len(src)
        for r in range(T):
            q=target_unrank(n,r);assert q in expected and target_rank(q)==r
        images={inject(p) for p in src}
        assert len(images)==len(src)
        for p in src:assert inverse(inject(p))==p
        print(n,S,T,T-S,'profiles',len(G[n-3]) if n>=3 else 0,flush=True)
if __name__=='__main__':test()
