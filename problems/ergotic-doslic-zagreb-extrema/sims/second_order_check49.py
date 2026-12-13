"""Exact construction checks. This is diagnostic, not the asymptotic proof."""
from itertools import combinations
from collections import deque

def evaluate(n,edges,a):
    g=[set() for _ in range(n)]
    for u,v in edges:
        assert u!=v and v not in g[u]
        g[u].add(v);g[v].add(u)
    d=list(map(len,g)); D=0
    for u in range(n):
        ds=[-1]*n;ds[u]=0;q=deque([u])
        while q:
            v=q.popleft()
            for w in g[v]:
                if ds[w]<0:ds[w]=ds[v]+1;q.append(w)
        assert min(ds)>=0;D=max(D,max(ds))
    return D,d,sum(abs(d[u]**a-d[v]**a) for u,v in edges)

def four(r,k,s,L,R,lo=-1):
    # Four positions L,...,L+3 on a path of length L+3+R.
    D=L+3+R;n=D+1+r
    H=list(range(D+1,D+1+k));B=list(range(D+1+k,n))
    E=list(zip(range(D),range(1,D+1)))+list(combinations(H,2))
    E += [(h,b) for h in H for b in B]
    E += [(h,p) for j,h in enumerate(H) for p in range(L+(j>=s),L+3+(j>=s))]
    if lo>=0:E += [(b,L+lo) for b in B]
    return n,E,D,H,B

def two(r,k,L,R):
    N=r+3;H=list(range(k));B=list(range(k,N))
    E=[(u,v) for u,v in combinations(H,2) if (u,v)!=(0,1)]
    E += [(h,b) for h in H for b in B]
    cur=N
    for u,l in [(0,L),(1,R)]:
        for _ in range(l):E.append((u,cur));u=cur;cur+=1
    return cur,E,L+R+2

if __name__=='__main__':
    count=0
    for r in range(1,9):
      for k in range(1,r+1):
       for s in range(k+1):
        for L,R in [(0,0),(0,1),(1,0),(1,1),(1,3)]:
         for lo in [-1,0,3]:
          n,E,D,H,B=four(r,k,s,L,R,lo)
          for a in [1,2,3]:
           got,d,I=evaluate(n,E,a);assert got==D
           assert all(d[h]==r+2 for h in H)
           assert all(d[b]==k+(lo>=0) for b in B)
           # Sum outside term and each cross term and path term separately.
           z=[s,k,k,k-s]
           if lo>=0:z[lo]+=r-k
           p=[1]+[2]*(D-1)+[1]
           for j in range(4):p[L+j]+=z[j]
           exp=k*(r-k)*((r+2)**a-(k+(lo>=0))**a)
           exp+=sum(t*((r+2)**a-p[L+j]**a) for j,t in enumerate([s,k,k,k-s]))
           if lo>=0:exp+=(r-k)*abs((k+1)**a-p[L+lo]**a)
           exp+=sum(abs(p[j]**a-p[j+1]**a) for j in range(D))
           assert I==exp;count+=1
    for r in range(1,9):
      for k in range(2,(r+3)//2+1):
       for L,R in [(1,1),(1,3),(2,2)]:
        n,E,D=two(r,k,L,R)
        for a in [1,2,3]:
         got,d,I=evaluate(n,E,a);assert got==D
         assert I==k*(r+3-k)*((r+2)**a-k**a)+2*((r+2)**a-1);count+=1
    n,E,D,_,_=four(60,21,10,1,1)
    got,d,I=evaluate(n,E,1);assert got==D==5 and I==36300
    best=max(k*(63-k)*(62-k)+122 for k in range(2,32));assert best==36284
    print('Exact graph diameter, degree and score checks:',count,'; r=60 counterexample:',I,'>',best)
