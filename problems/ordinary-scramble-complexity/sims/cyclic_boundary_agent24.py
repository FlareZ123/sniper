#!/usr/bin/env python3
"""Exact structural and small-graph checks for the cyclic-boundary algorithm.
The manuscript proves the general polynomial-time result; this is a finite
regression, not an implementation optimized for the worst-case exponent.
Standard library only.
"""
from itertools import combinations
from collections import Counter, defaultdict
from random import Random


def bits(x):
    while x:
        b=x&-x;x^=b
        yield b.bit_length()-1


def adjm(n,edges):
    a=[0]*n
    for u,v in edges:
        assert u!=v and not (a[u]>>v&1)
        a[u]|=1<<v;a[v]|=1<<u
    return a


def comps(a,S):
    while S:
        reached=0;front=S&-S
        while front:
            reached|=front;S&=~front
            q=0
            for u in bits(front):q|=a[u]
            front=q&S
        yield reached


def cap(a,S):
    return sum((a[u]&~S).bit_count() for u in bits(S))


def cyclic(a,S):
    return any(sum((a[v]&C).bit_count() for v in bits(C))>=2*C.bit_count()
               for C in comps(a,S))


def girth(a):
    g=len(a)+1
    for u in range(len(a)):
        for v in bits(a[u]):
            if u>=v:continue
            q=[u];d={u:0}
            for w in q:
                for z in bits(a[w]):
                    if (w,z) in ((u,v),(v,u)):continue
                    if z not in d:d[z]=d[w]+1;q.append(z)
            if v in d:g=min(g,d[v]+1)
    return g


def cheapcuts(a,c):
    n=len(a);V=(1<<n)-1;S=0;d=0;out=[]
    for k in range(1,1<<(n-1)):
        lb=k&-k;u=lb.bit_length()-1;q=(a[u]&S).bit_count()
        d+=2*q-3 if S&lb else 3-2*q;S^=lb
        if d<=c:out.append((S,V^S,d))
    return out


def domains(a,c):
    n=len(a);V=(1<<n)-1;out=[]
    for tup in combinations(range(n),c):
        D=sum(1<<v for v in tup)
        C=tuple(sorted(x for x in comps(a,V^D)
                       if not (x.bit_count()<=c and cap(a,x)<=c)))
        assert len(C)<=3
        out.append((D,C))
    return out


def theta_shores(a,D,C):
    """All theta cuts splitting an original ternary deletion at c=6."""
    for u,v in combinations(bits(D),2):
        M=(1<<u)|(1<<v);ok=True
        for P in C:
            x=a[u]&P;y=a[v]&P
            assert x.bit_count()==y.bit_count()==1
            if not (a[x.bit_length()-1]&y):ok=False;break
            M|=x|y
        if ok:
            assert M.bit_count()==8 and cap(a,M)==6
            yield M


def prune(a,c,D):
    forbidden=set()
    if c==6:
        for X,C in D:
            if len(C)==3:forbidden.update(theta_shores(a,X,C))
    return [(X,tuple(P for P in C if all(P&~F for F in forbidden))) for X,C in D],forbidden


def quotient(a,ternary):
    """Construct equivalence classes for component-cut signatures."""
    cuts=[C for _,dom in ternary for C in dom]
    classes=[(1<<len(a))-1]
    for C in cuts:
        classes=[p for X in classes for p in (X&C,X&~C) if p]
    atom={v:i for i,X in enumerate(classes) for v in bits(X)}
    q=[0]*len(classes)
    for u in range(len(a)):
        i=atom[u]
        for v in bits(a[u]):
            j=atom[v]
            if i!=j:q[i]|=1<<j
    for D,C in ternary:
        d=atom[next(bits(D))]
        assert classes[d]==D
        got={sum(classes[i] for i in bits(X)) for X in comps(q,((1<<len(q))-1)^(1<<d))}
        assert got==set(C)
    return classes,q,atom


