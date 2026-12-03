from collections import Counter

N=10

def shift(p,dq,dx,c=1):
    return Counter({(q+dq,x+dx):c*v for (q,x),v in p.items() if q+dq<=N and x+dx<=N})

def add(*ps):
    out=Counter()
    for p in ps:
        out.update(p)
    return Counter({k:v for k,v in out.items() if v})

def geom(p,j):
    return add(*(shift(p,j*m,m) for m in range(N//j+1)))

# Exact source recurrence, retaining both marks.
f=[Counter({(0,0):1}),Counter({(0,0):1,(1,1):2,(2,2):-1})]
for j in range(2,N):
    f.append(add(shift(f[-1],0,0,2),shift(f[-2],0,0,-1),shift(f[-2],j,1,2),shift(f[-2],2*j,2,-1)))
pred=Counter()
for k in range(1,N+1):
    p=f[k-1]
    for j in range(1,k):
        p=geom(geom(p,j),j)
    p=geom(p,k)
    for (n,h),v in shift(p,k,1).items():
        pred[n,k,h]+=v

def norm(P):
    a=min(i for i,j in P); b=min(j for i,j in P)
    return frozenset((i-a,j-b) for i,j in P)

def lc(P):
    # Each row and column interval, plus pairwise comparable row sets.
    rows={};cols={}
    for i,j in P:
        rows.setdefault(i,set()).add(j);cols.setdefault(j,set()).add(i)
    if any(max(S)-min(S)+1!=len(S) for S in list(rows.values())+list(cols.values())):
        return False
    R=list(rows.values())
    return all(A<=B or B<=A for A in R for B in R)

P={frozenset({(0,0)})}; brute=Counter(); full=Counter()
for n in range(1,N+1):
    for S in P:
        if lc(S):
            h=1+max(i for i,j in S); w=1+max(j for i,j in S)
            brute[n,w,h]+=1
            nr=sum(sum(i==r for i,j in S)==w for r in range(h))
            nc=sum(sum(j==c for i,j in S)==h for c in range(w))
            for m in range(nr):
                for ell in range(nc):
                    full[n,w,h,m,ell]+=1
    assert all(pred[n,w,h]==brute[n,w,h] for w in range(1,n+1) for h in range(1,n+1)), (n,[(k,v,brute[k]) for k,v in pred.items() if k[0]==n and v!=brute[k]])
    print(n,len(P),sum(v for k,v in brute.items() if k[0]==n))
    if n<N:
        P={norm(S|{(i+di,j+dj)}) for S in P for i,j in S for di,dj in [(1,0),(-1,0),(0,1),(0,-1)] if (i+di,j+dj) not in S}

# Duplicate deletion/insertion predicts exact joint maximal-row/column tails.
for (n,w,h,m,ell),v in full.items():
    n0=n-m*w-ell*h+m*ell
    assert v==brute[n0,w-ell,h-m],(n,w,h,m,ell,v,brute[n0,w-ell,h-m])
for (n0,w0,h0),v in brute.items():
    for m in range(N):
        for ell in range(N):
            n=n0+m*w0+ell*h0+m*ell
            if n<=N:
                assert full[n,w0+ell,h0+m,m,ell]==v
print('PASS: marked source recurrence and joint duplicate tails through area',N)
