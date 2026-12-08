from collections import Counter
from itertools import combinations
from math import isqrt

def counts(n,r):
    d=len(n); f=[[0]*d for _ in range(r+1)];f[0][0]=1
    for x,v in enumerate(n):
        for _ in range(v):
            for k in range(r,0,-1):
                f[k]=[f[k][y]+f[k-1][(y-x)%d] for y in range(d)]
    return f

n=[2]+[1]*44
for x in [3,6,12,24]:n[x]=0
for x in [21,33,39,42]:n[x]=2
assert len(set(counts(n,23)[23]))==1

def raw_incidence(n,r):
    d=len(n); f=counts(n,r); I=[x for x in range(d) if n[x]]; cols=[]
    for x in I:
        e=f[0][:]
        for k in range(1,r):e=[f[k][y]-e[(y-x)%d] for y in range(d)]
        cols.append([e[(y-x)%d] for y in range(d)])
    return I,[[col[y] for col in cols] for y in range(d)]

def lifted_parity(D,rhs,k=4):
    mod=2**k;a=[[x%mod for x in row] for row in D];b=[x%mod for x in rhs];n=len(a[0]);m=len(a)
    inv=[[int(i==j) for j in range(n)] for i in range(n)];R=[[int(i==j) for j in range(m)] for i in range(m)];piv=[]
    def val(x):return (x&-x).bit_length()-1 if x else k
    h=0
    while h<min(m,n):
        v,i,j=min((val(a[i][j]),i,j) for i in range(h,m) for j in range(h,n))
        if v==k:break
        a[h],a[i]=a[i],a[h];b[h],b[i]=b[i],b[h];R[h],R[i]=R[i],R[h]
        for row in a:row[h],row[j]=row[j],row[h]
        inv[h],inv[j]=inv[j],inv[h]
        d=2**v;u=pow(a[h][h]//d,-1,mod)
        a[h]=[x*u%mod for x in a[h]];b[h]=b[h]*u%mod;R[h]=[x*u%mod for x in R[h]]
        for i in range(h+1,m):
            c=a[i][h]//d;a[i]=[(x-c*y)%mod for x,y in zip(a[i],a[h])];b[i]=(b[i]-c*b[h])%mod;R[i]=[(x-c*y)%mod for x,y in zip(R[i],R[h])]
        for j in range(h+1,n):
            c=a[h][j]//d
            for i in range(m):a[i][j]=(a[i][j]-c*a[i][h])%mod
            inv[h]=[(x+c*y)%mod for x,y in zip(inv[h],inv[j])]
        assert b[h]%d==0
        piv.append((v,b[h]//d%2));h+=1
    assert all(x==0 for x in b[h:])
    assert all(a[i][j]==(2**piv[i][0] if i==j and i<h else 0) for i in range(m) for j in range(n))
    # Verify original row witnesses directly.
    for i,(v,c) in enumerate(piv):
        d=2**v
        assert all(sum(R[i][y]*D[y][j] for y in range(m))%mod==d*inv[i][j]%mod for j in range(n))
        assert sum(R[i][y]*rhs[y] for y in range(m))%mod==b[i] and b[i]//d%2==c
    return piv,inv,R

I,D=raw_incidence(n,23)
piv,inv,R=lifted_parity(D,[8]*45)
assert Counter(v for v,b in piv)=={0:12,1:9,3:2}
print('full C16 affine parity rank',len(piv),Counter(v for v,b in piv), 'rhs', [b for v,b in piv])

def parity_space(piv,inv):
    n=len(inv);rs=[sum((x%2)<<j for j,x in enumerate(row)) | (piv[i][1]<<n) for i,row in enumerate(inv[:len(piv)])]
    h=0;cols=[]
    for j in range(n):
        u=next((i for i in range(h,len(rs)) if (rs[i]>>j)&1),None)
        if u is None:continue
        rs[h],rs[u]=rs[u],rs[h]
        for i in range(len(rs)):
            if i!=h and (rs[i]>>j)&1:rs[i]^=rs[h]
        cols.append(j);h+=1
    assert h==len(piv)
    free=[j for j in range(n) if j not in cols]
    base=sum((rs[i]>>n)<<j for i,j in enumerate(cols))
    vecs=[(1<<j)|sum(((rs[i]>>j)&1)<<col for i,col in enumerate(cols)) for j in free]
    return base,vecs,cols,free

def parity_masks(piv,inv):
    base,vecs,cols,free=parity_space(piv,inv)
    b=base
    yield b
    for k in range(1,1<<len(free)):
        idx=(k&-k).bit_length()-1
        b^=vecs[idx];yield b

masks=0; profiles=[]
doubles=[i for i,x in enumerate(I) if n[x]==2]
for mask in parity_masks(piv,inv):
    B=mask.bit_count(); available=[i for i in doubles if not(mask>>i&1)]
    if B>15 or (15-B)%2 or (15-B)//2>len(available):continue
    masks+=1
    for extra in combinations(available,(15-B)//2):
        b=[(mask>>i)&1 for i in range(len(I))]
        for i in extra:b[i]=2
        profiles.append(b)
assert masks==23656 and len(profiles)==40524
print('parity masks feasible',masks,'signed profiles',len(profiles))

def signed_filter(profiles, p,w):
    assert all(p%q for q in range(2,isqrt(p)+1)) and p>23
    assert pow(w,45,p)==1 and pow(w,15,p)!=1 and pow(w,9,p)!=1
    table=[[pow(w,(j*x)%45,p) for x in I] for j in range(1,24)]
    const=[sum(n[x]*u for x,u in zip(I,row))%p for row in table]
    inv=[0]+[pow(i,-1,p) for i in range(1,24)]
    def good(b):
        P=[0]+[(c-2*sum(v*u for v,u in zip(b,row)))%p if j%2 else c for j,(c,row) in enumerate(zip(const,table),1)]
        E=[1]
        for k in range(1,24):E.append(inv[k]*sum((1 if j%2 else -1)*P[j]*E[k-j] for j in range(1,k+1))%p)
        return E[-1]==0
    return [b for b in profiles if good(b)]
for p,w,target in [(181,3,228),(271,8,0)]:
    profiles=signed_filter(profiles,p,w);print('signed root',p,len(profiles),flush=True)
    assert len(profiles)==target
assert not profiles