def block_tree(q):
    """Tarjan edge-stack algorithm, including bridges as 2-vertex blocks."""
    n=len(q);disc=[-1]*n;low=[0]*n;stack=[];blocks=[];t=0
    def dfs(v,p):
        nonlocal t
        disc[v]=low[v]=t;t+=1
        for u in bits(q[v]):
            if disc[u]<0:
                stack.append((v,u));dfs(u,v);low[v]=min(low[v],low[u])
                if low[u]>=disc[v]:
                    b=set()
                    while True:
                        e=stack.pop();b.update(e)
                        if e==(v,u):break
                    blocks.append(b)
            elif u!=p and disc[u]<disc[v]:
                stack.append((v,u));low[v]=min(low[v],disc[u])
    dfs(0,-1);assert all(x>=0 for x in disc)
    if n==1:blocks=[{0}]
    belong=[[] for _ in q]
    for i,B in enumerate(blocks):
        for v in B:belong[v].append(i)
    arts=[v for v in range(n) if len(belong[v])>=2]
    node={v:len(blocks)+i for i,v in enumerate(arts)}
    tr=[0]*(len(blocks)+len(arts))
    for v in arts:
        i=node[v]
        for j in belong[v]:tr[i]|=1<<j;tr[j]|=1<<i
    for v in range(n):
        if v not in node:node[v]=belong[v][0]
    assert sum(x.bit_count() for x in tr)==2*(len(tr)-1)
    return tr,node


def root_choices(a,ternary):
    if not ternary:return [()]
    classes,q,atom=quotient(a,ternary)
    tr,node=block_tree(q);n=len(tr);V=(1<<n)-1
    branches=[]
    for D,C in ternary:
        d=node[atom[next(bits(D))]]
        R={}
        for i,P in enumerate(C):
            v=next(bits(P));t=node[atom[v]]
            B=next(X for X in comps(tr,V^(1<<d)) if X>>t&1)
            R.update({j:i for j in bits(B)})
        assert len(R)==n-1
        branches.append(R)
    return sorted(set(tuple(R[t] for R in branches) for t in range(n)
                      if all(t in R for R in branches)))


def direct_orientation(a,c,cutlist):
    """Independent exact orientation oracle (small test graphs only)."""
    n=len(a);V=(1<<n)-1;k=c+1
    forced=[];free=[]
    for S,T,_ in cutlist:
        if S.bit_count()<k and T.bit_count()<k:return False
        if S.bit_count()<k:forced.append(T)
        elif T.bit_count()<k:forced.append(S)
        else:free.append((S,T))
    D=[]
    for tup in combinations(range(n),c):
        X=sum(1<<v for v in tup)
        C=tuple(Y for Y in comps(a,V^X) if all(Y&S for S in forced))
        if not C:return False
        D.append(C)
    def visit(i,dom):
        if i==len(free):return True
        for S in free[i]:
            E=[tuple(Y for Y in C if Y&S) for C in dom]
            if all(E) and visit(i+1,E):return True
        return False
    return visit(0,D)


def sat2(dom,cutlist):
    if not all(dom):return False
    dom=sorted(set(tuple(C) for C in dom));opts=[C if len(C)==2 else C*2 for C in dom]
    assert all(len(C)==2 for C in opts)
    n=len(opts);g=[set() for _ in range(2*n)];r=[set() for _ in g]
    occ=defaultdict(list)
    for i,C in enumerate(opts):
        for j,P in enumerate(C):occ[P].append(2*i+j)
    pairs=set();p=list(occ)
    for S,T,_ in cutlist:
        L=[P for P in p if P&~S==0];R=[P for P in p if P&~T==0]
        for A in L:
            for B in R:pairs.add(tuple(sorted((A,B))))
    for A,B in pairs:
        for x in occ[A]:
            for y in occ[B]:
                if x//2==y//2:continue
                g[x].add(y^1);r[y^1].add(x)
                g[y].add(x^1);r[x^1].add(y)
    seen=set();order=[]
    for v in range(len(g)):
        if v in seen:continue
        seen.add(v);st=[(v,iter(g[v]))]
        while st:
            u,it=st[-1];w=next(it,None)
            if w is None:order.append(u);st.pop()
            elif w not in seen:seen.add(w);st.append((w,iter(g[w])))
    scc=[-1]*len(g);j=0
    for v in reversed(order):
        if scc[v]>=0:continue
        scc[v]=j;st=[v]
        while st:
            u=st.pop()
            for w in r[u]:
                if scc[w]<0:scc[w]=j;st.append(w)
        j+=1
    return all(scc[2*i]!=scc[2*i+1] for i in range(n))


