from itertools import permutations, product
from collections import defaultdict, Counter


def overlap(h, ds):
    n=h+1; M=2*h+1
    u=Counter(ds); u[0]=0
    B=[[0]*n for _ in range(n)]
    B[0][0]=-1; B[0][1]=3
    for i in range(1,h): B[i][i-1]=B[i][i+1]=1
    B[h][h-1]=B[h][h]=1
    I=[[int(i==j) for j in range(n)] for i in range(n)]
    P=I; Q=[[B[i][j]+I[i][j] for j in range(n)] for i in range(n)]
    X=[[u[1]*Q[i][j] for j in range(n)] for i in range(n)]
    for d in range(2,h+1):
        R=[[sum(B[i][k]*Q[k][j] for k in range(n))-(3 if d==2 else 1)*P[i][j] for j in range(n)] for i in range(n)]
        X=[[X[i][j]+u[d]*R[i][j] for j in range(n)] for i in range(n)]
        P,Q=Q,R
    assert all(v%3==0 for v in X[0]); X[0]=[v//3 for v in X[0]]
    return {(i,j):(0 if (i-j)%2 else X[(M-i)//2][(M-j)//2] if i%2 else X[i//2][j//2]) for i in range(M+1) for j in range(M+1)}


def forward(i,M): return 3 if i==0 else 0 if i==M else 2 if i%2 else 1


def cycle_configurations(h, ds):
    M=2*h+1
    for choices in product(*[[(1,1),(2,)] if k==2 else [(1,)] for d,k in sorted(Counter(ds).items()) for side in range(2)]):
        cells=[]; edges=[]; k=0
        for d in sorted(set(ds)):
            for side in range(2):
                for r in choices[k]:
                    start=len(cells)
                    for i in ([*range(2*d),*range(2*d,0,-1)]*r):
                        pair=(i,2*d-i)
                        cells.append(tuple(M-x for x in pair) if side else pair)
                    end=len(cells)
                    edges.extend((v,start if v==end-1 else v+1) for v in range(start,end))
                k+=1
        yield choices, cells, edges


def link_options(h, ds, cells, cycle_edges):
    M=2*h+1; C=overlap(h,ds)
    cells=list(cells); cell_count=Counter(cells)
    # All mixed-direction edges are on the already constructed cycles.
    for pair,n in C.items():
        if pair[0]!=pair[1]:
            assert n>=cell_count[pair],(pair,n,cell_count[pair])
            cells += [pair]*(n-cell_count[pair])
    used_up=Counter(); used_down=Counter()
    for a,b in cycle_edges:
        i,j=cells[a]; k,l=cells[b]; assert (k-i,l-j) in [(1,-1),(-1,1)]
        if i<k: used_up[a]+=1;used_down[b]+=1
        else: used_down[a]+=1;used_up[b]+=1
    up=defaultdict(list); down=defaultdict(list); stubs=[]
    for v,(i,j) in enumerate(cells):
        a=forward(i,M)-used_up[v]; b=3-forward(i,M)-used_down[v]
        assert min(a,b)>=0 and a+b in [1,3]
        if i==j:
            assert a+b==1;stubs.append((v, i, 1 if a else -1));continue
        up[i,j] += [v]*a; down[i-1,j-1]+=[v]*b
    assert all(len(up[p])==len(down[p]) for p in set(up)|set(down))
    options=[]
    for p,A in sorted(up.items()):
        D=down[p]
        if not A: continue
        # All pairings of stubs, quotient by duplicate permutations or stub order.
        opts={tuple(sorted(tuple(sorted((a,b))) for a,b in zip(A,perm))) for perm in set(permutations(D))}
        opts=sorted(x for x in opts if len(set(x))==len(x))
        options.append((p,opts))
    return cells, stubs, options


def profiles():
    return [(2,(1,1)),(2,(1,2)),(2,(2,2)),(3,(1,3)),(3,(2,2)),(3,(2,3)),(4,(2,4))]

if __name__=='__main__':
    for h,ds in profiles():
        for config,c,e in cycle_configurations(h,ds):
            cells,stubs,options=link_options(h,ds,c,e)
            print(h,*ds,len(cells),len(e),len(stubs),len(options))
            print(*[len(t) for t in config])
            print(*[i for pair in cells for i in pair])
            print(*[i for pair in e for i in pair])
            print(*[i for row in stubs for i in row])
            for p,opts in options:
                print(len(opts),len(opts[0]) if opts else 0)
                for opt in opts: print(*[i for edge in opt for i in edge])
