#!/usr/bin/env python3
"""Regression (not a proof by enumeration) for all-p core stability and scheduling."""
from functools import lru_cache
from random import Random

@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in shapes(s));out=[]
    def rec(rem,i,kids):
        if rem==0:out.append(tuple(kids));return
        for j in range(i,len(opts)):
            sz,t=opts[j]
            if sz>rem:break
            rec(rem-sz,j,kids+[t])
    rec(n-1,0,[]);return tuple(out)

@lru_cache(None)
def path(n):return () if n==1 else (path(n-1),)

def random_tree(n,rng):
    ch=[[] for _ in range(n)]
    for i in range(1,n):ch[rng.randrange(i)].append(i)
    def f(i):return tuple(f(j) for j in ch[i])
    return f(0)

def phi(m):
    c=0;x=-1
    for i,v in enumerate(m):c+=v;x=max(x,c-i-1)
    return x

def admiss(m,p):
    d=len(m)-1;B=p//2
    if p%2==0:return True
    s={i for i,v in enumerate(m) if v}
    if d==p:return len({i%2 for i in s})==2
    if s=={d-B}:return False
    if len(s)==1:return B<next(iter(s))<d-B
    if len(s)>2:return True
    i,j=sorted(s)
    if j<=B and (j-i)%2==0:return False
    if 1<=i<=B and 0<=d-j<i and (i-d+j)%2==1:return False
    return True

def trans(m,p):
    d=len(m)-1;B=p//2;Q=d-B+1;L=d-p+B;Z=d-B
    t0=max(0,max(sum(m[B:j+1])-j+B for j in range(B,L+1)));t=t0
    def make(t):
        a=[0]*(d+1);b=[0]*(d+1);l=t;a[d]=b[d]=m[0]
        for j in range(1,B):a[j-1]+=m[j];b[d-j]+=m[j]
        for j in range(B,d+1):
            z=min(l,m[j]) if j<=L else 0;l-=z
            a[B-1]+=z;b[Z]+=z;a[j-1]+=m[j]-z;b[j-1]+=m[j]-z
        assert l==0
        return tuple(a),tuple(b)
    a,b=make(t)
    if p%2 and d>p and (phi(b)>0 or not admiss(a,p) or not admiss(b,p)):
        assert t==0;t=1;a,b=make(t)
    M=phi(m)-m[0]+1;s=M-phi(a);c=-phi(b)
    assert s>=0 and c in (0,1) and admiss(a,p) and admiss(b,p)
    return a,b,s,t

