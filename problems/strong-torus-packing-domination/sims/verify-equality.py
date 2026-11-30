from itertools import product
from random import Random

def cd(x,y):return (x+y-1)//y

def one_save(d,p,m,n):
    L=2*d+1;P=p+1
    assert 0<=p<=d and m>L and n>L
    a,b=cd(m,L),cd(n,L);K=a*b-1
    r=a*L-m;s=b*L-n
    if min(a*s,b*r)<L or (a==b==2 and p==d): return None
    if a>b: return {(y,x) for x,y in one_save(d,p,n,m)}
    if a>=3:
        return {(i*m*b//K%m,i*n//K%n) for i in range(K)}
    assert a==2
    c=m-L
    gaps=[g for _ in range(b-1) for g in (d+1,d)]+[d]
    gaps[-1]-=sum(gaps)-n
    assert min(gaps)>=1 and sum(gaps)==n
    lows=[max(c,P) if g<P else c for g in gaps]
    steps=lows[:]
    rem=(b-1)*m-sum(steps)
    assert rem>=0
    for i,lo in enumerate(lows):
        inc=min(rem,m-2*lo);steps[i]+=inc;rem-=inc
    assert rem==0
    x=y=0;S=set()
    for dx,dy in zip(steps,gaps):
        S.add((x%m,y%n));x+=dx;y+=dy
    assert x%m==y%n==0 and len(S)==K
    return S

def check(S,m,n,d,p):
    if S is None:return
    L=2*d+1;a,b=cd(m,L),cd(n,L)
    assert len(S)==a*b-1,(d,p,m,n,len(S))
    covered={((x+i)%m,(y+j)%n) for x,y in S for i in range(-d,d+1) for j in range(-d,d+1)}
    assert len(covered)==m*n,(d,p,m,n,'cover')
    for x,y in S:
        for i,j in product(range(-p,p+1),repeat=2):
            v=((x+i)%m,(y+j)%n)
            if v!=(x,y):assert v not in S,(d,p,m,n,'pack',v,(x,y))

if __name__=='__main__':
    count=0
    for d in range(1,8):
        L=2*d+1
        for m,n in product(range(L+1,5*L+1),repeat=2):
            for p in {0,d-1,d}:
                S=one_save(d,p,m,n)
                if S is not None:check(S,m,n,d,p);count+=1
    rng=Random(20261130)
    for i in range(500):
        d=rng.randint(1,30);L=2*d+1;p=rng.randint(0,d)
        a,b=rng.randint(2,20),rng.randint(2,20)
        m,n=a*L-rng.randrange(L),b*L-rng.randrange(L)
        S=one_save(d,p,m,n)
        if S is not None:check(S,m,n,d,p);count+=1
    print(count,'one-saving witnesses passed')
