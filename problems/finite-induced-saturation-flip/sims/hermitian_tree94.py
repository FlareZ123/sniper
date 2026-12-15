"""Exact GF(4) tests for the unitary tree/graft theorem; standard library only."""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter

MUL=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
INV=(0,1,3,2); CONJ=(0,1,3,2)

def rank4(matrix):
    a=[list(r) for r in matrix]; n=len(a); m=len(a[0]) if n else 0; k=0
    for j in range(m):
        p=next((i for i in range(k,n) if a[i][j]),None)
        if p is None:continue
        a[k],a[p]=a[p],a[k]; r=[MUL[INV[a[k][j]]][x] for x in a[k]]
        for i in range(k+1,n):
            b=a[i][j]
            if b:a[i]=[x^MUL[b][y] for x,y in zip(a[i],r)]
        k+=1
        if k==n:break
    return k

def inverse2(rows):
    n=len(rows); a=[x|(1<<(n+i)) for i,x in enumerate(rows)]
    for i in range(n):
        p=next((j for j in range(i,n) if a[j]>>i&1),None)
        if p is None:return None
        a[i],a[p]=a[p],a[i]
        for j in range(n):
            if j!=i and a[j]>>i&1:a[j]^=a[i]
    return [x>>n for x in a]

def matrix(adj,phase=None):
    n=len(adj); M=[[int(i==j or j in adj[i]) for j in range(n)] for i in range(n)]
    if phase:
        i,j,c=phase; M[i][j]=c;M[j][i]=CONJ[c]
    return M

def normalized(row):
    x=next((x for x in row if x),0)
    return tuple(MUL[INV[x]][y] for y in row) if x else tuple(row)

def distinct(M):return len({normalized(r) for r in M})==len(M)

def toggle(adj,i,j):
    a=[set(r) for r in adj];a[i]^={j};a[j]^={i};return a

def comp(adj,i,j):
    seen={i};todo=[i]
    while todo:
        u=todo.pop()
        for v in adj[u]:
            if (u==i and v==j) or (u==j and v==i):continue
            if v not in seen:seen.add(v);todo.append(v)
    return seen

@lru_cache(None)
def rooted(n):
    if n==1:return ('()',)
    choices=sorted((s,k) for k in range(1,n) for s in rooted(k))
    out=[]
    def rec(left,start,parts):
        if not left:out.append('('+''.join(parts)+')');return
        for i in range(start,len(choices)):
            s,k=choices[i]
            if k<=left:rec(left-k,i,parts+[s])
    rec(n-1,0,[])
    return tuple(out)

def parse(s):
    adj=[];stack=[]
    for c in s:
        if c=='(':
            v=len(adj);adj.append(set())
            if stack:
                u=stack[-1];adj[u].add(v);adj[v].add(u)
            stack.append(v)
        else:stack.pop()
    return adj

def canonical(adj):
    def visit(v,p):return '('+''.join(sorted(visit(w,v) for w in adj[v] if w!=p))+')'
    return min(visit(v,-1) for v in range(len(adj)))

def trees(n):
    seen=set()
    for s in rooted(n):
        a=parse(s);c=canonical(a)
        if c not in seen:seen.add(c);yield a

def residual(adj):
    n=len(adj)
    if n==4:return sorted(map(len,adj))==[1,1,2,2]
    if n<5:return False
    pairs=[]
    for a in range(n):
        if len(adj[a])!=2:continue
        for b in adj[a]:
            if len(adj[b])==1:pairs.append((next(iter(adj[a]-{b})),a,b))
    if not pairs:return False
    removed={x for _,a,b in pairs for x in (a,b)}
    marks={v for v,_,_ in pairs}
    if len(marks)!=len(pairs) or len(removed)!=2*len(pairs) or marks&removed:return False
    unmarked=set(range(n))-removed-marks
    return all(not(adj[u]&unmarked) for u in unmarked) and all(len(adj[v]&unmarked)%2 for v in marks)

def check_trees(maxn=13):
    total=Counter()
    counts=[1,1,1,2,3,6,11,23,47,106,235,551,1301]
    for n in range(3,maxn+1):
        c=Counter();nt=0
        for adj in trees(n):
            nt+=1;rows=[(1<<i)|sum(1<<j for j in adj[i]) for i in range(n)];B=inverse2(rows)
            if B is None:continue
            c['nonsingular']+=1
            star=max(map(len,adj))==n-1
            D=[];A=[]
            for i,j in combinations(range(n),2):
                b=B[i]>>j&1;p=(B[i]>>i&1)&(B[j]>>j&1)
                if j in adj[i]:
                    # safe deletion: determinant vanishes and no K2 component
                    sz=len(comp(adj,i,j))
                    if (b^p) and sz not in (2,n-2):D.append((i,j))
                else:
                    common=adj[i]&adj[j];unsafe=False
                    if common:
                        v=next(iter(common))
                        unsafe=(len(adj[i])==len(adj[j])==1) or (len(adj[v])==2 and min(len(adj[i]),len(adj[j]))==1)
                    if p:A.append((i,j,2))
                    elif b and not unsafe:A.append((i,j,1))
            assert bool(A)==(not star)
            assert (not D)==residual(adj) or (n==3 and star)
            if D and A:
                i,j=D[0];M=matrix(toggle(adj,i,j));assert rank4(M)<n and distinct(M)
                i,j,z=A[0];M=matrix(toggle(adj,i,j),(i,j,z));assert rank4(M)<n and distinct(M)
                c['certified']+=1
                if n%2:c['odd_certified']+=1
            elif star:c['star']+=1
            else:c['pendant_P2_residual']+=1
        assert nt==counts[n-1],(n,nt,counts[n-1])
        total.update(c);print('trees',n,nt,dict(c),flush=True)
    print('tree totals',dict(total),flush=True)

def graft(S):
    # root 0, anchor 1-2, path 3-4-5. root sees 1 and S subset path.
    a=[set() for _ in range(6)]
    for i,j in [(0,1),(1,2),(3,4),(4,5)]+[(0,s) for s in S]:a[i].add(j);a[j].add(i)
    return a

def check_grafts():
    # all phases on the root-to-path edges and P3 edges; anchor normalized by gauge.
    for S in [(3,4),(3,5),(3,4,5)]:
        a=graft(S);edges=[(i,j) for i in range(6) for j in a[i] if i<j and i not in (1,) and (i,j)!=(0,1)]
        for z in product((1,2,3),repeat=len(edges)):
            M=matrix(a)
            for (i,j),v in zip(edges,z):M[i][j]=v;M[j][i]=CONJ[v]
            assert rank4(M)==6 and rank4([r[1:] for r in M[1:]])==4 and distinct(M)
        # delete 4-5; retained 3-4. at least one of its vertices sees root.
        for addition in (False,True):
            b=toggle(a,3,5) if addition else toggle(a,4,5);M=matrix(b)
            for j,v in zip(S,(1,2,3)):M[0][j]=v;M[j][0]=CONJ[v]
            assert rank4(M)==(4 if addition else 5) and distinct(M)
    print('grafts: three attachment patterns, all gauge-normalized original phases and both witnesses')

if __name__=='__main__':
    check_grafts();check_trees()
