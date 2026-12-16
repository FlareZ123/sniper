"""Independent edge-cut DP for WOWII 351/354, Python 3, no dependencies."""
from itertools import product
import sys
INF=10**9

def put(d,k,v):
    if v<d.get(k,INF): d[k]=v

def solve(N, mode, W=1, J=1, heights=False):
    # Vertex labels: degree class 0=leaf,1=degree two,2=degree >=3,
    # selection d, A membership a (omitted for 354), H membership h.
    L=[(t,d,a,h) for t,d,a,h in product(range(3),range(2),range(2),range(2))
       if (mode==351 and (t!=0 or a==1)) or (mode==354 and a==0)]
    def feat(x):
        t,d,a,h=x
        return (1 if t==0 and mode==351 else 0)|(2 if t==1 else 0)|(4*d)
    def bits(x):
        t,d,a,h=x
        return (a,int(t==1 or h)) if mode==351 else (h,)
    def vertex(x): return W*x[1]-J*sum(bits(x))
    def edge(x,y): return J*sum(a*b for a,b in zip(bits(x),bits(y)))
    def good(x,m):
        t,d,a,h=x
        return bool(m&4) and h==bool(m&2) and (mode==354 or a==(t==0 or bool(m&1)))
    f=[feat(x) for x in L]; ed=[[edge(x,y) for y in L] for x in L]
    P=sorted(set(f))
    # F[x][n] is a child forest of n vertices, keyed by (child count capped
    # at 2, union of child features, 1+max child height), cost includes edges
    # from x to the children but not x's vertex cost. Empty forest height=0.
    F=[[{} for _ in range(N)] for x in L]
    for i in range(len(L)):F[i][0][(0,0,0)]=0
    # B[n][(parent feature, root label index)] maps height to half cost.
    B=[{} for _ in range(N)]
    # Q[x][n] compresses a single attached child by its feature and height.
    Q=[[{} for _ in range(N)] for x in L]
    for n in range(1,N):
        for i,x in enumerate(L):
            for (count,mask,H),v in F[i][n-1].items():
                if count!=x[0]:continue
                for p in P:
                    if good(x,p|mask):
                        put(B[n].setdefault((p,i),{}),H,v+vertex(x))
        for i,x in enumerate(L):
            if x[0]==0:continue
            for j,y in enumerate(L):
                for H,v in B[n].get((f[i],j),{}).items():
                    put(Q[i][n],(f[j],H+1 if heights else 0),v+ed[i][j])
            # append one child of size k; prior forest has size n-k.
            for k in range(1,n+1):
                for (c,m,H),v in F[i][n-k].items():
                    if x[0]==1 and c:continue
                    for (g,K),w in Q[i][k].items():
                        put(F[i][n],(min(c+1,2),m|g,max(H,K)),v+w)
    ans={}
    for n in range(3,N+1):
        best=INF
        for k in range(1,n//2+1):
            for i,x in enumerate(L):
                for j,y in enumerate(L):
                    left=B[k].get((f[j],i),{});right=B[n-k].get((f[i],j),{})
                    for H,v in left.items():
                        if H in right:best=min(best,v+right[H]+ed[i][j])
        ans[n]=None if best==INF else best
    return ans

if __name__=='__main__':
    a=solve(40,351);b=solve(36,354,heights=True)
    print('351:',a,flush=True);print('354:',b,flush=True)
    assert all(a[n]==0 for n in range(3,40)) and a[40]==-1
    assert b[3] is None and b[4]==1 and all(b[n]==0 for n in range(5,36)) and b[36]==-1
    # Stronger coefficients on all trees through 40 as a smoke test only.
    print('sharp351 finite:',solve(40,351,10,9),flush=True)
    print('sharp354 finite:',solve(40,354,5,4),flush=True)
