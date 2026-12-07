from itertools import combinations, product
from collections import Counter

def native_dist(t):
    n=3*t+1
    adj=[[] for _ in range(n)]
    for i in range(t):
        a=3*i
        for x,y in [(a,a+2),(a+2,a+1),(a+1,a+3),(a+3,a)]:
            adj[x].append(y);adj[y].append(x)
    D=[[0]*n for _ in range(n)]
    for u in range(n):
        def go(v,mask,l):
            D[u][v]=max(D[u][v],l)
            for w in adj[v]:
                if not (mask>>w&1):go(w,mask|(1<<w),l+1)
        go(u,1<<u,0)
    return D

def closed_masks(D):
    n=len(D);N=(1<<n)-1
    W=[[sum(1<<w for w in range(n) if w!=u and w!=v and D[w][u]==D[w][v]) for v in range(n)] for u in range(n)]
    def closure(m):
        while True:
            mm=m
            I=[i for i in range(n) if m>>i&1]
            for u,v in combinations(I,2):mm|=W[u][v]
            if mm==m:return m
            m=mm
    # NextClosure, includes empty and full
    S=0;out=set()
    while True:
        if S not in (0,N):out.add(S)
        for i in reversed(range(n)):
            bit=1<<i
            if not S&bit:
                base=S&(bit-1);T=closure(base|bit)
                if T&(bit-1)==base:
                    S=T;break
        else:return out

def allowed(i,t):return [s for s in (-1,0,1) if 0<=3*i+s<=3*t]
def patterns(n):
    if n==1:return [(-1,),(0,),(1,)]
    if n==2:return list(product((-1,0,1),repeat=2))
    out=[(a,)+(0,)*(n-2)+(b,) for a in (0,1) for b in (-1,0)]
    out += [(-1,)*(n-1)+(b,) for b in (-1,0)]
    out += [(a,)+(1,)*(n-1) for a in (0,1)]
    out += [(-1,)*a+(0,)+(1,)*b for a in (1,2) for b in (1,2) if a+b+1==n]
    return out

def predicted(t):
    out={}
    for i in range(t+1):
        for s in allowed(i,t):out[1<<(3*i+s)]=(i,1,(s,))
    for d in range(1,t+1,2):
        for i in range(t+1):
            for n in range(2,(t-i)//d+2):
                for p in patterns(n):
                    if all(s in allowed(i+k*d,t) for k,s in enumerate(p)):
                        m=sum(1<<(3*(i+k*d)+s) for k,s in enumerate(p))
                        assert m not in out
                        out[m]=(i,d,p)
    return out

def f(x,y):return int(y==1)-int(x==-1)
def maximal_pred(t,i,d,p):
    n=len(p);j=i+(n-1)*d
    if n==1:return False
    if n==2:
        if p==(-1,1):return d%3!=0
        if d>1:return False
        left=i>0 and any(f(x,p[1])==p[0] for x in allowed(i-1,t))
        right=j<t and any(f(p[0],x)==p[1] for x in allowed(j+1,t))
        return not(left or right)
    if -1 in p[:-1] and 1 in p[1:]:
        a=p.index(0);b=n-a-1
        return not ((a==1 and i-d>=1) or (b==1 and j+d<=t-1))
    if d>1:return False
    if p[1]==0:return (i==0 or p[0]==1) and (j==t or p[-1]==-1)
    if p[1]==1:
        return maximal_pred(t,t-j,d,tuple(-s for s in reversed(p)))
    assert p[1]==-1
    return i==1 and not((p[-1]==-1 and j<t) or (p[-1]==0 and n==3 and j+1<t))

for t in range(1,13):
    D=native_dist(t)
    for u,v in combinations(range(len(D)),2):
        assert D[u][v]==v-u+int(u%3!=0)+int(v%3!=0),(t,u,v,D[u][v])
    actual=closed_masks(D);pred=predicted(t)
    assert actual==set(pred),(t,actual-set(pred),set(pred)-actual)
    maxim={m for m in actual if not any(m!=s and m&s==m for s in actual)}
    mp={m for m,data in pred.items() if maximal_pred(t,*data)}
    assert maxim==mp,(t,[(pred[m]) for m in maxim-mp],[(pred[m]) for m in mp-maxim])
    print(t,len(actual),len(maxim),dict(sorted(Counter(m.bit_count() for m in maxim).items())),flush=True)
