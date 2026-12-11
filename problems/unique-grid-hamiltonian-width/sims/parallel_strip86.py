#!/usr/bin/env python3
"""Finite literal replay of integrated hole motion and parallel strip joining.
Import the previous checker for the interval-degree/connectivity primitive.
The unbounded proof is analytic; these tests are independent sanity checks.
"""
from itertools import combinations
from two_sided_strip86 import stubs,norm,adjacent,step,holes,signs,singletons,components,matchings


def stack_pairs(H):
    U=[];mate={}
    for x in H:
        if U and (x-U[-1])%2:
            y=U.pop();mate[x]=y;mate[y]=x
        else:U.append(x)
    return U,mate


def target_plan(m,H,K):
    U,_=stack_pairs(H);V,_=stack_pairs(K)
    h=len(U);assert len(V)==h
    if not h:return [],None,None,2
    L=m-2*h+2;q=L//2
    if m%2:
        w=q;A=q-(U[0]%2);B=q-(V[0]%2)
    else:
        w=q-1 if U[0]%2==0 else q
        A=q-1 if U[0]%2==w-(q-1) else q
        B=q-1 if V[0]%2==w-(q-1) else q
    W=[w+2*i for i in range(h)]
    assert 0<W[0]<=W[-1]<m-1
    assert A+B<=m-2*h+1
    return W,A,B,h+2


