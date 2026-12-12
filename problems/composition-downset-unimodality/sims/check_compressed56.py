"""Independent exact compressed greedy expansion and two-largest criterion."""
from itertools import product,combinations
from random import Random
from check_nested_critical56 import F,B,S,add,sub,mul
from check_unit_runs56 import gaps,unfold,H,unim


def shift(p,n): return (0,)*n+p

def coeff(p,n):return p[n] if 0<=n<len(p) else 0

def host(a,b):
    return tuple(x for j,k in enumerate(a) for x in ((b[j-1],) if j else ())+(1,)*k)


def compressed(a,b):
    # Sum over the selected nonunit positions, without enumerating unit embeddings.
    k=len(b); total=(0,)
    for j in range(k+1):
        for I in combinations(range(1,k+1),j):
            prev=0; p=(1,)
            for i in I:
                if i==prev+1:
                    q=add(shift((1,),a[prev]+1),mul(sub(S(b[i-1]),(0,1)),H(a[prev])))
                else:
                    d=max(b[prev:i-1])
                    if d>=b[i-1]:p=(0,);break
                    q=mul(H(a[prev]),sub(S(b[i-1]),S(d)))
                p=mul(p,q);prev=i
            total=add(total,mul(p,H(a[prev])))
    return total


def check(w,all_pairs=True):
    a,b=gaps(w); W=sum(w);f=F(w);n=0
    assert compressed(a,b)==f
    if not b:return (0,0,0)
    m=max(b);i=b.index(m); L=host(a[:i+1],b[:i]);R=host(a[i+1:],b[i+1:]);H0=F(L);K=F(R);P=mul(H0,K)
    A=add(mul((1,-1),add(H0,K)),mul((-1,2),P))
    assert min(A)>=0 and len(A)-1<=W-m+1
    assert sub(f,(0,)+f)==sub(A,shift(P,m+1))
    for v,U,V in [(L,H0,K),(R,K,H0)]:
        aa,bb=gaps(v);J=add((1,-1),mul((-1,2),V));assert min(J)>=0
        for j,c in enumerate(aa):
            G,Q,_=unfold(v,j);D=mul(J,G);C=add(mul((1,-1),V),mul(J,Q))
            assert min(D)>=0 and A==add(mul(H(c),D),C)
            assert len(D)-1<=W-m-c+1 and len(C)-1<=W-m-c+1
            assert all(coeff(A,k)>=coeff(A,k+1) for k in range(W-m-c+2,W-m+2))
            if c>=W-2*m+1:assert unim(f);n+=1
        if bb:
            j=bb.index(max(bb));c=bb[j];U1=F(host(aa[:j+1],bb[:j]));U2=F(host(aa[j+1:],bb[j+1:]));G=mul(U1,U2);Q=sub(add(U1,U2),G)
            D=mul(J,G);C=add(mul((1,-1),V),mul(J,Q))
            assert A==add(mul(S(c),D),C)
            assert len(D)-1<=W-m-c+1 and len(C)-1<=W-m-c+1
            assert all(coeff(A,k)>=coeff(A,k+1) for k in range(W-m-c+2,W-m+2))
            if c>=W-2*m+1:assert unim(f);n+=1
    n2=0
    for j,c in enumerate(a):
        G,Q,_=unfold(w,j);Aw=add(G,sub(Q,(0,)+Q));
        assert min(Aw)>=0
        # All marked gaps lie entirely on one side of the distinguished maximum.
        if j<=i:v,U,V=L,H0,K;idx=j
        else:v,U,V=R,K,H0;idx=j-i-1
        G0,Q0,_=unfold(v,idx);Ar=add(G0,sub(Q0,(0,)+Q0));D=mul(V,Ar);C=sub(add(Ar,mul((1,-1),V)),D)
        assert Aw==add(mul(S(m),D),C)
        assert min(D)>=0 and len(D)-1==W-c-m and len(C)-1<=W-c-m+1
        assert all(coeff(Aw,k)>=coeff(Aw,k+1) for k in range(W-c-m+2,W-c+1))
        if m>=W-2*c+1:assert unim(f);n2+=1
    A0,B0=sorted(a+b,reverse=True)[:2]
    p=2*A0+B0>=W+1
    if p:assert unim(f)
    return n,n2,int(p)


def main():
    n=n1=n2=n3=0
    for l in range(7):
        for w in product(range(1,5),repeat=l):
            x,y,z=check(w);n+=1;n1+=x;n2+=y;n3+=z
    rng=Random(5656005)
    for _ in range(200):
        k=rng.randint(1,5);a=[rng.randint(0,20) for _ in range(k+1)];b=[rng.randint(2,40) for _ in range(k)]
        if rng.randrange(2)==0:
            h=rng.randrange(2*k+1)
            if h<=k:a[h]=max(1,sum(a)+sum(b)-a[h]-rng.randint(0,max(b)))
            else:b[h-k-1]=max(2,sum(a)+sum(b)-b[h-k-1]-rng.randint(0,max(a)))
        x,y,z=check(host(a,b));n+=1;n1+=x;n2+=y;n3+=z
    print(f'{n} compressed expansions, {n1} capacity-first criteria, {n2} unit-first mixed criteria, {n3} top-two criteria PASS')
if __name__=='__main__':main()
