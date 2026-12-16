#!/usr/bin/env python3
"""Constructive bijection Av(14-2-3) <-> Av(2-14-3), Agent29.
Preserves length and right/left record count. No rank/unrank enumeration.
The auxiliary bijections are explained in bijective-forest-review-agent29.md.
"""
from dataclasses import dataclass
from functools import cached_property
from itertools import permutations
import sys

@dataclass(frozen=True)
class Tree:
    q: int
    kids: tuple = ()
    @cached_property
    def supply(self): return self.q + len(self.kids)
    @cached_property
    def demand(self): return self.q + (self.kids[0].demand if self.kids else 0)
    @cached_property
    def size(self): return 1 + sum(t.size for t in self.kids)
    def shift(self, j): return Tree(self.q+j, self.kids)


def forest_ok(a, fs):
    for t in fs:
        if t.q < 0 or t.demand > a: return False
        if not forest_ok(t.demand-t.q, t.kids): return False
        a=t.supply
    return True


def cap_after(a, fs): return fs[-1].supply if fs else a

# JP object (a, F, T), where F is a forest above a, len(F)>=demand(T).
# Image either ('L', F') (LJ, with F' above a+1, len(F')=supply(T))
# or ('P', U, F', T') (t P JP, U above a, F' above supply(U)).
# All maps preserve total weight |F|+|T|-1.
def jp_forward(a, fs, t):
    q=t.q; g=t.kids; prefix=fs[:q]; tail=fs[q:]
    assert len(prefix)==q and len(tail)>=(g[0].demand if g else 0)
    if not g:
        if not tail: return ('L', tuple(x.shift(1) for x in prefix))
        return ('P',fs[0],fs[1:],t)
    c=cap_after(a,prefix)
    obj=jp_forward(c,tail,g[0])
    if obj[0]=='L':
        return ('L',tuple(x.shift(1) for x in prefix)+(Tree(0,obj[1]),)+g[1:])
    _,u,h,v=obj
    seq=prefix+(u,)
    return ('P',seq[0],seq[1:]+h,Tree(q,(v,)+g[1:]))


def jp_backward(a, obj):
    if obj[0]=='L':
        h=obj[1]; b=len(h)
        q=next((i for i,x in enumerate(h) if x.q==0),b)
        prefix=tuple(x.shift(-1) for x in h[:q])
        if q==b: return prefix,Tree(q)
        c=cap_after(a,prefix)
        f,v=jp_backward(c,('L',h[q].kids))
        return prefix+f,Tree(q,(v,)+h[q+1:])
    _,u,h,v=obj; q=v.q; g=v.kids
    if not g: return (u,)+h,v
    seq=(u,)+h[:q]; prefix=seq[:q]; w=seq[q]
    c=cap_after(a,prefix)
    f,x=jp_backward(c,('P',w,h[q:],g[0]))
    return prefix+f,Tree(q,(x,)+g[1:])

# Cancel the common t P JP summand. Exact-demand JC objects map to LJ.
# Iteration terminates on finite fixed-input/output/weight fibers by injectivity.
def jc_forward(a, fs, t):
    assert len(fs)==t.demand
    while True:
        obj=jp_forward(a,fs,t)
        if obj[0]=='L': return obj[1]
        _,u,h,t=obj
        fs=(u,)+h


def jc_backward(a,h):
    obj=('L',h)
    while True:
        fs,t=jp_backward(a,obj)
        if len(fs)==t.demand: return fs,t
        assert len(fs)>t.demand
        obj=('P',fs[0],fs[1:],t)

# J -> (E + SJ) C, returning C-tree and a transition H.
# H=None is E (height 0 -> 0); otherwise H=(a, F), SJ with donor a,
# input len(F) and output a+1.
def j_forward(a,fs):
    if a==0: return Tree(0,fs),None
    h,t=jc_backward(a-1,fs)
    return t,(a-1,h)


def j_backward(t,h):
    if h is None:
        assert t.q==0 and t.demand==0
        return t.kids
    a,fs=h
    return jc_forward(a,fs,t)

# An M-step is None (bare decrement) or (P-tree, external donor capacity).
# A path is a tuple of M-steps with each step also costing one t.
def step_out(b,step):
    assert b>=1
    if step is None: return b-1
    t,a=step
    assert t.supply==b-1 and t.demand<=a
    return a+1


def path_out(b,path):
    for s in path: b=step_out(b,s)
    return b


def path_degree(path): return sum(1 if s is None else s[0].size for s in path)

