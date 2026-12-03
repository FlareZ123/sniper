"""Direct-subset exact diagnostics for zero-run path profile and double-star reconstruction.
All observable counts computed by independently enumerating hull lengths.
"""
from collections import Counter, defaultdict
from math import comb,isqrt
from random import Random
from itertools import combinations


def hull_data(edges,marks):
    M=len(marks);n=sum(marks);V=[v for v,c in enumerate(marks) for _ in range(c)]
    adj=[[] for _ in marks]
    for i,(u,v) in enumerate(edges):adj[u].append((v,i));adj[v].append((u,i))
    paths={}
    for v in range(M):
        st=[(v,-1,0)]
        while st:
            w,p,b=st.pop();paths[v,w]=b
            for u,i in adj[w]:
                if u!=p:st.append((u,w,b|(1<<i)))
    X=(1<<n)-1;h={0:0};root={0:None};bits={0:0}
    for S in range(1,1<<n):
        l=S&-S;i=l.bit_length()-1;T=S^l
        if T:
            root[S]=root[T];bits[S]=bits[T]|paths[V[i],V[root[T]]]
        else:root[S]=i;bits[S]=0
        h[S]=bits[S].bit_count()
    return locals()


def subs(m):
    s=m
    while True:
        yield s
        if not s:break
        s=(s-1)&m


def observe(d,with_poly=False):
    n=d['n'];X=d['X'];h=d['h'];C=defaultdict(Counter);N=Counter();zeros=Counter()
    for S in range(1,1<<n):
        if h[S]:continue
        k=S.bit_count();zeros[k]+=1
        free=X^S
        for i in range(n):
            b=1<<i
            if not free&b:continue
            P=S|b;dist=h[P]
            if not dist:continue
            for J in subs(X^P):
                H=P|J
                if h[H]!=dist:continue
                l=J.bit_count();N[dist,k,l]+=1
                if with_poly:
                    for K in subs(X^H):C[dist,k,l][K.bit_count(),h[H|K]-dist]+=1
    hist={}
    for a in range(n,0,-1):hist[a]=zeros[a]-sum(comb(b,a)*hist[b] for b in range(a+1,n+1))
    hist=+Counter(hist)
    Q=Counter();P=Counter();D=max((h[(1<<i)|(1<<j)] for i,j in combinations(range(n),2)),default=0)
    for dist in range(1,D+1):
        for k in range(1,n):
            for m in range(n,k,-1):
                l=m-k-1
                Q[dist,k,m]=N[dist,k,l]-sum(comb(m2-k-1,l)*Q[dist,k,m2] for m2 in range(m+1,n+1))
        for m in range(2,n+1):
            for a in range(m-1,0,-1):
                P[dist,a,m]=Q[dist,a,m]-sum(comb(b,a)*P[dist,b,m] for b in range(a+1,m))
    assert all(v>=0 for v in P.values())
    # Independently compare pair-profile from metric paths.
    want=Counter();marks=d['marks'];paths=d['paths'];M=len(marks)
    for v in range(M):
        if not marks[v]:continue
        for w in range(M):
            if not marks[w] or v==w:continue
            path=paths[v,w]
            mass=sum(marks[u] for u in range(M) if paths[v,u]|paths[u,w]==path)
            want[path.bit_count(),marks[v],mass]+=marks[w]
    assert +P==want
    if with_poly:
        # Multiply remaining polynomial by (1+z)^(k+l+1), then invert.
        Qp=defaultdict(Counter);Hp=defaultdict(Counter)
        for dist in range(1,D+1):
            for k in range(1,n):
                for m in range(n,k,-1):
                    l=m-k-1;v=Counter()
                    for (j,h0),c in C[dist,k,l].items():
                        for b in range(k+l+2):v[j+b,h0]+=c*comb(k+l+1,b)
                    for m2 in range(m+1,n+1):
                        for x,c in Qp[dist,k,m2].items():v[x]-=comb(m2-k-1,l)*c
                    assert all(c>=0 for c in v.values());Qp[dist,k,m]=+v
            for m in range(2,n+1):
                for a in range(m-1,0,-1):
                    v=Qp[dist,a,m].copy()
                    for b in range(a+1,m):
                        for x,c in Hp[dist,b,m].items():v[x]-=comb(b,a)*c
                    assert all(c>=0 for c in v.values());Hp[dist,a,m]=+v
        direct=defaultdict(Counter)
        for v in range(M):
            if not marks[v]:continue
            for w in range(M):
                if not marks[w] or v==w:continue
                path=paths[v,w];mass=sum(marks[u] for u in range(M) if paths[v,u]|paths[u,w]==path)
                K=direct[path.bit_count(),marks[v],mass]
                for S in range(1<<n):
                    union=path
                    for i in range(n):
                        if S>>i&1:union|=paths[v,d['V'][i]]
                    K[S.bit_count(),union.bit_count()-path.bit_count()]+=marks[w]
        assert {k:v for k,v in Hp.items() if v}==dict(direct)
    return hist,+P,D


