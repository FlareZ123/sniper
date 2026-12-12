#!/usr/bin/env python3
"""Exact digit-pipeline reference and finite-horizon cycle-minimum automaton.

No third-party dependencies. All strings are most-significant digit first.
`check` verifies the 70-step length obstruction and the 58-step numerical one.
`fixed T` performs the exact fixed-horizon weighted carry-graph test (small T).
`all T` and `numeric T` construct the exact bounded-death automata (small T).
"""
from collections import deque
from heapq import heappop, heappush
import sys

P = '67498699947997919916796671866874'
A = '71215617179374'
B = '2'
GAINS = [1,1,1,2,2,2,2,3,2,2,3,3,2,2,2,2,2,3,3,3,3,3,3,4,4,3,3,4,3,3,4,3,3,4,4,3,4,4,4,4,5,5,5,6,5,5,5,4,3,2,3,3,3,3,2,2,3,1,0,1,0,0,0,1,1,0,1,1,0,0,-1]

def step(word):
    out = []
    c = 0
    for d in reversed(word):
        y = 2*int(d)+c
        c, a = divmod(y,10)
        if a:
            out.append(str(a))
    if c:
        out.append('1')
    return ''.join(reversed(out))

def bulk(word):
    return ''.join(str((2*int(d)+(word[(i+1)%len(word)] >= '5'))%10)
                   for i,d in enumerate(word))

def transition(c, digit, T, start=0):
    """Feed one digit at layer start; out[t] is its output at time t+1."""
    out = [0]*T
    for t in range(start,T):
        if not digit:
            break
        y = 2*digit+((c>>t)&1)
        c = (c & ~(1<<t)) | ((digit>=5)<<t)
        digit = y%10
        out[t] = digit
    return c, tuple(out)

def flush(c,T):
    """Birth outputs at each horizon in right-to-left stream order."""
    out = [[] for _ in range(T)]
    for t in range(T):
        if (c>>t)&1:
            out[t].append(1)
            c, digits = transition(c,1,T,t+1)
            for j in range(t+1,T):
                if digits[j]:
                    out[j].append(digits[j])
    return tuple(tuple(s) for s in out)

def pipeline(word,T):
    c = 0
    out = [[] for _ in range(T)]
    for d in reversed(word):
        c, ds = transition(c,int(d),T)
        for t,x in enumerate(ds):
            if x:
                out[t].append(x)
    for t,xs in enumerate(flush(c,T)):
        out[t].extend(xs)
    return [''.join(map(str,reversed(xs))) for xs in out]

def check():
    # The periodic bulk is closed on its own finite orbit, with no zeros.
    seen = set()
    p = P
    while p not in seen:
        assert '0' not in p
        seen.add(p)
        p = bulk(p)
    assert p == P
    # The proof in the manuscript gives independence of repetition count
    # whenever len(P)*repetitions > horizon. Here 3*32 > 71.
    for repetitions in (3,4,8):
        w = A+P*repetitions+B
        v = w
        outputs = pipeline(w,len(GAINS))
        for i,g in enumerate(GAINS):
            v = step(v)
            assert v == outputs[i]
            assert len(v)-len(w) == g
            if i<58:
                assert len(v)>len(w)
        assert min(GAINS[:70])>=0 and GAINS[70]<0
    # Check actual digit outputs, not only lengths, on arbitrary small words.
    from itertools import product
    for n in range(1,5):
        for ds in product('123456789',repeat=n):
            w=''.join(ds);v=w
            for u in pipeline(w,8):
                v=step(v);assert v==u
    print('PASS periodic orbit',len(seen),'length nondecrease through 70, strict increase through 58')

