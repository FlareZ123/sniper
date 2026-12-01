#!/usr/bin/env python3
"""Finite robust seeds for every C4 x elementary abelian rotation group.
No external dependency; only the 6- and 7-dimensional flagged spaces are tested.
The normal forms are a covering list, not claimed irredundant.
"""
from itertools import product
import sys

def parity(x):return x.bit_count()&1

def seeds(d):
    for k in range(d//2+1):
        m=d-2*k; I=[1<<i for i in range(k)]; F=[1<<(k+i) for i in range(m)]; J=[1<<(k+m+i) for i in range(k)]
        def N(x):return x>>(k+m)
        pairs=[]
        if k:
            z=I[0];pairs.extend([(z,0,1,0),(z,z,1,0)])
            if k>=2:pairs.append((z,I[1],2,0))
            if m:pairs.append((z,F[0],1,1))
        if m:
            z=F[0];pairs.extend([(z,0,0,1),(z,z,0,1)])
            if k:pairs.extend([(z,I[0],1,1),(z,z^I[0],1,1)])
            if m>=2:pairs.append((z,F[1],0,2))
        for z,c,s,t in pairs:
            ls=[]
            if m>t:ls.append(F[t])
            ls.extend(a<<(k+m) for a in range(1,1<<s))
            if k>s:ls.append(J[s])
            for l in ls:
                assert N(z)==N(c)==0 and not parity(l&z) and not parity(l&c)
                for e in (0,1):
                    if e and z>=(1<<k):continue
                    j=z<<(k+m) if e else 0
                    need=e^parity(l&j)
                    if l in F:
                        if need:vs=[F[t]]
                        else:
                            vs=[a<<k for a in range(1<<t)]
                            if m>t+1:vs.append(F[t+1])
                    else:
                        if need:continue
                        vs=[a<<k for a in range(1<<t)]
                        if m>t:vs.append(F[t])
                    for f in vs:
                        v=j^f
                        assert N(v)==parity(l&v)*z
                        yield k,z,l,c,v

def actual(d,k,z,l,c,v):
    n=1<<d;m=d-2*k;u=l&-l;assert parity(l&u)==1
    basis=[z];span={0,z}
    for x in range(1,n):
        if parity(l&x) or x in span:continue
        basis.append(x);span|={y^x for y in span}
    assert len(basis)==d-1
    P=[];E=n//4
    for a in range(4):
        for b in range(E):
            x=(u if a&1 else 0)^(z if a&2 else 0)
            for i,w in enumerate(basis[1:]):
                if b>>i&1:x^=w
            P.append(x)
    assert len(set(P))==n
    inv={x:i for i,x in enumerate(P)}
    g=tuple(inv[x^(x>>(k+m))] for x in P)
    return g,inv[c],inv[v]

def obstruction(d,k,z,l,c,v):
    n=1<<d;m=d-2*k;I=set(range(1<<k));Z={x for x in range(n) if not parity(l&x)}
    N=lambda x:x>>(k+m);K={x for x in range(n) if N(x)==parity(l&x)*z};L=I|{v^x for x in I}
    if k==0 and v!=c:return 'P1'
    if K==L and n//len(K)<=2:return 'P2'
    if K==Z and k!=0:
        ds={N(x)^(z if parity(l&x) else 0) for x in range(n)}
        assert len(ds)==2
        if v^c in ({z}|ds)-{0}:return 'A'
    return ''

def orbits(S,f):
    S=set(S);out=[]
    while S:
        x=min(S);o={x,f[x]};assert o<=S;S-=o;out.append(o)
    return out

def masks(d,i,trial,RO,FO):
    # SplitMix64, fixed unsigned arithmetic. Each trial is independently specified.
    mask=(1<<64)-1
    state=(0x2112<<48)^(d<<40)^(i<<20)^trial
    def take():
        nonlocal state
        state=(state+0x9e3779b97f4a7c15)&mask
        x=state;x=((x^(x>>30))*0xbf58476d1ce4e5b9)&mask
        x=((x^(x>>27))*0x94d049bb133111eb)&mask
        return ((x^(x>>31))&3)!=0
    R=set().union(*(o for o in RO if take()));F=set().union(*(o for o in FO if take()))
    return R,F

def certify(n,A,N,g,c,v,R,F):
    H=2*n;degree=len(R)+len(F)
    if not (9<=degree<=H-9 and degree-H//2>=5):return False
    D={A[g[x]][N[x]] for x in range(n)};L=D|{A[v][x] for x in D}
    assert not R&L and {N[g[x]] for x in R}==R and {A[g[x]][A[v][c]] for x in F}==F
    def mul(x,y):
        e,z=divmod(x,n);f,w=divmod(y,n)
        return (e^f)*n+A[A[z][N[w] if e else w]][c if e and f else 0]
    G=[[mul(x,y) for y in range(H)] for x in range(H)];inv=[row.index(0) for row in G]
    sig=list(g)+[n+A[g[x]][v] for x in range(n)]
    assert all(sig[sig[x]]==x for x in range(H))
    assert all(sig[G[x][y]]==G[sig[x]][sig[y]] for x in range(H) for y in range(H))
    T=R|{n+x for x in F};M=[[G[y][inv[x]] in T for y in range(H)] for x in range(H)]
    X=[[M[x][sig[y]] for y in range(H)] for x in range(H)]
    assert all(not X[x][x] for x in range(H))
    assert all(X[x][y]==X[y][x] for x in range(H) for y in range(H))
    assert all(sum(row)==degree for row in X)
    adj=[[] for _ in range(2*H)]
    for x in range(H):
        for y in range(H):
            if M[x][y]:adj[x].append(H+y);adj[H+y].append(x)
    seen={0};todo=[0]
    while todo:
        for y in adj[todo.pop()]:
            if y not in seen:seen.add(y);todo.append(y)
    if len(seen)!=2*H:return False
    colors=[2]+[0]*(H-1)+[1]*H;prev=0
    while len(set(colors))!=2*H:
        k=len(set(colors))
        if k==prev:return False
        prev=k;d={};keys=[(colors[i],tuple(sorted(colors[j] for j in adj[i]))) for i in range(2*H)]
        colors=[d.setdefault(s,len(d)) for s in keys]
    assert len({tuple(row) for row in X})==H
    assert len({tuple(X[x][y] or x==y for y in range(H)) for x in range(H)})==H
    return True

# Trial 0 is used unless a nonzero index appears here.
TRIALS={6:{28:2,35:1,36:10,38:1,42:1,43:3,46:2,48:5,49:3,53:4,61:2,62:2,69:1,79:1,84:1,86:1,88:2,91:1,94:1,95:3,96:1,98:1,99:1,100:1,101:1,106:1,116:1,119:1,121:1,123:3,128:1,131:1,138:3,150:1,153:2},7:{72:1,150:1}}
EXPECTED={6:(154,141),7:(200,187)}

def run(d,search=False):
    n=1<<d;m=n//4;I=range(n);E=set(I)
    A=[[((x//m+y//m)%4)*m+((x%m)^(y%m)) for y in I] for x in I]
    N=[(-(x//m)%4)*m+x%m for x in I]
    ss=list(seeds(d)); assert len(ss)==EXPECTED[d][0];count=0;overrides={};used=set();degrees=[]
    for i,s in enumerate(ss):
        if obstruction(d,*s):continue
        g,c,v=actual(d,*s);D={A[g[x]][N[x]] for x in I};L=D|{A[v][x] for x in D}
        p=[N[g[x]] for x in I];t=[A[g[x]][A[v][c]] for x in I];RO=orbits(E-L,p);FO=orbits(E,t)
        if search:
            for trial in range(1000):
                R,F=masks(d,i,trial,RO,FO)
                if certify(n,A,N,g,c,v,R,F):break
            else:raise AssertionError((d,i,s))
            if trial:overrides[i]=trial
        else:
            trial=TRIALS[d].get(i,0);R,F=masks(d,i,trial,RO,FO)
            assert certify(n,A,N,g,c,v,R,F),(d,i,s,trial)
            if i in TRIALS[d]:used.add(i)
        degrees.append(len(R)+len(F));count+=1
    assert count==EXPECTED[d][1]
    if not search:assert used==set(TRIALS[d])
    print('PASS',d,'forms',len(ss),'positive',count,'degrees',min(degrees),max(degrees),flush=True)
    if search:print('overrides',d,overrides,flush=True)

if __name__=='__main__':
    for d in (6,7):run(d,'--search' in sys.argv)
