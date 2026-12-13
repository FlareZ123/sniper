"""Exact finite residue certificates for minimum nonsingleton three-cuts.
Usage: python ThreeCut101.py [closure|triangle|matching|all]
Masks enumerate even-total Z4^k tuples in little-endian base four.
"""
from itertools import product, combinations
from collections import deque
from functools import lru_cache
import sys

def enc(a): return sum(x << (2*i) for i,x in enumerate(a))
def dec(a,k): return tuple((a>>(2*i))&3 for i in range(k))
def bits(m):
    while m:
        b=m&-m;yield b.bit_length()-1;m^=b

@lru_cache(None)
def space(k):
    E=[x for x in range(4**k) if sum(dec(x,k))%2==0]
    ix={x:i for i,x in enumerate(E)}
    tab=[[ix[enc(tuple((x+y)%4 for x,y in zip(dec(a,k),dec(b,k))))] for b in E] for a in E]
    @lru_cache(None)
    def add(a,b):
        out=0
        for i in bits(a):
            for j in bits(b):out|=1<<tab[i][j]
        return out
    return E,ix,add

@lru_cache(None)
def groups(k,minimum):
    E,ix,add=space(k);G=[]
    for n in product(range(6),repeat=k):
        s=sum(n)
        if s<2 or (minimum and s==3 and n!=(1,1,1)):continue
        for p in (0,1):
            ref=[0]*k
            if p:ref[next(i for i,v in enumerate(n) if v)]=1
            g=0
            for a in product(*(range(min(t,3)+1) for t in n)):
                if sum(a)%2==p:g|=1<<ix[enc(tuple((x-y)%4 for x,y in zip(a,ref)))]
            G.append((n,p,g))
    return G

@lru_cache(None)
def closure(k,minimum,parity):
    E,ix,add=space(k);full=(1<<len(E))-1
    G={(g,tuple(min(2,t,sum(n)-t) for t in n),sum((t%2)<<i for i,t in enumerate(n)),sum(n)>=3,sum(n)>=4) for n,p,g in groups(k,minimum)}
    st=(1,(0,)*k,0,False,False);Q=deque([st]);seen={st};out=set();rich=set();big=set()
    while Q:
        m,c,p,h,j=Q.popleft()
        if min(c)>=2 and p==parity:
            out.add(m)
            if h:rich.add(m)
            if j:big.add(m)
        for g,d,q,h2,j2 in G:
            mm=add(m,g)
            if mm==full:continue
            v=(mm,tuple(min(2,x+y) for x,y in zip(c,d)),p^q,h or h2,j or j2)
            if v not in seen:seen.add(v);Q.append(v)
    print('closure',k,minimum,'groups',len(G),'states',len(seen),'terminal',len(out),len(rich),len(big),flush=True)
    return out|{full},rich|{full},big|{full}

def geometry(k,deg,minimum,target):
    E,ix,add=space(k);pairs=list(combinations(range(k),2));flags=[sum(1<<j for j,(a,b) in enumerate(pairs) if i in (a,b)) for i in range(k)]
    G=set()
    for n,p,g in groups(k,minimum):
        if g&~target:continue
        s=sum(n);rich=s>=3
        G.add((g,tuple(min(3,t,s-t) for t in n),sum((t%2)<<i for i,t in enumerate(n)),rich,
            sum((rich and 2*t>=s)<<i for i,t in enumerate(n)),tuple(min(3,t) if rich else 0 for t in n),
            sum((s==2 and p==0 and n[a]==n[b]==1)<<i for i,(a,b) in enumerate(pairs))))
    st=(1,(0,)*k,0,False,0,(0,)*k,0);Q=deque([st]);seen={st};count=0
    parity=sum(((1-d)%2)<<i for i,d in enumerate(deg))
    while Q:
        m,c,p,h,b,a,e=Q.popleft()
        if m==target and min(c)>=2 and p==parity and h and all(a[i]+(e&flags[i]).bit_count()+deg[i]>=3 for i in range(k)) and (not minimum or all(not(c[i]==2 and deg[i]==1 and b>>i&1) for i in range(k))):count+=1
        for g,d,q,j,b2,a2,e2 in G:
            mm=add(m,g)
            if mm&~target:continue
            v=(mm,tuple(min(3,x+y) for x,y in zip(c,d)),p^q,h or j,b|b2,tuple(min(3,x+y) for x,y in zip(a,a2)),e|e2)
            if v not in seen:seen.add(v);Q.append(v)
    return count

