#!/usr/bin/env python3
"""Exact all-cubic independent five-spoke residual certificate.

Only standard-library Fraction/integer arithmetic; no bound on deeper vertices.
"""
from fractions import Fraction as Q
from itertools import combinations,combinations_with_replacement,permutations,product
from functools import lru_cache
from collections import Counter
from math import ceil,floor,gcd
from q1_five_boundary32 import conduct,firstcap
from q1_four_spoke32 import inverse

@lru_cache(None)
def connected_shapes(e):
    out=[]
    for n in range(2,e+2):
        pairs=list(combinations(range(n),2));P={ij:k for k,ij in enumerate(pairs)}
        for inds in combinations_with_replacement(range(len(pairs)),e):
            deg=[0]*n;adj=[set() for _ in range(n)];ms=[0]*len(pairs)
            for k in inds:
                i,j=pairs[k];deg[i]+=1;deg[j]+=1;adj[i].add(j);adj[j].add(i);ms[k]+=1
            if min(deg)==0 or deg!=sorted(deg):continue
            seen={0};stack=[0]
            while stack:
                v=stack.pop()
                for w in adj[v]-seen:seen.add(w);stack.append(w)
            if len(seen)!=n:continue
            if any(tuple(ms)>tuple(ms[P[tuple(sorted((p[i],p[j])))]] for i,j in pairs) for p in permutations(range(n)) if all(deg[i]==deg[p[i]] for i in range(n))):continue
            col=[-1]*n;col[0]=0;stack=[0];bip=True
            while stack:
                v=stack.pop()
                for w in adj[v]:
                    if col[w]==-1:col[w]=1-col[v];stack.append(w)
                    elif col[w]==col[v]:bip=False
            out.append((tuple(pairs[k] for k in inds),tuple(deg),tuple(col) if bip else None))
    return tuple(out)

@lru_cache(None)
def types(d,e):
    c=1/(Q(2,3)-Q(1,d));R=1/c;p0=1-R;req=4/(5*p0-1)
    out=[]
    for edges,a,col in connected_shapes(e):
        n=len(a)
        opts=[(r,l) for r in range(3,d) for l in ([1,2] if r==3 else [1])]
        for t0,t1 in product(opts,repeat=2) if col is not None else [(t,t) for t in opts]:
            ty=[t0 if col is None or col[i]==0 else t1 for i in range(n)]
            rs=tuple(r for r,l in ty);ls=tuple(l for r,l in ty)
            if any(a[i]>=rs[i] for i in range(n)):continue
            hs=[conduct(3,r) for r in rs]
            diagcap=[a[i]*hs[i]+(rs[i]-a[i])*max(firstcap(rs[i],s) for s in range(3,d)) for i in range(n)]
            cap=[hs[i]-hs[i]**2/diagcap[i] for i in range(n)]
            if any(cap[i]+cap[j]<=req for i,j in edges):continue
            x=R*(1-R);gz0=[x+(1/h)*(1-R-1/h) for h in hs]
            if any(gz0[i]<R/5+1/(a[i]*hs[i]+(rs[i]-a[i])*conduct(rs[i],3)) for i in range(n)):continue
            out.append((edges,rs,ls,a))
    return tuple(out)

def typed_shapes(d):
    yield from types(d,5)
    for e0,rs0,ls0,a0 in types(d,2):
        for e1,rs1,ls1,a1 in types(d,3):
            n=len(rs0)
            yield e0+tuple((i+n,j+n) for i,j in e1),rs0+rs1,ls0+ls1,a0+a1

def direct_graphs(rs,a):
    n=len(rs);pairs=list(combinations(range(n),2));rem=[r-x for r,x in zip(rs,a)];ms=[]
    def go(k):
        if k==len(pairs):
            yield tuple(ms),tuple(rem);return
        i,j=pairs[k];M=min(rem[i],rem[j]);M=min(M,1) if rs[i]!=rs[j] else M
        for m in range(M+1):
            rem[i]-=m;rem[j]-=m;ms.append(m)
            yield from go(k+1)
            ms.pop();rem[i]+=m;rem[j]+=m
    yield from go(0)

def typed_automorphisms(edges,rs,ls,a):
    n=len(rs);E=Counter(tuple(sorted(e)) for e in edges)
    pairs=list(combinations(range(n),2));P={ij:k for k,ij in enumerate(pairs)}
    out=[]
    for p in permutations(range(n)):
        if any((rs[i],ls[i],a[i])!=(rs[p[i]],ls[p[i]],a[p[i]]) for i in range(n)):continue
        if Counter(tuple(sorted((p[i],p[j]))) for i,j in edges)!=E:continue
        out.append(tuple(P[tuple(sorted((p[i],p[j])))] for i,j in pairs))
    return out

