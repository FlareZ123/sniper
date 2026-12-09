#!/usr/bin/env python3
"""Exact periodic free-density, entropy-face, and antichain automata."""
from collections import defaultdict,deque,Counter
from itertools import permutations
from fractions import Fraction as F
from math import factorial
from zero_radius_entropy_agent27 import rank

def close(R,S):
    n=len(R);R=[x|(1<<i) for i,x in enumerate(R)]
    for k in range(n):
        for i in range(n):
            if R[i]>>k&1:R[i]|=R[k]
    SR=[0]*n
    for i in range(n):
        for j in range(n):
            if S[i]>>j&1:SR[i]|=R[j]
    SS=[0]*n
    for i in range(n):
        for j in range(n):
            if R[i]>>j&1:SS[i]|=SR[j]
    return tuple(R),tuple(SS)

def graph(allowed,d,details=False):
    n=2*d;by=defaultdict(list)
    for p in allowed:by[rank(p[:-1])].append(p)
    starts=set()
    for p in permutations(range(1,n+1)):
        if any(rank(p[i:i+d+1]) not in allowed for i in range(d)):continue
        R=[0]*n
        for i in range(n):
            for j in range(i+1,min(n,i+d+1)):
                u,v=(i,j) if p[i]<p[j] else (j,i);R[u]|=1<<v
        for m in range(1<<n):
            r,s=close(R,[x&m for x in R]);starts.add((rank(p[:d]),rank(p[d:]),m,r,s))
    ids={s:i for i,s in enumerate(starts)};todo=deque(starts);E=[];accept=set()
    keep=list(range(d))+list(range(d+1,n+1))
    def prune(rows):return tuple(sum(1<<j for j,v in enumerate(keep) if rows[u]>>v&1) for u in keep)
    while todo:
        z=todo.popleft();a,b,m,r,s=z;u=ids[z]
        if a==b and (m&((1<<d)-1))==m>>d:
            rr=list(r)
            for i in range(d):rr[i]|=1<<(i+d);rr[i+d]|=1<<i
            _,ss=close(rr,s)
            if not any(x>>i&1 for i,x in enumerate(ss)):accept.add(u)
        for p in by[b]:
            for mark in (0,1):
                mm=m|(mark<<n);R=list(r)+[0];S=list(s)+[0]
                for i in range(d):
                    x,y=(d+i,n) if p[i]<p[-1] else (n,d+i);R[x]|=1<<y
                    if mm>>y&1:S[x]|=1<<y
                R,S=close(R,S)
                t=(a,rank(p[1:]),sum(1<<j for j,v in enumerate(keep) if mm>>v&1),prune(R),prune(S))
                if t not in ids:ids[t]=len(ids);todo.append(t)
                E.append((u,ids[t],mark,p))
    rev=defaultdict(list)
    for u,v,_,_ in E:rev[v].append(u)
    good=set(accept);todo=deque(good)
    while todo:
        v=todo.popleft()
        for u in rev[v]:
            if u not in good:good.add(u);todo.append(u)
    I={u:i for i,u in enumerate(sorted(good))}
    out=(len(ids),len(good),[(I[u],I[v],w,p) for u,v,w,p in E if u in good and v in good])
    if details:
        initial={I[ids[z]]:((z[2]>>d).bit_count(),tuple(tuple(1+sum(v!=i and bool(z[3][v]>>i&1) for v in range(k,k+d+1)) for i in range(k,k+d+1)) for k in range(d))) for z in starts if ids[z] in good}
        return out+(initial,{I[u] for u in accept})
    return out

def sccs(N,E):
    adj=[[] for _ in range(N)];rev=[[] for _ in range(N)]
    for u,v,r,p in E:adj[u].append(v);rev[v].append(u)
    seen=set();order=[]
    for u in range(N):
        if u in seen:continue
        seen.add(u);st=[(u,iter(adj[u]))]
        while st:
            x,itr=st[-1];y=next(itr,None)
            if y is None:st.pop();order.append(x)
            elif y not in seen:seen.add(y);st.append((y,iter(adj[y])))
    seen=set();C=[]
    for u in reversed(order):
        if u in seen:continue
        c=[];seen.add(u);st=[u]
        while st:
            v=st.pop();c.append(v)
            for w in rev[v]:
                if w not in seen:seen.add(w);st.append(w)
        C.append(c)
    I={v:i for i,c in enumerate(C) for v in c};EE=[[] for c in C]
    for u,v,r,p in E:
        if I[u]==I[v]:EE[I[u]].append((u,v,r,p))
    for c,es in zip(C,EE):
        if not es:continue
        J={u:i for i,u in enumerate(c)}
        yield len(c),[(J[u],J[v],r,p) for u,v,r,p in es]

