from itertools import product
from random import Random

def cd(x,y):return (x+y-1)//y

def thin(d,p,m,n):
    L=2*d+1;P=p+1;D=L-P
    assert d<=p<=L-2 and L<m<=2*L and n>L
    b=cd(n,L);K=2*b-1;r=2*L-m;s=b*L-n
    assert m>=2*P and n>=b*P
    if min(b*r,2*s)<L:return None
    c=m-L;u=m-2*P
    if c>=P:
        gaps=[(i+1)*n//K-i*n//K for i in range(K)]
    else:
        C=cd(2*P-L,D)
        t=0 if s<P else b-C
        if (b-1)*u+t*(D-u)<P:return None
        if t==0:
            gaps=[(i+1)*n//K-i*n//K for i in range(K)]
        else:
            h=s-P;A=2*P-L
            caps=[D]*C
            if t==1:caps[0]-=h
            e=[1]*C;remain=A-C
            for i,cap in enumerate(caps):
                delta=min(remain,cap-1);e[i]+=delta;remain-=delta
            assert remain==0 and min(caps)>=1
            gaps=[g for _ in range(t-1) for g in (P,D)]
            v=P;gaps.append(v)
            for i in range(2*C+1):
                v=L-v-(e[i//2] if i%2 else 0)
                if i<2*C:gaps.append(v)
            assert v==P and len(gaps)==K
            gaps[1]-=h
            assert sum(g>=P for g in gaps)==t
    assert len(gaps)==K and sum(gaps)==n and min(gaps)>0
    assert all(P<=gaps[i]+gaps[(i+1)%K]<=L for i in range(K))
    lows=[max(c,P) if g<P else c for g in gaps]
    steps=lows[:];rem=(b-1)*m-sum(steps)
    assert rem>=0
    for i,lo in enumerate(lows):
        delta=min(rem,m-2*lo);steps[i]+=delta;rem-=delta
    assert rem==0
    x=y=0;S=set()
    for dx,dy in zip(steps,gaps):S.add((x%m,y%n));x+=dx;y+=dy
    assert x%m==y%n==0 and len(S)==K
    return S

def check(S,m,n,d,p):
    if S is None:return
    assert len(S)==2*cd(n,2*d+1)-1
    cov={((x+i)%m,(y+j)%n) for x,y in S for i in range(-d,d+1) for j in range(-d,d+1)}
    assert len(cov)==m*n,(m,n,d,p,'cover')
    for x,y in S:
        for i,j in product(range(-p,p+1),repeat=2):
            v=((x+i)%m,(y+j)%n)
            if v!=(x,y): assert v not in S,(m,n,d,p,'pack',(x,y),v)

def main():
    yes=no=0
    for d in range(1,9):
        L=2*d+1
        for p in range(d,L-1):
            P=p+1
            for m in range(max(L+1,2*P),2*L+1):
                for n in range(L+1,8*L+1):
                    if n<cd(n,L)*P:continue
                    S=thin(d,p,m,n)
                    if S is None:no+=1
                    else:check(S,m,n,d,p);yes+=1
    rng=Random(20261130)
    for _ in range(500):
        d=rng.randint(1,30);L=2*d+1;p=rng.randint(d,L-2);P=p+1
        m=rng.randint(2*P,2*L);b=rng.randint(2,30)
        n=rng.randint(max((b-1)*L+1,b*P),b*L)
        S=thin(d,p,m,n)
        if S is None:no+=1
        else:check(S,m,n,d,p);yes+=1
    print(yes,'constructive strict witnesses passed;',no,'formula equality cases (analytic necessity).')
if __name__=='__main__':main()