def boundary_decision(a,c,cutlist):
    D,F=prune(a,c,domains(a,c))
    if any(not C for _,C in D):return False,0,len(F)
    ternary=[(X,C) for X,C in D if len(C)==3]
    other=[C for _,C in D if len(C)<3]
    R=root_choices(a,ternary)
    return any(sat2(other+[(C[i],) for (_,C),i in zip(ternary,r)],cutlist)
               for r in R),len(ternary),len(F)


def theta(lengths):
    edges=[];nextv=2
    for l in lengths:
        path=[0]+list(range(nextv,nextv+l-1))+[1];nextv+=l-1
        edges+=list(zip(path,path[1:]))
    return nextv,edges


def fragment(c):
    if c<=6:
        n,e=theta({3:(2,2,2),4:(2,2,3),5:(2,3,3),6:(3,3,3)}[c])
    elif c==7:
        # McGee graph, LCF [12,7,-7]^8; remove an induced 7-cycle.
        z=24;E={tuple(sorted((i,(i+1)%z))) for i in range(z)}
        E.update(tuple(sorted((i,(i+(12,7,-7)[i%3])%z))) for i in range(z))
        a=adjm(z,E);assert all(x.bit_count()==3 for x in a) and girth(a)==7
        def walk(path):
            if len(path)==7:return path if a[path[-1]]>>path[0]&1 else None
            for v in bits(a[path[-1]]):
                if v not in path:
                    r=walk(path+[v])
                    if r:return r
        cycle=walk([0]);assert cycle
        keep=[i for i in range(z) if i not in cycle];idx={v:i for i,v in enumerate(keep)}
        n=len(keep);e=[(idx[u],idx[v]) for u,v in E if u in idx and v in idx]
    else:
        C=(0,5,2,7,1,4,3,6);n=22
        e=[(8,9),(9,10),(9,11),(8,12),(8,13)]+[(i,10+i//2) for i in range(8)]
        e += [(C[i],14+i) for i in range(8)]+[(14+i,14+(i+1)%8) for i in range(8)]
    a=adjm(n,e);ports=[v for v in range(n) if a[v].bit_count()==2];assert len(ports)==c
    order=ports+[v for v in range(n) if v not in ports];idx={v:i for i,v in enumerate(order)}
    return n,[(idx[u],idx[v]) for u,v in e]


def star(c):
    n,e=fragment(c);edges=[]
    for j in range(3):
        o=c+j*n;edges += [(o+u,o+v) for u,v in e]+[(i,o+i) for i in range(c)]
    a=adjm(c+3*n,edges);assert all(x.bit_count()==3 for x in a)
    return a,n,e


def star_profile(c,n,e):
    """Exact all-cut cost by central mask and full total side size."""
    M=1<<c;INF=99
    if c<8:
        L=[[INF]*(n+1) for _ in range(M)];a=adjm(n,e)
        for S in range(1<<n):
            x=S&(M-1);s=S.bit_count();L[x][s]=min(L[x][s],cap(a,S))
    else:
        parts=[[(u,v) for u,v in e if max(u,v)<14],[(u if u<8 else u-6,v if v<8 else v-6) for u,v in e if max(u,v)>=14]]
        L=[]
        for x in range(M):
            tabs=[]
            for p,k in zip(parts,(6,8)):
                a=adjm(c+k,p);T=[INF]*(k+1)
                for S in range(1<<k):
                    t=S.bit_count();T[t]=min(T[t],cap(a,x|(S<<c)))
                tabs.append(T)
            row=[INF]*(n+1)
            for i,v in enumerate(tabs[0]):
                for j,w in enumerate(tabs[1]):row[x.bit_count()+i+j]=min(row[x.bit_count()+i+j],v+w)
            L.append(row)
    for i in range(c):
        for x in range(M):
            if x>>i&1:continue
            y=x^(1<<i);a,b=L[x],L[y]
            L[x]=[min(u,v+1) for u,v in zip(a,b)]
            L[y]=[min(v,u+1) for u,v in zip(a,b)]
    out=[]
    for x,row in enumerate(L):
        D=[0]
        for _ in range(3):
            E=[INF]*(len(D)+n)
            for i,u in enumerate(D):
                for j,v in enumerate(row):E[i+j]=min(E[i+j],u+v)
            D=E
        out.append([INF]*x.bit_count()+D+[INF]*(c-x.bit_count()))
    return out


def random_cubic(n,rng):
    while True:
        p=[v for v in range(n) for _ in range(3)];rng.shuffle(p);e=[];seen=set();ok=True
        for u,v in zip(p[::2],p[1::2]):
            u,v=sorted((u,v))
            if u==v or (u,v) in seen:ok=False;break
            seen.add((u,v));e.append((u,v))
        if ok:
            a=adjm(n,e)
            if len(list(comps(a,(1<<n)-1)))==1:return a


def main():
    totals=Counter()
    for c in range(3,9):
        a,n,e=star(c);N=len(a);V=(1<<N)-1;D=(1<<c)-1;C=tuple(comps(a,V^D));assert len(C)==3
        g=girth(a);assert g>=c
        P=star_profile(c,n,e)
        bad=[(x,s,v) for x,row in enumerate(P) for s,v in enumerate(row) if c<=s<=N-c and v<c]
        split=[(x,s) for x,row in enumerate(P) if 0<x<D for s,v in enumerate(row) if c<s<N-c and v==c]
        assert not bad
        F=set(theta_shores(a,D,C)) if c==6 else set()
        if c==6:
            assert set(split)=={(S&D,S.bit_count()) for S in F}|{((V^S)&D,N-S.bit_count()) for S in F}
            assert len(F)==3
            # Find all original ternary deletions in the exception graph.
            T=[]
            for tup in combinations(range(N),6):
                X=sum(1<<v for v in tup)
                K=tuple(sorted(Y for Y in comps(a,V^X) if not(Y.bit_count()<=6 and cap(a,Y)<=6)))
                if len(K)==3:T.append((X,K))
            Q,Fall=prune(a,6,T)
            assert len(T)==2 and len(Fall)==6 and all(not K for _,K in Q)
            print('six-cut exception: 2 ternary deletions, 6 forbidden theta shores, both domains empty')
        else:assert not split
        print('star c=',c,'n=',N,'girth=',g,'mixed nontrivial minimum-cut states=',len(split),'theta shores=',len(F))
        totals['stars']+=1
        if c==3:
            cuts=cheapcuts(a,c);x=boundary_decision(a,c,cuts);y=direct_orientation(a,c,cuts)
            assert x[0]==y;print('c3 full ternary comparison',x,'direct',y)
            totals['decisions']+=1;totals['ternary_domains']+=x[1]
    rng=Random(20261203)
    for n in (8,10,12,14):
        for _ in range(20):
            a=random_cubic(n,rng);V=(1<<n)-1;cuts=cheapcuts(a,5)
            l=min((v for S,T,v in cuts if cyclic(a,S) and cyclic(a,T)),default=6)
            for c in range(3,min(l,5)+1):
                C=[x for x in cuts if x[2]<=c]
                y=direct_orientation(a,c,C);x=boundary_decision(a,c,C)
                assert x[0]==y
                totals['decisions']+=1;totals['yes']+=y;totals['ternary_domains']+=x[1]
    print('PASS',dict(totals))


if __name__=='__main__':main()
