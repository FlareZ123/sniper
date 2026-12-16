from itertools import product, permutations
from collections import Counter
from functools import lru_cache
p=7;d=3
V=[v for v in product((-1,0,1),repeat=d) if any(v) and next(x for x in v if x)==1]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def norm(x):
    z=next((x for x in x if x%p),None)
    if z is None:return None
    u=pow(z,-1,p);return tuple(t*u%p for t in x)
P=sorted({norm(x) for x in product(range(p),repeat=d) if any(x)})
Z=[sum(1<<j for j,v in enumerate(V) if dot(v,x)%p==0) for x in P]
assert all(Z)
print('directions',len(P),'mask sizes',Counter(z.bit_count() for z in Z),flush=True)
by=[tuple(i for i,z in enumerate(Z) if z>>j&1) for j in range(len(V))]
G=sorted({tuple(P.index(norm(tuple(s[i]*x[pp[i]] for i in range(d)))) for x in P) for pp in permutations(range(d)) for s in product((-1,1),repeat=d)})
print('group size',len(G),flush=True)
A=set();orbs=[];nodes=Counter();total=0
full=(1<<len(V))-1
def dfs(m,ds):
    global total
    nodes[len(ds)]+=1
    if m==full:
        if len(ds)==8:
            total+=1
            ss=tuple(sorted(ds))
            if ss not in A:
                orb={tuple(sorted(g[i] for i in ss)) for g in G}
                A.update(orb);orbs.append((min(orb),len(orb)))
        return
    if len(ds)==8 or (full^m).bit_count()<8-len(ds):return
    opts=min((tuple(i for i in by[j] if not Z[i]&m) for j in range(len(V)) if not m>>j&1),key=len)
    for i in opts:dfs(m|Z[i],ds+(i,))
dfs(0,())
assert total==len(A)==sum(o for ss,o in orbs)
print('exact covers',total,'orbits',len(orbs),'orbit sizes',Counter(o for ss,o in orbs),'nodes',sorted(nodes.items()),flush=True)
def teich(x):return pow(x,p,p*p)
D=[];labels=[];L=[]
for i,x in enumerate(P):
    coeff=[]
    for v in V:
        y=dot(v,x);l=y%p
        if l==0:coeff.append((v,y//p,True))
        else:
            z=pow(teich(l),-1,p*p);assert (y*z-1)%p==0
            coeff.append((tuple(z*t%p for t in v),((y*z-1)//p)%p,False))
    ds=[];ls=[];lm=[[0]*7 for v in V]
    for b in product(range(p),repeat=d):
        l=tuple(-1 if zero else (dot(v,b)+c)%p for v,c,zero in coeff)
        if any(zero and (dot(v,b)+c)%p==0 for v,c,zero in coeff):continue
        k=len(ds);ds.append(b);ls.append(l)
        for j,z in enumerate(l):
            if z>=0:lm[j][z]|=1<<k
    D.append(ds);labels.append(ls);L.append(lm)
F=[(1<<len(ds))-1 for ds in D]
@lru_cache(None)
def compat(i,j):
    a=F[j]
    out=[]
    for l in labels[i]:
        bad=0
        for k,z in enumerate(l):
            if z>=0:bad|=L[j][k][z]
        out.append(a^bad)
    return out
def solve(ss):
    mask=[F[i] for i in ss]
    i=ss[0];j=next(j for j in range(len(V)) if not Z[i]>>j&1)
    mask[0]&=L[i][j][0]
    C={(i,j):compat(ss[i],ss[j]) for i in range(8) for j in range(8) if i!=j}
    nodes=Counter();chosen={}
    def dfs(mask,depth):
        nodes[depth]+=1
        if depth==8:return dict(chosen)
        i=min((i for i in range(8) if i not in chosen),key=lambda i:mask[i].bit_count())
        m=mask[i]
        while m:
            bit=m&-m;m-=bit;k=bit.bit_length()-1
            new=mask.copy();ok=True
            for j in range(8):
                if j==i or j in chosen:continue
                new[j]&=C[i,j][k]
                if not new[j]:ok=False;break
            if ok:
                chosen[i]=k
                ans=dfs(new,depth+1)
                if ans is not None:return ans
                del chosen[i]
        return None
    ans=dfs(mask,0)
    return ans,nodes
agg=Counter();ns=Counter();maxnodes=0
for k,(ss,o) in enumerate(sorted(orbs)):
    ans,nodes=solve(ss);agg.update(nodes);ns[sum(nodes.values())]+=1
    maxnodes=max(maxnodes,sum(nodes.values()))
    if ans:
        S=[(0,0,0)]
        for j,z in ans.items():
            i=ss[j];b=D[i][z];x=tuple(y+7*t for y,t in zip(P[i],b))
            S.extend(tuple(teich(s)*y%49 for y in x) for s in range(1,7))
        assert len(S)==49 and all(len({dot(v,x)%49 for x in S})==49 for v in V)
        print('FULL WITNESS',ss,S,flush=True);break
    if k%100==0:print('excluded',k+1,'/',len(orbs),'nodes',sum(agg.values()),'cache',compat.cache_info(),flush=True)
else:print('all excluded',len(orbs),'nodes',sorted(agg.items()),'max',maxnodes,'distinct node counts',len(ns),flush=True)
