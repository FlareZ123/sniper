#!/usr/bin/env python3
"""Exact parameter and implicit path-certificate checker for even-signature reduction."""
from itertools import combinations
from math import comb

def params(r,h):
    assert r>=4 and r%2==0 and h>=2 and h%2==0
    k=2*r; N=1<<k; m=N//2
    C=comb(2*r,r); C1=comb(2*r,r-1)
    M=comb(2*r-2,r-1); M1=comb(2*r-2,r-2)
    u=r-1; v=r-2
    P=m//2-C//2; p=P+r//2-1
    t=m-C//2-C1+u; s=m-C//2+v
    A0=m-2*p; F0=N-t-s-A0
    Q=2*(u+2*k)+1; b=(Q*(h-1)+1)//2
    c=A0//2-b; I=c-Q+1
    ok=(c>=Q*h-1 and I>=0 and F0>=1 and
        2*(P+u+2*k-1)+1<m and A0-F0>=Q and
        M>=r*(u+2*b+2) and M+M1>u+v)
    assert A0==C-r+2 and F0==C1-r+1
    assert A0-F0==C-C1+1 and A0%2==0
    assert t+s+A0+F0==N and c+I+Q*h==A0
    assert (r+1)*u-r*v==k-1 and r*M1==(r-1)*M
    return locals()

def balanced_words(k,w,count,target):
    fam=set()
    for subset in combinations(range(k),w):
        if len(fam)==count:break
        fam.add(sum(1<<j for j in subset))
    assert len(fam)==count
    d=[sum((x>>j)&1 for x in fam) for j in range(k)]
    while max(d)-min(d)>1:
        i=max(range(k),key=lambda j:d[j]); j=min(range(k),key=lambda j:d[j])
        x=next(x for x in fam if x>>i&1 and not x>>j&1 and (x^(1<<i)^(1<<j)) not in fam)
        fam.remove(x);fam.add(x^(1<<i)^(1<<j));d[i]-=1;d[j]+=1
    order=sorted(range(k),key=lambda j:d[j]); dest=sorted(range(k),key=lambda j:target[j])
    assert sorted(d)==sorted(target)
    out={sum(((x>>a)&1)<<b for a,b in zip(order,dest)) for x in fam}
    assert len(out)==count and all(x.bit_count()==w for x in out)
    assert [sum((x>>j)&1 for x in out) for j in range(k)]==target
    return out

def cert(r,h,yes):
    q=params(r,h); assert q['ok']
    k,N,m,r,u,v,t,s,p,A0,F0,Q,b,c,I=(q[x] for x in ('k','N','m','r','u','v','t','s','p','A0','F0','Q','b','c','I'))
    U=balanced_words(k,r+1,u,[r//2-1]+[r//2]*(k-1))
    V=balanced_words(k,r,v,[r//2-1]*k)
    Z=[];S=[];A=[];F=[]
    for w in range(N):
        wt=w.bit_count()
        if wt>=r+2 or w in U:Z.append(w)
        elif wt<=r-1 or w in V:S.append(w)
        elif w&1:A.append(w)
        else:F.append(w)
    assert (len(Z),len(S),len(A),len(F))==(t,s,A0,F0)
    assert sum(w.bit_count() for w in Z)-sum(w.bit_count() for w in S)==k-1
    high=[w for w in A if (w>>1).bit_count()>=r]
    assert len(high)==A0//2
    C=high[:c];cs=set(C)
    rest=[w for w in A if w not in cs]
    H=rest[:Q*h];J=rest[Q*h:]
    assert len(H)==Q*h and len(J)==I
    role={w:('Z',0,0) for w in Z};role.update({w:('S',0,0) for w in S});role.update({w:('F',0,0) for w in F});role.update({w:('C',0,0) for w in C});role.update({w:('J',0,0) for w in J});role.update({w:('H',i//h,i%h) for i,w in enumerate(H)})
    assert len(role)==N
    def edge(a,b):
        if a==b:return False
        x,i,j=role[a]; y,l,z=role[b]
        if x=='Z' or y=='Z':return True
        if x==y=='F':return True
        if x=='C' and y in ('C','H','J') or y=='C' and x in ('C','H','J'):return True
        return yes and x==y=='H' and i==l and abs(j-z)==1
    def valid(path,expected=None):
        assert len(set(path))==len(path)
        assert all(edge(a,b) for a,b in zip(path,path[1:]))
        if expected is not None:assert set(path)==set(expected)
    def alternate(clique,independent):
        assert len(independent)<=len(clique)+1
        out=[]
        for i,w in enumerate(independent):
            out.append(w)
            if i<len(clique):out.append(clique[i])
        out.extend(clique[len(independent):]);return out
    paths=[]
    for j in range(1,k):
        zj=[w for w in Z if w>>j&1];sj=[w for w in S if w>>j&1]
        cj=[w for w in C if w>>j&1];aj=[w for w in H+J if w>>j&1];fj=[w for w in F if w>>j&1]
        assert len(zj)==len(sj)+1 and len(cj)>=len(aj)+2 and fj
        bridge=[zj[0]]
        for x,y in zip(sj,zj[1:]):bridge.extend((x,y))
        path=alternate(cj,aj)+bridge+fj
        valid(path,(w for w in range(N) if w>>j&1));assert len(path)==m
        paths.append(path)
    z0=[w for w in Z if w&1];s0=[w for w in S if w&1];assert len(z0)==len(s0)==p
    bridge=[w for pair in zip(s0,z0) for w in pair]
    if yes:
        runs=[H[i*h:(i+1)*h] for i in range(Q)]+[[w] for w in J]
        assert len(runs)==c+1
        arun=list(runs[0])
        for a,w in zip(C,runs[1:]):arun.append(a);arun.extend(w)
        path=bridge+arun;valid(path,(w for w in range(N) if w&1));assert len(path)==m
    p1=bridge+alternate(C,J);p2=[]
    for i,w in enumerate(H):
        p2.append(w)
        if i<len(H)-1:p2.append(C[i])
    valid(p1);valid(p2)
    assert set(p1)|set(p2)=={w for w in range(N) if w&1}
    assert not(set(p1)|set(p2))&set(F)
    sig={w:0 for w in range(N)}
    for j,path in enumerate(paths+[p1,p2]):
        for w in path:sig[w]|=1<<j
    assert len(set(sig.values()))==N and sig[0]==0
    print('certificate',r,h,'N',N,'yes' if yes else 'no','t',t,'PASS')

def main():
    count=0
    for r in range(4,64,2):
        for h in range(2,202,2):
            if params(r,h)['ok']:count+=1
    print('exact qualifying parameter sets',count)
    assert count==2627
    for h in (2,4,6,8):
        r=next(r for r in range(4,64,2) if params(r,h)['ok'])
        print('least r',h,r,'N',1<<(2*r))
        if (1<<(2*r))<=1<<20:
            cert(r,h,True);cert(r,h,False)
    print('PASS')
if __name__=='__main__':main()
