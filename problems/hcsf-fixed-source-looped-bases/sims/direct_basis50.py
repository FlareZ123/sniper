from itertools import combinations_with_replacement, permutations
from collections import Counter
from math import prod

G8=((0,3),(1,3),(2,3),(4,7),(5,7),(6,7))
G9=((0,2),(0,3),(0,5),(1,2),(1,3),(1,4),(6,8),(7,8))
# Fixed order: choose one vertex of each component then recursively its neighbours;
# for the C4 choose first high vertex, shared neighbour, second high vertex, other shared neighbour.
ORD={8:(3,0,1,2,7,4,5,6),9:(0,2,1,3,4,5,8,6,7)}

def partitions(n,k,m=1):
    if k==0:
        if n==0: yield ()
    else:
        for j in range(m,n//k+1):
            for rest in partitions(n-j,k-1,j):yield (j,)+rest

def count(n,k,mask):
    E=G8 if n==8 else G9
    edges=list(combinations_with_replacement(range(k),2))
    adj=[0]*k
    for bit,(i,j) in enumerate(edges):
        if mask>>bit&1:
            adj[i]|=1<<j;adj[j]|=1<<i
    if not all(adj):return Counter()
    order=ORD[n]
    prev=[[j for j in order[:i] if (v,j) in E or (j,v) in E] for i,v in enumerate(order)]
    a=[-1]*n; occ=[0]*k; c=Counter(); full=(1<<k)-1
    def rec(i,supp):
        if k-supp.bit_count()>n-i:return
        if i==n:
            assert supp==full
            c[tuple(sorted(occ))]+=1
            return
        opts=full
        for j in prev[i]:opts &=adj[a[j]]
        while opts:
            lsb=opts&-opts;opts-=lsb;v=lsb.bit_length()-1
            a[order[i]]=v;occ[v]+=1
            rec(i+1,supp|lsb)
            occ[v]-=1
    rec(0,0)
    return c

def det(a):
    n=len(a);out=0
    for p in permutations(range(n)):
        inv=sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
        out+=(-1)**inv*prod(a[i][p[i]] for i in range(n))
    return out

# Literal actual target graphs (k active vertices); pad each to source order.
# Bit b refers to the b-th lexicographic unordered pair (i,j), i<=j.
CASES={
    8: [(1,[1],1),(2,[2,3,5,7],1536),(3,[6,12,7,13,14],-51840),
        (4,[40,14,28,41,42],-1244160),(5,[2178,16592,332],15552),
        (6,[308,524812],1728),(7,[540770],72),(8,[4295240753],72)],
    9: [(1,[1],1),(2,[2,3,5,7],576),(3,[6,12,7,13,14,22,15],-79927296),
        (4,[40,14,28,41,42,15],-822804480),(5,[208,330,1316,25602,4432],-92160),
        (6,[82180,69920,536578],-4608),(7,[18940162,25166860],576),
        (8,[17213495300],4),(9,[828968539392],8)]}

def run(n):
    total=0
    for k,masks,expected in CASES[n]:
        rows=list(partitions(n,k)); assert len(rows)==len(masks)
        cols=[]
        for mask in masks:
            assert 0<mask<1<<(k*(k+1)//2)
            c=count(n,k,mask);assert set(c)<=set(rows)
            cols.append([c[p] for p in rows])
        matrix=list(map(list,zip(*cols)));d=det(matrix)
        assert d==expected!=0,(n,k,d,expected)
        total+=len(rows)
        print(n,k,len(rows),d)
    assert total=={8:22,9:30}[n]
    print('full rank',n,total)
if __name__=='__main__':
    for n in (8,9):run(n)