def affine_known(d,edges,rs,ls,a):
    R=Q(2,3)-Q(1,d);c=1/R;x=(R*(1-R),-R);hs=[conduct(3,r) for r in rs]
    known={}
    def setk(i,j,co):
        p=tuple(sorted((i,j)));co=tuple(co)
        if p in known:assert known[p]==co
        known[p]=co
    for i in range(5):setk(i,i,x)
    for i,(z,w) in enumerate(edges):
        h,k=hs[z],hs[w];T,V=1/h,1/k;e,f=ls[z],ls[w]
        gz=(x[0]+T*(1-R-T),x[1]-T*((1+e)+R*(e*h-f*k)))
        gw=(x[0]+V*(1-R-V),x[1]-V*((1+f)+R*(f*k-e*h)))
        rz=(T*(1-T),-e*T);rw=(V*(1-V),-f*V)
        Giz=tuple((u+v-r)/2 for u,v,r in zip(x,gz,rz))
        Giw=tuple((u+v-r)/2 for u,v,r in zip(x,gw,rw))
        Gzw=tuple(((c+h+k)*u-h*v)/k for u,v in zip(Giz,gz))
        setk(z+5,z+5,gz);setk(w+5,w+5,gw)
        setk(i,z+5,Giz);setk(i,w+5,Giw);setk(z+5,w+5,Gzw)
    for i,j in combinations(range(5),2):
        if tuple(sorted(edges[i]))==tuple(sorted(edges[j])):
            z,w=edges[i];h,k=hs[z],hs[w]
            setk(i,j,(x[0]-1/(c+h+k),x[1]))
    return known

