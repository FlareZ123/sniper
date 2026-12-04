from itertools import combinations_with_replacement

def firstzero(ds):
    ds=sorted(ds,reverse=True)
    k=0
    while ds and ds[-1]>0:
        d=ds.pop(0)
        assert 0<d<=len(ds), ('nongraphical',ds,d)
        for i in range(d): ds[i]-=1
        ds.sort(reverse=True)
        k+=1
    assert ds and ds[-1]==0
    return k

def bound(D,k):
    s=min(k,(D-1)//2)
    return 3*k-1+s*(D-1-s)

def parts(n,m):
    if n==0:
        yield ()
    else:
        for x in range(min(n,m),0,-1):
            for tail in parts(n-x,x): yield (x,)+tail

cnt=0
for n in range(3,31):
    for pp in parts(n-2,n-2):
        ds=[x+1 for x in pp]+[1]*(n-len(pp))
        D=max(ds); k=firstzero(ds); m=len(pp)
        assert m<=bound(D,k), (ds,D,k,m,bound(D,k))
        cnt+=1
print('all tree degree multisets through 30:',cnt)

def graphical(s):
    a=sorted(s,reverse=True)
    if sum(a)%2: return False
    p=[0]
    for x in a: p.append(p[-1]+x)
    return all(p[i]<=i*(i-1)+sum(min(i,x) for x in a[i:]) for i in range(1,len(a)+1))
cnt=0
for n in range(3,12):
    for ds in combinations_with_replacement(range(1,n),n):
        if not graphical(ds): continue
        D=max(ds); k=firstzero(ds); m=sum(d>=2 for d in ds)
        assert m<=bound(D,k), (ds,D,k,m,bound(D,k))
        cnt+=1
print('all positive graphical multisets through 11:',cnt)

cnt=0
for D in range(2,61):
    for k in range(1,61):
        s=min(k,(D-1)//2)
        m=bound(D,k)
        ds=[D]*s+[2]*(m-s)+[1]*(2+s*(D-2))
        assert max(ds)==D and sum(ds)==2*len(ds)-2
        assert firstzero(ds)==k,(D,k,ds)
        cnt+=1
print('sharp tree-realizable sequences D=2..60,k=1..60:',cnt)
