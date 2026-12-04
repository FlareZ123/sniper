"""Geodesics of compatible injective frames, exact finite-field diagnostics."""
from itertools import product
from random import Random
from collections import deque
from unanchored_cycle_agent47 import eye,tr,mm,mv,sub,add,rank,inv,null,basis,inside

def z(n):return [0]*n
def lc(c,rows,n,p):
    return [sum(x*y for x,y in zip(c,col))%p for col in zip(*rows)] if rows else z(n)
def ext(v,n,p):return basis(v+eye(n),p)
def conf(V,W,p):
    t=len(V[0])
    D=sub(W,V,p)
    return rank(D,p)+t-rank([a+b for a,b in zip(V,D)],p)
def step(V,W,p):
    r=len(V);t=len(V[0]);s=r-t
    if not conf(V,W,p):return W
    assert s>0
    G=tr(ext(tr(V),r,p)); Z=mm(inv(G,p),W,p)
    A=Z[:t];B=Z[t:];I=eye(t)
    KB=null(B,p);EB=ext(KB,t,p)
    H=EB[len(KB):]
    Bim=[mv(B,x,p) for x in H]
    R=ext(Bim,s,p)
    D=sub(A,I,p)
    images=[mv(D,x,p) for x in H]+[z(t)]*(s-len(H))
    K=mm(tr(images),inv(tr(R),p),p)
    Ap=sub(A,mm(K,B,p),p)
    E=sub(Ap,I,p)
    c=conf(V,W,p);assert rank(E,p)==c
    F0=null(E,p);H0=null(Ap,p);delta=min(s,c)
    dom=ext(F0+H0,t,p)
    vals=[z(s) for _ in F0]+[mv(B,x,p) for x in H0]
    seen=vals[len(F0):]
    for e in eye(s):
        if len(seen)>=delta:break
        if not inside(e,seen,p):seen.append(e);vals.append(e)
    vals += [z(s)]*(t-len(vals))
    T=mm(tr(vals),inv(tr(dom),p),p)
    assert rank(T,p)==delta
    F=sub(B,T,p)
    H=ext(H0,t,p)[len(H0):]
    Aimages=[mv(Ap,x,p) for x in H]
    Yvalues=[mv(F,x,p) for x in H]+[z(s)]*(t-len(H))
    Y=mm(tr(Yvalues),inv(tr(ext(Aimages,t,p)),p),p)
    assert mm(Y,Ap,p)==F
    X=mm(G,add(I,mm(K,Y,p),p)+Y,p)
    assert rank(X,p)==t and conf(V,X,p)==0
    assert conf(X,W,p)==c-delta
    return X
def path(V,W,p):
    r=len(V);t=len(V[0]);s=r-t
    if V==W:return [V]
    if s==0:return None
    c=conf(V,W,p)
    ans=[V]
    while conf(ans[-1],W,p):
        ans.append(step(ans[-1],W,p))
    if ans[-1]!=W:ans.append(W)
    assert len(ans)-1==1+(c+s-1)//s
    assert all(conf(a,b,p)==0 for a,b in zip(ans,ans[1:]))
    return ans
def frames(t,r,p):
    mats=[]
    for cols in product(product(range(p),repeat=r),repeat=t):
        if rank([list(c) for c in cols],p)==t:
            mats.append(tr([list(c) for c in cols]))
    return mats
def tests():
    ex=0
    for p,t,r in [(2,1,2),(2,2,3),(2,3,4),(2,2,4),(3,1,2),(3,2,3)]:
        V=eye(t)+[[0]*t]*(r-t)
        fs=frames(t,r,p)
        # GL acts transitively on starting frames; test every destination.
        root=fs.index(V);dist={root:0};todo=deque([root])
        # BFS graph in 2^4 t=3 and 3^3 t=2 can be large; compute neighbors
        # on demand from the exact common-left-inverse criterion.
        while todo:
            i=todo.popleft()
            if len(dist)==len(fs):break
            for j in range(len(fs)):
                if j not in dist and conf(fs[i],fs[j],p)==0:
                    dist[j]=dist[i]+1;todo.append(j)
        assert len(dist)==len(fs)
        for j,W in enumerate(fs):
            P=path(V,W,p)
            assert len(P)-1==dist[j]
        ex+=len(fs)
        print("exhaustive",p,t,r,len(fs),max(dist.values()),flush=True)
    rng=Random(47181204);rd=0
    for p in (2,3,5,7):
        for _ in range(120):
            t=rng.randrange(1,11);r=t+rng.randrange(1,5)
            def randf():
                while True:
                    a=[[rng.randrange(p) for _ in range(t)] for _ in range(r)]
                    if rank(a,p)==t:return a
            V,W=randf(),randf()
            path(V,W,p);rd+=1
        print("random",p,rd,flush=True)
    print("PASS",ex,"exhaustive destinations; ",rd,"random frame pairs")
if __name__=="__main__":tests()