def reconstruct(target,minimum):
    E,ix,add=space(3)
    assert [i for i in range(32) if add(target,1<<i)==target]==[0]
    allowed=[(n,p,g) for n,p,g in groups(3,minimum) if not g&~target]
    assert all(sum(n)==2 and max(n)==2 and p==1 for n,p,g in allowed if g==1)
    A=[(n,p,g) for n,p,g in allowed if g!=1];sol=[]
    def dfs(start,m,c,q,rich,seq):
        if m==target:
            if min(c)>=2 and q==(0,0,0) and rich:sol.append(seq)
            return
        for i in range(start,len(A)):
            n,p,g=A[i];mm=add(m,g)
            if mm==m or mm&~target:continue
            dfs(i,mm,tuple(a+min(b,sum(n)-b) for a,b in zip(c,n)),tuple((a+b)%2 for a,b in zip(q,n)),rich or sum(n)>=3,seq+[(n,p)])
    dfs(0,1,(0,0,0),(0,0,0),False,[])
    return sol

def reverse_star():
    E,_,_=space(3);M,rich,_=closure(3,True,0)
    def hi(m,p):
        h=set()
        for i in bits(m):
            z=dec(E[i],3);v=sum((((a+(((p>>j)&1)^(a&1)))%4)>>1)<<j for j,a in enumerate(z))
            h.add(min(v,v^7))
        return h
    bad={m for m in M if any(len(hi(m,p))<4 for p in range(8))}
    assert bad=={0x424905,0x824a09,0x142509,0x181605} and not bad&rich
    C=[(x+y+a,x+z+b,y+z+c) for x,y,z,a,b,c in product(range(2),repeat=6)]
    for t in product(range(8),repeat=3):
        ok=False
        for r in C:
            z=[((a&3)+b)%4 for a,b in zip(t,r)];f=[(b&1)^(a>>2) for a,b in zip(t,z)];q=[(b>>1)^(a>>2) for a,b in zip(t,z)]
            if sum(f)%2 and len(set(q))==1:ok=True;break
        assert ok,t
    print('reverse star: 4 bad masks none rich; 512 triangle types pass')

def plus():
    E2,_,_=space(2);E3,_,_=space(3);E5,ix,_=space(5)
    C={enc(((x+y+2*p)%4,(z+2*q)%4,(x+2*p)%4,(y+2*p)%4,(z+2*q)%4)) for x,y,z,p,q in product(range(2),repeat=5)}
    def add5(a,b):return enc(tuple((x+y)%4 for x,y in zip(dec(a,5),dec(b,5))))
    S={v:sum(1<<ix[w] for w in {add5(v,t) for t in C}) for v in E5};full=(1<<512)-1
    def universal(a,b):
        s=0
        for i in bits(a):
            for j in bits(b):
                s|=S[E2[i]|(E3[j]<<4)]
                if s==full:return True
        return False
    _,B2,_=closure(2,False,1);_,A3,_=closure(3,True,0)
    bad=[(a,b) for a in B2 for b in A3 if not universal(a,b)]
    expected={0x161d25,0x1a2e29,0x251d25,0x25dd25,0x253f25,0xa5ffa5,0x292e29,0x29ee29,0x293f29,0x69ff69}
    assert {b for a,b in bad}==expected
    survivors={b for b in expected if geometry(3,(1,1,1),True,b)}
    assert survivors=={0x161d25,0x1a2e29}
    for m,p in [(0x161d25,0),(0x1a2e29,1)]:assert reconstruct(m,True)==[[((1,1,1),p),((1,1,1),p)]]
    assert min(m.bit_count() for m in B2)==5
    print('reverse star+edge: all rich minimum-shore residuals are K2,3')

