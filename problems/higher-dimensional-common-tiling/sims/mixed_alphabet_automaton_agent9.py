#!/usr/bin/env python3
"""Exact finite-state test of the restricted mixed-alphabet ansatz in Q_k.
Usage: python mixed_alphabet_automaton_agent9.py m max_diameter k [state_cap] [min_diameter]
A cap hit is reported as unknown, never certified infeasible.
"""
import sys,collections,time,functools
m=int(sys.argv[1]);Lmax=int(sys.argv[2]);k=int(sys.argv[3])
cap=int(sys.argv[4]) if len(sys.argv)>4 else 200000
Lmin=int(sys.argv[5]) if len(sys.argv)>5 else 1
assert m>=2 and k>=4 and Lmax>=Lmin>=1

def even(T):
    while T:
        b=T&-T
        if not (T&(b<<1)):return False
        T^=3*b
    return True

def solve(G,L):
    # All origin masks G intersect (G-s1) intersect ... for supports of size <=k-1.
    depth={G:1};front=[G]
    for j in range(2,k):
        nxt=[]
        for A in front:
            for s in range(1,L+1):
                B=A&(G>>s)
                if B and B not in depth:depth[B]=j;nxt.append(B)
        front=nxt
    Asets=sorted(a for a,d in depth.items() if a!=G)
    tests=[a for a in Asets if depth[a]<=k-2]
    @functools.lru_cache(None)
    def diff(A):
        if not A:return 0
        a=A&-A
        return diff(A^a)|(G<<(L-(a.bit_length()-1)))
    @functools.lru_cache(None)
    def cls(A):
        # 0 empty; 1 keep; 2 force deletion of zero; -1 invalid
        if not A:return 0
        T=diff(A)
        if even(T):return 1
        if even(T^(1<<L)):return 2
        return -1
    @functools.lru_cache(None)
    def output(A):
        c=cls(A)
        if c<0:return -1
        if any(cls(A&a) not in (0,1) for a in tests):return -1
        v=int(c==1)
        for j,a in enumerate(Asets,1):v|=bool(A&a)<<j
        return v
    N=len(Asets)+1
    start=(0,)+(0,)*(m-1)
    def transitions(st):
        # Bit mask r[j-1] identifies all streams with current length residue j.
        mask,*r=st
        used=0
        for x in r:used|=x
        for b in (0,1):
            W=mask|(b<<L);O=output(W&G)
            if O<0 or (used&~O):continue
            yield (W>>1,O&~used,*r[:-1]),b
    todo=collections.deque();par={}
    for st,b in transitions(start):
        if b:todo.append(st);par[st]=(start,b)
    while todo:
        st=todo.popleft()
        for nxt,b in transitions(st):
            if nxt==start:
                w=[b]
                while st!=start:
                    st,b=par[st];w.append(b)
                w=w[::-1]
                F=[i for i,b in enumerate(w) if b]
                return F,len(par),N,False
            if nxt not in par:par[nxt]=(st,b);todo.append(nxt)
        if cap and len(par)>cap:return None,len(par),N,True
    return None,len(par),N,False

def gen(L):
    # Generate all even-run G with min=0 and max=L.
    def rec(pos,mask,run):
        if pos==L:
            if run%2==1:yield mask|(1<<L)
            return
        yield from rec(pos+1,mask|(1<<pos),run+1)
        if run%2==0:yield from rec(pos+1,mask,0)
    yield from rec(1,1,1)

def reflect(G,L):
    R=0
    for j in range(L+1):R|=((G>>j)&1)<<(L-j)
    return R

def exact_check(F,G,k,m):
    """Check actual quotient figure, not just automaton transitions."""
    import itertools
    G=set(G);F=set(F);B=set()
    for x in itertools.product(F,*[G]*(k-1)):
        y=tuple(t-x[-1] for t in x[:-1])
        if len(set(x[1:]))==1:
            s=x[0]-x[-1]
            A={a for a in G if a+s in F}
            T={a-b for a in G for b in A}
            if not even(sum(1<<(z+max(G)) for z in T)):continue
        B.add(y)
    assert B
    vs=[tuple(int(i==j) for i in range(k-1)) for j in range(k-1)]+[(1,)*(k-1)]
    for v,l in zip(vs,[m]+[2]*(k-1)):
        for p in B:
            if tuple(a-b for a,b in zip(p,v)) in B:continue
            q=p;n=0
            while q in B:n+=1;q=tuple(a+b for a,b in zip(q,v))
            assert n%l==0,(p,v,n)
    return len(B)

start=time.time();tot=0;limit=0;maxstates=0;maxn=0
for L in range(Lmin,Lmax+1):
    ct=0
    for G in gen(L):
        if G>reflect(G,L):continue
        F,ns,N,capped=solve(G,L);ct+=1;tot+=1
        maxstates=max(maxstates,ns);maxn=max(maxn,N);limit+=capped
        if F:
            gs=[j for j in range(L+1) if (G>>j)&1]
            print('FOUND',m,k,'G',gs,'F',F,'states',ns,'streams',N,flush=True)
            print('EXACT CHECK PASS',exact_check(F,gs,k,m),flush=True)
            sys.exit(0)
    print('L',L,'tested',ct,'total',tot,'maxstates',maxstates,'maxstreams',maxn,'caps',limit,'seconds',time.time()-start,flush=True)
if limit:
    print('UNKNOWN FOR CAPPED ALPHABETS',limit,flush=True)
    sys.exit(2)
print('NO SOLUTION IN SEARCHED ALPHABETS',flush=True)
