#!/usr/bin/env python3
"""Exact checker for rank-six top-down enumeration; standard library only.
The input line is row-coordinate mask, column-evaluation mask, row/column counts.
Every set bit at position x-1 denotes nonzero binary vector x (1<=x<=63).
"""
from collections import Counter, defaultdict
from functools import lru_cache
import sys
P = 101

def vectors(mask):
    return [x for x in range(1,64) if mask>>(x-1)&1]

def bits(x):
    return [(x>>i)&1 for i in range(6)]

def insert(v, basis):
    v = v[:]
    for i,b in enumerate(basis):
        if b is not None and v[i]:
            c=v[i];v=[(x-c*y)%P for x,y in zip(v,b)]
    for i,c in enumerate(v):
        if c:
            basis[i]=[x*pow(c,-1,P)%P for x in v]
            return True
    return False

def reconstruct(mask, expected):
    X = [bits(x) for x in vectors(mask)]
    B=[]; echelon=[None]*6
    for x in X:
        if insert(x,echelon): B.append(x)
        if len(B)==6: break
    assert len(B)==6
    A=[x+[int(i==j) for j in range(6)] for i,x in enumerate(B)]
    for j in range(6):
        k=next(k for k in range(j,6) if A[k][j]);A[j],A[k]=A[k],A[j]
        v=pow(A[j][j],-1,P);A[j]=[x*v%P for x in A[j]]
        for k in range(6):
            if k!=j:
                c=A[k][j];A[k]=[(x-c*y)%P for x,y in zip(A[k],A[j])]
    cols=[];actual=0
    for y in range(1,64):
        a=[sum(A[i][6+j] for j in range(6) if y>>j&1)%P for i in range(6)]
        v=[sum(xi*ai for xi,ai in zip(x,a))%P for x in X]
        if any(z not in (0,1) for z in v):continue
        actual|=1<<(y-1);cols.append(sum(z<<i for i,z in enumerate(v)))
    assert actual==expected and len(set(cols))==len(cols) and all(cols)
    return transpose(cols,len(X)),len(cols)

def transpose(rows,m):
    ans=[0]*m
    for i,row in enumerate(rows):
        while row:
            b=row&-row;ans[b.bit_length()-1]|=1<<i;row^=b
    return ans

def atomic_indices(rows):
    assert all(rows) and len(set(rows))==len(rows)
    kept=[]
    for i,x in enumerate(rows):
        parts=[r for r in rows if r!=x and r&~x==0]
        @lru_cache(None)
        def split(t):
            if not t:return True
            bit=t&-t
            return any((r&bit and r&~t==0 and split(t^r)) for r in parts)
        if not split(x):kept.append(i)
    return kept

def reduce(rows,m):
    rs=[rows[i] for i in atomic_indices(rows)]
    cs=transpose(rs,m);cs=[cs[i] for i in atomic_indices(cs)]
    return transpose(cs,len(rs)),len(cs)

def orient(rows,m):
    return (rows,m) if len(rows)<=m else (transpose(rows,m),len(rows))

class Graph:
    def __init__(self,rows,m):
        self.rows=tuple(rows);self.n=len(rows);self.m=m;self.cols=tuple(transpose(rows,m))
        n=self.n;N=n+m
        assert all(rows) and all(self.cols)
        nei=[tuple(n+j for j in range(m) if r>>j&1) for r in rows]+[tuple(i for i in range(n) if c>>i&1) for c in self.cols]
        colors=tuple(0 if i<n else 1 for i in range(N))
        for _ in range(N):
            sig=[(colors[i],tuple(sorted(colors[j] for j in nei[i]))) for i in range(N)]
            keys={s:i for i,s in enumerate(sorted(set(sig)))}
            nc=tuple(keys[s] for s in sig)
            if nc==colors:break
            colors=nc
        self.rc=colors[:n];self.cc=colors[n:]
        self.pair=[tuple((a&b).bit_count() for b in rows) for a in rows]
        rsign=sorted((self.rc[i],rows[i].bit_count(),tuple(sorted((self.rc[j],self.pair[i][j]) for j in range(n)))) for i in range(n))
        csign=sorted((self.cc[i],self.cols[i].bit_count(),tuple(sorted((self.cc[j],(self.cols[i]&self.cols[j]).bit_count()) for j in range(m)))) for i in range(m))
        self.key=(n,m,tuple(rsign),tuple(csign))

def isomorphic(A,B):
    if A.key!=B.key:return False
    n,m=A.n,A.m
    # The column signatures retain exact incidence on all matched rows.
    # At full depth equality of these multisets IS a column bijection.
    def go(done,used,sa,sb):
        if len(done)==n:return True
        best=None;can=None
        old={i for i,j in done}
        for i in range(n):
            if i in old:continue
            v=[j for j in range(n) if not used>>j&1 and A.rc[i]==B.rc[j] and A.rows[i].bit_count()==B.rows[j].bit_count() and all(A.pair[i][x]==B.pair[j][y] for x,y in done)]
            if not v:return False
            if can is None or len(v)<len(can):best,can=i,v
            if len(can)==1:break
        i=best
        a=tuple(2*s+((A.rows[i]>>k)&1) for k,s in enumerate(sa))
        wanted=Counter(zip(A.cc,a))
        for j in can:
            b=tuple(2*s+((B.rows[j]>>k)&1) for k,s in enumerate(sb))
            if Counter(zip(B.cc,b))==wanted and go(done+[(i,j)],used|(1<<j),a,b):return True
        return False
    return go([],0,(0,)*m,(0,)*m)

def load_catalog(path):
    f=iter(open(path).read().split());n=int(next(f));g=defaultdict(list)
    for _ in range(n):
        r,c,k=map(int,[next(f) for j in range(3)]);assert 0<k<=12
        rows=[int(next(f),16) for j in range(r)];assert all(0<u<1<<c for u in rows)
        rem=rows[:]
        for j in range(k):
            a,b=int(next(f),16),int(next(f),16);assert 0<a<1<<r and 0<b<1<<c
            for u in range(r):
                if a>>u&1:assert rem[u]&b==b;rem[u]^=b
        assert not any(rem)
        q=Graph(*orient(rows,c));g[q.key].append(q)
        if r==c:
            q=Graph(transpose(rows,c),r);g[q.key].append(q)
    assert next(f,None) is None
    return g,n

def main():
    cat,n=load_catalog(sys.argv[1]);count=Counter()
    for line in sys.stdin:
        mask,cols,r,c=map(int,line.split())
        assert mask.bit_count()==r and cols.bit_count()==c and r>=c>=13
        rows,m=reconstruct(mask,cols);assert len(rows)==r and m==c
        rows,m=reduce(rows,m)
        if min(len(rows),m)<=12:count['atoms']+=1;continue
        q=Graph(*orient(rows,m))
        ok=any(isomorphic(q,g) for g in cat[q.key])
        if not ok and q.n==q.m:
            q=Graph(transpose(q.rows,q.m),q.n);ok=any(isomorphic(q,g) for g in cat[q.key])
        if not ok:raise RuntimeError(f'UNCERTIFIED {mask} {cols} {r} {c} reduced {len(rows)} {m}')
        count['catalog']+=1
    assert count.total()>0
    print('CERTIFIED catalog',n,'exceptions',count.total(),'atoms',count['atoms'],'matched',count['catalog'])
if __name__=='__main__':main()
