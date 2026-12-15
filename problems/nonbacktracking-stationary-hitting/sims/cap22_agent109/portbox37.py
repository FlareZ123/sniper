"""Exact small-shore elimination via balanced terminal energy sandwiches."""
from fractions import Fraction as F
from itertools import combinations,product,permutations
from functools import lru_cache
from cap22_profiles109 import floor,up,down
from spectral37 import shore_upper
def inverse(a):
    n=len(a);a=[list(map(F,row))+[F(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        p=next(j for j in range(i,n) if a[j][i]);a[i],a[p]=a[p],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(n):
            if i!=j and a[j][i]:
                v=a[j][i];a[j]=[x-v*y for x,y in zip(a[j],a[i])]
    return tuple(tuple(row[n:]) for row in a)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def mv(M,x):return tuple(dot(row,x) for row in M)
def quad(M,x):return dot(x,mv(M,x))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def unit(n,i):return tuple(F(j==i) for j in range(n))
def green(n,edges):
    g=n-1;lap=[[F(0)]*g for _ in range(g)]
    for i,j in edges:
        if i!=g:lap[i][i]+=1
        if j!=g:lap[j][j]+=1
        if i!=g and j!=g:lap[i][j]-=1;lap[j][i]-=1
    inv=inverse(lap)
    return tuple(tuple(r)+(F(0),) for r in inv)+((F(0),)*n,)
def permutations_groups(groups,n):
    for pp in product(*(permutations(g) for g in groups)):
        p=list(range(n))
        for g,h in zip(groups,pp):
            for i,j in zip(g,h):p[i]=j
        yield tuple(p)
@lru_cache(None)
def templates(k,b,flags,dc,large_b,large_colors):
    m=len(dc);n=len(b);K=sum(b);p=len(large_b);assert (n==9 or (n==10 and k==0)) and sum(large_b)==K
    active=[i for i in range(m) if (b[i] if n==10 else dc[i] or b[i])]
    mg={}
    for i in active:mg.setdefault((b[i],flags[i]),[]).append(i)
    groups=tuple(tuple(g) for g in mg.values());perms=tuple(permutations_groups(groups,n))
    lg={}
    for i,c in enumerate(large_colors):lg.setdefault(c,[]).append(i)
    lg=tuple(tuple(g) for g in lg.values());seen=set();out=[]
    smallp=[i for i in range(n) if b[i]]
    cand=tuple(combinations([i for i in range(m) if dc[i]],2))
    assignments=tuple(tuple(combinations(smallp,d)) for d in large_b)
    def missing():
        if n==9:
            yield from combinations(cand,sum(dc)//2);return
        bulk=[i for i in range(m) if not b[i]];assert all(dc[i]==1 for i in bulk)
        cand2=tuple(combinations(active,2))
        for mask in range(1<<len(cand2)):
            ee=[e for j,e in enumerate(cand2) if mask>>j&1]
            req=[dc[i]-sum(i in e for e in ee) for i in active]
            if min(req,default=0)<0 or sum(req)>len(bulk) or (len(bulk)-sum(req))%2:continue
            j=0
            for i,d in zip(active,req):
                ee.extend((min(i,x),max(i,x)) for x in bulk[j:j+d]);j+=d
            ee.extend((bulk[h],bulk[h+1]) for h in range(j,len(bulk),2))
            yield tuple(sorted(ee))
    for miss in missing():
        if tuple(sum(i in e for e in miss) for i in range(m))!=dc:continue
        es=tuple(e for e in combinations(range(m),2) if e not in miss)
        if k:es+=tuple((i,m) for i,f in enumerate(flags) if f)
        G=None
        for mat in product(*assignments):
            if any(tuple(mat[i] for i in g)!=tuple(sorted(mat[i] for i in g)) for g in lg):continue
            if tuple(sum(j in t for t in mat) for j in range(n))!=b:continue
            def key(perm):
                mm=tuple(sorted(tuple(sorted((perm[i],perm[j]))) for i,j in miss))
                mc=[tuple(sorted(perm[j] for j in t)) for t in mat]
                for g in lg:
                    for i,t in zip(g,sorted(mc[i] for i in g)):mc[i]=t
                return mm,tuple(mc)
            canonical=min(key(perm) for perm in perms)
            if canonical in seen:continue
            seen.add(canonical)
            if G is None:G=green(n,es)
            cross=tuple((i,j) for i,t in enumerate(mat) for j in t)
            out.append((es,cross,G))
    return tuple(out)
def interval(H,i,j):
    di,dj=H.D[i]-H.b[i],H.D[j]-H.b[j];lo=floor(di,dj)
    if j==H.m:
        x=tuple(F(int(h==i))-F(H.flags[h],H.t) for h in range(H.m));hi=F(1,H.t)+H.ordinary_energy(x)
        if H.flags[i]:hi=min(hi,F(1))
        else:lo=max(lo,down(F(1,di)+F(1,dj)))
    else:
        x=tuple(F(int(h==i)-int(h==j)) for h in range(H.m));hi=H.ordinary_energy(x)
        if H.refine is not None and H.v in (i,j):
            v=j if i==H.v else i
            if v in H.neigh:hi=min(hi,H.edge_upper(i,j))
            else:lo=max(lo,down(F(1,di)+F(1,dj)))
        if H.k and H.flags[i] and H.flags[j]:hi=hi/(1+hi/2)
    hi=min(hi,shore_upper(H,i,j,edge=False))
    assert lo<=hi,(H.data(),i,j,lo,hi)
    return lo,hi
@lru_cache(None)
def box(H):
    p=len(H.ports);mid=[[F(0)]*p for _ in range(p)];rad=[[F(0)]*p for _ in range(p)]
    for a,b in combinations(range(p),2):
        lo,hi=interval(H,H.ports[a],H.ports[b]);mid[a][b]=mid[b][a]=(lo+hi)/2;rad[a][b]=rad[b][a]=(hi-lo)/2
    U=tuple(tuple(-mid[i][j]/2+(sum(rad[i])/2 if i==j else 0) for j in range(p)) for i in range(p))
    L=tuple(tuple(-mid[i][j]/2-(sum(rad[i])/2 if i==j else 0) for j in range(p)) for i in range(p))
    sp=tuple(tuple(F(i==j,16) for j in range(p)) for i in range(p))
    return U,L,sp
def spd(M):
    M=[list(r) for r in M]
    for i in range(len(M)):
        if M[i][i]<=0:return False
        for j in range(i+1,len(M)):
            for k in range(i+1,len(M)):M[j][k]-=M[j][i]*M[i][k]/M[i][i]
    return True
class MinEnergy:
    def __init__(self,U,G,cross):
        self.U,self.G,self.cross=U,G,cross;self.K=K=len(cross);self.p=p=len(U);self.n=n=len(G)
        pi=tuple(unit(p,i) for i,j in cross);qi=tuple(unit(n,j) for i,j in cross)
        self.P=tuple(sub(pi[-1],v) for v in pi[:-1]);self.Q=tuple(sub(v,qi[-1]) for v in qi[:-1])
        self.p0=tuple(sum(v[i] for v in pi)/K for i in range(p));self.q0=tuple(sum(v[j] for v in qi)/K for j in range(n))
        H=tuple(tuple(F(1+int(i==j))+dot(self.P[i],mv(U,self.P[j]))+dot(self.Q[i],mv(G,self.Q[j])) for j in range(K-1)) for i in range(K-1))
        self.valid=spd(H);self.inv=inverse(H) if self.valid else None
    def value(self,i,j,cross):
        if cross:z=sub(unit(self.p,i),self.p0);v=sub(self.q0,unit(self.n,j));base=F(1,self.K)
        else:z=(F(0),)*self.p;v=sub(unit(self.n,i),unit(self.n,j));base=F(0)
        uz=mv(self.U,z);gv=mv(self.G,v)
        c=tuple(dot(a,uz)+dot(b,gv) for a,b in zip(self.P,self.Q))
        return base+dot(z,uz)+dot(v,gv)-quad(self.inv,c)
@lru_cache(None)
def options(H,S):
    if not (S.s==9 or (S.s==10 and S.k==0)):return ()
    colors=[]
    for i in H.ports:
        color=(H.b[i],int(i==H.m),H.flags[i] if i<H.m else -1)
        if H.refine is not None:color+=(int(i==H.v),int(i in H.neigh))
        colors.append(color)
    U,L,sp=box(H);ans=[]
    for es,cross,G in templates(S.k,S.b,S.flags,S.dc,tuple(H.b[i] for i in H.ports),tuple(colors)):
        upper=MinEnergy(U,G,cross);assert upper.valid
        low=[MinEnergy(v,G,cross) for v in (L,sp)];low=[x for x in low if x.valid]
        short=MinEnergy(tuple((F(0),)*len(U) for _ in U),G,cross);assert short.valid;low.append(short)
        def bounds(i,j,t):
            h=up(upper.value(i,j,t));l=max(down(v.value(i,j,t)) for v in low)
            assert l<=h,(i,j,t,l,h);return max(F(0),l),min(F(1),h)
        ints=tuple((i,j,*bounds(i,j,False)) for i,j in es);xs=tuple((i,j,*bounds(i,j,True)) for i,j in cross)
        ans.append((ints,xs))
    return tuple(ans)