# F S -> S F or t F H F: slide the initial +1 through the path.
def fs_forward(b,path):
    prefix=[]; c=b
    for i,step in enumerate(path):
        if step is None:
            if c==0: return ('H',tuple(prefix),None,path[i+1:])
            v=None
        else:
            t,a=step
            if t.q==0: return ('H',tuple(prefix),(a,t.kids),path[i+1:])
            v=(t.shift(-1),a-1)
        c=step_out(c,v); prefix.append(v)
    return ('S',tuple(prefix))


def fs_backward(b,obj):
    def lift(s): return None if s is None else (s[0].shift(1),s[1]+1)
    if obj[0]=='S': return tuple(lift(s) for s in obj[1])
    _,prefix,h,suffix=obj
    step=None if h is None else (Tree(0,h[1]),h[0])
    return tuple(lift(s) for s in prefix)+(step,)+suffix

# Exact-demand tree C -> decorated path F, and inverse. Induction on
# (size-1,supply); positive root-label reduction or split via t C H C.
def c_forward(t):
    b=t.supply
    if b==0: return ()
    if t.q>0: return fs_backward(b-1,('S',c_forward(t.shift(-1))))
    u=t.kids[0]
    v,h=j_forward(u.supply,t.kids[1:])
    return fs_backward(b-1,('H',c_forward(v),h,c_forward(u)))


def c_backward(b,path):
    if b==0:
        assert not path
        return Tree(0)
    obj=fs_forward(b-1,path)
    if obj[0]=='S': return c_backward(b-1,obj[1]).shift(1)
    _,prefix,h,suffix=obj
    v=c_backward(b-1,prefix)
    c=0 if h is None else h[0]+1
    u=c_backward(c,suffix)
    return Tree(0,(u,)+j_backward(v,h))

# Q object: ('D',j>=1) or ('U',tuple of k Q objects), representing
# (tL)^j or S^k Q^k. A Z is a tuple of k Q objects representing S^(k+1) Q^k.
def q_eval(a,q):
    tag,x=q
    if tag=='D':
        assert 1<=x<=a
        return a-x,x
    d=0
    for z in x:
        a,w=q_eval(a,z); d+=w
    return a+len(x),d


def z_eval(a,z):
    a,d=q_eval(a,('U',z)); return a+1,d


def k_eval(k):
    a=d=0
    for z in k:
        a,w=z_eval(a,z); d+=w
    return a,d


def q_split(q):
    """Q = Z^* U; return down-step count and chronological Z suffix."""
    zs=[]
    while q[0]=='U' and q[1]:
        qs=q[1]; zs.append(qs[1:]); q=qs[0]
    return (q[1] if q[0]=='D' else 0),tuple(reversed(zs))


def q_join(j,zs):
    q=('D',j) if j else ('U',())
    for z in zs: q=('U',(q,)+z)
    return q

# L K -> K M, and inverse, with QK calls on smaller t-degree when
# used under a reserved tL in QK. K is a tuple of Z objects.
def lk_forward(k):
    assert k
    z=k[-1]
    if not z: return k[:-1],None
    g,p=qk_forward(k[:-1],z[0])
    return g+(z[1:],),p


def lk_backward(k,m):
    if m is None: return k+((),)
    assert k
    g,q=qk_backward(k[:-1],m)
    return g+((q,)+k[-1],)


def qk_forward(k,q):
    b=len(k); j,zs=q_split(q); path=[]
    for _ in range(j):
        k,step=lk_forward(k); path.append(step)
    t=c_backward(b,tuple(path))
    assert t.demand==len(k)
    k=k+zs
    return k,(t,len(k))


def qk_backward(k,p):
    t,a=p; assert a==len(k) and t.demand<=a
    zs=k[t.demand:]; k=k[:t.demand]; path=c_forward(t)
    for step in reversed(path): k=lk_backward(k,step)
    assert len(k)==t.supply
    return k,q_join(len(path),zs)

# Maximum-insertion active-gap rules. A stack is ordered right to left.
def a_blocks(p):
    blocks=[]; block=[]
    for i,x in enumerate(p):
        gt=[v for v in p[i+1:] if v>x]
        if any(x<y for x,y in zip(gt,gt[1:])): continue
        block.append(i)
        if not gt: blocks.append(tuple(block)); block=[]
    assert not block
    return tuple(reversed(blocks))


def a_choices(p):
    blocks=a_blocks(p); r=len(blocks)
    yield len(p),r,0
    for m,block in enumerate(blocks,1):
        k=r-m
        gap=blocks[m][-1]+1 if m<r else 0
        yield gap,k,0
        for j,i in enumerate(block[:-1],1): yield i+1,k,j