def fixed(T):
    """All 2^T carry states; cost 1 iff original tag dies by T."""
    assert 1<=T<=20
    n=1<<T
    f=[[] for _ in range(n)];rev=[[] for _ in range(n)]
    B=[len(flush(c,T)[-1]) for c in range(n)];M=max(B)
    for c in range(n):
        for d in range(1,10):
            v,out=transition(c,d,T);w=int(out[-1]==0)
            f[c].append((v,w));rev[v].append((c,w))
    inf=10**9
    def dist(graph,initial):
        a=[inf]*n;q=[]
        for v,w in initial:
            if w<a[v]:a[v]=w;heappush(q,(w,v))
        while q:
            d,v=heappop(q)
            if d!=a[v]:continue
            for u,w in graph[v]:
                if d+w<a[u]:a[u]=d+w;heappush(q,(d+w,u))
        return a
    initial=[]
    for d in (2,4,6,8):
        v,out=transition(0,d,T);initial.append((v,int(out[-1]==0)))
    a=dist(f,initial);b=dist(rev,((v,M-B[v]) for v in range(n)))
    good=[a[v]+b[v]<=M for v in range(n)]
    indeg=[0]*n
    for v in range(n):
        if good[v]:
            for u,w in f[v]:
                if not w and good[u]:indeg[u]+=1
    q=deque(v for v in range(n) if good[v] and not indeg[v]);removed=0
    while q:
        v=q.popleft();removed+=1
        for u,w in f[v]:
            if not w and good[u]:
                indeg[u]-=1
                if not indeg[u]:q.append(u)
    count=sum(good);unbounded=removed<count
    print('T',T,'states',n,'viable',count,'zero-cycle',unbounded,
          'length bound',None if unbounded else (M+1)*count)

def all_times(T,numeric):
    """Exact finite automaton: length/numerical nondecrease at all t<=T.

    The queue at each horizon contains unpaired original input digits.
    Its length equals the number of original tags dead by that horizon.
    Numeric=False stores only these lengths, reducing state space.
    """
    assert T>=1
    limits=tuple((t+3)//3 for t in range(T))
    start=(0,tuple(() for _ in range(T)),(0,)*T) if numeric else (0,(0,)*T)
    def move(s,d):
        c,out=transition(s[0],d,T)
        if not numeric:
            D=tuple(x+int(y==0) for x,y in zip(s[1],out))
            if any(x>b for x,b in zip(D,limits)):return None
            return c,D
        qs=[];ss=[]
        for t,y in enumerate(out):
            q=s[1][t]+(d,);sgn=s[2][t]
            if y:
                x=q[0];q=q[1:]
                if x!=y:sgn=1 if y>x else -1
            if len(q)>limits[t]:return None
            qs.append(q);ss.append(sgn)
        return c,tuple(qs),tuple(ss)
    def accepting(s):
        births=flush(s[0],T)
        if not numeric:
            return all(d<=len(z) for d,z in zip(s[1],births))
        for t,z in enumerate(births):
            q=s[1][t];sgn=s[2][t]
            if len(z)<len(q):return False
            if len(z)>len(q):continue
            for x,y in zip(q,z):
                if x!=y:sgn=1 if y>x else -1
            if sgn<0:return False
        return True
    states=[];idx={};edges=[];rev=[];accept=[]
    def get(s):
        if s in idx:return idx[s]
        v=len(states);idx[s]=v;states.append(s);edges.append([]);rev.append([])
        if accepting(s):accept.append(v)
        return v
    roots=set(get(move(start,d)) for d in (2,4,6,8))
    for v,s in enumerate(states):
        for d in range(1,10):
            t=move(s,d)
            if t is not None:
                u=get(t);edges[v].append(u);rev[u].append(v)
    live=set(accept);q=deque(accept)
    while q:
        v=q.popleft()
        for u in rev[v]:
            if u not in live:live.add(u);q.append(u)
    indeg={v:0 for v in live}
    for v in live:
        for u in edges[v]:
            if u in live:indeg[u]+=1
    q=deque(v for v in live if indeg[v]==0);removed=0
    while q:
        v=q.popleft();removed+=1
        for u in edges[v]:
            if u in live:
                indeg[u]-=1
                if not indeg[u]:q.append(u)
    print('T',T,'numeric',numeric,'reachable',len(states),'accepting',len(accept),
          'productive',len(live),'unbounded',removed<len(live),
          'length bound',None if removed<len(live) else len(live))

if __name__=='__main__':
    mode=sys.argv[1] if len(sys.argv)>1 else 'check'
    if mode=='check':check()
    elif mode=='fixed':fixed(int(sys.argv[2]))
    elif mode in ('all','numeric'):all_times(int(sys.argv[2]),mode=='numeric')
    else:raise SystemExit('check | fixed T | all T | numeric T')
