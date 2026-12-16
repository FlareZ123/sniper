#!/usr/bin/env python3
"""Independent separator transfer certificate for robust 4-critical counterexample."""
from itertools import product, permutations
from collections import Counter, defaultdict
E=tuple(tuple(map(int,s)) for s in '04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67'.split())
P=tuple(permutations(range(3)))
# Separator {1,3,6}; shared tree edges (1,6),(3,6).  Independent chord sets.
BND=(1,3,6)
A=(1,3,6,2,7); B=(1,3,6,0,4,5,8)
TA=((1,6),(3,6),(2,6),(6,7)); CA=((1,2),(2,7),(3,7))
TB=((1,6),(3,6),(0,1),(0,4),(0,8),(4,5)); CB=((0,3),(1,4),(3,8),(5,8),(5,6))
assert set(TA+CA+TB+CB)==set(E) and len(set(TA+TB))==8
bnd=tuple(c for c in product(range(3),repeat=3) if c[0]!=c[2] and c[1]!=c[2])
assert len(bnd)==12

def local_masks(V,T,C):
    n=len(V);ix={v:i for i,v in enumerate(V)}
    rows=[c for c in product(range(3),repeat=n) if all(c[ix[u]]!=c[ix[v]] for u,v in T)]
    # Store separate sets of tree colorings for each boundary value.
    bm=[sum(1<<j for j,c in enumerate(rows) if c[:3]==b) for b in bnd]
    cm=[[sum(1<<j for j,c in enumerate(rows) if p[c[ix[u]]]!=c[ix[v]]) for p in P] for u,v in C]
    ans={};examples={}
    for pp in product(range(6),repeat=len(C)):
        m=(1<<len(rows))-1
        for i,k in enumerate(pp):m &= cm[i][k]
        k=sum(1<<i for i,b in enumerate(bm) if m&b)
        ans[pp]=k
    return ans,len(rows)

def count_colorings(q,twist=None,delete=None,contract=None):
    # Different method from source: incremental DFS over graph-degree order.
    order=sorted(range(9),key=lambda v:-sum(v in e for e in E)); c=[-1]*9; total=0
    def go(i):
        nonlocal total
        if i==9:
            total+=1;return
        v=order[i]
        for a in range(q):
            c[v]=a;ok=True
            for u,w in E:
                if (u,w)==delete or v not in (u,w) or c[u]<0 or c[w]<0:continue
                if (u,w)==contract:
                    if c[u]!=c[w]:ok=False;break
                elif (1-c[u] if (u,w)==twist and c[u]<2 else c[u])==c[w]:ok=False;break
            if ok:go(i+1)
        c[v]=-1
    go(0);return total

if __name__=='__main__':
 a,na=local_masks(A,TA,CA);b,nb=local_masks(B,TB,CB)
 ha=Counter(a.values());hb=Counter(b.values())
 bad=[(x,y,ha[x],hb[y]) for x in ha for y in hb if not x&y]
 print('local tree rows:',na,nb,'normalized covers:',len(a),len(b),'distinct masks:',len(ha),len(hb))
 print('bad boundary pairs:',bad,'zero tuple masks:',a[(0,)*3],b[(0,)*5])
 assert len(bad)==1 and bad[0]==(a[(0,)*3],b[(0,)*5],1,1)
 print('robust certificate PASS; compared',len(ha)*len(hb),'distinct mask pairs')
 p3=count_colorings(3);p4=count_colorings(4);pt=count_colorings(4,twist=(4,5));pc=count_colorings(4,contract=(4,5))
 assert (p3,p4,pt,pc)==(0,1512,1488,456)
 assert all(count_colorings(3,delete=e)>0 for e in E)
 print('counts and all edge deletions PASS',p3,p4,pt,pc)
 print('A mask popcount histogram',Counter({k:sum(v for m,v in ha.items() if m.bit_count()==k) for k in range(13)}))
 print('B mask popcount histogram',Counter({k:sum(v for m,v in hb.items() if m.bit_count()==k) for k in range(13)}))
 # Stronger: characterize pairs just by small-size masks.
 print('min size A/B',min(m.bit_count() for m in ha),min(m.bit_count() for m in hb))
 print('small A', sorted((m,m.bit_count(),k) for m,k in ha.items() if m.bit_count()<=6))
 print('small B', sorted((m,m.bit_count(),k) for m,k in hb.items() if m.bit_count()<=6))

def check_ports(a):
    # Delete 45, normalize 56 instead; B has four independent chords.
    T=((1,6),(3,6),(0,1),(0,4),(0,8),(5,6))
    C=((0,3),(1,4),(3,8),(5,8)); ix={v:i for i,v in enumerate(B)}
    rows=[c for c in product(range(3),repeat=len(B)) if all(c[ix[u]]!=c[ix[v]] for u,v in T)]
    bm=[sum(1<<j for j,c in enumerate(rows) if c[:3]==b) for b in bnd]
    ports={v:[sum(1<<j for j,c in enumerate(rows) if c[ix[v]]==z) for z in range(3)] for v in (4,5)}
    cm=[[sum(1<<j for j,c in enumerate(rows) if p[c[ix[u]]]!=c[ix[v]]) for p in P] for u,v in C]
    am=set(a.values());pm=set();h=Counter();full=(1<<len(rows))-1
    for pp in product(range(6),repeat=len(C)):
        m=full
        for i,k in enumerate(pp):m &= cm[i][k]
        for v in ports:
            for z in ports[v]:
                bmask=sum(1<<i for i,b in enumerate(bm) if b&m&z)
                h[bmask.bit_count()]+=1;pm.add(bmask)
    assert h=={4:216,5:720,6:2664,7:3168,8:1008}
    assert len(pm)==108 and len(am)==90
    assert all(x&y for x in am for y in pm)
    print('port extendibility PASS:',sum(h.values()),'port cases,',len(am)*len(pm),'distinct mask comparisons')

def partitions(n,edges):
    edges=tuple(tuple(sorted(e)) for e in edges);c=[0]*n;a=[0]*(n+1)
    def visit(v,m):
        if v==n:a[m]+=1;return
        for d in range(m+1):
            if any(c[u]==d for u,w in edges if w==v):continue
            c[v]=d;visit(v+1,max(m,d+1))
    visit(0,0);return a

def chromatic(a,q):
    fall=1;ans=0
    for k,t in enumerate(a):
        ans+=fall*t;fall*=q-k
    return ans

def check_polynomials():
    mp={v:v if v<5 else v-1 for v in range(9)};mp[5]=4
    F=tuple(sorted({tuple(sorted((mp[u],mp[v]))) for u,v in E if (u,v)!=(4,5)}))
    a=partitions(9,E);b=partitions(8,F)
    assert a==[0,0,0,0,63,281,319,129,20,1]
    assert b==[0,0,0,1,18,59,49,13,1]
    # All polynomials below have degree at most nine; ten exact values suffice.
    for q in range(10):
        p=chromatic(a,q);pc=chromatic(b,q);z=q-4
        assert p==q*(q-1)*(q-2)*(q-3)*(q**5-10*q**4+44*q**3-106*q**2+140*q-81)
        assert pc==q*(q-1)*(q-2)*(q**5-12*q**4+60*q**3-157*q**2+216*q-125)
        assert (q-1)*pc-p==-q*(q-1)*(z+2)*(2*z**4+11*z**3+25*z**2+24*z+6)
    print('chromatic partition coefficients and polynomial identities PASS')

if __name__=='__main__':
 check_ports(a);check_polynomials()
