"""Exact cyclic interval red/blue incidence construction by difference constraints."""
from collections import deque
from sharp_gap_word67 import gap_word
from sharp_pair_rounding67 import inverse,conjugate,cols,complement,cap,_permutation,selected_templates,widths

def intervals(n,count,L,U,D,V,own):
    assert 0<L<=n and 0<D<=n and 0<=count<=n
    adj=[[] for _ in range(n)]
    def add(i,j,c):adj[i].append((j,c))
    for i in range(n):
        j=(i+1)%n;wrap=(i+1>=n);lo=0;hi=1
        if i==0 and own is not None:lo=hi=own
        add(i,j,hi-count*wrap);add(j,i,-lo+count*wrap)
        j=(i+L)%n;add(i,j,U-count*(i+L>=n))
        j=(i+D)%n;hole=(i==0 or i+D>n)
        add(j,i,-V+hole+count*(i+D>=n))
    dist=[count*i//n for i in range(n)];depth=[0]*n;queue=deque(range(n));inq=[True]*n
    while queue:
        i=queue.popleft();inq[i]=False;di=dist[i]
        for j,c in adj[i]:
            v=di+c
            if v<dist[j]:
                dist[j]=v;depth[j]=depth[i]+1
                if depth[j]>=n:return None # failure is NOT an impossibility certificate
                if not inq[j]:
                    if queue and v<dist[queue[0]]:queue.appendleft(j)
                    else:queue.append(j)
                    inq[j]=True
    red=[dist[(i+1)%n]-dist[i]+count*(i+1>=n) for i in range(n)]
    check_word(red,n,count,L,U,D,V,own)
    return red

def check_word(red,n,count,L,U,D,V,own):
    assert len(red)==n and set(red)<={0,1} and sum(red)==count and (own is None or red[0]==own)
    prefix=[0]
    for v in red*2:prefix.append(prefix[-1]+v)
    assert max(prefix[i+L]-prefix[i] for i in range(n))<=U
    assert all(prefix[i+D]-prefix[i]>=V-(i==0 or i+D>n) for i in range(n))

def full_word(s,w,d,D):
    q=4*s
    assert 0<w<q and 0<d<q and 0<D<q
    return intervals(q,d,w,s,D,D-s,0)

def pair_word(s,w,d,D):
    if w%2:return None
    m=2*s
    if 0<d<m and 0<D<m and s<w//2<m and D-d-1>=0:
        return gap_word(s,w,d,D)
    return intervals(m,d,w//2,s,D,2*D-m,1 if d%2 else None)

def reverse_word(s,r,w,d):
    if d%2:return None
    m=2*s;k=w-m;x=r-m
    return intervals(m,k,d//2,s-d//2,x,x-k-1,0)

def band1_kind(s,w,d,D):
    m=2*s;x=w-m
    if x%2 or x<8 or d!=m-x+1 or D!=m-x+3:return False
    y=x-2;delta=m*m-(m+y)*D
    return x*x//(m+x)==1 and y*y//(m+y)==1 and delta>=x-2

def band1_word(s,w,d,D):
    if not band1_kind(s,w,d,D):return None
    m=2*s;x=w-m;a=x//2-1;h=2*a+1;k=2*a-1;E=h*k-m
    assert E%2==1 and E>=2*k+1
    unmatched=2
    order=[(unmatched+i*a)%h for i in range(1,h)]
    assert len(set(order))==h-1 and unmatched not in order
    pairs=[tuple(order[i:i+2]) for i in range(0,h-1,2)]
    assert all(min((u-v)%h,(v-u)%h)==a for u,v in pairs)
    center=next(i for i,p in enumerate(pairs) if 0 in p)
    near=[i for i,p in enumerate(pairs) if 1 in p or h-1 in p]
    assert len(near)==2 and center not in near
    z=[0]*a;z[center]=k-5
    for i in near:z[i]=2
    need=(E-3)//2-sum(z);assert need>=0
    for i in range(a):
        if i==center:continue
        inc=min(need,k-1-z[i]);z[i]+=inc;need-=inc
    assert need==0
    deficits=[0]*h
    for p,v in zip(pairs,z):
        for j in p:deficits[j]=v
    deficits[0]+=3;gaps=[k-v for v in deficits]
    assert sum(gaps)==m and min(gaps)>=1 and max(gaps)<=k and gaps[0]==2
    assert gaps[-1]+gaps[0]<=k and gaps[0]+gaps[1]<=k
    assert max(sum((deficits*2)[j:j+a]) for j in range(h))<=(E+3)//2
    red=[1]*m;pos=-1
    for gap in gaps:
        red[pos%m]=0;pos+=gap
    assert pos==m-1
    check_word(red,m,d,w//2,s,D,2*D-m,1)
    return red

def pair_forward(s,w,d,D,F,O,red=None,check=True):
    if red is None:red=band1_word(s,w,d,D) or pair_word(s,w,d,D)
    assert red is not None
    m=2*s;q=2*m;t=q-1-d;pairs=[O[w][2*i:2*i+2] for i in range(m)]
    check_word(red,m,d,w//2,s,D,2*D-m,1 if d%2 else None)
    order=[None]*q;positions=[]
    for i,(x0,x1) in enumerate(pairs):
        j=(-i)%m;positions.append(j);order[j]=x0;order[j+m]=x1
    A=[0]*q
    for i,(x0,x1) in enumerate(pairs):
        j0=positions[i];j1=j0+m;parity=1 if not red[0] else 0;init=parity
        for k in range(q):
            j=(j0+k)%q;z=order[j];omit=not red[(i+j)%m]
            n=1+omit-int(j==j0 or j==j1)
            if n==2:A[x0]|=1<<z;A[x1]|=1<<z
            elif n==1:
                if j==j0:assert parity==1
                if j==j1:assert parity==0
                A[(x0,x1)[parity]]|=1<<z;parity^=1
        assert parity==init
    p=_permutation(O[D],order)
    if check:
        assert all(v.bit_count()==t and not v>>i&1 for i,v in enumerate(A))
        assert all(v.bit_count()==t for v in cols(A))
        assert cap(F[w],complement(A))<=s
        DD=conjugate(F[D],p);assert max((a&b).bit_count() for a in A for b in DD)<=s
    return A,p

def full_forward(s,w,d,D,F,O,red=None,check=True):
    if red is None:red=full_word(s,w,d,D)
    assert red is not None
    q=4*s;t=q-1-d;order=[O[w][(-j)%q] for j in range(q)]
    check_word(red,q,d,w,s,D,D-s,0)
    A=[0]*q
    for i,x in enumerate(O[w]):A[x]=sum(1<<z for j,z in enumerate(order) if not red[(i+j)%q] and z!=x)
    p=_permutation(O[D],order)
    if check:
        assert all(v.bit_count()==t and not v>>i&1 for i,v in enumerate(A))
        assert all(v.bit_count()==t for v in cols(A))
        assert cap(F[w],complement(A))<=s
        DD=conjugate(F[D],p);assert max((a&b).bit_count() for a in A for b in DD)<=s
    return A,p

def full_reverse(s,r,w,d,F,O,red=None,check=True):
    A,p=full_forward(s,d,w,r,F,O,red,check);p=inverse(p)
    return conjugate(cols(complement(A)),p),p

def pair_reverse(s,r,w,d,F,O,red=None,check=True):
    if red is None:red=reverse_word(s,r,w,d)
    assert red is not None
    m=2*s;q=2*m;e=q-1-w
    check_word(red,m,w-m,d//2,s-d//2,r-m,r-w-1,0)
    pairs=[O[d][2*i:2*i+2] for i in range(m)];order=[None]*q
    for i,(x0,x1) in enumerate(pairs):j=(-i)%m;order[j]=x0;order[j+m]=x1
    A=[0]*q
    for i,(x0,x1) in enumerate(pairs):
        j0=(-i)%m;parity=0
        for j,z in enumerate(order):
            if not red[(i+j)%m] and j not in (j0,j0+m):A[(x0,x1)[parity]]|=1<<z;parity^=1
        assert parity==0
    B=complement(A);p=_permutation(O[r],order)
    if check:
        assert all(v.bit_count()==e and not v>>i&1 for i,v in enumerate(A))
        assert all(v.bit_count()==e for v in cols(A))
        assert cap(F[d],B)<=s
        DD=conjugate(F[r],p);assert max((a&b).bit_count() for a in A for b in DD)<=s
    p=inverse(p);return conjugate(cols(B),p),p

if __name__=='__main__':
    tested=0
    for s in range(1,1000):
        W=widths(s)
        for w,t,u in zip(W,W[1:],W[2:]):
            d=4*s-1-t;D=4*s-1-u
            if band1_kind(s,w,d,D):band1_word(s,w,d,D);tested+=1
    print('PASS explicit band-1 words',tested,'for all s<=999')
