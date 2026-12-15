#!/usr/bin/env python3
"""A117 exact 15-sheet zero-vs-C2 Hodge torsion witness.
Uses standard library plus the integer Smith routine from check_fano70.py.
No random search, eigenvalue approximations, or mod-p inference.
"""
from collections import deque
from itertools import product
import heapq
from check_fano70 import smith

N=15; I=tuple(range(N)); II=(I,I)
A=((7,8,0,12,4,3,11,2,10,9,1,13,5,6,14),(10,6,11,3,14,2,7,1,8,4,13,5,12,0,9))
B=((13,5,7,9,3,11,1,4,10,2,12,14,0,8,6),(14,9,4,6,7,12,1,0,13,10,3,5,8,11,2))
COLUMNS={'a':(8,9,13,3),'b':(14,6,10,5)}
P={'a':A,'b':B}
WORDS=('AAABBBBB','AAbabAAbabAAbab','ABaBBabbABaBBabb')
TREE=((0,1),(0,2),(0,3))
NON_TREE={'a':(2,3),'b':(2,1)}
LOOPS={'a':(0,2,3,0),'b':(0,2,1,0)}
CUTS=((1,3,5,7,10,12,14,16,18,20,22,25),
      (1,3,6,9,11,14,16,19,22,24,27,29,32,35,37,40),
      (1,3,5,8,10,13,16,18,21,23,25,28,30,33,36,38,41))
REST=(tuple([('a',i)for i in (1,4,5,6,7,8,9,10,14)]+[('b',i)for i in (1,2,3,4,5,8,14)]),
      tuple([('a',i)for i in (1,2,3,8,9,10,11,12,14)]+[('b',i)for i in (1,2,3,4,5,6,11)]))

def comp(a,b):return tuple(a[b[i]]for i in I)
def inv(a):return tuple(a.index(i)for i in I)
def pcomp(a,b):return tuple(comp(p,q)for p,q in zip(a,b))
def pinv(a):return tuple(map(inv,a))
def dot(i,j):return ((i+1)&(j+1)).bit_count()%2
def C(i,j):return int(dot(i,j)==0)

def mat_apply(cols,v):
    z=0
    for k,c in enumerate(cols):
        if v>>k&1:z^=c
    return z

def check_pair(p):
    a,b=p
    assert set(a)==set(b)==set(I)
    assert all(C(b[i],a[j])==C(i,j) for i,j in product(I,repeat=2))
    assert all(C(i,a[j])==C(inv(b)[i],j) for i,j in product(I,repeat=2))

def check_actions():
    for key in ('a','b'):
        a,b=P[key]
        assert a==tuple(mat_apply(COLUMNS[key],j+1)-1 for j in I)
        check_pair(P[key]);check_pair(pinv(P[key]))
    assert all(sum(C(k,i)*C(k,j) for k in I)==(7 if i==j else 3) for i,j in product(I,repeat=2))
    assert all(sum(C(i,k)*(7*C(k,j)-3)for k in I)==(28 if i==j else 0)for i,j in product(I,repeat=2))
    print('PASS 15-point/covector actions and invertible exact intertwiner (7C-3J)/28')

def reachable_tree(side):
    # The complement of REST is an actual spanning tree of the oriented
    # generator multigraph. Loops and parallel edges are distinguished.
    edges=[(g,i)for g in 'ab' for i in I if (g,i)not in REST[side]]
    assert len(edges)==14 and len(set(REST[side]))==16
    adj=[[]for _ in I]
    for g,i in edges:
        j=P[g][side][i];adj[i].append(j);adj[j].append(i)
    q=[0];seen={0}
    for i in q:
        for j in adj[i]:
            if j not in seen:seen.add(j);q.append(j)
    assert len(seen)==15

def relation_matrix(side):
    reachable_tree(side)
    cols=[];rest={z:i for i,z in enumerate(REST[side])}
    for w in WORDS:
        for start in I:
            j=start;col=[0]*16
            for c in w:
                g=c.lower();p=P[g][side];k=(p if c.islower()else inv(p))[j]
                e=(g,j if c.islower()else k)
                if e in rest:col[rest[e]]+=1 if c.islower()else -1
                j=k
            assert j==start
            cols.append(col)
    return [list(row)for row in zip(*cols)]

def reduced_walk(w):
    path=[]
    for c in w:
        p=LOOPS[c.lower()]
        if c.isupper():p=p[::-1]
        for a,b in zip(p,p[1:]):
            if path and path[-1]==(b,a):path.pop()
            else:path.append((a,b))
    while path[0]==path[-1][::-1]:path=path[1:-1]
    f=tuple(a for a,b in path)
    assert f[1:]+f[:1]==tuple(b for a,b in path)
    return f

