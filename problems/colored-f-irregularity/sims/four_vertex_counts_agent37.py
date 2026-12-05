from math import comb
from collections import Counter

MATRIX = [[1,1,0,0,1],[0,0,0,1,1],[0,1,0,1,1],
          [0,1,1,1,1],[1,0,1,0,0]]

def stair(n):
    return [set(j for j in range(1,n+1)
                if (MATRIX[i-1][n-j] if i<=5 and j>n-5 else i+j>=n+1))
            for i in range(1,n+1)]

def transpose(rows,N):
    cols=[set() for _ in range(N)]
    for i,row in enumerate(rows):
        for j in row: cols[j-1].add(i)
    return cols

def p3(n):
    rows=stair(n); cols=transpose(rows,n)
    a=list(map(len,rows)); c=list(map(len,cols))
    D=[comb(a[i],2)+sum(c[j-1]-1 for j in r) for i,r in enumerate(rows)]
    D += [comb(c[j],2)+sum(a[i]-1 for i in col) for j,col in enumerate(cols)]
    assert min(D)>0 and len(set(D))==2*n,(n,Counter(D).most_common(3))
    assert all(a) and all(c)
    return len(D)

def marker(a,extra):
    m=13*a+89; N=8*m+3; e=[8*a+7+8*t for t in range(13)]
    if extra: e[0]+=2
    residual=e.copy()
    if extra: residual[0]-=1; residual[1]-=1
    sizes=[3]+[8]*m; rows=[set() for _ in range(m+14)]
    j=0; groups=[]
    for s in sizes:
        picks=sorted(range(13),key=lambda t:(-residual[t],t))[:s]
        assert all(residual[t]>0 for t in picks)
        for t in picks: residual[t]-=1
        group=[]
        for t in picks:
            j+=1; rows[m+1+t].add(j); group.append(j)
        groups.append(group)
    assert j==N and all(v==0 for v in residual)
    pref=set()
    for i,g in enumerate(groups):
        pref.update(g); rows[i]=pref.copy()
    if extra:
        N+=1; rows[m+1].add(N); rows[m+2].add(N)
    assert [len(r) for r in rows[m+1:]]==e
    return rows,N

def paw(a,case):
    rows,N=marker(a,case=='T'); A=len(rows); cols=transpose(rows,N)
    d=list(map(len,rows)); h=list(map(len,cols)); E=sum(d)
    if case=='T':
        assert N%2==0 and E%2==0 and all(x%2 for x in d)
        da=[v*(v+N-2) for v in d]
        db=[E+(N-2)*h[j]+2*sum(d[i]-1 for i in c) for j,c in enumerate(cols)]
        T=2*sum(comb(v,2) for v in d)+(N-1)*E
    else:
        assert A%4==1 and all(v%4==3 for v in d)
        da=[E+v*(v+A-3) for v in d]
        db=[(A-1)*h[j]+2*sum(d[i]-1 for i in c) for j,c in enumerate(cols)]
        T=2*sum(comb(v,2) for v in d)+(A-1)*E
    D=da+db+[T]
    assert sum(da+db)==3*T
    assert min(D)>0 and len(set(D))==len(D),(a,case,Counter(D).most_common(4))
    return len(D)

if __name__ == "__main__":
    print('staircase P3',sum(p3(n) for n in range(11,101)))
    print('paw C',sum(paw(a,'C') for a in range(6,47,4)))
    print('paw T',sum(paw(a,'T') for a in range(5,46,2)))
