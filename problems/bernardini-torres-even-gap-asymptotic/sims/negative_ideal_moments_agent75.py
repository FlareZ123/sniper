"""Exact finite checks for the negative-order weighted Kunz theorem."""
from fractions import Fraction as F
from itertools import product, combinations

def check_scalars():
    u=F(19,25)
    assert u*u+u**3>1
    assert u**3+u**4<1 and u*u+u**4<1
    v=F(151,200)
    assert v*v+v**3>1 and v**5<F(1,4)
    for p in (F(5,8), F(2,3), F(7,10), F(3,4), F(377,500)):
        assert p*p+p**3<1
        H=[]
        for r in range(3,31):
            w={i:p**(i-1)/(1+p) for i in range(1,r+1)}
            tail=lambda j: sum(w[i] for i in range(j,r+1))
            h=max(tail(j)*tail(r-j) for j in range(1,r))
            assert h==tail(r//2)*tail((r+1)//2)<1
            if r>=5: assert h<H[r-5]
            H.append(h)
        assert H[0]==p*(1+p+p*p)/(1+p)
        assert H[1]==H[0]**2

def reflect_edges(n,A):
    return [(i,j) for i in range(n) for j in range(i,n)
            if (i+j)%n in A]

def sides(n,edges):
    adj=[[] for _ in range(n)]
    for i,j in edges:
        assert i!=j
        adj[i].append(j); adj[j].append(i)
    color={}
    for i in range(n):
        if not adj[i] or i in color: continue
        color[i]=0; stack=[i]
        while stack:
            a=stack.pop()
            for b in adj[a]:
                if b not in color:
                    color[b]=1-color[a]; stack.append(b)
                else: assert color[a]!=color[b]
    return {i for i in color if color[i]}

def check_swap():
    total=0
    for n in range(2,5):
        for r in (3,4):
            for K in range(1,min(3,n)+1):
                for A in combinations(range(n),K):
                    edges=reflect_edges(n,A)
                    valid=[f for f in product(range(1,r+1),repeat=n)
                           if all(f[i]+f[j]>=r for i,j in edges)]
                    for f,g in product(valid,repeat=2):
                        bad=[(i,j) for i,j in edges if f[i]+g[j]<r or g[i]+f[j]<r]
                        s=sides(n,bad)
                        F1=tuple(g[i] if i in s else f[i] for i in range(n))
                        G1=tuple(f[i] if i in s else g[i] for i in range(n))
                        assert all(F1[i]+G1[j]>=r and G1[i]+F1[j]>=r for i,j in edges)
                        outbad=[(i,j) for i,j in edges if F1[i]+F1[j]<r or G1[i]+G1[j]<r]
                        assert outbad==bad
                        assert sides(n,outbad)==s
                        assert all(sorted((F1[i],G1[i]))==sorted((f[i],g[i])) for i in range(n))
                        total+=1
    print("reflection injection pairs:",total)

def kunz(w):
    d=len(w); a=(0,)+w; m=d+1
    return all(a[i]+a[j]+(i+j)//m>=a[(i+j)%m]
               for i in range(1,m) for j in range(i,m))

def check_standardization(w,K):
    d=len(w); q=max(w); h=(d+K-1)//K
    r=max((a for a in range(1,q+1) if w.count(a)>=K*K),default=0)
    if r<2: return False
    ends=list(range(h,d,h))+[d]
    D=max(e for e in ends if sum(w[i-1]==r for i in range(max(1,e-h+1),e+1))>=K)
    A=tuple(i for i in range(max(1,D-h+1),D+1) if w[i-1]==r)[:K]
    v=[]
    for i,a in enumerate(w,1):
        if D-h<i<=D or i<=D and a>r: v.append(r)
        elif i>D and a>=r: v.append(max(r-1,2))
        else: v.append(a)
    assert sum(a!=b for a,b in zip(w,v))<=h+(q+1)*K*K
    assert all(1<=a<=r for a in v[:D])
    assert all(1<=a<=max(r-1,2) for a in v[D:])
    for pivot,a in enumerate(w,1):
        if a!=q: continue
        assert all(v[i-1]+v[j-1]>=3 for i in range(1,d+1)
                   for j in range(i+1,d+1) if (i+j)%(d+1)==pivot)
    assert all(v[i-1]+v[j-1]>=r for i in range(1,D+1)
               for j in range(i,D+1) if (i+j)%D in {a%D for a in A})
    if r>=4:
        tail=list(reversed(v[D:]))+[r-1]*h
        L=len(tail); B={(d+1-a)%L for a in A}
        assert len(B)==K
        assert all(1<=a<=r-1 for a in tail)
        assert all(tail[i-1]+tail[j-1]>=r-1 for i in range(1,L+1)
                   for j in range(i,L+1) if (i+j)%L in B)
    return True

def check_words():
    total=0; seen=set()
    for d in range(4,8):
        for w in product(range(1,6),repeat=d):
            if max(w)<4 or not kunz(w): continue
            if check_standardization(w,2):
                total+=1
                seen.add(max(a for a in set(w) if w.count(a)>=4))
    assert seen=={2,3,4,5}, seen
    print("standardized valid words:",total,"dense levels:",sorted(seen))

if __name__=="__main__":
    check_scalars()
    check_swap()
    check_words()
    print("PASS exact weighted negative-order checks")
