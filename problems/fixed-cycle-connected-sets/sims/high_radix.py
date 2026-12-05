"""Deterministic exact high-radix residual-cone compiler; no graph dependencies."""
from functools import lru_cache
from math import comb, factorial, isqrt
from pathlib import Path
from random import Random

RADIX = 507
TABLE = Path(__file__).with_name('radix507.txt')

def graph(n, mask):
    adj = [0]*n
    for k,(i,j) in enumerate((i,j) for i in range(n) for j in range(i+1,n)):
        if mask>>k&1:
            adj[i] |= 1<<j; adj[j] |= 1<<i
    return adj

def row(adj, root, allowed=None):
    n=len(adj); allowed=(1<<n)-1 if allowed is None else allowed
    dp=[[0]*n for _ in range(1<<n)]; dp[1<<root][root]=1
    p=[0]*n; directed_cycles=0
    for S in range(1<<n):
        if S&~allowed or not (S>>root&1): continue
        for v,d in enumerate(dp[S]):
            if not d: continue
            if v!=root:
                p[v]+=d
                if S.bit_count()>=3 and (adj[v]>>root&1): directed_cycles+=d
            nxt=adj[v]&allowed&~S
            while nxt:
                bit=nxt&-nxt; nxt-=bit; u=bit.bit_length()-1
                dp[S|bit][u]+=d
    return p,directed_cycles

def stats(adj,s=0,t=1):
    n=len(adj); rows=[row(adj,i)[0] for i in range(n)]
    assert all(rows[s][i]>0 for i in range(n) if i!=s)
    paths=sum(map(sum,rows)); assert paths%2==0
    cyc=sum(row(adj,i,((1<<n)-1)^((1<<i)-1))[1] for i in range(n)); assert cyc%2==0
    return rows[s][t],sum(rows[s]),sum(rows[t]),(paths+cyc)//2

@lru_cache(None)
def catalogue():
    data=TABLE.read_text().split(); assert len(data)==RADIX
    result=[]
    for r,code in enumerate(data):
        assert len(code)==10
        mask,t=int(code[:9],16),int(code[9],16); assert 0<mask<1<<36 and 1<=t<=8
        a,p,q,w=stats(graph(9,mask),0,t)
        assert a==RADIX and p%RADIX==r
        result.append((mask,t,p,q,w))
    return tuple(result)

def constants():
    cat=catalogue(); D=max(p for _,_,p,_,_ in cat)
    K=max(6, max((q+RADIX-2)//(RADIX-1) for _,_,_,q,_ in cat),max((w+p-1)//p for _,_,p,_,w in cat))
    return D,K

def digits(P):
    """Return inner-to-outer blocks, with exact cost and added vertex count.
    A block is ('digit',residue), ('triangle',d), or ('star',number of leaves).
    """
    assert P>=0
    cat=catalogue(); D,K=constants(); target=P; outer=[]
    while P>=D:
        r=P%RADIX; _,_,p,q,w=cat[r]; assert P>=p
        outer.append(('digit',r,p,q,w,RADIX,8)); P=(P-p)//RADIX
    while P>=4:
        d=P%2; outer.append(('triangle',d,4+d,4+2*d,7+5*d,2,2+d)); P=(P-4-d)//2
    rootP=P; W=P*(P+1)//2; n=P; blocks=[('star',P)]
    for kind,r,p,q,w,a,size in reversed(outer):
        W=W+w+q*P; P=p+a*P; n+=size; blocks.append((kind,r))
    assert P==target and W<=K*P
    return blocks,W,n

@lru_cache(None)
def clique(m):
    # P_m is sum of root-to-other simple paths. Cone of K_m is K_(m+1).
    a=sum(factorial(m-2)//factorial(m-2-k) for k in range(m-1))
    P=(m-1)*a
    W=sum(comb(m+1,j)*factorial(j-1)//2 for j in range(3,m+2))
    assert W<=m*P
    return P,W

BASE=1<<20
CLIQUES=tuple((m,clique(m)[1]) for m in range(2,10))

def compile_budget(e):
    assert e>=0; E=e; _,K=constants(); parts=[]; vertices=0
    while e>=BASE:
        m=2; S=isqrt(e)
        while clique(m+1)[0]<=S: m+=1
        A,W=clique(m); M=(K*e+A-1)//A
        if e<W+M+A: break
        T=(e-W-M)//A
        blocks,U,n=digits(T)
        cost=W+U+A*T; r=e-cost
        assert 0<=r<M+A and r<e
        parts.append(('glued',m,T,blocks,cost)); vertices+=m+n; e=r
    for m,w in reversed(CLIQUES):
        count,e=divmod(e,w)
        if count: parts.append(('clique',m,count,w)); vertices+=m*count
    assert e==0
    total=sum(x[4] if x[0]=='glued' else x[2]*x[3] for x in parts)
    assert total==E
    return parts,vertices

def test():
    cat=catalogue(); D,K=constants()
    print('RADIX',RADIX,'blocks',len(cat),'max_offset',D,'K',K,'min_P',min(x[2] for x in cat),'max_Pt',max(x[3] for x in cat),'max_W',max(x[4] for x in cat))
    rng=Random(61); ptests=list(range(10000)) + [rng.getrandbits(b) for b in range(1,1025)]
    for p in ptests: digits(p)
    tests=list(range(0,20001))+[BASE+i for i in range(-200,201)]
    for b in range(1,2049): tests.extend([(1<<b)-1,1<<b,(1<<b)+1,rng.getrandbits(b)])
    ratios=[]
    for e in tests:
        _,n=compile_budget(e)
        if e>0 and e.bit_length() in (128,256,512,1024,2048): ratios.append((e.bit_length(),n))
    print('PASS',len(ptests),'exact rooted targets;',len(tests),'exact cycle budgets')
    for b in (128,256,512,1024,2048):
        ns=[n for k,n in ratios if k==b]; print('bits',b,'vertex range',min(ns),max(ns))

if __name__=='__main__': test()

def certified_bounds():
    """Finite prefix of the explicit all-budget 2*bit_length(e)+210 proof."""
    D,K=constants(); assert D==6364 and K==13
    dmin=min(x[2] for x in catalogue()); assert dmin==2444
    smallmax=[]; v=0
    for p in range(D):
        v=max(v,digits(p)[2]); smallmax.append(v)
    assert smallmax[-1]==31
    @lru_cache(None)
    def dmax(u):
        if u<D:return smallmax[u]
        return max(smallmax[-1],8+dmax((u-dmin)//RADIX))
    basevals=[0]*BASE
    for e in range(1,BASE):
        m,w=next((m,w) for m,w in reversed(CLIQUES) if w<=e)
        basevals[e]=m+basevals[e-w]
    B=[0]*257
    for b in range(1,21): B[b]=max(basevals[:1<<b])
    for b in range(21,len(B)):
        U=(1<<b)-1; val=B[b-1]; m=2
        while clique(m+1)[0]**2<=1<<(b-1):m+=1
        while clique(m)[0]**2<=U:
            A,W=clique(m);lo=max(1<<(b-1),A*A);hi=min(U,clique(m+1)[0]**2-1)
            if lo<=hi:
                M=(K*hi+A-1)//A;T=(hi-W-M)//A;r=M+A-1
                assert T>=0 and r.bit_length()<b
                val=max(val,m+dmax(T)+B[r.bit_length()])
            m+=1
        B[b]=val
    assert max(v-2*b for b,v in enumerate(B))==210
    print('PASS explicit bound through 256 bits; max excess 210; B[32,64,128,256]=', [B[b] for b in (32,64,128,256)])

if __name__=='__main__': certified_bounds()
