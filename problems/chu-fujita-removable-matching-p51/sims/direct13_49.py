"""Independent exact enumeration of A105's decorated K2,3 block.

Checks every internal edge subset and all eight external-stub masks, and
constructs the 104-vertex cube example with explicit upper witnesses.
"""
from collections import Counter
from itertools import combinations
P=[(i,(i+1)%5) for i in range(5)]+[(5+i,5+(i+2)%5) for i in range(5)]+[(i,i+5) for i in range(5)]
E=[(0,3),(1,3),(2,3),(0,4),(1,7),(2,8)]+[(a+3,b+3) for a,b in P if a and b]
N=13
assert len(E)==18

def components(n,edges,removed=()):
    p=list(range(n)); remain=set(range(n))-set(removed)
    def root(x):
        while p[x]!=x:
            x=p[x]
        return x
    for a,b in edges:
        if a in remain and b in remain:
            p[root(a)]=root(b)
    groups={}
    for i in remain:
        r=root(i); groups[r]=groups.get(r,0)|(1<<i)
    return list(groups.values())

def check_local():
    cts=Counter(); badpar=[]
    for m in range(1<<18):
        chosen=[e for i,e in enumerate(E) if m>>i&1]
        p=0
        for a,b in chosen:p^=(1<<a)|(1<<b)
        comps=components(N,chosen); c=len(comps)
        for r in range(8):
            t=(p^r).bit_count(); d=r.bit_count()
            assert t+2*c>=d+2,(m,r,t,c,d)
            cts[t+2*c-d]+=1
        if (p^7).bit_count()==1:
            assert c>1
            badpar.append((m,comps))
    assert len(badpar)==832
    # A finite set of literal nontrivial cuts covers every single-odd case.
    candidates={}
    for m,comps in badpar:
        for group in comps:
            if group&1:group^=(1<<N)-1
            cut=sum(1<<i for i,(a,b) in enumerate(E) if (group>>a&1)!=(group>>b&1))
            assert cut
            candidates[cut]=group
    uncovered={m for m,c in badpar}; cuts=[]
    while uncovered:
        cut=max(candidates,key=lambda cut:sum(m&cut==0 for m in uncovered))
        cuts.append((candidates[cut],cut)); uncovered={m for m in uncovered if m&cut}
    print('local cases',sum(cts.values()),'min t+2c-d',min(cts),'single-odd',len(badpar),'cut cover',cuts)
    return cuts

D=[[0,6,8,9,10],[1,6,8,9,10],[0,4,6,9,10],[2,6,8,9,10],[0,5,6,8,10],[1,5,6,8,10],[0,4,6,9,10]]
def check_global():
    k=8;n=N*k
    B=[(v,v^(1<<j),j) for v in range(k) for j in range(3) if v<(v^(1<<j))]
    all_edges=[(N*v+a,N*v+b) for v in range(k) for a,b in E]+[(N*u+j,N*v+j) for u,v,j in B]
    assert len(set(tuple(sorted(e)) for e in all_edges))==156
    deg=lambda edges:Counter(v for edge in edges for v in edge)
    assert set(deg(all_edges).values())=={3}
    for t in range(3):
        for removed in combinations(range(n),t):assert len(components(n,all_edges,removed))==1
    # Cube tree: every nonzero vertex is connected to its parent clearing its least set bit.
    T=[(u,v,j) for u,v,j in B if u==(v&(v-1))]
    assert len(T)==7
    masks=[0]*k
    for u,v,j in T:masks[u]|=1<<j;masks[v]|=1<<j
    L=[(N*v+a,N*v+b) for v in range(k) for i,(a,b) in enumerate(E) if i not in D[masks[v]-1]]+[(N*u+j,N*v+j) for u,v,j in T]
    assert len(L)==111 and len(components(n,L))==1
    M=set(all_edges)-set(L); assert len(M)==45 and max(deg(M).values())==1
    degL=deg(L)
    for v in range(k):
        internal=[e for e in L if e[0]//N==v and e[1]//N==v]
        for a,b in internal:
            if degL[a]!=3 and degL[b]!=3:continue
            kept=[(x%N,y%N) for x,y in internal if (x,y)!=(a,b)]
            if len(components(N,kept))==1:
                L.remove((a,b));break
        else:raise AssertionError(v)
    assert len(L)==103 and len(components(n,L))==1 and sum(d==1 for d in deg(L).values())==8
    print('global',n,'vertices',156,'edges, all 5461 deletion tests, matching',len(M),'leaves',8)

if __name__=='__main__':
    check_local();check_global()
