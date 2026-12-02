#!/usr/bin/env python3
"""Exact signed-move certificates for odd-cycle clearing (Agent 3).
Analytic proof applies to n>=10; random diagnostics are not a proof.
Python 3 standard library only. Moves stored in binary multiplicities.
"""
from collections import Counter, defaultdict
import random
import itertools


def inward(c, path, moves):
    """path starts at sink. Return maximum net delivery to sink."""
    z=0; active=False
    for u,v in reversed(list(zip(path[1:],path[:-1]))):
        if c[u] or active:
            active=True
            s=c[u]+z
            p=max(1,(s+1)//2);q=2*p-s
            assert p>=1 and q>=0
            moves[u,v]+=p;moves[v,u]+=q
            z=p-2*q
    return z


def I(z):
    q=max(0,(2-z)//2)
    return 2*z+3*q


def outward(c,path,z,moves):
    """path begins at source. Return minimum cost for net delivery z."""
    for i in range(len(path)-2,-1,-1):
        u,v=path[i:i+2]
        q=max(0,(2-z)//2);p=z+2*q
        assert p>=1 and q>=0
        moves[u,v]+=p;moves[v,u]+=q
        cost=2*p-q
        if i==0:return cost
        z=cost-c[u]
    raise AssertionError('nonempty path required')


def spend(path,surplus,moves):
    assert surplus>=0 and surplus%3==0
    u,v=path[:2];j=surplus//3
    moves[u,v]+=2*j;moves[v,u]+=j


def check(c,moves,final):
    """Last-exit criterion: exact final balances and directed reachability."""
    N=len(c);d=list(c);pred=defaultdict(set);active=set()
    for (u,v),k in moves.items():
        assert k>=0 and (u-v)%N in (1,N-1)
        if k:
            d[u]-=2*k;d[v]+=k;pred[v].add(u);active|={u,v}
    assert d==final and all(k>=0 for k in d) and sum(d)>0
    todo=[i for i,k in enumerate(d) if k];reach=set(todo)
    while todo:
        v=todo.pop()
        for u in pred[v]-reach:reach.add(u);todo.append(u)
    assert active<=reach


def finish(c,moves,final):
    """Compress a stack or clear an adjacent pair; verify full certificate."""
    check(c,moves,final)
    pos=[i for i,k in enumerate(final) if k]
    N=len(c)
    if len(pos)==2:
        u,v=pos;assert (u-v)%N in (1,N-1)
        assert (final[u]-final[v])%3
        while final[u] and final[v]:
            if final[u]>=2:final[u]-=2;final[v]+=1;moves[u,v]+=1
            elif final[v]>=2:final[v]-=2;final[u]+=1;moves[v,u]+=1
            else:raise AssertionError('frozen pair')
        pos=[i for i,k in enumerate(final) if k]
    assert len(pos)==1
    u=pos[0];v=(u+1)%N;assert final[u]%3
    j=(final[u]-1)//3
    # For residue 2, this leaves 2; residue 1 leaves 1.
    moves[u,v]+=2*j;moves[v,u]+=j;final[u]-=3*j
    if final[u]==2:moves[u,v]+=1;final[u]=0;final[v]+=1
    assert sum(final)==1
    check(c,moves,final)
    return moves,final


def root_paths(N,i):
    n=N//2
    return [i]+[(i+j)%N for j in range(1,n+1)], [i]+[(i-j)%N for j in range(1,n+1)]


def choose_root(c):
    N=len(c);L=sum(x for x in c if x<7);T=sum(c)
    cap=(T+L)//2
    candidates=[]
    for i,x in enumerate(c):
        if x<7:continue
        A,B=root_paths(N,i);ma=sum(c[v] for v in A[1:]);mb=sum(c[v] for v in B[1:])
        if max(ma,mb)<=cap:candidates.append((x,i,A,B,ma,mb))
    x,i,A,B,ma,mb=max(candidates)
    if ma>mb:A,B,ma,mb=B,A,mb,ma
    assert max(c[A[-1]],c[B[-1]])<=x
    return x,i,A,B,ma,mb


def split_pair(t,d):
    """Cheap deliveries for a target t and required difference d modulo 3."""
    if t==0:
        assert d==0;return 1,1
    if t==1:
        assert d in (1,2);return (-1,1) if d==1 else (1,-1)
    if t%3==0:
        return [(-1,-1),(1,-3),(-3,1)][d]
    if t%3==1:
        return [(-1,-1),(-1,1),(1,-1)][d]
    if d==0:return (-3,-3) if t>=8 else (1,1)
    return (-1,1) if d==1 else (1,-1)


def split_certificate(c,A,B,z,w):
    # A runs from r to target a. The other path starts at B[1], goes
    # through b=B[-1], crosses seam to a, and also has n edges.
    a=A[-1];r=A[0];y=B[1];P=B[1:]+[a]
    moves=Counter()
    r1=c[r]-outward(c,A,z,moves);r2=c[y]-outward(c,P,w,moves)
    assert (r1-r2)%3==0 and min(r1+2*r2,2*r1+r2)>=0
    if r2<0:p,q=-r2,0
    elif r1<0:p,q=0,-r1
    else:p,q=[(0,0),(1,1),(1,0)][r1%3]
    moves[r,y]+=p;moves[y,r]+=q
    spend(A,r1-2*p+q,moves);spend(P,r2+p-2*q,moves)
    final=[0]*len(c);final[a]=c[a]+z+w
    assert final[a]>0 and final[a]%3
    return finish(c,moves,final)


def inward_stack(c,A,B,prefix=None,original=None):
    moves=Counter() if prefix is None else prefix.copy()
    S=c[A[0]]+inward(c,A,moves)+inward(c,B,moves)
    assert S>0 and S%3
    final=[0]*len(c);final[A[0]]=S
    return finish(c if original is None else original,moves,final)


def outward_pair(c,A,B,z,w):
    moves=Counter();r=A[0];a=A[-1];b=B[-1]
    C=outward(c,A,z,moves)+outward(c,B,w,moves)
    spend(A,c[r]-C,moves)
    final=[0]*len(c);final[a]=c[a]+z;final[b]=c[b]+w
    return finish(c,moves,final)


def clear(c):
    N=len(c);n=N//2;B0=2**n;T=3*B0-2;E=6*n+4
    assert n>=10 and sum(c)==T
    x,r,A,B,ma,mb=choose_root(c)
    a,b=A[-1],B[-1];t,beta=c[a],c[b];u=ma-t;v=mb-beta
    assert min(x+ma,x+mb)>=3*B0//2-E
    M=inward(c,A,Counter());K=inward(c,B,Counter());S=x+M+K;s=((-1)**n*S)%3
    if S>0 and s:return 'ordinary',inward_stack(c,A,B)
    if max(t,beta)>=10:
        if beta>t:A,B=B,A;a,b=b,a;t,beta=beta,t
        if beta==0:ks=(0,2)
        elif beta==1:ks=(1,3)
        elif beta==2:ks=(0,2)
        elif beta==3:ks=(1,2)
        else:ks=(0,1)
        k=next(k for k in ks if (s-k)%3)
        cc=list(c);cc[a]-=2*k;cc[b]+=k;assert cc[a]>=4 and cc[b] not in (1,3)
        return 'large_tips',inward_stack(cc,A,B,Counter({(a,b):k}),c)
    if t==0 and s:
        raise AssertionError('ordinary must work')
    if t==1 and s==1:
        if beta:
            moves=Counter();m=inward(c,A[:-1],moves);C=outward(c,B,3-beta,moves)
            spend(B,x+m-C,moves)
            final=[0]*N;final[a]=1;final[b]=3
            return 'pull_push',finish(c,moves,final)
        moves=Counter();m=inward(c,B,moves);C=outward(c,A,0,moves)
        if x+m>=C:
            spend(A,x+m-C,moves);final=[0]*N;final[a]=1
            return 'outward_zero',finish(c,moves,final)
        return 'shifted_cut',inward_stack(c,A[:-1],B+[a])
    # All other cases have cheap split deliveries, except concentrated s=0
    # where direct outward deliveries with final (1,2) are used.
    if mb>=t+2:
        z,w=split_pair(t,(s-t)%3)
        return 'cheap_split',split_certificate(c,A,B,z,w)
    if s==0:
        if t>=1 or beta==0:aa,bb=2,1
        else:aa,bb=1,2
        return 'concentrated_zero',outward_pair(c,A,B,aa-t,bb-beta)
    if t in (2,5) and (s-t)%3==0:
        raise AssertionError('ordinary concentrated t=2,5 must work')
    z,w=split_pair(t,(s-t)%3)
    assert z in (-1,-3) or w in (-1,-3)
    return 'concentrated_split',split_certificate(c,A,B,z,w)


def compositions(N,T,r):
    typ=r.randrange(9)
    if typ==0:
        cuts=[0]+sorted(r.randrange(T+1) for _ in range(N-1))+[T]
        return [b-a for a,b in zip(cuts,cuts[1:])]
    if typ==1 or typ==5:
        k=r.randrange(1,N+1) if typ==1 else r.randrange(1,4)
        ix=r.sample(range(N),k);cuts=[0]+sorted(r.randrange(T+1) for _ in range(k-1))+[T];c=[0]*N
        for i,a,b in zip(ix,cuts,cuts[1:]):c[i]=b-a
        return c
    if typ in (2,3):
        c=[r.randrange(2 if typ==2 else 4) for _ in range(N)];i=r.randrange(N);c[i]+=T-sum(c);return c
    if typ in (4,6,7):
        c=[r.randrange(4 if typ==4 else 2) for _ in range(N)];i,j=r.sample(range(N),2)
        if typ==7:j=(i+r.choice([1,-1]))%N
        m=T-sum(c);a=r.randrange(m+1);c[i]+=a;c[j]+=m-a;return c
    # Adversarial balance: two large stacks with many light piles.
    c=[r.randrange(7) for _ in range(N)];i,j=r.sample(range(N),2);m=T-sum(c)
    a=max(0,min(m,m//2+r.randrange(-6*N,6*N+1)));c[i]+=a;c[j]+=m-a
    return c


def main():
    r=random.Random(1796193768);stats=Counter();count=0
    for n in range(10,27):
        T=3*2**n-2
        for _ in range(6000):
            c=compositions(2*n+1,T,r)
            label,(moves,final)=clear(c);stats[label]+=1;count+=1
        print(n,count,dict(stats),flush=True)
    print('PASS',count,dict(stats))

if __name__=='__main__':main()
