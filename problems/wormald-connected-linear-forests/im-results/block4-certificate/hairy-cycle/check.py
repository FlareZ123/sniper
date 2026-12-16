"""Exact antichain certificate for bare cycles with pendant bare leaves.

Run with Python 3. No external dependencies. Every accepted state represents
an actual coloring; antichain closure handles arbitrary cycle lengths.
"""
from functools import lru_cache
from collections import deque, defaultdict
from itertools import product
Z=(0,0,0); B=(-1,0,-1); C=(-1,-1,0); W=(-1,0,0)
def add(*v):return tuple(map(sum,zip(*v)))
def neg(v):return tuple(-x for x in v)
def sg(c,v):return neg(v) if c else v
Q={(1,1):Z,(1,2):Z,(2,0):(-1,-1,-1),(2,1):B,(3,0):(-2,-1,-1),(3,1):(-2,-1,-1),(4,0):(-3,-1,-2),(5,0):(-4,-2,-2)}
# Leaf with red pending parent edge: two blue long ends, or one of each.
# The (0,1) virtual child is one long fragment, not a bare vertex.
letters=( ((0,1,*Z),), ((1,0,*Z),(1,1,*Z)) )
M=3
initial=tuple((c,c,0,0,0,0,*Z) for c in range(2))
def trans(st,ch):
    c0,c,f,g,n,a,*d=st;d=tuple(d);u,v,*e=ch;e=tuple(e)
    out=[]
    cl=Q.get((u+1,v))
    if cl is not None and n+1+2*a<=4:
        x=add(d,sg(1-c,add(e,cl)))
        if max(map(abs,x))<=M:out.append((c0,c,f,g,n+1,a,*x))
    for s in (c,1-c):
        old=(n+1+(u if s==c else 0),a+(v if s==c else 0))
        new=(1+(u if s!=c else 0),v if s!=c else 0)
        if new[0]+2*new[1]>4:continue
        x=add(d,sg(s,e))
        if f==0:
            if old[0]+2*old[1]>4:continue
            first=old
        else:
            if old not in Q:continue
            first=(f,g);x=add(x,sg(c,Q[old]))
        if max(map(abs,x))<=M:out.append((c0,1-c,*first,*new,*x))
    return out

def close(st):
    c0,c,f,g,n,a,*d=st;d=tuple(d)
    if f==0 or c0==c==0:return None
    if c0==c==1:bl=(f+n+1,g+a);red=(1,0)
    elif c0==0:bl=(n+1,a);red=(f+1,g)
    else:bl=(f+1,g);red=(n+1,a)
    if bl not in Q:return None
    return (*red,*add(d,neg(Q[bl])))

def root_charges(st):
    res=[set(),set()]
    cl=close(st)
    if cl is None:return res
    n,a,*d=cl;d=tuple(d)
    # Specified long incidence at a cycle vertex: close its red open path.
    if (n,a+1) in Q:res[0].add(add(d,Q[n,a+1]))
    # Specified red long incidence at pendant leaf: r>=1 red long ends.
    for c in (0,1):
        for r in (1,2):
            if not (1<=r+(c==0)<=2 and 1<=2-r+(c==1)<=2):continue
            red=(1+(n if c==0 else 0),r+(a if c==0 else 0));blue=(1+(n if c==1 else 0),2-r+(a if c==1 else 0))
            if red in Q and blue in Q:res[1].add(add(sg(c,d),Q[red],neg(Q[blue])))
    return res

def bits(b):
    while b:
        x=b&-b; b-=x;yield x.bit_length()-1

def main():
    states=[];index={}
    def ident(s):
        if s not in index:index[s]=len(states);states.append(s)
        return index[s]
    initial_bits=sum(1<<ident(s) for s in initial)
    transitions=[]; masks=[]
    i=0
    targets=[Z,W,neg(W),B,neg(B),C,neg(C)]
    while i<len(states):
        st=states[i]
        transitions.append(tuple(sum(1<<j for j in {ident(t) for ch in letter for t in trans(st,ch)}) for letter in letters))
        masks.append(tuple(sum(1<<j for j,t in enumerate(targets) if t in charges) for charges in root_charges(st)))
        i+=1
    print('Automaton states',len(states),flush=True)
    @lru_cache(None)
    def step(bs,l):
        v=0
        for i in bits(bs):v|=transitions[i][l]
        return v
    def mask(bs,root):
        v=0
        for i in bits(bs):v|=masks[i][root]
        return v
    # Small cycles: exhaust each possible placement around the specified root.
    small=0
    for length in (2,3):
        for word in product((0,1),repeat=length):
            bs=initial_bits
            for letter in word:bs=step(bs,letter)
            for root in (0,1):
                leaves=sum(word)+root; cycle=length+1
                if leaves==0 or (cycle,leaves)==(4,1):continue
                wanted=1 if (cycle+leaves)%2==0 else 24 if cycle==3 else 6
                assert mask(bs,root)&wanted==wanted,('small',word,root,mask(bs,root),wanted)
                small+=1
    print('Small rooted words',small,flush=True)
    # group: processed vertex count capped at 4, parity of # zero letters, has leaf
    anti=defaultdict(list);q=deque();processed=0;inserted=0
    def insert(key,bs,word):
        nonlocal inserted
        A=anti[key]
        if any(a&bs==a for a in A):return
        A[:]=[a for a in A if a&bs!=bs];A.append(bs);q.append((key,bs,word));inserted+=1
    def check(key,bs,word):
        k,p,h=key
        if k<4:return
        if h:
            wanted=1 if p else 6 # cycle-root total order parity = 1+p
            assert mask(bs,0)&wanted==wanted,('cycle-root',word,key,mask(bs,0),wanted)
        wanted=6 if p else 1 # leaf-root total order parity = p
        assert mask(bs,1)&wanted==wanted,('leaf-root',word,key,mask(bs,1),wanted)
    insert((0,0,False),initial_bits,'')
    while q:
        key,bs,word=q.popleft()
        if bs not in anti[key]:continue
        processed+=1;check(key,bs,word)
        k,p,h=key
        for l in (0,1):insert((min(4,k+1),p^(l==0),h or l==1),step(bs,l),word+str(l))
        if processed%100==0:print('processed',processed,'inserted',inserted,'anti',sum(map(len,anti.values())),'queue',len(q),flush=True)
    # Directly check closure of final antichains and all final targets.
    count=0
    for key,A in list(anti.items()):
        k,p,h=key
        for bs in A:
            check(key,bs,'final antichain')
            for l in (0,1):
                t=(min(4,k+1),p^(l==0),h or l==1);v=step(bs,l)
                assert any(a&v==a for a in anti[t]);count+=1
    assert any(a&initial_bits==a for a in anti[(0,0,False)])
    print('CLOSED', 'processed',processed,'inserted',inserted,'retained',sum(map(len,anti.values())),'closure checks',count,'groups',[(k,len(v)) for k,v in sorted(anti.items())],flush=True)
if __name__=='__main__':main()
