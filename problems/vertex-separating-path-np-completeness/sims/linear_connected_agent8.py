"""Exact certificate and parameter tests for the near-half-connectivity reduction.
No external dependencies. Dense output graph represented implicitly by its blocks.
Run: python3 linear_connected_agent8.py
"""
from itertools import combinations
from math import comb
from collections import Counter


def balanced_edges(k,a,u):
    E={sum(1<<j for j in c) for c in list_first(combinations(range(k),a),u)}
    assert len(E)==u
    d=[sum((x>>j)&1 for x in E) for j in range(k)]
    while max(d)-min(d)>1:
        i=d.index(max(d));j=d.index(min(d))
        x=next(x for x in E if x>>i&1 and not x>>j&1 and (x^(1<<i)^(1<<j)) not in E)
        E.remove(x); E.add(x^(1<<i)^(1<<j)); d[i]-=1;d[j]+=1
    return E,d


def list_first(it,n):
    for _ in range(n): yield next(it)


def params(r,h):
    k=2*r+1;N=1<<k;m=N//2
    t=sum(comb(k,i) for i in range(r-1))+r
    S=sum(comb(k,i) for i in range(r))+r
    P=sum(comb(2*r,i) for i in range(r-1))
    p=P+(r+1)//2
    Q=2*(r+2*k)+1
    b=(Q*(h-1)+1)//2
    A=m-2*p; F=m+2*p-t-S
    c=A//2-b; I=c-Q+1
    M=comb(2*r-2,r-2)
    good=(h>=2 and h%2==0 and c>=Q*h-1 and I>=0 and F>=1
          and 2*(P+r+2*k-1)+1<m and A-F>=Q
          and 3*M >= (r+1)*(r+2*b+2)
          and m//2-2*sum(comb(2*r-1,i) for i in range(r-1))-2*r>0)
    return locals()


def build_labels(r,h):
    z=params(r,h); assert z['good'],z
    k,N,m,t,S,P,p,Q,b,A,F,c,I=[z[x] for x in ('k','N','m','t','S','P','p','Q','b','A','F','c','I')]
    U,du=balanced_edges(k,r-1,r)
    star=du.index(max(du)); assert du[star]==(r-1)//2
    V,dv=balanced_edges(k,r,r)
    target=[r-du[j]-(j!=star) for j in range(k)]
    assert sorted(dv)==sorted(target)
    src=sorted(range(k),key=lambda j:dv[j]); dst=sorted(range(k),key=lambda j:target[j]); perm=dict(zip(src,dst))
    V={sum(1<<perm[j] for j in range(k) if x>>j&1) for x in V}
    mask=N-1
    Z={x for x in range(N) if x.bit_count()>=r+3} | {mask^x for x in U}
    T={x for x in range(N) if x.bit_count()<=r-1} | V
    assert len(Z)==t and len(T)==S and not Z&T
    assert sum(x.bit_count() for x in Z)-sum(x.bit_count() for x in T)==k-1
    for j in range(k):
        zz=sum(x>>j&1 for x in Z);ss=sum(x>>j&1 for x in T)
        assert zz-ss==(j!=star)
    assert sum(x>>star&1 for x in Z)==p
    Av={x for x in range(N) if x>>star&1 and x not in Z and x not in T}
    Fv=set(range(N))-Z-T-Av
    assert len(Av)==A and len(Fv)==F
    j0=next(j for j in range(k) if j!=star)
    W={x for x in range(N) if x>>star&1 and ((x.bit_count()-1>r) or (x.bit_count()-1==r and x>>j0&1))}
    assert len(W)==m//2 and not W&T
    assert {x for x in Z if x>>star&1}<=W
    freeW=sorted(W-Z); assert len(freeW)==A//2
    C=set(freeW[:c]); rest=sorted(Av-C); J=set(rest[:I]); H=rest[I:]
    assert len(H)==Q*h
    return z,star,Z,T,C,J,H,Fv


def path_alt(C,B):
    C=list(C);B=list(B); assert len(B)<=len(C)+1
    out=[]
    for i,x in enumerate(B):
        out.append(x)
        if i<len(C):out.append(C[i])
    return out+C[len(B):]


def join_mid(A,Z,S,F):
    Z=list(Z); S=list(S); assert len(Z)==len(S)+1
    out=list(A)
    for i,x in enumerate(Z):
        out.append(x)
        if i<len(S):out.append(S[i])
    return out+list(F)


def check_instance(r,h,ham):
    z,star,Z,S,C,I,H,F=build_labels(r,h)
    k,N,m,Q,p=[z[x] for x in ('k','N','m','Q','p')]
    Hmap={x:(i//h,i%h) for i,x in enumerate(H)}
    A=C|I|set(H)
    def adjacent(x,y):
        if x in Z or y in Z:return True
        if x in F and y in F:return True
        if x in A and y in A:
            if x in C or y in C:return True
            if x in Hmap and y in Hmap:
                i,u=Hmap[x];j,v=Hmap[y]
                return i==j and ham and abs(u-v)==1
        return False
    def verify(path,expected=None):
        assert len(set(path))==len(path)
        assert all(adjacent(x,y) for x,y in zip(path,path[1:])),(r,h,ham)
        if expected is not None:assert set(path)==expected
    def selected(G,j):return [x for x in G if x>>j&1]
    # Every noncritical signature path is explicit even in a NO source.
    paths=[]
    for j in range(k):
        if j==star:continue
        Ap=path_alt(selected(C,j),selected(I|set(H),j))
        Fp=selected(F,j)
        assert Ap and Fp
        path=join_mid(Ap,selected(Z,j),selected(S,j),Fp)
        verify(path,{x for x in range(N) if x>>j&1});assert len(path)==m
        paths.append(path)
    Zstar=selected(Z,star);Sstar=selected(S,star);assert len(Zstar)==len(Sstar)==p
    prefix=[x for pair in zip(Sstar,Zstar) for x in pair]
    if ham:
        # q source Hamiltonian paths and I singleton runs, separated by C.
        runs=[H[i*h:(i+1)*h] for i in range(Q)]+[[x] for x in I]
        cc=list(C);assert len(runs)==len(cc)+1
        Ap=[]
        for i,run in enumerate(runs):
            Ap+=run
            if i<len(cc):Ap.append(cc[i])
        crit=prefix+Ap
        verify(crit,{x for x in range(N) if x>>star&1});assert len(crit)==m
        allpaths=paths+[crit]
        signature=[0]*N
        for j,path in enumerate(allpaths):
            for x in path:signature[x]|=1<<j
        assert len(set(signature))==N and signature[0]==0
    Q1=prefix+path_alt(C,I)
    Q2=path_alt(list(C)[:len(H)-1],H)
    verify(Q1);verify(Q2)
    signature=[0]*N
    for j,path in enumerate(paths+[Q1,Q2]):
        for x in path:signature[x]|=1<<j
    assert len(set(signature))==N and signature[0]==0
    assert all(signature[x]!=0 for x in range(1,N))
    # Covered version deletes the unused zero-label special vertex, so all
    # paths are unchanged and nonzero signatures distinct.
    assert 0 in S and all(0 not in path for path in paths+[Q1,Q2])
    if ham: assert 0 not in crit
    return N,t_as_fraction(z),len(paths)+2


def t_as_fraction(z): return z['t']/z['N']


def main():
    # Parameter inequalities checked without enumerating exponentially many labels.
    count=0
    for r in range(3,62,2):
        for h in range(2,202,2):
            z=params(r,h)
            if z['good']:
                assert z['t']+z['S']+z['A']+z['F']==z['N']
                assert z['F']==z['A']-(comb(2*r,r-1)-comb(2*r,r-2)-2)
                assert z['t']==z['N']//2-comb(z['k'],r)-comb(z['k'],r-1)+r
                count+=1
    print('PASS parameter sets',count,flush=True)
    for r,h in [(7,4),(9,6)]:
        for ham in [False,True]:
            print('PASS explicit certificates',r,h,ham,check_instance(r,h,ham),flush=True)
    for r in [7,9,15,31,63,127]:
        z=params(r,4)
        print('connectivity ratio',r,t_as_fraction(z),flush=True)

if __name__=='__main__':main()
