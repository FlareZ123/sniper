"""Exact local covers and global witnesses for A6's cubic families (Python 3)."""
from itertools import combinations
from collections import Counter

B = [(1,3),(0,7),(7,5),(2,4),(8,5),(1,6),(6,2),(8,0),
     (0,9),(1,9),(2,9),(3,10),(4,10),(5,10),(6,11),(7,11),(8,11)]
BW = [(0,7),(2,4),(8,5),(1,6)]  # B-3; covers port 4
H = [(0,1),(1,2),(2,3),(3,4),(4,0),(6,0),(6,2),(6,4),(7,1),(7,3),(7,5)]
HW = [(0,1),(2,3),(6,4)]
J = [(0,1),(1,2),(2,0),(3,4),(4,5),(5,6),(6,3),
     (9,0),(9,1),(9,7),(10,3),(10,5),(10,8),(11,2),(11,4),(11,6)]
JW = [(0,1),(11,2),(3,4),(5,6)]

def check_local(E,obs,k):
    masks=[(1<<u)|(1<<v) for u,v in E]
    need=[(1<<u)|(1<<v) for u,v in obs]
    count=0
    for n in range(k+1):
        for C in combinations(masks,n):
            used=0
            for m in C: used|=m
            assert not all(used&m for m in need)
            count+=1
    return count

def shifted(E,s): return [(u+s,v+s) for u,v in E]

def graph(t,bridgeless):
    m=(2 if bridgeless else 1)*t
    hsize=12 if bridgeless else 8
    he,hmat,hc,hfree=(J,JW,[9,10,11],[7,8]) if bridgeless else (H,HW,[6,7],[5])
    E=[]; W=[]; C=[]; free=[]; blocks=[]; obligations=[]
    for j in range(t):
        s=12*m+hsize*j
        e=shifted(he,s)
        blocks.append(e); obligations.append([(u,v) for u,v in e if u-s not in hfree and v-s not in hfree])
        E+=e; W+=shifted(hmat,s); C += [s+x for x in hc]; free += [s+x for x in hfree]
    for b in range(m):
        s=12*b; e=shifted(B,s); a=(s+3,free[b]); q=(s+4,free[(b+1)%m])
        blocks.append(e+[a,q]); obligations.append(e)
        E+=e+[a,q]; W+=shifted(BW,s)+[a]; C += [s+9,s+10,s+11]
    n=12*m+hsize*t; return n,E,W,C,blocks,obligations

def check_graph(t,bridgeless):
    n,E,W,C,blocks,obs=graph(t,bridgeless)
    en=[tuple(sorted(e)) for e in E]
    assert len(set(en))==len(en)==3*n//2 and all(0<=u<v<n for u,v in en)
    assert Counter(v for e in E for v in e)=={v:3 for v in range(n)}
    def conn(skip=None):
        adj=[[] for _ in range(n)]
        for i,(u,v) in enumerate(E):
            if i==skip:continue
            adj[u].append(v);adj[v].append(u)
        seen={0};todo=[0]
        for u in todo:
            for v in adj[u]:
                if v not in seen:seen.add(v);todo.append(v)
        return len(seen)==n
    assert conn()
    if bridgeless: assert all(conn(i) for i in range(len(E)))
    assert all(tuple(sorted(e)) in set(en) for e in W)
    used=[v for e in W for v in e]
    assert len(set(used))==len(used) and all(u in used or v in used for u,v in E)
    assert len(W)==(14 if bridgeless else 8)*t
    assert len(C)==(9 if bridgeless else 5)*t
    closed=Counter(v for c in C for v in [c]+[x if y==c else y for x,y in E if c in (x,y)])
    assert closed=={v:1 for v in range(n)}
    assert Counter(e for block in blocks for e in block)==Counter(E)
    for block,ob in zip(blocks,obs):
        bs=set(block)
        assert all(e in bs for q in ob for e in E if set(q)&set(e))

if __name__=='__main__':
    print('branch 2-port subsets:',check_local(B+[(3,12),(4,13)],B,4))
    print('C5 hub subsets:',check_local(H,[e for e in H if 5 not in e],2))
    print('bridgeless hub subsets:',check_local(J,[e for e in J if not(set(e)&{7,8})],3))
    for t in range(1,9):
        for bridgefree in (False,True):check_graph(t,bridgefree)
    print('PASS 16 full graph constructions with exact matching and partition witnesses')