def move(m,P,W,T):
    H=holes(m,P);U,mate=stack_pairs(H);h=len(U)
    assert h==len(W)
    if h:
        assert T is not None
        L=m-2*h+2;w=W[0]
        alpha=U[0]%2
        assert all((u+T)%2==v%2 and abs(u-v)<=T for u,v in zip(U,W))
        def path(i,t):
            z=max(U[i]-2*i-t,w-(T-t),(alpha+t)%2)
            assert 0<=z<L
            return z+2*i
    else:
        T=max(((mate[x]-x+1)//2 for x in mate if x<mate[x]),default=0)
    assert all((mate[x]-x+1)//2<=T for x in mate if x<mate[x])
    index={x:i for i,x in enumerate(U)}
    pos={x:x for x in H}
    for t in range(T):
        vel={x:(1 if x<mate[x] else -1) if x in mate else
             path(index[x],t+1)-path(index[x],t) for x in pos}
        assert all(abs(v)==1 for v in vel.values())
        assert all(pos[x]==path(i,t) for x,i in index.items())
        at={p:x for x,p in pos.items()};assert len(at)==len(pos)
        runs=[]
        for p in sorted(at):
            if not runs or runs[-1][-1]+1!=p:runs.append([])
            runs[-1].append(p)
        gone=set();ints=[]
        for run in runs:
            a,b=run[0],run[-1];i=a
            if vel[at[i]]<0:
                while i<=b and vel[at[i]]<0:i+=1
                ints.append((a-1,i-1,'L'))
            while i<=b:
                j=i
                while j<=b and vel[at[j]]>0:j+=1
                assert j>i
                if j>b:ints.append((i,b+1,'R'));break
                k=j
                while k<=b and vel[at[k]]<0:k+=1
                x,y=at[j-1],at[j]
                assert mate.get(x)==y and mate.get(y)==x
                gone.update((x,y));ints.append((i,k-1,'U'));i=k
        P=step(m,P,singletons(m,ints))
        pos={x:p+vel[x] for x,p in pos.items() if x not in gone}
        assert sorted(pos.values())==holes(m,P)
    assert holes(m,P)==W
    return P,T


def colors(m,W):
    S=sorted(set(range(m))-set(W));h=len(W);k=len(S)-1
    if not h:return [[j for j in range(k) if j%2==i] for i in (0,1)]
    a=S.index(W[0]-1);b=S.index(W[-1]+1)
    clique=list(range(max(0,a-1),min(k,b+1)))
    col={j:i for i,j in enumerate(clique)}
    for j in range(clique[0]-1,-1,-1):col[j]=1 if col[j+1]==0 else 0
    for j in range(clique[-1]+1,k):col[j]=1 if col[j-1]==0 else 0
    assert max(col.values(),default=0)<h+2
    return [[j for j in range(k) if col[j]==i] for i in range(h+2)]


def batch(m,P,J,identity_right=False):
    H=holes(m,P);S=stubs(P)
    caps=[(S[j],S[j+1],'C') for j in J]
    assert all(b<c for (_,b,_),(c,_,_) in zip(caps,caps[1:]))
    ints=list(caps)
    touching=[(a,b) for a,b,_ in caps if H and a<=H[-1]+1 and b>=H[0]-1]
    assert len(touching)<=1
    for x in H:
        if any(a<=x<=b for a,b,_ in caps):continue
        right=identity_right if not touching else x>touching[0][1]
        ints.append((x,x+1,'R') if right else (x-1,x,'L'))
    first=singletons(m,ints)
    second=[(a,b,{'C':'U','L':'R','R':'L','S':'S'}[t]) for a,b,t in first]
    P1=step(m,P,first);P2=step(m,P1,second)
    assert stubs(P2)==S
    return P2,(tuple(first),tuple(second))


def choose(P,Q,J):
    S=stubs(P);C,k=components(P,Q);par=list(range(k+1));out=[]
    def root(x):
        while par[x]!=x:x=par[x]
        return x
    for j in J:
        a,b=root(C[S[j]]),root(C[S[j+1]])
        if a!=b:out.append(j);par[a]=b
    return out


def join_colors(m,P,Q,classes):
    fill=[]
    for J in classes:
        Z=choose(P,Q,J);old=components(P,Q)[1]
        P,F=batch(m,P,Z);fill.extend(F)
        assert components(P,Q)[1]==old-len(Z)
    assert components(P,Q)[1]==1
    return fill


def two_fillings(m,P,Q,W):
    cc=colors(m,W);k=components(P,Q)[1]
    if k>1:
        i=next(i for i,J in enumerate(cc) if choose(P,Q,J))
        j=next(j for j in range(len(cc)) if j!=i)
        order=[i,j]+[x for x in range(len(cc)) if x not in (i,j)]
        A=join_colors(m,P,Q,[cc[x] for x in order])
        order[0],order[1]=order[1],order[0]
        B=join_colors(m,P,Q,[cc[x] for x in order])
    elif W:
        P1,A=batch(m,P,[]);P2,B=batch(m,P,[],True)
        assert P1==P2==P
        A=list(A);B=list(B)
        for _ in range(len(cc)-1):
            _,F=batch(m,P,[]);A.extend(F);B.extend(F)
    else:
        S=stubs(P);idx=next(i for i in range(len(S)-1) if (S[i],S[i+1]) in P)
        j=idx-1 if idx else idx+1
        P1,F=batch(m,P,[j]);P2,G=batch(m,P1,[idx]);assert P2==P
        A=list(F+G);_,F=batch(m,P,[]);B=list(F+F)
    assert len(A)==len(B)==2*len(cc) and A!=B
    return len(A)


def verify():
    nm=nr=nb=0
    for m in range(3,16):
        if m%4==0:continue
        r=m//2;sets={}
        for k in range(0,m+1,2):
            for S in combinations(range(m),k):
                P=adjacent(S);H=holes(m,P);h=abs(signs(H))
                if h>(r if m%2 else r-1):continue
                U,_=stack_pairs(H)
                sets.setdefault((h,U[0]%2 if U else -1),[]).append(P)
        for (h,p),Ps in sets.items():
            for P in Ps:
                for (g,q),Qs in sets.items():
                    if h!=g:continue
                    Q=Qs[0]
                    W,A,B,c=target_plan(m,holes(m,P),holes(m,Q))
                    R,t=move(m,P,W,A);S,u=move(m,Q,W,B)
                    assert stubs(R)==stubs(S)
                    assert t+u+2*c<=m+4+(h>0)
                    for ell in (m+4,m+5):
                        if not h or (ell-t-u)%2==0:assert t+u+2*c<=ell
                    nm+=1
        targets=set()
        for (h,p),Ps in sets.items():
            for (g,q),Qs in sets.items():
                if h==g:targets.add(tuple(target_plan(m,holes(m,Ps[0]),holes(m,Qs[0]))[0]))
        for W in targets:
            S=tuple(sorted(set(range(m))-set(W)))
            M=matchings(S)
            if m<=10:
                pairs=((P,Q) for P in M for Q in M)
            else:
                pairs=((P,M[j]) for P in M[::max(1,len(M)//30)] for j in (0,len(M)//2,len(M)-1))
            for P,Q in pairs:
                t=two_fillings(m,P,Q,list(W));assert t==2*(len(W)+2)
                nb+=1
        nr+=len(targets)
    print(f'PASS {nm} literal normalization pairs, {nr} target occupancies, {nb} distinct filling pairs')

if __name__=='__main__':verify()
