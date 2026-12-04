from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import sys

def solve(k,D):
    V=[(0,b) for b in range(1,D+1)]+[(a,b) for a in range(1,k+2) for b in range(-D,1 if a==k+1 else D+1)]
    lookup={x:i for i,x in enumerate(V)}
    edges=[set() for _ in range(60)]
    def add(y,z,s,terms):
        if any(c<=0 or x not in lookup for c,x in terms):return
        R=F(1,y)-(F(s,z) if s else 0)
        assert sum(c for c,x in terms)==R
        assert sum(c*x[0] for c,x in terms)==1
        assert sum(c*x[1] for c,x in terms)==-s
        if any((60*c*x[0]).denominator!=1 for c,x in terms):return
        support=1<<lookup[(0,y)]
        if s:support|=1<<lookup[(0,z)]
        for c,x in terms:support|=1<<lookup[x]
        for r in range(60):
            if all((c*(x[0]*r+x[1])).denominator==1 for c,x in terms):edges[r].add(support)
    for y in range(1,k+2):
        for z,s in [(1,0)]+[(z,s) for z in range(y+1,D+1) for s in range(1,7)]:
            R=F(1,y)-(F(s,z) if s else 0)
            if R<F(1,k+1):continue
            for a in range(1,k+2):
                if a*R==1:
                    u=-F(s)/R
                    if u.denominator==1:add(y,z,s,[(R,(a,int(u)))])
                    for u,v in combinations(range(-D,1 if a==k+1 else D+1),2):
                        alpha=(R*v+s)/(v-u);beta=R-alpha
                        add(y,z,s,[(alpha,(a,u)),(beta,(a,v))])
                for b in range(a+1,k+2):
                    alpha=(b*R-1)/(b-a);beta=R-alpha
                    if alpha<=0 or beta<=0:continue
                    for u in range(-D,D+1):
                        v=(-s-alpha*u)/beta
                        if v.denominator==1:add(y,z,s,[(alpha,(a,u)),(beta,(b,int(v)))])
    def bits(m):
        while m:
            x=m&-m;m-=x;yield x.bit_length()-1
    @lru_cache(maxsize=20000)
    def additive(Rmask):
        red=[V[i] for i in bits(Rmask)]
        sums=[{(0,0)}]
        for n in range(1,k+1):
            sums.append({(a+c,b+d) for a,b in sums[-1] for c,d in red if a+c<=k+1})
        Bmask=0
        for x in sums[k]:
            if x in lookup:Bmask|=1<<lookup[x]
        for a,b in red:
            for m in range(1,k+1):
                for c,d in sums[k-m]:
                    if (a-c)%m or (b-d)%m:continue
                    x=((a-c)//m,(b-d)//m)
                    if x in lookup:Bmask|=1<<lookup[x]
        return Bmask
    counts=[]
    for r,E in enumerate(edges):
        E0=[]
        for e in sorted(E,key=lambda x:(x.bit_count(),x)):
            if not any((e&f)==f for f in E0):E0.append(e)
        nodes=0
        def dfs(R,B):
            nonlocal nodes
            nodes+=1
            while True:
                R0,B0=R,B
                B|=additive(R)
                if R&B:return False
                active=[]
                for e in E0:
                    if e&R:continue
                    u=e&~B
                    if not u:return False
                    if u&(u-1)==0:R|=u
                    else:active.append(u)
                if R&B:return False
                if (R,B)==(R0,B0):break
            if not active:return True
            u=min(active,key=lambda m:m.bit_count())
            freq={i:sum((e>>i)&1 for e in active) for i in bits(u)}
            v=1<<max(freq,key=freq.get)
            return dfs(R|v,B) or dfs(R,B|v)
        assert not dfs(0,0),(k,D,r)
        counts.append(nodes)
    print('UNSAT',k,D,len(V),min(map(len,edges)),max(map(len,edges)),sum(counts),max(counts),flush=True)
if __name__=='__main__':
    for k,D in [(2,18),(3,18),(4,10),(5,10),(6,12)]:
        if len(sys.argv)==1 or k==int(sys.argv[1]):solve(k,D)
