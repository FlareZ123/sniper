#!/usr/bin/env python3
"""Exact checks for strip normalization, geometric reconnections and extreme imbalance."""
from collections import deque
from functools import lru_cache


def normalize(m, initial):
    H=sorted(initial); stack=[]; mates={}
    for x in H:
        if stack and (x-stack[-1])%2:
            y=stack.pop(); mates[y]=x; mates[x]=y
        else: stack.append(x)
    h=len(stack); r=m//2; assert h<=r
    if stack and m%2 and stack[0]%2==0:
        vac=next(x for x in range(0,m,2) if x not in stack)
        signs={x:1 if x<vac else -1 for x in stack}
    else: signs={x:1 if x%2==0 else -1 for x in stack}
    sites=[{x,x+signs[x]} for x in stack]
    assert all(min(p)>=0 and max(p)<m for p in sites)
    assert sum(map(len,sites))==len(set().union(*sites))
    pos=dict(zip(H,H)); t=0; cups=0
    while any(x in mates for x in pos):
        ordered=sorted(pos,key=pos.get)
        vel={x:(1 if x<mates[x] else -1) if x in mates else signs[x]*(-1)**t for x in ordered}
        remove=set(); intervals=[]; runs=[]
        for x in ordered:
            if not runs or pos[x]!=pos[runs[-1][-1]]+1: runs.append([])
            runs[-1].append(x)
        for run in runs:
            i=0
            while i<len(run) and vel[run[i]]==-1: i+=1
            if i: intervals.append((pos[run[0]]-1,pos[run[i-1]],'T',-1))
            while i<len(run):
                j=i
                while j<len(run) and vel[run[j]]==1: j+=1
                assert j>i
                if j==len(run):
                    intervals.append((pos[run[i]],pos[run[-1]]+1,'T',1)); break
                k=j
                while k<len(run) and vel[run[k]]==-1: k+=1
                a,b=run[j-1],run[j]
                assert mates[a]==b and mates[b]==a
                remove.update((a,b)); cups+=1
                intervals.append((pos[run[i]],pos[run[k-1]],'C',0)); i=k
        old=set(pos.values()); used=set(); outgoing=set(range(m))-old
        for a,b,typ,d in intervals:
            assert 0<=a<b<m and not used.intersection(range(a,b+1))
            used.update(range(a,b+1))
            incoming={x for x in range(a,b+1) if x not in old}
            assert incoming==(set() if typ=='C' else {b if d==1 else a})
            outgoing.difference_update(range(a,b+1))
            outgoing.update({a,b} if typ=='C' else {a if d==1 else b})
        assert old<=used
        new={x:pos[x]+vel[x] for x in ordered if x not in remove}
        assert len(new)==len(set(new.values()))
        assert list(new.values())==sorted(new.values())
        assert set(new.values())==set(range(m))-outgoing
        for x in remove: assert t+1==(abs(x-mates[x])+1)//2
        pos=new; t+=1; assert t<=r
    assert len(pos)==h and len({p%2 for p in pos.values()})<=1
    assert 2*cups==len(H)-h
    assert t==max(((y-x+1)//2 for x,y in mates.items() if x<y),default=0)
    return t


def rows(m,L):return [i for i in range(m) if L>>i&1]

def col(m,L,P,ts):
    """Literal full-column interval filling, or None for a premature cycle."""
    inc=rows(m,L); idx={x:i for i,x in enumerate(inc)}
    R=0; through=[]; cups=[]; caps=[]; cur=0
    for a,b in ts:
        assert a==cur and a<=b<m;cur=b+1
        assert all(not(L>>i&1) for i in range(a+1,b))
        k=(L>>a&1)+2*(L>>b&1)
        if a==b:
            assert k==3; R|=1<<a;through.append((idx[a],a))
        elif k==0:R|=(1<<a)|(1<<b);cups.append((a,b))
        elif k==1:R|=1<<b;through.append((idx[a],b))
        elif k==2:R|=1<<a;through.append((idx[b],a))
        else:caps.append((idx[a],idx[b]))
    assert cur==m
    if not R:return None
    p=list(P)
    for x,y in caps:
        u,v=p[x],p[y]
        if u==y:return None
        p[u]=v;p[v]=u
    oi={x:i for i,x in enumerate(rows(m,R))};d={x:oi[y] for x,y in through}
    q=[-1]*R.bit_count()
    for x,y in d.items():q[y]=d[p[x]]
    for a,b in cups:q[oi[a]]=oi[b];q[oi[b]]=oi[a]
    assert all(q[x]>=0 and q[x]!=x and q[q[x]]==x for x in range(len(q)))
    return R,tuple(q)


@lru_cache(None)
def tiles(m,L,i=0):
    if i==m:return ((),)
    ans=[]
    if L>>i&1:
        for suf in tiles(m,L,i+1):ans.append(((i,i),)+suf)
    for j in range(i+1,m):
        if j>i+1 and L>>(j-1)&1:break
        for suf in tiles(m,L,j+1):ans.append(((i,j),)+suf)
    return tuple(ans)


@lru_cache(None)
def matchings(a,b):
    if a==b:return ((),)
    return tuple(((a,j),)+p+q for j in range(a+1,b,2) for p in matchings(a+1,j) for q in matchings(j+1,b))


def pairing_tuple(pairs,k):
    d={x:y for a,b in pairs for x,y in ((a,b),(b,a))}
    return tuple(d[i] for i in range(k))


def universal(m,h):
    r=m//2; holephase=1 if m%2 else 0
    H=[2*j+holephase for j in range(r-h,r)]
    return ((1<<m)-1)^sum(1<<x for x in H)


def round_caps(m,W,P,capindices):
    st=rows(m,W); caps=[(st[i],st[i+1]) for i in sorted(capindices)];ts=[];cur=0
    def fill(a,b):
        if a>b:return []
        assert W>>a&1 or W>>b&1
        rev=not(W>>a&1); seq=list(range(a,b+1));seq=seq[::-1] if rev else seq
        out=[];i=0
        while i<len(seq):
            x=seq[i];assert W>>x&1
            if i+1<len(seq) and not(W>>seq[i+1]&1):
                y=seq[i+1];out.append((min(x,y),max(x,y)));i+=2
            else:out.append((x,x));i+=1
        return sorted(out)
    for a,b in caps:
        ts+=fill(cur,a-1);ts.append((a,b));cur=b+1
    ts+=fill(cur,m-1)
    mid=col(m,W,P,ts);assert mid is not None
    end=col(m,*mid,ts);assert end is not None and end[0]==W
    return end[1]


def build_pairing(m,h,target):
    W=universal(m,h);k=W.bit_count();s=k//2;p=m-2*h
    P=tuple(i^1 for i in range(k));todo=[(0,k)];prefix=tail=0
    while todo:
        caps=[];nxt=[]
        for a,b in todo:
            while a<b:
                z=target[a];assert a<z<b
                if z>a+1:caps.extend(range(a+1,z,2));nxt.append((a+1,z))
                a=z+1
        if not caps:break
        safe=[i for i in caps if i+1<p]
        if safe:P=round_caps(m,W,P,safe);prefix+=1
        for i in caps:
            if i+1>=p:P=round_caps(m,W,P,[i]);tail+=1
        todo=nxt
    assert P==target and prefix<=s-1 and tail<=h*h//4
    # The reverse-to-standard algorithm uses at most s-1 single legal rounds.
    steps=0
    for i in range(0,k,2):
        if P[i]!=i+1:P=round_caps(m,W,P,[i]);steps+=1
    assert P==tuple(i^1 for i in range(k)) and steps<=s-1


def augmented(m,L,P):
    r=m//2;k=len(P)
    if k==r+1:return P,None,None
    assert k==r-1
    st=rows(m,L);phase=st[0]%2;assert all(i%2==phase for i in st)
    a=next(i for i in range(phase,m,2) if not(L>>i&1));j=sum(i<a for i in st)
    f=lambda i:i if i<j else i+2
    q=[-1]*(k+2);q[j]=j+1;q[j+1]=j
    for i in range(k):q[f(i)]=f(P[i])
    return tuple(q),j+1,a  # virtual peak index is one-based


def nesting(P):
    depth=ans=0
    for i,j in enumerate(P):
        if i<j:ans+=depth;depth+=1
        else:depth-=1
    assert depth==0
    return ans


def zigzag(s):
    seq=[]
    for d in range(1,s):
        lo=d+1;hi=2*s-d-1;rev=[];high=(len(seq)+s-d)%2==1
        while lo<=hi:
            if high:rev.append(hi);hi-=2
            else:rev.append(lo);lo+=2
            high=not high
        seq+=rev[::-1]
    word=list('()'*s)
    for t,p in enumerate(seq):
        if t:assert (p<seq[t-1])==(t%2==1)
        assert word[p-1:p+1]==[')', '(']
        word[p-1:p+1]=['(', ')']
    assert word==list('('*s+')'*s) and len(seq)==s*(s-1)//2
    return seq


def partition(m,special):
    ts=[];cur=0
    for a,b in sorted(special)+[(m,m)]:
        assert a>=cur and (a-cur)%2==0
        ts.extend((i,i+1) for i in range(cur,a,2))
        if a<m:ts.append((a,b))
        cur=b+1
    return ts


def exact_route(s):
    r=2*s-1;m=2*r;W=1|sum(1<<i for i in range(1,m,2));P=tuple(i^1 for i in range(2*s));L=W
    seq=zigzag(s);N=len(seq);p=seq[0];st=rows(m,L)
    L,P=col(m,L,P,partition(m,[(0,0),(st[p-1],st[p])]))
    Q,j,a=augmented(m,L,P);assert j==p and nesting(Q)==1
    for t,p in enumerate(seq[1:],2):
        st=rows(m,L);phase=st[0]%2
        assert (p<j)==(phase==0)
        if p==j-1:spec=[(a-2,a+1)]
        elif p==j+1:spec=[(a-1,a+2)]
        elif p<j:spec=[(st[p-1],st[p]),(a-1,a+1)]
        else:spec=[(st[p-3],st[p-2]),(a-1,a+1)]
        L,P=col(m,L,P,partition(m,spec));Q,j,a=augmented(m,L,P)
        assert j==p and nesting(Q)==t
    phase=rows(m,L)[0]%2
    if phase==0:spec=[(0,1)] if a==0 else [(0,0),(a-1,a+1)]
    else:spec=[(m-2,m-1)] if a==m-1 else [(m-1,m-1),(a-1,a+1)]
    L,P=col(m,L,P,partition(m,spec));steps=N+1
    if L!=W:L,P=col(m,L,P,partition(m,[(0,0),(m-1,m-1)]));steps+=1
    assert L==W and P==tuple(2*s-1-i for i in range(2*s)) and steps==2*(N//2+1)
    return steps


def census(s):
    r=2*s-1;m=2*r;W=1|sum(1<<i for i in range(1,m,2));start=(W,tuple(i^1 for i in range(2*s)))
    goal=(W,tuple(2*s-1-i for i in range(2*s)));dist={start:0};queue=deque([start]);edges=0
    while queue:
        L,P=queue.popleft();d=dist[L,P];old=nesting(augmented(m,L,P)[0])
        for ts in tiles(m,L):
            x=col(m,L,P,ts)
            if x is None:continue
            edges+=1;R,Q=x;new=nesting(augmented(m,R,Q)[0])
            assert new-old<=1 and (len(Q)!=r+1 or new==old)
            if x not in dist:dist[x]=d+1;queue.append(x)
    assert dist[goal]==2*((s*(s-1)//2)//2+1)
    return len(dist),edges,dist[goal]


def main():
    n=0
    for m in range(2,17):
        for mask in range(1<<m):
            H=set(rows(m,mask))
            if (m-len(H))%2 or len(H)==m:continue
            if abs(sum((-1)**i for i in H))>m//2:continue
            normalize(m,H);n+=1
    p=0
    for m in range(3,15):
        for h in range(m%2,m//2+1,2):
            if m%2==0 and h==m//2:continue
            k=m-h
            for pairs in matchings(0,k):build_pairing(m,h,pairing_tuple(pairs,k));p+=1
    for s in range(2,51):exact_route(s)
    print('PASS normalization occupancies',n,'geometric target matchings',p,'explicit extreme routes s=2..50',flush=True)
    for s in range(2,9):print('extreme census',s,census(s),flush=True)

if __name__=='__main__':main()