def shorted_green(d,edges,rs,a,ms,rem):
    n=len(rs);R=Q(2,3)-Q(1,d);c=1/R;hs=[conduct(3,r) for r in rs]
    pairs=list(combinations(range(n),2));D=[c+hs[z]+hs[w] for z,w in edges]
    F=[[Q(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):F[i][i]=a[i]*hs[i]
    for (i,j),m in zip(pairs,ms):
        if not m:continue
        h=m*conduct(rs[i],rs[j]);F[i][i]+=h;F[j][j]+=h;F[i][j]-=h;F[j][i]-=h
    S=[r*conduct(rs[i],3) for i,r in enumerate(rem)];Ssum=sum(S)
    if Ssum:
        for i in range(n):
            F[i][i]+=S[i]
            for j in range(n):F[i][j]-=S[i]*S[j]/Ssum
    for i,(z,w) in enumerate(edges):
        h,k=hs[z],hs[w]
        F[z][z]-=h*h/D[i];F[w][w]-=k*k/D[i]
        F[z][w]-=h*k/D[i];F[w][z]-=h*k/D[i]
    Gz=inverse(F);G=[[Q(0) for _ in range(n+5)] for _ in range(n+5)]
    for i in range(n):
        for j in range(n):G[i+5][j+5]=Gz[i][j]
    for i,(z,w) in enumerate(edges):
        h,k=hs[z],hs[w]
        for j in range(n):G[i][j+5]=G[j+5][i]=(h*Gz[z][j]+k*Gz[w][j])/D[i]
    for i in range(5):
        for j,(z,w) in enumerate(edges):
            G[i][j]=(Q(i==j)+hs[z]*G[i][z+5]+hs[w]*G[i][w+5])/D[j]
    return G

def interval_check(d,shape,ms,rem,known,G):
    edges,rs,ls,a=shape;n=len(rs)
    mS=5+sum(a[i]*ls[i] for i in range(n))+((sum(rs)-10+1)//2)
    if not any(rem):
        mS=5+sum(a[i]*ls[i] for i in range(n))+sum(m*(2 if m>1 else 1) for m in ms)
        maxS=5+sum(a[i]*ls[i] for i in range(n))+sum(m*(2 if rs[i]==rs[j] else 1) for (i,j),m in zip(combinations(range(n),2),ms))
        lo=Q(5,d*maxS)
    else:lo=Q(0)
    hi=Q(5,d*mS)
    def ineq(p,q):
        nonlocal lo,hi
        if q>0:lo=max(lo,-p/q)
        elif q<0:hi=min(hi,p/(-q))
        elif p<0:return False
        return hi>=lo and hi>0
    for (i,j),coef in known.items():
        if i==j and not ineq(coef[0]-G[i][i],coef[1]):return False,'diag'
    for (i,j),coef in known.items():
        if i==j:continue
        ai=known[(i,i)];aj=known[(j,j)]
        for sign in (-1,1):
            if not ineq(ai[0]+aj[0]+2*sign*coef[0]-(G[i][i]+G[j][j]+2*sign*G[i][j]),ai[1]+aj[1]+2*sign*coef[1]):return False,'pair'
    for i,(z,w) in enumerate(edges):
        inds=(i,z+5,w+5)
        for v in product((-1,0,1),repeat=3):
            if sum(x!=0 for x in v)<3 or next(x for x in v if x)!=1:continue
            p=q=Q(0)
            for ii,jj in product(range(3),repeat=2):
                z1,z2=inds[ii],inds[jj];co=known[tuple(sorted((z1,z2)))]
                p+=v[ii]*v[jj]*(co[0]-G[z1][z2]);q+=v[ii]*v[jj]*co[1]
            if not ineq(p,q):return False,'triple'
    for (i,j),m in zip(combinations(range(n),2),ms):
        if not m:continue
        rr=1-Q(1,rs[i])-Q(1,rs[j]);lower=G[i+5][i+5]+G[j+5][j+5]-2*G[i+5][j+5]
        if not ineq(rr*(1-rr)-lower,-rr*(2 if m>1 else 1)):return False,'edge'
    if lo>0:
        step=d//gcd(d,5)
        if ceil(1/hi/step)>floor(1/lo/step):return False,'integer'
    return True,(lo,hi)

def determinant(M):
    n=len(M)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
               *prod_q(M[i][p[i]] for i in range(n)) for p in permutations(range(n)))

def prod_q(xs):
    ans=Q(1)
    for x in xs:ans*=x
    return ans

def cycle_finish(d,shape,ms,rem,interval):
    # The final two shapes: a five-cycle, every Z cubic, one deeper stub.
    edges,rs,ls,a=shape
    assert d==10 and rs==(3,)*5 and a==(2,)*5 and ls in ((1,)*5,(2,)*5)
    assert not any(ms) and rem==(1,)*5
    assert len(set(edges))==5 and len(edges)==5  # 2-regular simple graph on five vertices
    assert interval[1]<=Q(1,1000)
    R=Q(17,30);c=1/R;D=c+6
    known=affine_known(d,*shape)
    z=known[(5,5)];aa=known[tuple(i+5 for i in edges[0])]
    l=ls[0]
    assert z==(Q(251,900),Q(-37 if l==1 else -47,30))
    assert aa==(Q(101,900),Q(-113,170) if l==1 else Q(-169,510))
    # Verify the polynomial cofactor identity at six distinct rational points
    # (both sides have degree at most five).
    for e in range(6):
        x=z[0]+z[1]*e;y=aa[0]+aa[1]*e;b=(Q(11,15)-x-2*y)/2
        G=[[x if i==j else y if (i-j)%5 in (1,4) else b for j in range(5)] for i in range(5)]
        co=-determinant([[G[i][j] for j in range(5) if j!=0] for i in range(5) if i!=1])
        lhs=co+9/D*determinant(G)
        if l==1:
            rhs=Q((88290900*e*e+19593180*e-1022771)*(618036300*e*e-97480380*e-1360901),9352213862400000)
        else:
            rhs=Q((45737100*e*e-24621780*e+1022771)*(320159700*e*e+31761780*e+1360901),9352213862400000)
        assert lhs==rhs
    # For 0<e<=1/1000 both factors in the l=1 product are negative;
    # both in the l=2 product are positive.
    U=Q(1,1000)
    assert 88290900*U*U+19593180*U<1022771
    assert 618036300*U*U<1360901
    assert 24621780*U<1022771
    # Hence (G_ZZ^-1)_01 +9/D >0, violating a Kron Laplacian offdiagonal.
    return True

def saturated_and_matching_checks():
    for d in range(10,15):
        R=Q(2,3)-Q(1,d);c=1/R
        for r in range(3,6):
            for s in range(3,d):
                for e in ([1,2] if r==3 else [1]):
                    for f in ([1,2] if s==3 else [1]):
                        k=1+2*e+R*(e*conduct(3,r)-f*conduct(3,s))
                        if k<3 or (k*d).denominator!=1 or (5*k).denominator!=1:continue
                        assert (k==3 and r==s and e==f==1) or (k==5 and r==s==3 and e==f==2)
        assert Q(1,5)+Q(4,5)*c/(c+Q(30,7))>Q(1,3)+Q(2,3*d)
        p=Q(1,3)+Q(4,5*d);need=4*c*(1-p)/(5*p-1)
        assert need>(Q(31,8) if d==10 else 4)
    for d in (10,11):
        for r in range(3,d):
            for f in ([1,2] if r==3 else [1]):
                m=7*d-6-Q((2*d-3)*r*f,2*r-3)
                if m<=0 or m.denominator!=1 or (5*m/d).denominator!=1:continue
                assert r==3 and f==2 and m==3*d

def run(d):
    cnt=Counter();res=[]
    for shape in typed_shapes(d):
        es,rs,ls,a=shape;n=len(rs);auto=typed_automorphisms(*shape);known=affine_known(d,*shape)
        for ms,rem in direct_graphs(rs,a):
            if any(ms>tuple(ms[k] for k in p) for p in auto):continue
            if any(m and rs[i]==rs[j]==3 and tuple(sorted((i,j))) in es for (i,j),m in zip(combinations(range(n),2),ms)):
                cnt['triangle']+=1;continue
            G=shorted_green(d,es,rs,a,ms,rem)
            yes,why=interval_check(d,shape,ms,rem,known,G)
            if yes:
                assert cycle_finish(d,shape,ms,rem,why)
                cnt['cycle']+=1
            else:cnt[why]+=1
    print('RESULT',d,dict(cnt),flush=True)
    return cnt

if __name__=='__main__':
    saturated_and_matching_checks()
    for e,n in ((2,2),(3,5),(5,33)):assert len(connected_shapes(e))==n
    for d,n in ((10,496),(11,78),(12,10),(13,0),(14,0)):
        assert len(list(typed_shapes(d)))==n
    for d in range(10,15):run(d)
    print('All all-cubic independent residuals and matching arithmetic closed.')
