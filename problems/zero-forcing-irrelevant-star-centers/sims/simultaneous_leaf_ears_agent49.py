#!/usr/bin/env python3
"""Independent exact diagnostics for simultaneous-leaf and long-ear theorems."""
from random import Random

def add_edge(a,u,v):
    a[u] |= 1<<v
    a[v] |= 1<<u

def gen(n,p,rng):
    a=[0]*n
    for i in range(n):
        for j in range(i):
            if rng.random()<p:add_edge(a,i,j)
    return a

def close(adj,B,record=False):
    fs=[]
    while True:
        old=B
        for i,neighbors in enumerate(adj):
            if B>>i&1:
                x=neighbors&~B
                if x and x&(x-1)==0:
                    B|=x
                    if record:fs.append((i,x.bit_length()-1))
        if old==B:return (B,fs) if record else B

def minimal_zfs(adj,S):
    allv=(1<<len(adj))-1
    assert close(adj,S)==allv
    for i in range(len(adj)):
        if S>>i&1 and close(adj,S^(1<<i))==allv:S^=1<<i
    return S

def leaf_witness(adj,l):
    n=len(adj);allv=(1<<n)-1;bit=1<<l
    assert adj[l].bit_count()<=1
    S=minimal_zfs(adj,allv)
    while not S&bit:
        C,fs=close(adj,S,True)
        assert C==allv
        R=allv
        for u,v in fs:R&=~(1<<u)
        assert R&bit and R.bit_count()==S.bit_count() and close(adj,R)==allv
        new=minimal_zfs(adj,R)
        assert new&bit or new.bit_count()<S.bit_count()
        S=new
    E=allv^close(adj,S^bit)
    assert E&bit and close(adj,(allv^E)|bit)==allv
    return E

def induced(adj,Q):
    vs=[v for v in range(len(adj)) if Q>>v&1]
    sub=[sum(1<<i for i,u in enumerate(vs) if adj[v]>>u&1) for v in vs]
    return sub,vs

def is_fort(adj,F):
    return bool(F) and all(F>>v&1 or (adj[v]&F).bit_count()!=1 for v in range(len(adj)))

def simultaneous(adj,leaves):
    allv=(1<<len(adj))-1;F=0;L=0
    for l in leaves:
        bit=1<<l
        assert adj[l].bit_count()<=1
        L|=bit
        if F&bit:continue
        if not adj[l]:
            F|=bit
        else:
            assert not (F&adj[l])
            r=adj[l].bit_length()-1
            if (adj[r]&F).bit_count()>=2:F|=bit
            else:
                assert not(adj[r]&F)
                Q=sum(1<<v for v in range(len(adj)) if not ((F>>v&1) or (adj[v]&F)))
                sub,vs=induced(adj,Q)
                E=leaf_witness(sub,vs.index(l))
                F|=sum(1<<v for i,v in enumerate(vs) if E>>i&1)
        assert is_fort(adj,F)
        assert close(adj,(allv^F)|L)==allv
    return F

def pendants(core,roots):
    a=core.copy()+[0]*len(roots)
    for i,r in enumerate(roots,len(core)):add_edge(a,r,i)
    return a

def add_path(core,u,v,L):
    n=len(core);a=core.copy()+[0]*(L-1)
    seq=[u]+list(range(n,n+L-1))+[v]
    for x,y in zip(seq,seq[1:]):add_edge(a,x,y)
    return a,seq

def minimal_subfort(adj,F):
    n=len(adj);allv=(1<<n)-1
    assert is_fort(adj,F)
    B=allv^F
    for i in range(n):
        if not B>>i&1 and close(adj,B|(1<<i))!=allv:B|=1<<i
    E=allv^B
    assert is_fort(adj,E) and E&F==E
    assert all(close(adj,B|(1<<i))==allv for i in range(n) if E>>i&1)
    return E

def lock_witness(core,u,v,L,i):
    a,seq=add_path(core,u,v,L);n=len(core)
    j=pendants(core,[u,v])
    F=simultaneous(j,[n,n+1])
    W=F&((1<<n)-1)
    k=next(k for k in (i-1,i+1) if 2<=k<=L-2)
    X=W|sum(1<<seq[t] for t in range(1,L) if t!=k)
    assert is_fort(a,X)
    E=minimal_subfort(a,X)
    assert E>>seq[i]&1
    return E

def mf(adj):
    n=len(adj);out=[]
    for F in range(1,1<<n):
        if any(F&g==g for g in out):continue
        if is_fort(adj,F):out.append(F)
    return out

def union(a,b):
    return a.copy()+[x<<len(a) for x in b]

def cycle(k):
    a=[0]*k
    for v in range(k):add_edge(a,v,(v+1)%k)
    return a

def dumbbell(k=3):
    a=union(cycle(k),cycle(k))
    a.append(0);add_edge(a,0,2*k);add_edge(a,k,2*k)
    return a,2*k

def main():
    r=Random(138749)
    counts={"leaf_extensions":0,"path_witnesses":0,"shortening":0,"loop_shortening":0}
    for n in range(1,16):
        for k in range(100):
            a=gen(n,r.random(),r)
            roots=[r.randrange(n) for _ in range(r.randint(1,min(7,n+2)))]
            j=pendants(a,roots)
            leaves=list(range(n,len(j)))
            f=simultaneous(j,leaves)
            assert all(f>>l&1 for l in leaves)
            counts["leaf_extensions"]+=1
            if n>=2:
                u,v=r.sample(range(n),2)
                L=r.randint(5,14)
                for i in range(1,L):
                    lock_witness(a,u,v,L,i)
                    counts["path_witnesses"]+=1
    for n in range(2,7):
        for k in range(25):
            a=gen(n,r.random(),r);u,v=r.sample(range(n),2)
            p=sum(not (f&((1<<u)|(1<<v))) for f in mf(a))
            vals={}
            for L in range(2,8):
                b,seq=add_path(a,u,v,L)
                vals[L]=len(mf(b))-p
                assert vals[L]>=1
            for L in range(2,5):assert vals[L+3]==vals[L+1]+vals[L]
            for L in range(3,6):assert vals[L+2]>=vals[L]+1
            counts["shortening"]+=1
    for n in range(1,6):
        for k in range(25):
            a=gen(n,r.random(),r);u=r.randrange(n)
            p=sum(not (f>>u&1) for f in mf(a))
            vals={}
            for L in range(3,8):
                b,seq=add_path(a,u,u,L)
                vals[L]=len(mf(b))-p
                assert vals[L]>=1
            for L in range(3,5):assert vals[L+3]==vals[L+1]+vals[L]
            for L in range(3,6):assert vals[L+2]>=vals[L]+1
            counts["loop_shortening"]+=1
    c=cycle(3);d,q=dumbbell()
    sharp=[]
    for ca,u,cb,v,L,expected in [(c,0,c,0,2,[False]),(c,0,d,q,3,[False,True]),(d,q,c,0,3,[True,False]),(d,q,d,q,4,[True,False,True])]:
        h=union(ca,cb);a,s=add_path(h,u,len(ca)+v,L)
        rel=0
        for f in mf(a):rel|=f
        got=[bool(rel>>s[i]&1) for i in range(1,L)]
        assert got==expected,(L,got,expected)
        sharp.append((L,len(a),got))
    a,s=add_path(d,q,q,4);rel=0
    for f in mf(a):rel|=f
    assert [bool(rel>>s[i]&1) for i in range(1,4)]==[True,False,True]
    print("PASS",counts,sharp,"closed length 4 sharp")

if __name__=="__main__":main()
