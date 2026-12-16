#!/usr/bin/env python3
"""Exact variable-mass carousel constructions for C1."""
from math import gcd
from collections import Counter

def carousel(k):
    assert k>0 and k%2
    h=k//2
    ranks=[list(range(k)),[(i+h)%k for i in range(k)]]
    ranks.append([3*h-ranks[0][i]-ranks[1][i] for i in range(k)])
    assert all(sorted(a)==list(range(k)) for a in ranks)
    return [sorted(range(k),key=lambda i:a[i]) for a in ranks]

def check_carousel(k):
    p=[{x:j for j,x in enumerate(a)} for a in carousel(k)]
    h=k//2
    assert all(sum(a[i]<a[j] for a in p)==(2 if 0<(j-i)%k<=h else 1)
               for i in range(k) for j in range(k) if i!=j)

def skew(w):
    k=len(w);h=k//2
    return tuple(sum(w[(i+j)%k]-w[(i-j)%k] for j in range(1,h+1)) for i in range(k))

def two_level(p,q,g,t):
    k=p+q
    assert p>0 and q>0 and gcd(p,q)==1 and k%2 and g>0 and g%2 and t>=0
    assert g>2*t*(max(p,q)-1)
    step=(k+1)//2
    v=[None]*k;target=[None]*k
    for j in range(k):
        i=j*step%k
        r=j*q%k;rr=(j+1)*q%k
        target[i]=r-rr
        v[i]=r+rr-(k-1)
    assert skew(v)==tuple(target)
    assert Counter(target)==Counter({-q:p,p:q})
    assert all(sum(v[i] for i in range(k) if target[i]==w)==0 for w in (-q,p))
    assert max(map(abs,v))==max(p,q)-1
    mass=tuple(g+2*t*a for a in v)
    n=g*k
    assert all(a>0 and a%2 for a in mass) and sum(mass)==n
    expected=tuple((n-1)//2+t*w for w in target)
    assert tuple((n-1+s)//2 for s in skew(mass))==expected
    actual=Counter()
    for a,d in zip(mass,expected):actual[d]+=a
    exp=Counter()
    exp[(n-1)//2-t*q]+=g*p;exp[(n-1)//2+t*p]+=g*q
    assert actual==exp
    return mass,expected

def palindromic(w,g):
    k=len(w);cnt=Counter(w);assert k%2 and all(x%2==0 for x in w) and sum(w)==0
    odd=[x for x,c in cnt.items() if c%2];assert len(odd)==1
    c=odd[0];cnt[c]-=1
    pool=[]
    for x,num in cnt.items():pool.extend([x]*(num//2))
    W=max(map(abs,w));assert g%2 and g>2*W
    half=[];s=c//2
    while pool:
        cand=next(x for x in pool if x*s<=0)
        pool.remove(cand);half.append(cand);s+=cand;assert abs(s)<=W
    a=[c]+half+half[::-1]
    assert Counter(a)==Counter(w) and all(a[j]==a[-j%k] for j in range(k))
    z=[0]
    for j in range(k-1):z.append(z[-1]-a[j]-a[j+1])
    assert z[-1]-a[-1]-a[0]==0
    assert all(z[j]==-z[-j%k] for j in range(k))
    assert all(x%2==0 for x in z)
    assert max(map(abs,z))<=2*W
    step=(k+1)//2;v=[0]*k;target=[0]*k
    for j in range(k):v[j*step%k]=z[j];target[j*step%k]=a[j]
    assert skew(v)==tuple(target)
    mass=tuple(g+x for x in v);n=g*k
    assert sum(mass)==n and all(x>0 and x%2 for x in mass)
    expected=tuple((n-1+x)//2 for x in target)
    assert skew(mass)==tuple(target)
    actual=Counter()
    for x,d in zip(mass,expected):actual[d]+=x
    assert actual==Counter({(n-1+x)//2:g*m for x,m in Counter(w).items()})
    return mass,expected

def seven():
    return [[1+i,4+(i+1)%3,4+(i+2)%3,0,1+(i+1)%3,1+(i+2)%3,4+i]
            for i in range(3)]

def six_to_one(g,t):
    assert g>0 and g%2 and 0<=2*t<g
    n=7*g;m=(g,)+(g+2*t,)*3+(g-2*t,)*3
    d=((n-1)//2+6*t,)+((n-1)//2-t,)*6
    return m,d

def blow_up(mass,base=None):
    k=len(mass);offset=[0]
    for m in mass:offset.append(offset[-1]+m)
    inner=[carousel(m) for m in mass]
    return [sum(([offset[i]+v for v in inner[i][j]] for i in b),[]) for j,b in enumerate(carousel(k) if base is None else base)]

def verify(mass,expected,base=None):
    b=blow_up(mass,base);n=sum(mass);assert all(sorted(a)==list(range(n)) for a in b)
    pos=[{v:i for i,v in enumerate(a)} for a in b];scores=[0]*n
    for i in range(n):
        for j in range(i):
            v=sum(p[i]<p[j] for p in pos);assert v in (1,2)
            scores[i if v==2 else j]+=1
    assert scores==sum(([d]*m for m,d in zip(mass,expected)),[])
    return b

if __name__=='__main__':
    total=lit=0
    for p in range(1,21):
        for q in range(1,21):
            if gcd(p,q)!=1 or (p+q)%2==0:continue
            check_carousel(p+q)
            for g in range(1,61,2):
                for t in range((g-1)//(2*(max(p,q)-1))+1):
                    m,d=two_level(p,q,g,t);total+=1
                    if sum(m)<=150 and t>0:verify(m,d);lit+=1
    assert (total,lit)==(11194,842)
    print('two-level exact parameters',total,'literal unit profiles',lit)
    import random
    rng=random.Random(83);count=lit2=0
    for k in range(3,30,2):
        for rep in range(40):
            h=[2*rng.randint(-6,6) for _ in range(k//2)];c=-2*sum(h);w=[c]+h+h
            g=2*max(map(abs,w))+1
            m,d=palindromic(w,g);count+=1
            if sum(m)<=200:verify(m,d);lit2+=1
    assert (count,lit2)==(560,92)
    print('palindromic exact parameters',count,'literal unit profiles',lit2)
    n7=0
    for g in range(1,40,2):
        for t in range((g+1)//2):
            m,d=six_to_one(g,t);verify(m,d,seven());n7+=1
    assert n7==210
    print('six-to-one literal profiles',n7)
