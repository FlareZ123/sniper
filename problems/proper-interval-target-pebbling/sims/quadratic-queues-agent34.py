"""Linear all-endpoint sweeps and quadratic proper-interval pebbling.
R[v] is the rightmost neighbor, monotone; connected unless n=1.
Use signed offsets s=C-D. Reconstructs compressed legal batches.
"""
from collections import deque
from random import Random


def forward_all(R,s,i,p):
    n=len(s);Q=deque();total=0
    if i>=n-1:return
    if p//2:Q.append([R[i],i,p//2]);total=p//2
    for w in range(i+1,n):
        yield w,max(0,-s[w]-total)
        if w==n-1:return
        t=s[w]
        while Q and Q[0][0]==w:
            _,v,a=Q.popleft();t+=a;total-=a
        need=-t if t<0 else t%2
        while Q and need>0:
            E,v,a=Q[0];b=min(a,need);t+=b;need-=b;total-=b
            if b==a:Q.popleft()
            else:Q[0][2]-=b
        if t<0:return
        a=t//2
        if a:
            Q.append([R[w],w,a]);total+=a


def reverse_all(R,s,i,b):
    n=len(s);Q=deque();total=b
    if b:Q.append([R[i],i,b])
    for w in range(i+1,n):
        yield w,2*total
        if w==n-1:return
        t=0
        while Q and Q[0][0]==w:
            _,v,a=Q.popleft();t+=a;total-=a
        need=max(0,(s[w]+1)//2-t)
        while Q and need>0:
            E,v,a=Q[0];b=min(a,need);t+=b;need-=b;total-=b
            if b==a:Q.popleft()
            else:Q[0][2]-=b
        q=max(0,2*t-s[w])
        if q:Q.append([R[w],w,q]);total+=q


def forward_witness(R,s,i,j,p):
    Q=deque();M=[[] for _ in s];a=p//2
    if a:Q.append([R[i],i,a])
    for w in range(i+1,j+1):
        t=s[w]
        while Q and (w==j or Q[0][0]==w):
            _,v,a=Q.popleft();t+=a;M[v].append((v,w,a))
        if w==j:return max(0,-t),[x for v in range(i,j) for x in M[v]]
        need=-t if t<0 else t%2
        while Q and need>0:
            E,v,a=Q[0];b=min(a,need);t+=b;need-=b;M[v].append((v,w,b))
            if b==a:Q.popleft()
            else:Q[0][2]-=b
        assert t>=0
        if t//2:Q.append([R[w],w,t//2])


def reverse_witness(R,s,i,j,b):
    Q=deque();M=[[] for _ in s]
    if b:Q.append([R[i],i,b])
    for w in range(i+1,j+1):
        t=0
        while Q and (w==j or Q[0][0]==w):
            _,v,a=Q.popleft();t+=a;M[w].append((w,v,a))
        if w==j:return 2*t,[x for w in range(j,i,-1) for x in M[w]]
        need=max(0,(s[w]+1)//2-t)
        while Q and need>0:
            E,v,a=Q[0];b=min(a,need);t+=b;need-=b;M[w].append((w,v,b))
            if b==a:Q.popleft()
            else:Q[0][2]-=b
        q=max(0,2*t-s[w])
        if q:Q.append([R[w],w,q])


def reverse_eager(R,s,i,j,b):
    t=[0]*len(s)
    for v in range(i,j):
        q=b if v==i else max(0,2*t[v]-s[v]);r=min(j,R[v])
        for w in range(v+1,r):
            a=min(q,max(0,(s[w]+1)//2-t[w]));t[w]+=a;q-=a
        t[r]+=q
    return 2*t[j]


def solve(R,s,record=False):
    n=len(s);A=[None]*n;B=[None]*n;pa=[None]*n;pb=[None]*n
    A[0]=s[0] if s[0]>=0 else None;B[0]=max(0,-s[0])
    for i in range(n-1):
        if A[i] is not None:
            for j,b in forward_all(R,s,i,A[i]):
                if B[j] is None or b<B[j]:B[j]=b;pb[j]=i
        if B[i] is not None:
            for j,c in reverse_all(R,s,i,B[i]):
                a=s[j]-c
                if a>=0 and (A[j] is None or a>A[j]):A[j]=a;pa[j]=i
    if A[-1] is not None:kind='A'
    elif B[-1]==0:kind='B'
    else:return False,[]
    if not record:return True,[]
    M=[];j=n-1
    while j:
        if kind=='A':
            i=pa[j];c,m=reverse_witness(R,s,i,j,B[i]);assert A[j]==s[j]-c;kind='B'
        else:
            i=pb[j];b,m=forward_witness(R,s,i,j,A[i]);assert B[j]==b;kind='A'
        M.append(m);j=i
    return True,[x for m in M for x in m]


def literal(R,C,D):
    n=len(C);G=[[] for _ in C]
    for i in range(n):
        for j in range(i+1,R[i]+1):G[i].append(j);G[j].append(i)
    seen={tuple(C)};todo=[tuple(C)]
    while todo:
        a=todo.pop()
        if all(x>=y for x,y in zip(a,D)):return True
        for i in range(n):
            if a[i]<2:continue
            for j in G[i]:
                b=list(a);b[i]-=2;b[j]+=1;b=tuple(b)
                if b not in seen:seen.add(b);todo.append(b)
    return False


def check(R,C,D,M):
    c=list(C)
    for v,w,m in M:
        assert min(v,w)<max(v,w)<=R[min(v,w)] and m>0 and c[v]>=2*m,(R,C,D,M,c,v,w,m)
        c[v]-=2*m;c[w]+=m
    assert all(x>=y for x,y in zip(c,D)),(R,C,D,M,c)
    assert len(M)<=4*len(R)


def randR(r,n):
    R=[0]*n
    for i in range(n-1):R[i]=r.randrange(max(i+1,R[i-1] if i else 0),n)
    R[-1]=n-1
    return R


def main():
    r=Random(347422);ct=0;wct=0;fct=0
    for z in range(25000):
        n=r.randrange(1,21);R=randR(r,n);K=10**100 if z>=24900 else 100
        s=[r.randrange(-K,K+1) for _ in R];i=r.randrange(n);b=r.randrange(K+1)
        for j,c in reverse_all(R,s,i,b):
            assert c==reverse_eager(R,s,i,j,b),(R,s,i,j,b,c,reverse_eager(R,s,i,j,b));ct+=1
            cc,M=reverse_witness(R,s,i,j,b);assert cc==c
            t=s[i:j+1];t[0]=-b;t[-1]=c
            check([min(x,j)-i for x in R[i:j+1]], [max(0,x) for x in t],[max(0,-x) for x in t],[(v-i,w-i,m) for v,w,m in M]);wct+=1
        p=r.randrange(K+1)
        for j,d in forward_all(R,s,i,p):
            dd,M=forward_witness(R,s,i,j,p);assert dd==d
            t=s[i:j+1];t[0]=p;t[-1]+=d
            check([min(x,j)-i for x in R[i:j+1]],[max(0,x) for x in t],[max(0,-x) for x in t],[(v-i,w-i,m) for v,w,m in M]);fct+=1
    sc=0;yes=0
    for z in range(15000):
        n=r.randrange(1,8);R=randR(r,n);C=[0]*n;D=[0]*n
        for _ in range(r.randrange(10)):C[r.randrange(n)]+=1
        for _ in range(r.randrange(10)):D[r.randrange(n)]+=1
        got,M=solve(R,[a-b for a,b in zip(C,D)],True)
        assert got==literal(R,C,D),(R,C,D,got,M)
        if got:check(R,C,D,M);yes+=1
        sc+=1
    print('PASS',ct,'reverse endpoint cost comparisons,',wct,'reverse witnesses,',fct,'forward endpoint witnesses,',sc,'full literal comparisons,',yes,'accepted full witnesses')

if __name__=='__main__':main()
