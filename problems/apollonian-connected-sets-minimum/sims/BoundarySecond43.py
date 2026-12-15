"""Exact finite diagnostics for the analytic boundary second-minimum theorem."""
from itertools import combinations
from functools import lru_cache

def path(n,k):return [sum(1<<j for j in range(n) if 0<abs(i-j)<=k) for i in range(n)]
def count_components(a,s):
    c=0
    while s:
        q=s&-s;s^=q;c+=1
        while q:
            x=q&-q;q^=x;ns=a[x.bit_length()-1]&s;s^=ns;q|=ns
    return c
def poly(a):
    p=[0]*(len(a)+1)
    for s in range(1,1<<len(a)):
        if count_components(a,s)==1:p[s.bit_count()]+=1
    return p
def graphs(n,k):
    def rec(a,faces,bags):
        if len(a)==n: yield a,bags;return
        v=len(a);bit=1<<v
        for q in faces:
            b=a.copy();b.append(q)
            for i in range(v):
                if q>>i&1:b[i]|=bit
            bag=q|bit
            yield from rec(b,faces+[bag^(1<<i) for i in range(v) if q>>i&1],bags+[bag])
    yield from rec(path(k,k),[(1<<k)-1],[])
def boundary(a,k):
    n=len(a);t=n-2*k+1
    return sum(max(count_components(a,sum(1<<i for i in S))-2,0) for S in combinations(range(n),t))
def shape(bags,k,n):
    # 0 path; 1 one strict containment or exceptional sun; 2 all other.
    N=len(bags);tree=[[] for _ in bags];seen={}
    for i,b in enumerate(bags):
        for v in range(n):
            if b>>v&1:seen.setdefault(b^(1<<v),[]).append(i)
    if any(len(x)>2 for x in seen.values()):return 2
    for x in seen.values():
        if len(x)==2:
            i,j=x;tree[i].append(j);tree[j].append(i)
    if max(map(len,tree))>2:
        return 1 if k==2 and n==6 and sorted(map(len,tree))==[1,1,1,3] else 2
    i=next(i for i,x in enumerate(tree) if len(x)<=1);pr=-1;seq=[]
    while True:
        seq.append(bags[i]);nxt=[j for j in tree[i] if j!=pr]
        if not nxt:break
        pr,i=i,nxt[0]
    assert len(seq)==N
    intervals=[]
    for v in range(n):
        inds=[i for i,b in enumerate(seq) if b>>v&1]
        assert inds==list(range(inds[0],inds[-1]+1))
        intervals.append((inds[0],inds[-1]))
    inv=sum(l<L and R<r for l,r in intervals for L,R in intervals)
    return min(inv,2)
@lru_cache(None)
def arm(m,k):
    p=[0]*(m+1);p[0]=1
    for s in range(1,1<<m):
        z=[0]+[i+1 for i in range(m) if s>>i&1]
        if all(b-a<=k for a,b in zip(z,z[1:])):p[len(z)-1]+=1
    return p
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def switch_check():
    cnt=0
    for k in range(1,7):
        for n in range(2*k+2,min(15,2*k+9)):
            p=path(n,k);base=poly(p)
            for a in range(k+1,n-k):
                q=p.copy();u=a-1;v=a;b=a+k
                assert q[v]>>b&1 and not q[u]>>b&1
                q[v]^=1<<b;q[b]^=1<<v;q[u]^=1<<b;q[b]^=1<<u
                d=[x-y for x,y in zip(poly(q),base)]
                pred=[0]*3+mul(arm(a-k-1,k),arm(n-a-k-1,k));pred += [0]*(n+1-len(pred))
                assert d==pred,(k,n,a,d,pred)
                assert d[n-2*k+1]==1
                cnt+=1
    assert cnt==106
    print('switch identities',cnt,flush=True)
if __name__=='__main__':
    switch_check()
    expected={(2,6):[24,36,45],(2,7):[48,96,801],(2,8):[96,288,10011],(3,8):[192,192,3256]}
    for (k,n),want in expected.items():
        bins=[0,0,0]
        for a,b in graphs(n,k):
            d=boundary(a,k);s=shape(b,k,n)
            assert min(d,2)==s,(n,k,a,b,d,s)
            bins[s]+=1
        assert bins==want,(k,n,bins,want)
        print('classification',k,n,bins,flush=True)
