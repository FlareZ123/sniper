"""Exact facility-cost bound and multiscale odd-capacity construction."""
from heapq import heappop, heappush
from collections import defaultdict
from math import isqrt


def facility(n,k):
    """Return D(n,k), consecutive-block medians attaining it, and lengths."""
    lengths=[0]*k
    heap=[(i,i) for i in range(k)]
    D=0
    for _ in range(n):
        c,i=heappop(heap);D+=c;lengths[i]+=1
        heappush(heap,(i+(lengths[i]+1)//2,i))
    p=[];start=0
    for ell in lengths:
        p.append(start+(ell-1)//2 if ell else 0)
        start+=ell
    assert sum(min(i+abs(p[i]-j) for i in range(k)) for j in range(n))==D
    return D,p,lengths


def dcost(n,k):
    a=min(k,isqrt(n))
    base=a*(a-1)*(4*a+1)//6
    if n<k*k:return base+a*(n-a*a)
    q,s=divmod(n-k*k,2*k)
    return base+2*k*(q*k+q*(q-1)//2)+s*(k+q)


def opt(n,T):
    assert n>=3 and T>=n
    return min((2*k*T-k*k+dcost(n,k),k) for k in range(1,n//3+1))


def matchings(e):
    """Greedy edge coloring of an integer signed demand vector."""
    assert sum(e)==0
    dn=[i for i,x in enumerate(e) if x<0 for _ in range(-x)]
    rc=[i for i,x in enumerate(e) if x>0 for _ in range(x)]
    used=[set() for _ in e]; M=defaultdict(list)
    for i,j in zip(dn,rc):
        c=0
        while c in used[i] or c in used[j]:c+=1
        used[i].add(c);used[j].add(c);M[c].append((i,j))
    return list(M.values())


def transfers(z):
    """Return block instructions (matching, jump), using multiscale rounding."""
    n=len(z);q=max(1,n//4);out=[]
    while True:
        e=[x//q for x in z]
        rem=[x-q*y for x,y in zip(z,e)]
        need=-sum(e)
        for i in range(n):
            if need and rem[i]:e[i]+=1;need-=1
        assert need==0 and sum(e)==0
        z=[x-q*y for x,y in zip(z,e)]
        assert all(abs(x)<q for x in z) and sum(z)==0
        slots=[(i,i+q) for a in range(q) for i in range(a,n-q,2*q)]
        assert slots and len({i for pair in slots for i in pair})==2*len(slots)
        for M in matchings(e):
            for i in range(0,len(M),len(slots)):
                out.append((q,M[i:i+len(slots)]))
        if q==1:break
        q=max(1,q//2)
    assert not any(z)
    return out


def partition(n,L,A):
    """Assign odds to exact targets A, assuming enough equal-pair blocks."""
    assert sum(A)==L*L and len(A)==n and min(A)>=0 and max(A)-min(A)<=2*n
    odd=[i for i,x in enumerate(A) if x%2];O=len(odd)
    q=O+(L-O)%(2*n); assert q<=3*n-2 and q>=O and (q-O)%2==0
    G=[[] for _ in A]
    for j,i in enumerate(odd):G[i].append(2*j+1)
    for j in range((q-O)//2):G[j].extend([2*(O+2*j)+1,2*(O+2*j+1)+1])
    K=(L-q)//(2*n); E=(L*L-q*q)//n
    delta=[a-E-sum(g) for a,g in zip(A,G)]
    assert sum(delta)==0 and all(d%2==0 and abs(d)<16*n for d in delta)
    moves=transfers([d//2 for d in delta]);required=len(moves)
    if required>K:return None,required,K
    for b in range(K):
        w=2*(q+2*n*(b+1))-1
        order=[-1]*n;high=[w-2*j for j in range(n)]
        if b<required:
            jump,M=moves[b]
            slots=[(i,i+jump) for a in range(jump) for i in range(a,n-jump,2*jump)]
            for (donor,receiver),(i,j) in zip(M,slots):
                order[i]=donor;order[j]=receiver
                high[i],high[j]=high[j],high[i]
        unused=iter(i for i in range(n) if i not in order)
        for j in range(n):
            if order[j]==-1:order[j]=next(unused)
            G[order[j]].extend([high[j],w-2*(2*n-1-j)])
    assert [sum(g) for g in G]==A
    assert sorted(x for g in G for x in g)==list(range(1,2*L,2))
    return G,required,K


def cover(n,T):
    cost,k=opt(n,T);D,p,_=facility(n,k)
    L=T-k
    c=[T-min(i+abs(p[i]-j) for i in range(k)) for j in range(n)]
    m=(sum(c)+L*L)//n
    assert m==(T*T+n*T-cost)//n
    A=[m-x for x in c];A[-1]+=L*L-sum(A)
    G,req,K=partition(n,L,A)
    if G is None:return m,k,None,req,K
    cs=[(x,0) for x in p]
    owner={w:i for i,g in enumerate(G) for w in g}
    for w in range(2*L-1,0,-2):
        i=owner[w];r=(w-1)//2
        cs.append((i,min(m-1,c[i]+r)));c[i]=min(m,c[i]+w)
    assert c==[m]*n and len(cs)==T
    return m,k,cs,req,K


def check_cover(n,T,m,cs):
    for i in range(n):
        iv=[]
        for j,(p,d) in enumerate(cs):
            r=T-1-j
            if p==i:a,b=max(0,d-r),min(m-1,d+r)
            else:a,b=0,min(m-1,r-d-abs(p-i))
            if a<=b:iv.append((a,b))
        end=-1
        for a,b in sorted(iv):
            assert a<=end+1
            end=max(end,b)
        assert end==m-1


def check_prefix_cover(n,T,m,cs,k):
    iv=[[] for _ in range(n)]
    for i,(p,d) in enumerate(cs[:k]):
        assert d==0
    for j in range(n):
        iv[j].append((0,min(m-1,T-1-min(i+abs(p-j) for i,(p,d) in enumerate(cs[:k])))))
    for i,(p,d) in enumerate(cs[k:],k):
        r=T-1-i
        iv[p].append((max(0,d-r),min(m-1,d+r)))
    for v in iv:
        end=-1
        for a,b in sorted(v):
            assert a<=end+1
            end=max(end,b)
        assert end==m-1


if __name__=='__main__':
    from itertools import product
    for n in range(3,10):
        for k in range(1,n//3+1):
            D,_,_=facility(n,k)
            assert dcost(n,k)==D==min(sum(min(i+abs(p[i]-j) for i in range(k)) for j in range(n)) for p in product(range(n),repeat=k))
    for n in range(3,80):
        for k in range(1,n//3+1):assert dcost(n,k)==facility(n,k)[0]
    count=0
    for n in [4,5,6,7,8,10,12,16,20,24,32,40,64]:
        T=n*(520+20*(n-1).bit_length())
        m,k,cs,req,K=cover(n,T)
        assert cs is not None
        check_cover(n,T,m,cs);count+=1
    print('PASS: facility exhaustive n<=9, closed form n<=79, and',count,'large-T covers')
    for n in [512,1024,2048]:
        T=n*n//24
        m,k,cs,req,K=cover(n,T)
        print('n,T,m,k,req,K,constructed',n,T,m,k,req,K,cs is not None)
        if cs is not None:
            check_prefix_cover(n,T,m,cs,k)
            print('multispine gain',m-(T*T+(n-2)*T+1-n*n//4)//n)