def triangle():
    edges=[(0,1),(0,2),(1,2),(0,3),(1,3),(2,4)];counts=[]
    for bits0 in product(range(2),repeat=6):
        r=[0]*5
        for b,(i,j) in zip(bits0,edges):r[i]+=b;r[j]+=b
        counts.append(tuple(r))
    feasible={};profiles=[]
    for b in product(range(4),repeat=5):
        for c in product(range(2),repeat=5):
            if sum((x&1)^y for x,y in zip(b,c))%2==0:continue
            profiles.append((b,c));ok=False
            for d in counts:
                R=[(x+y)%4 for x,y in zip(b,d)];f=[(x&1)^y for x,y in zip(R,c)];q=[(x>>1)^y for x,y in zip(R,c)]
                if f[3] or f[4]:continue
                if all(f[i]==f[j] or q[i]==q[j] for i,j in edges):ok=True;break
            feasible[b,c]=ok
    E2,_,_=space(2);G=set()
    for b,c in profiles:
        g=0
        for i,x in enumerate(E2):
            bb=b[:3]+tuple((y+z)%4 for y,z in zip(b[3:],dec(x,2)))
            if feasible[bb,c]:g|=1<<i
        G.add(g)
    assert len(profiles)==16384 and len(G)==89 and min(g.bit_count() for g in G)==4
    _,B2,_=closure(2,False,1);assert min(m.bit_count() for m in B2)==5
    print('triangle star+edge: 16384 profiles, 89 good masks, min 4 plus min 5 > 8')

def triangle_match():
    E,_,_=space(3);D=[dec(x,3) for x in E];T=list(product(range(8),repeat=3));I=[(x+y,x+z,y+z) for x,y,z in product(range(2),repeat=3)]
    F=[[(((z:=((t&3)+a)%4)&1)^(t>>2),(z>>1)^(t>>2)) for a in range(4)] for t in range(8)]
    p=[sum(F[t][0][0] for t in tt)%2 for tt in T];B=[]
    for tt in T:
        x=tuple(F[t][0][0] for t in tt);B.append((x,tuple(F[t][a][1] for t,a in zip(tt,x))))
    idx={t:i for i,t in enumerate(T)};G=set();n=0
    for aa,ta in enumerate(T):
        good=[False]*len(T)
        for bb,tb in enumerate(T):
            if p[aa]^p[bb]!=1:continue
            x,qb=B[bb]
            for i in I:
                f,q=zip(*(F[t][a+b] for t,a,b in zip(ta,i,x)))
                if any(f[j] and q[j]!=qb[j] for j in range(3)):continue
                if any(f[j]!=f[k] and q[j]!=q[k] for j,k in ((0,1),(0,2),(1,2))):continue
                good[bb]=True;break
        for bb,tb in enumerate(T):
            if p[aa]^p[bb]!=1:continue
            n+=1;g=0
            for j,d in enumerate(D):
                tt=tuple((t&4)|((t+a)&3) for t,a in zip(tb,d))
                if good[idx[tt]]:g|=1<<j
            G.add(g)
    assert n==131072 and len(G)==6717 and min(g.bit_count() for g in G)==13
    _,B3,_=closure(3,False,0);bad=[(m,g) for m in B3 for g in G if not m&g]
    assert len(bad)==24 and {m for m,g in bad}=={0x193715,0x1d251d,0x43cd07}
    for m in {m for m,g in bad}:
        seqs=reconstruct(m,False);assert len(seqs)==1
        seq=seqs[0];assert len(seq)==2
        n,p=next((n,p) for n,p in seq if sum(n)==2);r,q=next((r,q) for r,q in seq if sum(r)==4)
        assert p==1 and q==0 and sorted(n)==[0,1,1] and tuple(x+y for x,y in zip(n,r))==(2,2,2)
        assert not geometry(3,(1,1,1),False,m)
    print('triangle matching: 131072 profiles, 24 bad pairs eliminated by active degree')

if __name__=='__main__':
    mode=sys.argv[1] if len(sys.argv)>1 else 'all'
    if mode in ('closure','all'):reverse_star();plus()
    if mode in ('triangle','all'):triangle()
    if mode in ('matching','all'):triangle_match()
