#!/usr/bin/env python3
"""Connected all-pair late-activation obstructions; standard-library replay."""
from itertools import combinations

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def mask(xs):return sum(1<<v for v in set(xs))
def close(a,x,inert=0):
    while True:
        old=x
        for v in bits(x&~inert):
            white=a[v]&~x
            if white and white&(white-1)==0:x|=white
        if old==x:return x

def dom(a,s):
    x=mask(s)
    for v in s:x|=a[v]
    return close(a,x)

E=[(0,1),(0,3),(2,3),(2,7),(3,4),(4,5),(4,8),(5,6),(7,8),(7,12),(8,9),(9,10),(12,13)]
CORE_PORTS=(1,6,10,13)
PORT_NEIGHBORS=(0,5,9,12)
LOCAL_SEEDS=(0,2,7,12)

# Literal proof-table check, vertex 11 unused in the virtual gadget.
def gadget_table():
    a=[0]*14
    for u,v in E:a[u]|=1<<v;a[v]|=1<<u
    p=mask(CORE_PORTS);full=mask(v for v in range(14)if v!=11)
    assert close(a,mask(LOCAL_SEEDS),p)==full
    expect={0:0,1:0,2:-1,3:0,4:1,5:1,6:1,7:3,8:2,9:2,10:2,12:3,13:3}
    for z,label in expect.items():
        x=close(a,p|1<<z|a[z],p)
        seen=[i for i,v in enumerate(PORT_NEIGHBORS)if x>>v&1]
        assert seen==([]if label<0 else [label])
    # Good virtual l=1 and 13, witness deleting 7.  The two
    # bad-port predecessors each have a unique cross route to a seed.
    return len(expect)

def build(r):
    assert r>=1
    a=[0]*(60*r)
    def edge(u,v):
        assert u!=v and not(a[u]>>v&1)
        a[u]|=1<<v;a[v]|=1<<u
    def v(b,i,j):return 60*(b%r)+15*(i%4)+j
    for b in range(r):
        for i in range(4):
            for u,w in E:edge(v(b,i,u),v(b,i,w))
            edge(v(b,i,1),v(b,i+1,5));edge(v(b,i,13),v(b,i+1,9))
            edge(v(b,i,1),v(b,i,11));edge(v(b,i,13),v(b,i,14))
    S=[v(b,i,j)for b in range(r)for i in range(4)for j in LOCAL_SEEDS]
    P=[v(b,i,j)for b in range(r)for i in range(4)for j in (6,10,11,14)]
    D=[];groups=[];active=[];inactive=[]
    def new():a.append(0);return len(a)-1
    for p in P:
        d,x,y=new(),new(),new();D.append(d);edge(d,p);edge(d,x);edge(d,y)
    for b in range(r):
        for i in range(2):
            for bad,q in [(6,11),(10,14)]:
                x=new();p1,p2=v(b,i+1,bad),v(b,i+3,bad)
                edge(x,p1);edge(x,p2);inactive.append(x);groups.append((x,p1,p2))
                x=new();p1=v(b,i,q)
                # Rewire one active pair per block around a cycle.
                p2=v(b+1 if (i,bad)==(0,6) else b,i+2,q)
                edge(x,p1);edge(x,p2);active.append(x);groups.append((x,p1,p2))
    return a,S,P,D,active,inactive,groups

def run(r):
    a,S,P,D,A,I,groups=build(r);n=len(a);k=len(S);full=(1<<n)-1;sm=mask(S);cm=(1<<(60*r))-1;pm=mask(P)
    assert n==116*r and k==16*r and max(x.bit_count()for x in a)==3
    reached=1
    while True:
        old=reached
        for v in bits(old):reached|=a[v]
        if reached==old:break
    assert reached==full
    assert close(a,sm)==cm
    assert all(not(close(a,sm^(1<<s))>>s&1)for s in S)
    # All literal extensions outside S (including already-closure vertices).
    for z in range(n):
        if sm>>z&1:continue
        zz=sm|1<<z
        if cm>>z&1:assert close(a,zz^(1<<z))>>z&1;continue
        assert any(close(a,zz^(1<<s))>>s&1 for s in S),(r,z)
    # Explicit exchange route assignments:
    # p_B/p_C in receiver i use deleted 7 of preceding donor i-1;
    # q_L/q_R of donor i use 12/0, respectively, in receiver i+1.
    def witness(p):
        b,i,j=p//60,(p%60)//15,p%15
        if j in (6,10):return 60*b+15*((i-1)%4)+7
        return 60*b+15*((i+1)%4)+(12 if j==11 else 0)
    core=[x&cm for x in a[:60*r]]
    dels={s:close(core,sm^(1<<s),pm)for s in S}
    for _,p,q in groups:
        for u,w in [(p,q),(q,p)]:
            s=witness(w)
            assert not(dels[s]>>w&1) and dels[s]>>u&1 and core[u]&~dels[s]==0
            assert close(core,dels[s]|1<<w,pm)==cm
    base=dom(a,D+A);assert base&mask(I)==0
    assert base==full^mask([60*b+15*i+j for b in range(r)for i in range(4)for j in (0,2,3,4,5,7,8,9,12)]+I)
    one=0
    for z in range(n):
        x=close(a,base|1<<z|a[z]);nr=(x&mask(I)).bit_count();assert nr<=1,(r,z,nr);one+=nr
    # Each block has four inactive groups, all corresponding white vertices
    # lie in that block.  A seed cannot affect two blocks in the late state.
    for z in range(n):
        x=close(a,base|1<<z|a[z]);blocks={i//4 for i,v in enumerate(I)if x>>v&1};assert len(blocks)<=1
    # Explicit optimal PD set, even BEFORE the late state's active groups
    # are given for free.  This is the upper certificate; disjoint support
    # forts and independent late blocks are the analytic lower certificate.
    extras=[60*b+j for b in range(r)for j in (0,4)]
    assert dom(a,D+extras)==full
    # Verify disjoint fort neighborhoods for the strong supports.
    triples=[]
    for d in D:
        leaves=[u for u in bits(a[d])if a[u].bit_count()==1]
        assert len(leaves)==2
        fort=mask(leaves);assert all((a[u]&fort).bit_count()!=1 for u in range(n)if not(fort>>u&1))
        N=fort
        for u in leaves:N|=a[u]
        assert N==mask([d]+leaves);triples.append(N)
    assert sum(x.bit_count()for x in triples)==mask(v for x in triples for v in bits(x)).bit_count()
    print(f'PASS blocks={r} n={n} k={k} inactive_groups={len(I)} active_groups={len(A)} maximality_extensions={n-k} strict_witnesses={len(P)} single_seeds={n} activate_one={one} exact_gamma={k+len(extras)} late_opt={len(extras)}',flush=True)

if __name__=='__main__':
    print(f'PASS virtual_gadget_seed_table={gadget_table()}')
    for r in (1,2,3,4,5,8):run(r)