def build_base():
    lab={};tris=set();n=4
    def edge(u,v,p):
        assert u!=v
        if (u,v)in lab:assert lab[u,v]==p
        else:lab[u,v]=p;lab[v,u]=pinv(p)
    def tri(u,v,w):
        f=tuple(sorted((u,v,w)));assert len(set(f))==3 and f not in tris
        tris.add(f)
    for u,v in TREE:edge(u,v,II)
    for key,(u,v)in NON_TREE.items():edge(u,v,P[key])
    for key,l in LOOPS.items():
        q=II
        for u,v in zip(l,l[1:]):q=pcomp(lab[u,v],q)
        assert q==P[key]
    for w,cuts in zip(WORDS,CUTS):
        F=reduced_walk(w);m=len(F);k=len(cuts)-1
        assert k>=3 and cuts[-1]-cuts[0]==m
        pref={cuts[0]:II}
        for j in range(cuts[0],cuts[-1]):pref[j+1]=pcomp(lab[F[j%m],F[(j+1)%m]],pref[j])
        assert pref[cuts[-1]]==II
        for i,(l,r)in enumerate(zip(cuts,cuts[1:])):
            verts=tuple(F[j%m]for j in range(l,r+1));assert len(set(verts))==len(verts)
            v=n+i;z=n+(i+1)%k
            for j in range(l,r+1):edge(v,F[j%m],pref[j])
            for j in range(l,r):tri(v,F[j%m],F[(j+1)%m])
            edge(v,z,II);tri(v,z,F[r%m])
        for i in range(1,k-1):
            edge(n,n+i,II);edge(n,n+i+1,II);tri(n,n+i,n+i+1)
        n+=k
    E=sorted((u,v)for u,v in lab if u<v);F2=sorted(tris)
    assert (n,len(E),len(F2))==(46,225,181)
    for a,b,c in F2:assert pcomp(lab[b,c],lab[a,b])==lab[a,c]
    print('PASS base f=(46,225,181), 3 compressed collars, every triangle voltage flat')
    return E,F2,lab

def sparse_smith(n,m,triples):
    """Exact unit-pivot row/column elimination, then dense integer Smith.
    Every unit pivot is an integral elementary equivalence. After the row
    additions clear the pivot column, column additions clear its remaining
    row without affecting other rows. Dropping the isolated unit records it.
    """
    R=[{}for _ in range(n)];C=[{}for _ in range(m)];heap=[]
    def setval(i,j,v):
        if v:
            R[i][j]=v;C[j][i]=v
        else:
            R[i].pop(j,None);C[j].pop(i,None)
        if abs(v)==1:heapq.heappush(heap,((len(R[i])-1)*(len(C[j])-1),i,j))
    for i,j,v in triples:setval(i,j,R[i].get(j,0)+v)
    removedR=set();removedC=set();units=0
    while heap:
        cost,i,j=heapq.heappop(heap)
        a=R[i].get(j,0)
        if abs(a)!=1:continue
        cost0=(len(R[i])-1)*(len(C[j])-1)
        if cost0>cost:heapq.heappush(heap,(cost0,i,j));continue
        for k,b in list(C[j].items()):
            if k==i:continue
            for l,v in R[i].items():setval(k,l,R[k].get(l,0)-b*a*v)
        assert C[j]=={i:a}
        for l in list(R[i]):setval(i,l,0)
        removedR.add(i);removedC.add(j);units+=1
    restR=[i for i in range(n)if i not in removedR]
    restC=[j for j in range(m)if j not in removedC]
    assert all(abs(v)>1 for i in restR for v in R[i].values())
    # Empty rows/columns do not affect nonzero invariant factors.
    rr=[i for i in restR if R[i]];cc=[j for j in restC if C[j]]
    tail=smith([[R[i].get(j,0)for j in cc]for i in rr])if rr and cc else []
    return [1]*units+tail,(len(rr),len(cc))

def lift(base,side):
    E,F,lab=base
    e=[(N*a+i,N*b+lab[a,b][side][i])for a,b in E for i in I]
    f=[(N*a+i,N*b+lab[a,b][side][i],N*c+lab[a,c][side][i])for a,b,c in F for i in I]
    assert len(e)==len(set(e))==3375 and len(f)==len(set(f))==2715
    assert all(0<=v<690 for r in e+f for v in r)
    ei={z:i for i,z in enumerate(e)}
    adj=[[]for _ in range(690)]
    for n,(a,b)in enumerate(e):adj[a].append((b,n));adj[b].append((a,n))
    seen={0};q=deque([0]);tree=set()
    while q:
        for y,n in adj[q.popleft()]:
            if y not in seen:seen.add(y);q.append(y);tree.add(n)
    assert len(seen)==690 and len(tree)==689
    rest={n:j for j,n in enumerate(i for i in range(len(e))if i not in tree)}
    assert len(rest)==2686
    triples=[]
    for j,(a,b,c)in enumerate(f):
        for z,sgn in [((b,c),1),((a,c),-1),((a,b),1)]:
            n=ei[z]
            if n in rest:triples.append((rest[n],j,sgn))
    d,tail=sparse_smith(len(rest),len(f),triples)
    expected=[1]*2685+[2] if side==0 else [1]*2686
    assert d==expected
    print(f'PASS side {side} literal (690,3375,2715), 2686x2715 integer cycle matrix, residual {tail}, H1={"C2" if side==0 else "0"}')
    return [[(v,)for v in range(690)],e,f]

def check_boundary(base,covers):
    E,F,lab=base;S=[[(i,)for i in range(46)],E,F];count=0
    for k in (1,2):
        ids={s:i for i,s in enumerate(S[k-1])}
        for j,s in enumerate(S[k]):
            for h in range(k+1):
                f=s[:h]+s[h+1:];idx=ids[f];p=lab[s[0],s[1]]if h==0 else II
                check_pair(p);check_pair(pinv(p))
                for side in (0,1):
                    for i in I:
                        q=covers[side][k][N*j+i]
                        assert q[:h]+q[h+1:]==covers[side][k-1][N*idx+p[side][i]]
                count+=1
    assert count==993
    print('PASS all 993 base signed boundary blocks and their adjoints; exact similarity in all degrees')

if __name__=='__main__':
    check_actions()
    for side in (0,1):
        d=smith(relation_matrix(side));assert d==([1]*15+[2]if side==0 else [1]*16)
        print(f'PASS side {side} 16x45 presentation integral Smith diagonal {d}')
    base=build_base();covers=[lift(base,s)for s in (0,1)];check_boundary(base,covers)
