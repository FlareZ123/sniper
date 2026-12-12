"""Fixed signed two-copy partition over F_p. Lists already sign transformed."""
from collections import Counter
from random import Random

def subsum(S,k,target,p):
    dp=[{} for _ in range(k+1)];dp[0][0]=()
    for i,x in enumerate(S):
        for j in range(min(i+1,k),0,-1):
            for z,indices in dp[j-1].items():
                dp[j].setdefault((z+x)%p,indices+(i,))
    return dp[k].get(target%p)

def construct(A,B,C,D,p):
    k=len(C);L=len(A)
    assert len(B)==L and len(D)==k and L+k==2*p
    assert (sum(A)+sum(B)+sum(C)+sum(D))%p==0
    assert 2<=k<p
    pi=list(range(L));V=[(c+d)%p for c,d in zip(C,D)]
    while True:
        U=[(a+B[j])%p for a,j in zip(A,pi)];S=U+V
        for i in range(k):
            for j in range(k):
                if i==j:continue
                avail=[x for x in range(2*p) if x not in (L+i,L+j)]
                sub=subsum([S[x] for x in avail],p-1,-V[i],p)
                if sub is not None:
                    inds=[avail[x] for x in sub]+[L+i]
                    a=tuple(x for x in inds if x<L)
                    c=tuple(x-L for x in inds if x>=L)
                    return a,tuple(pi[x] for x in a),c,c
        h=[x for x,n in Counter(U).items() if n>=p]
        assert len(h)==1,(A,B,C,D,p,U,V)
        ids=[i for i,x in enumerate(U) if x==h[0]]
        i=ids[0];j=next((x for x in ids if A[x]!=A[i]),None)
        if j is None:
            a=tuple(ids[:p]);return a,tuple(pi[x] for x in a),(),()
        pi[i],pi[j]=pi[j],pi[i]
        nu=[(a+B[j])%p for a,j in zip(A,pi)]
        assert nu.count(h[0])==len(ids)-2
        assert all(n<p for x,n in Counter(nu).items() if x!=h[0])

def verify(X,Y,p):
    A,B,C,D=X;a,b,c,d=Y
    assert len(a)==len(b) and len(c)==len(d) and len(a)+len(c)==p
    assert all(len(set(s))==len(s) and all(0<=i<len(t) for i in s) for s,t in zip(Y,X))
    s=[sum(t[i] for i in u)%p for t,u in zip(X,Y)]
    assert sum(s)%p==0
    assert len(c)<len(C)
    if len(c)==0:assert s[0]==s[1]==0

def test():
    rng=Random(119);n=0
    for p in (3,5,7,11,13,17):
        for k in range(2,p):
            for j in range(30):
                X=[]
                for size in (2*p-k,2*p-k,k,k):
                    a=rng.randrange(p);q=rng.random()
                    X.append([a if rng.random()<q else rng.randrange(p) for _ in range(size)])
                X[-1][-1]=(X[-1][-1]-sum(map(sum,X)))%p
                Y=construct(*X,p);verify(X,Y,p);n+=1
    print('PASS',n,'fixed signed prime partition cases')
if __name__=='__main__':test()
