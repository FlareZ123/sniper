"""Exact atlas diagnostics for private-fort overlap; requires networkx."""
import itertools as it
import networkx as nx

def comps(a,W):
    while W:
        c=W&-W;q=c
        while q:
            v=(q&-q).bit_length()-1;q&=q-1
            z=a[v]&W&~c;c|=z;q|=z
        W^=c;yield c

def closure(a,B):
    allm=(1<<len(a))-1
    while True:
        add=0
        for C in comps(a,allm^B):
            bb=B
            while bb:
                i=(bb&-bb).bit_length()-1;bb&=bb-1
                x=a[i]&C
                if x and x&(x-1)==0:add|=x
        if not add:return B
        B|=add

def irr(a,S):
    ss=S
    while ss:
        x=ss&-ss;ss^=x
        if closure(a,S^x)&x:return False
    return True

def maximal(a,S):
    if not irr(a,S):return False
    w=((1<<len(a))-1)^closure(a,S)
    while w:
        x=w&-w;w^=x
        if irr(a,S|x):return False
    return True

def protected(a,blue,k):
    def rec(a,alive):
        if alive==blue:return True
        w=alive&~blue
        while w:
            x=w&-w;w^=x;v=x.bit_length()-1;m=a[v]&alive
            if m.bit_count()>k:continue
            b=a.copy();q=m
            while q:
                y=q&-q;q^=y;b[y.bit_length()-1]|=m^y
            if rec(b,alive^x):return True
        return False
    return rec(a,(1<<len(a))-1)

stats=[0]*8
for g in nx.graph_atlas_g():
    n=len(g)
    if not n:continue
    a=[sum(1<<j for j in g[i]) for i in range(n)];allm=(1<<n)-1
    for S in range(1,1<<n):
        if not maximal(a,S):continue
        stats[0]+=1;B=closure(a,S);Ws=[]
        for s in range(n):
            if S>>s&1:
                A=closure(a,S^(1<<s));Ws.append(next(w for w in comps(a,allm^A) if w>>s&1))
        good_global=True
        for C in comps(a,allm^B):
            stats[1]+=1;D=0
            for v in range(n):
                if C>>v&1:D|=a[v]&~C
            r=D.bit_count();bad=0
            for W in Ws:
                if not W&C:continue
                for t in range(n):
                    if D>>t&1 and not W>>t&1 and not a[t]&(W&~C):bad|=1<<t
            if not bad:
                stats[2]+=1
                if r==S.bit_count():stats[3]+=1
                vs=[v for v in range(n) if (D|C)>>v&1];M=sum(1<<j for j,v in enumerate(vs) if D>>v&1)
                aa=[sum(1<<j for j,u in enumerate(vs) if a[v]>>u&1) for v in vs]
                for i in range(len(vs)):
                    if M>>i&1:aa[i]|=M^(1<<i)
                assert protected(aa,M,r)
            elif r==S.bit_count():good_global=False
            h=g.subgraph([v for v in range(n) if C>>v&1]);a_bad=sum(1 for t in range(n) if bad>>t&1 and (a[t]&C).bit_count()==2)
            for block in nx.biconnected_components(h):
                if len(block)>=3:
                    stats[4]+=1;assert len(block)<=r+a_bad
            m={t:set() for t in range(n) if D>>t&1}
            for t,u in it.combinations(m,2):
                if a[t]>>u&1 or any((a[t]&Q and a[u]&Q) for Q in comps(a,allm^B) if Q!=C):m[t].add(u);m[u].add(t)
            if all(len(ns)==r-1 for ns in m.values()):stats[5]+=1;assert not bad
        if good_global:
            stats[6]+=1;assert protected(a,0,S.bit_count())
        if S.bit_count()==3 and B==S:stats[7]+=1;assert protected(a,0,3)
assert stats==[24761,4842,279,253,824,240,20590,1601],stats
print(stats)
