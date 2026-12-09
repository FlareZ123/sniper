"""Independent exact finite diagnostics of the geometric matching constructions.
Binary subspaces are represented by bitsets of all their vectors; each
intersection dimension is checked by popcount. No random choices.
"""
from itertools import combinations, product

def span(basis):
    s=[0]
    for x in basis:
        s += [v^x for v in s]
    return s

def subspaces(n,d):
    for piv in combinations(range(n),d):
        places=[(i,j) for i in range(d) for j in range(piv[i]+1,n) if j not in piv]
        for bits in range(1<<len(places)):
            rows=[1<<i for i in piv]
            for k,(i,j) in enumerate(places):
                if bits>>k&1: rows[i]|=1<<j
            yield rows

def mask(rows):
    return sum(1<<v for v in span(rows))

def inter(U,V):
    z=(U&V).bit_count()
    assert z and z&(z-1)==0
    return z.bit_length()-1

def match(xs,ys,adj):
    assert len(xs)==len(ys)
    edges=[[j for j,y in enumerate(ys) if adj(x,y)] for x in xs]
    m={}
    def dfs(i,seen):
        for j in edges[i]:
            if j in seen: continue
            seen.add(j)
            if j not in m or dfs(m[j],seen):
                m[j]=i
                return True
        return False
    for i in range(len(xs)):
        assert dfs(i,set()), (len(xs),i)
    assert len(m)==len(xs)==len(set(m.values()))
    assert all(adj(xs[i],ys[j]) for j,i in m.items())
    return len(m)

def pair_check(vertices,A,B,adj,kind):
    X=[U for U in vertices if U!=B and adj(A,U) and not adj(B,U)]
    Y=[U for U in vertices if U!=A and adj(B,U) and not adj(A,U)]
    CX={}; CY={}
    for U in X: CX.setdefault(kind(U,A,B),[]).append(U)
    for V in Y: CY.setdefault(kind(V,B,A),[]).append(V)
    assert set(CX)==set(CY)
    counts={t:match(CX[t],CY[t],adj) for t in sorted(CX)}
    assert sum(counts.values())==len(X)
    return counts

def grassmann():
    for n in (4,5,6,7):
        vs=[mask(rows) for rows in subspaces(n,2)]
        assert len(vs)==len(set(vs))
        A=mask([1,2])
        for B,W in [(mask([1,4]),mask([1,2,4])),(mask([4,8]),mask([1,2,4,8]))]:
            c=pair_check(vs,A,B,lambda U,V:inter(U,V)==0,lambda U,a,b:inter(U,W))
            print('Grassmann n=',n,'j=',inter(A,B),'types=',c)

def halfspin():
    n=5; E=(1<<n)-1
    vertices=[]
    for t in (1,3,5):
        for rows in subspaces(n,t):
            ann=[x for x in range(1,1<<n) if all((x&r).bit_count()%2==0 for r in rows)]
            bs=[]; s={0}
            for x in ann:
                if x not in s:
                    bs.append(x);s.update([v^x for v in list(s)])
            assert len(bs)==n-t
            dual=[next(x for x in range(1<<n) if all((x&b).bit_count()%2==(i==j) for j,b in enumerate(bs))) for i in range(len(bs))]
            for bits in range(1<<(len(bs)*(len(bs)-1)//2)):
                f=[0]*len(bs)
                for k,(i,j) in enumerate(combinations(range(len(bs)),2)):
                    if bits>>k&1:
                        f[i]^=dual[j]; f[j]^=dual[i]
                basis=rows+[(b<<n)|f[i] for i,b in enumerate(bs)]
                vs=span(basis)
                assert len(set(vs))==1<<n
                assert all(((v&E)&(v>>n)).bit_count()%2==0 for v in vs)
                vertices.append(sum(1<<v for v in vs))
    assert len(vertices)==len(set(vertices))==2295
    A=mask([1<<i for i in range(5)])
    for j in (1,3):
        B=mask([1<<i for i in range(j)]+[1<<(n+i) for i in range(j,n)])
        C=A&B
        c=pair_check(vertices,A,B,lambda U,V:inter(U,V)==1,lambda U,a,b:inter(U,C))
        print('Half-spin n=5 q=2 j=',j,'types=',c)

if __name__=='__main__':
    grassmann();halfspin()