def reach(p,d):
    B=p//2;Q=d-B+1
    roots=[tuple(sum(d-abs(i-j)==r for j in range(Q)) for r in range(d+1)) for i in range((Q+1)//2)]
    seen=set(roots);queue=list(seen);bs=set()
    for m in queue:
        a,b,s,t=trans(m,p);bs.add(b)
        for v in (a,b):
            if v not in seen:seen.add(v);queue.append(v)
    return seen,bs

def check_zero_cycles(p,d,states):
    lengths={}
    for m in states:
        cur=m;trail=[];seen=set()
        while cur not in lengths:
            assert cur not in seen,('zero cycle',p,d,cur)
            seen.add(cur);a,b,s,t=trans(cur,p)
            if s: lengths[cur]=0;break
            trail.append(cur);cur=a
        for v in reversed(trail):lengths[v]=lengths[trans(v,p)[0]]+1
    return max(lengths.values())

def special_even(p,d):
    B=p//2;Q=d-B+1
    if Q==B+1:
        m=tuple(Q if j==B-1 else 0 for j in range(d+1))
        for j in range(B):
            a,b,s,t=trans(m,p);assert t==0 and phi(b)==-1
            assert s==int(j==B-1) and j+sum(m[:B])-phi(m)==B
            m=a
        return
    m=[0]*(d+1);m[B-1]=1;m[Q-2]=Q-1;m=tuple(m);j0=Q-B-1
    for j in range(Q-1):
        a,b,s,t=trans(m,p)
        assert t==(B+1 if j==0 else (1 if j<j0 else 0))
        assert phi(b)==-1 and s==int(j==Q-2)
        assert j+sum(m[:B])-phi(m)<=Q-1
        m=a

def is_exception(t,p,d):
    B=p//2;Q=d-B+1
    return t==path(Q) or (p%2 and d>p and (t==path(Q-1) or (len(t)>=2 and all(v==path(Q-1) for v in t))))

def special_odd(p,d):
    B=p//2;Q=d-B+1;j0=Q-B-1
    for typ in ['q']+(['H'] if d>p else []):
        m=[0]*(d+1);m[B-1]=int(typ=='q');m[Q-2]=Q-int(typ=='q');m=tuple(m)
        for j in range(Q-1):
            a,b,s,t=trans(m,p)
            assert t==(B+1+(typ=='H') if j==0 else (1 if j<j0 else 0))
            assert phi(b)==(0 if typ=='H' and j==0 else -1)
            assert s==int(j==Q-2) and j+sum(m[:B])-phi(m)<=Q-1
            m=a

@lru_cache(None)
def data(t,p,d):
    B=p//2;Q=d-B+1;ch=[data(v,p,d) for v in t];n=1+sum(v[0] for v in ch);height=1+max((v[1] for v in ch),default=-1)
    kap=0 if is_exception(t,p,d) else 1+sum(v[3] for v in ch)
    if height<B:return n,height,tuple(1 if j<=height else None if j<B else 0 for j in range(d+1)),kap
    S={r:sum(v[2][d-r+1] for v in ch) for r in range(1,Q+1)}
    c=[None]*(d+1);c[0]=1+S[1]
    for j in range(1,B):c[j]=S[j+1]+min(v[2][j-1]-v[2][d-j] for v in ch if v[1]>=j-1)
    Z=S[B+1]+min(v[2][B-1]-v[2][d-B] for v in ch if v[1]>=B-1)
    for r in range(1,Q+1):
        c[d-r+1]=Z if r==Q else min(S[r+1],Z) if r>=p+1-B else S[r+1]
    return n,height,tuple(c),kap

def check_even_tree(t,p,d,states,b0,K):
    B=p//2;Q=d-B+1;Z=d-B;n,h,c,kap=data(t,p,d);x=[n-Q*v if v is not None else None for v in c]
    assert x[Z]>=0 and (x[Z]==0)==(t==path(Q)),(p,d,t,x)
    if Q>B+1 and h>=B-1:
        assert (x[B-1]+(Q-1)*x[Z-1]==-Q)==(t==path(Q-1)),(p,d,t,x)
    for m in states:
        if any(m[j] and c[j] is None for j in range(B)):continue
        s=n+phi(m)-sum(a*v for a,v in zip(m,c) if a)
        assert s>=0 and kap<=K*(s+1),(p,d,t,m,c,s,kap)
        if m in b0 and s==0:assert t==path(Q)

def check_odd_tree(t,p,d,states,b0,K):
    B=p//2;Q=d-B+1;Z=d-B;n,h,c,kap=data(t,p,d);x=[n-Q*v if v is not None else None for v in c]
    E=x[Z]+x[Z-1]
    assert E>=0 and (E==0)==(t==path(Q)),(p,d,t,x)
    if h>=B-1:assert (x[B-1]+(Q-1)*x[Z-1]==-Q)==(t==path(Q-1)),(p,d,t,x)
    if d>p:
        assert x[Z-1]>=-1 and (x[Z-1]==-1)==(t==path(Q-1)),(p,d,t,x)
        if x[Z]==0 and any(v==0 for v in x[B:Z]):assert t==path(Q)
    for m in states:
        if any(m[j] and c[j] is None for j in range(B)):continue
        s=n+phi(m)-sum(a*v for a,v in zip(m,c) if a)
        assert s>=0 and kap<=K*(s+1),(p,d,t,m,c,s,kap)
        if m in b0 and s==0:assert is_exception(t,p,d),(p,d,t,m,c)

if __name__=='__main__':
    rng=Random(510707)
    for B in range(2,15):
        for d in range(2*B,2*B+41):special_even(2*B,d)
        for d in range(2*B+1,2*B+41):special_odd(2*B+1,d)
    print('533 even and 1027 odd special trajectories pass',flush=True)
    for p in range(4,14):
        B=p//2
        for d in range(p,p+4):
            Q=d-B+1;Z=d-B;states,bs=reach(p,d);run=check_zero_cycles(p,d,states);b0={b for b in bs if phi(b)==0}
            if p%2==0:
                for b in b0:
                    assert not any(b[:B]) and not any(b[Q:]) and b[Q-1]>=B+1
                    assert all(sum(b[:h+1])<=h+1-B for h in range(B,Q-1))
            elif d==p:
                for b in b0:assert b[B]>=2 and b[B+1]>=2 and b[B]+b[B+1]==Q
            else:
                for b in b0:
                    assert not any(b[:B])
                    assert all(sum(b[:h+1])<=h+1-B for h in range(B,Q-2))
                    hi=sum(b[Q:]);cen=b[Q-1]
                    assert (hi==0 and 1<=cen<=Q-1) or (hi==1 and cen==0)
            trees=[*(t for n in range(1,10) for t in shapes(n)),*(random_tree(rng.randrange(1,301),rng) for _ in range(60)),path(Q),path(Q-1)]
            trees += [tuple(path(Q-1) for _ in range(k)) for k in (2,3,4,10,50,100)]
            sl=sorted(states);sl=set(sl[::max(1,len(sl)//250)])|b0
            K=4*(run+1)+3*Q+2
            for t in trees:(check_odd_tree if p%2 else check_even_tree)(t,p,d,sl,b0,K)
            data.cache_clear()
            print('p,d',p,d,'states',len(states),'max zero run',run,'b0',len(b0),'trees',len(trees),'PASS',flush=True)