def mean(N,E):
    # Karp's maximum cycle mean formula on each cyclic SCC.
    # Here weights are 0/1 and every start vertex has value zero.
    best=F(0);largest=0
    for n,e in sccs(N,E):
        largest=max(largest,n);a=[[0]*n]
        for k in range(n):
            nxt=[-n-1]*n
            for u,v,r,p in e:nxt[v]=max(nxt[v],a[-1][u]+r)
            a.append(nxt)
        b=max(min(F(a[n][v]-a[k][v],n-k) for k in range(n)) for v in range(n))
        best=max(best,b)
    return best,largest

def face_ranges(N,E,pats):
    a,_=mean(N,E);edges=[];k=0
    for n,e in sccs(N,E):
        h=[0]*n
        for _ in range(n):
            hh=h.copy()
            for u,v,r,p in e:hh[v]=max(hh[v],h[u]+a.denominator*r-a.numerator)
            if hh==h:break
            h=hh
        else:raise AssertionError('positive transformed cycle')
        for u,v,r,p in e:
            if h[v]==h[u]+a.denominator*r-a.numerator:edges.append((k+u,k+v,r,p))
        k+=n
    if not any(True for _ in sccs(k,edges)):return a,None
    ranges=[]
    for pat in pats:
        hi=mean(k,[(u,v,int(p==pat),p) for u,v,r,p in edges])[0]
        lo=1-mean(k,[(u,v,int(p!=pat),p) for u,v,r,p in edges])[0]
        ranges.append((lo,hi))
    return a,tuple(ranges)

def antichain_graph(allowed,d):
    by=defaultdict(list)
    for p in allowed:by[rank(p[:-1])].append(p)
    initial=[]
    for a in permutations(range(1,d+1)):
        initial.append((a,0,0))
        for r in range(1,d+1):
            initial.append((a,sum(1<<i for i in range(d) if a[i]>=r),sum(1<<i for i in range(d) if a[i]<=r)))
    ids={a:i for i,a in enumerate(initial)};q=deque(initial);E=[]
    while q:
        state=q.popleft();a,f,g=state;u=ids[state]
        for p in by[a]:
            L=sum(1<<i for i in range(d) if p[i]<p[-1]);R=((1<<d)-1)^L
            ff=bool(f&L);gg=bool(g&R)
            for m in (0,1):
                if m and (ff or gg):continue
                f1=f|(R if m else 0)|((ff or m)<<d)
                g1=g|(L if m else 0)|((gg or m)<<d)
                nxt=(rank(p[1:]),f1>>1,g1>>1)
                if nxt not in ids:ids[nxt]=len(ids);q.append(nxt)
                E.append((u,ids[nxt],m,p))
    assert len(ids)<=factorial(d)*(d+1)**2
    return len(ids),E

def checks():
    from positive_radius_automaton_agent27 import decision
    P=list(permutations(range(1,4)));C=Counter();D=Counter();Nmax=0;Cmax=0;examples=[]
    for m in range(64):
        A={p for i,p in enumerate(P) if m>>i&1};N,g,E=graph(A,2);a,R=face_ranges(g,E,P)
        r=decision(A,2)[0];n,e=antichain_graph(A,2);beta=mean(n,e)[0];_,c=mean(g,E)
        assert beta<=a and (a==1)==r and (a==0)==(beta==0)
        single=R is not None and all(x==y for x,y in R)
        C[a,'empty' if R is None else 'unique' if single else 'multiple']+=1
        D[a,beta]+=1
        if single and a==F(1,2):examples.append((m,[x for x,y in R]))
        Nmax=max(Nmax,N);Cmax=max(Cmax,c)
    assert C==Counter({(F(0),'unique'):18,(F(1),'multiple'):18,(F(0),'multiple'):9,(F(1,2),'multiple'):8,(F(0),'empty'):7,(F(1,2),'unique'):4})
    assert D==Counter({(F(0),F(0)):34,(F(1),F(1,3)):18,(F(1,2),F(1,3)):8,(F(1,2),F(1,4)):4})
    print('entropy/face spectrum',C,'antichain spectrum',D)
    print('unique half-entropy supports',examples,'max states',Nmax,'max useful SCC',Cmax)
    print('ALL 64 EXACT CHECKS PASS')
if __name__=='__main__':checks()