def reconstruct(n,M,hist,P,D):
    vals=sorted(hist);J=Counter({(a,b):P[1,a,a+b]//b for a in vals for b in vals})
    assert all(P[1,a,a+b]%b==0 for a in vals for b in vals)
    assert all(J[a,b]==J[b,a] for a in vals for b in vals)
    if D==0:return (n,)
    if D==1:return tuple(sorted(hist.elements()))
    deg=Counter({a:sum(J[a,b] for b in vals) for a in vals})
    if D==2:
        if sum(hist.values())==M-1:c=0
        else:
            centers=[a for a in vals if deg[a]>hist[a]];assert len(centers)==1;c=centers[0]
        T=hist.copy()
        if c:T[c]-=1
        return c,tuple(sorted(T.elements()))
    assert D==3
    masses=sorted({m for (dist,a,m),v in P.items() if dist==3 and v})
    cs=set()
    for m in masses:
        aa=[a for a in vals if P[3,a,m]];cs.add(m-min(aa)-max(aa))
    assert len(cs)==1;C=cs.pop()
    nc=sum(hist.values())-(M-2)
    if nc==0:alpha=beta=0;assert C==0
    elif nc==1:alpha,beta=0,C;assert C>0
    else:
        assert nc==2
        centers=[a for a in vals if deg[a]>hist[a]]
        assert 1<=len(centers)<=2
        alpha,beta=centers[0],centers[-1];assert alpha+beta==C
    T=hist.copy()
    for a in (alpha,beta):
        if a:T[a]-=1
    K=Counter({(a,b):P[3,a,C+a+b]//b for a in vals for b in vals})
    assert all(P[3,a,C+a+b]%b==0 for a in vals for b in vals)
    DD={(a,b):T[a]*T[b]-2*K[a,b] for a in vals for b in vals}
    nz=next((a for a in vals if DD[a,a]>0),None)
    if nz is None:d={a:0 for a in vals}
    else:
        s=isqrt(DD[nz,nz]);assert s*s==DD[nz,nz]
        d={a:DD[nz,a]//s for a in vals};assert all(d[a]*d[b]==DD[a,b] for a in vals for b in vals)
    assert all((T[a]+d[a])%2==0 and (T[a]-d[a])%2==0 for a in vals)
    L=Counter({a:(T[a]+d[a])//2 for a in vals});R=Counter({a:(T[a]-d[a])//2 for a in vals})
    assert all(x>=0 for x in L.values()) and all(x>=0 for x in R.values())
    def adj(x,y):
        V=Counter()
        for c,branch in ((x,L),(y,R)):
            if c:
                for a,k in branch.items():V[c,a]+=k;V[a,c]+=k
        if x and y:V[x,y]+=1;V[y,x]+=1
        return +V
    got=set()
    for x,y in ((alpha,beta),(beta,alpha)):
        if adj(x,y)==+J:got.add(tuple(sorted(((x,tuple(sorted(L.elements()))),(y,tuple(sorted(R.elements())))))))
    assert len(got)==1
    return got.pop()


def main():
    rng=Random(20261203);tests=0;poly=0
    for _ in range(100):
        a=rng.randrange(1,4);b=rng.randrange(1,4)
        marks=[rng.randrange(3),rng.randrange(3)]+[rng.randrange(1,4) for _ in range(a+b)]
        if sum(marks)>12:continue
        es=[(0,1)]+[(0,i) for i in range(2,2+a)]+[(1,i) for i in range(2+a,2+a+b)]
        d=hull_data(es,marks);wp=sum(marks)<=8
        hist,P,D=observe(d,wp);poly+=wp
        result=reconstruct(sum(marks),len(marks),hist,P,D)
        want=tuple(sorted(((marks[0],tuple(sorted(marks[2:2+a]))),(marks[1],tuple(sorted(marks[2+a:]))))))
        assert result==want,(marks,result,want);tests+=1
    for _ in range(50):
        a=rng.randrange(2,6);marks=[rng.randrange(4)]+[rng.randrange(1,4) for _ in range(a)]
        if sum(marks)>12:continue
        d=hull_data([(0,i) for i in range(1,a+1)],marks);wp=sum(marks)<=8
        hist,P,D=observe(d,wp);poly+=wp
        assert reconstruct(sum(marks),len(marks),hist,P,D)==(marks[0],tuple(sorted(marks[1:])));tests+=1
    # General path-profile polynomial inversion beyond diameter three.
    for _ in range(15):
        marks=[rng.randrange(2) for _ in range(6)];marks[0]=marks[-1]=1
        observe(hull_data([(i,i+1) for i in range(5)],marks),True);poly+=1
    print(f'{tests} direct-hull star/double-star reconstructions PASS; {poly} full path-polynomial inversions PASS')

if __name__=='__main__':main()