def b_choices(p):
    records=[]; non=[]; best=0
    for i,x in enumerate(p):
        if x>best: records.append(i); best=x
        elif not any(x<b<c for b in p[:i] for c in p[i+1:]): non.append(i)
    yield 0,'R',0
    for j,i in enumerate(records,1): yield i+1,'R',j
    for j,i in enumerate(non,1): yield i+1,'N',j


def insert(p,gap): return p[:gap]+(len(p)+1,)+p[gap:]


def history(p):
    out=[]
    while p:
        i=p.index(len(p)); p=p[:i]+p[i+1:]; out.append(i)
    return reversed(out)


def a_to_forest(p):
    stack=(); cur=()
    for gap in history(p):
        _,k,q=next(c for c in a_choices(cur) if c[0]==gap)
        m=len(stack)-k
        stack=stack[:m]+(Tree(q,stack[m:]),)
        cur=insert(cur,gap)
    assert forest_ok(0,stack)
    return stack


def forest_to_a(fs):
    cur=()
    def visit(t):
        nonlocal cur
        for u in t.kids: visit(u)
        g,_,_=next(c for c in a_choices(cur) if c[1:]==(len(t.kids),t.q))
        cur=insert(cur,g)
    for t in fs: visit(t)
    return cur

# Plane history -> grammar (K wrapper, chronological Q list). Includes
# unique extra insertion to an all-record active label with s=0.
def b_to_d(p):
    k=(); qs=(); cur=()
    for gap in history(p):
        _,tag,j=next(c for c in b_choices(cur) if c[0]==gap)
        if not cur: assert (tag,j)==('R',0)
        elif tag=='N': qs=qs+(('D',j),)
        elif j==0: k=k+(qs,); qs=()
        else: qs=qs[:j-1]+(('U',qs[j-1:]),)
        cur=insert(cur,gap)
    # Append unique transition from B_n to label (r+1,0).
    if not cur: return (),()
    ns=[c for c in b_choices(cur) if c[1]=='N']
    qs=qs+((('D',ns[-1][2]) if ns else ('U',())),)
    return k,qs


def d_to_b(k,qs):
    moves=[]
    while k or qs:
        if qs:
            j=len(qs); tag,x=qs[-1]; qs=qs[:-1]
            if tag=='D': moves.append(('N',x))
            else: moves.append(('R',j)); qs=qs+x
        else: qs=k[-1]; k=k[:-1]; moves.append(('R',0))
    cur=(1,)
    for tag,j in reversed(moves):
        g,_,_=next(c for c in b_choices(cur) if c[1:]==(tag,j))
        cur=insert(cur,g)
    return tuple(x for x in cur if x<len(cur)) # delete the added maximum


def b_to_a(p):
    k,qs=b_to_d(p); fs=()
    for q in qs:
        k,(t,a)=qk_forward(k,q); fs=(t,)+fs
    assert not k and forest_ok(0,fs)
    return forest_to_a(fs)


def a_to_b(p):
    fs=a_to_forest(p); k=(); qs=()
    for t in fs:
        k,q=qk_backward(k,(t,len(k))); qs=(q,)+qs
    return d_to_b(k,qs)


def literal(p,which):
    n=len(p)
    if which=='A':
        return not any(p[i]<p[j]<p[k]<p[i+1] for i in range(n-1) for j in range(i+2,n) for k in range(j+1,n))
    return not any(p[i]<p[j]<p[k]<p[i+1] for i in range(n-1) for j in range(i) for k in range(i+2,n))


def records(p): return sum(x>max(p[:i],default=0) for i,x in enumerate(p))


def check(nmax=8):
    aa=[()]; bb=[()]
    for n in range(nmax+1):
        aa_set=set(aa); bb_set=set(bb)
        if n<=7:
            assert aa_set=={p for p in permutations(range(1,n+1)) if literal(p,'A')}
            assert bb_set=={p for p in permutations(range(1,n+1)) if literal(p,'B')}
        assert len(aa)==len(aa_set)==len(bb)==len(bb_set)
        for p in aa:
            q=a_to_b(p)
            assert q in bb_set and b_to_a(q)==p and records(p[::-1])==records(q),(p,q)
        for q in bb:
            p=b_to_a(q)
            assert p in aa_set and a_to_b(p)==q and records(p[::-1])==records(q),(p,q)
        print(n,len(aa),'both directions and record statistic PASS',flush=True)
        if n<nmax:
            aa=[insert(p,c[0]) for p in aa for c in a_choices(p)]
            bb=[insert(p,c[0]) for p in bb for c in b_choices(p)]

if __name__=='__main__': check(int(sys.argv[1]) if len(sys.argv)>1 else 8)
