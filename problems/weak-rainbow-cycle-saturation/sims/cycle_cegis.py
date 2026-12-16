"""Exact counterexample-guided weak-rainbow cycle saturation (stdlib)."""
from itertools import combinations
from functools import lru_cache

def matching(constraints):
    @lru_cache(None)
    def go(cs,usedC,usedJ):
        if not cs:return ()
        best=None;score=10**100
        for C,J in cs:
            a=C&~usedC;b=J&~usedJ;s=a.bit_count()*b.bit_count()
            if not s:return None
            if s<score:score=s;best=(a,b)
            if s==1:break
        a,b=best
        while a:
            c=a&-a;a-=c;jj=b
            while jj:
                j=jj&-jj;jj-=j
                rest=tuple((C,J) for C,J in cs if not (C&c and J&j))
                out=go(rest,usedC|c,usedJ|j)
                if out is not None:return ((c.bit_length()-1,j.bit_length()-1),)+out
        return None
    return go(tuple(constraints),0,0)

class Closure:
    def __init__(self,n,E,C,k):
        self.n=n;self.k=k;self.edges=list(combinations(range(n),2));self.M=len(self.edges)
        self.id=[[-1]*n for _ in range(n)]
        for i,(x,y) in enumerate(self.edges):self.id[x][y]=self.id[y][x]=i
        labels={c:i for i,c in enumerate(sorted(set(C)))};self.L=len(labels)
        self.I={self.id[x][y]:labels[c] for (x,y),c in zip(E,C)}
        self.N=[0]*n;self.A=[0]*n;self.pres=set(self.I)
        for e in self.I:
            x,y=self.edges[e];self.N[x]|=1<<y;self.N[y]|=1<<x
        self.stats=[0,0,0]
    def rainbow_path(self,x,y,e,match):
        n,k,id,N,A,I,L=self.n,self.k,self.id,self.N,self.A,self.I,self.L
        colors={j:c for c,j in match};target=1<<colors.get(e,L+e);ym=1<<y
        def label(j):return 1<<(I[j] if j in I else colors.get(j,L+j))
        def dfs(v,h,used,usedc,C,J):
            if h==1:
                if not N[v]&ym:return None
                j=id[v][y];b=label(j)
                if usedc&b:return None
                return (C|b,J) if j in I else (C,J|(1<<j))
            avail=N[v]&~used&~ym
            for opts in (avail&A[v],avail&~A[v]):
                while opts:
                    w=opts&-opts;opts-=w;u=w.bit_length()-1;j=id[v][u];b=label(j)
                    if usedc&b:continue
                    if j in I:out=dfs(u,h-1,used|w,usedc|b,C|b,J)
                    else:out=dfs(u,h-1,used|w,usedc|b,C,J|(1<<j))
                    if out is not None:return out
            return None
        return dfs(x,k,1<<x,target,0,1<<e)
    def valid(self,x,y,e):
        cs=[];self.stats[0]+=1
        while True:
            M=matching(cs);self.stats[1]+=1
            if M is None:return True
            P=self.rainbow_path(x,y,e,M)
            if P is None:return False
            if P[0]==0:return True
            assert P not in cs,(P,cs,M)
            cs.append(P);self.stats[2]=max(self.stats[2],len(cs))
    def run(self):
        order=[];missing=set(range(self.M))-self.pres
        while missing:
            progress=False
            for e in sorted(missing):
                x,y=self.edges[e]
                if self.valid(x,y,e):
                    self.N[x]|=1<<y;self.N[y]|=1<<x;self.A[x]|=1<<y;self.A[y]|=1<<x
                    missing.remove(e);order.append((x,y));progress=True
            if not progress:break
        return not missing,order

def solve(n,E,C,k):
    s=Closure(n,E,C,k);ok,o=s.run();return ok,o,s.stats

def windmill(k):
    L1=list(range(k));L2=[0]+list(range(k,2*k-1))
    return list(zip(L1,L1[1:]+L1[:1]))+list(zip(L2,L2[1:]+L2[:1]))

def attach(E,n,h,L):
    c=[h]+list(range(n,n+L-1));return E+list(zip(c,c[1:]+c[:1]))
