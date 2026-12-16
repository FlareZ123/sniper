# Explicit witnesses for infinite-field quotients of orders 6 and 7.
# Standard library only. See accompanying manuscript for exactness of formulas.
from itertools import product, combinations_with_replacement
from math import gcd


def census(n,e):
    seen=set(); orbits=[]
    for t in combinations_with_replacement(range(n),3):
        if t in seen: continue
        O={tuple(sorted((a+g)%n for a in t)) for g in range(n)}
        seen|=O; orbits.append(O)
    sol=set()
    for I in product((0,1), repeat=len(orbits)):
        T=set().union(*(O for b,O in zip(I,orbits) if b))
        s=[[({n} if b==(a+e)%n else set())|{c for c in range(n) if tuple(sorted((a,b,(e+c)%n))) in T} for b in range(n)]+[{a}] for a in range(n)]+[[{b} for b in range(n+1)]]
        if any(not s[a][b] for a,b in product(range(n+1),repeat=2)):continue
        if any(set().union(*(s[x][c] for x in s[0][b]))!=set().union(*(s[0][x] for x in s[b][c])) for b,c in product(range(n),repeat=2)):continue
        sol.add(min(tuple(sum(1<<(a*c%n if c<n else n) for c in s[0][b]) for b in [next(j for j in range(n) if a*j%n==i) for i in range(n)]) for a in range(n) if gcd(a,n)==1))
    return sol


def local(p,k,h,a,gens,n=6):
    # h=0: F_p[[t]]/(t^k); h>=1: pi^h=p in Z_p[pi]/(pi^k).
    # h=1 is the usual Z/p^k Z. Digits are coefficients of pi^i.
    q=p**k; U=set(i for i in range(1,q) if i%p)
    def digits(x):return [(x//p**i)%p for i in range(k)]
    def encode(v):
        v=list(v)
        for i in range(k):
            c,v[i]=divmod(v[i],p)
            if h and i+h<k:v[i+h]+=c
        return sum(x*p**i for i,x in enumerate(v))
    def add(x,y):return encode(a+b for a,b in zip(digits(x),digits(y)))
    def mul(x,y):
        X,Y=digits(x),digits(y)
        return encode(sum(X[j]*Y[i-j] for j in range(i+1)) for i in range(k))
    D={1:0};stack=[1]
    while stack:
        x=stack.pop()
        for g,b in gens:
            y=mul(x,g);c=(D[x]+b)%n
            if y in D:assert D[y]==c
            else:D[y]=c;stack.append(y)
    assert set(D)==U
    assert all(D[mul(x,y)]==(D[x]+D[y])%n for x,y in product(U,repeat=2))
    e=D[next(u for u in U if add(u,1)==0)]
    G={(a*v+b)%n for v in range(n) for b in D.values()}
    R={(b,0) for b in G}|{(e,c) for c in G}
    for v in range(1,k):
        for u,b in D.items():R.add(((a*v+b)%n,D[add(1,p**v*(u%p**(k-v)))]))
    for u,b in D.items():
        y=add(u,1)
        if not y:continue
        v=0
        while y%p==0:y//=p;v+=1
        for z in range(p**v):R.add((b,(a*v+D[y+z*p**(k-v)])%n))
    R|={((-b)%n,(c-b)%n) for b,c in R}
    return e,R


def finite(p,d,g,n=6):
    # The sole quadratic instance is F_49 = F_7[i], i^2=-1.
    q=p**d
    def mul(x,y):
        if d==1:return x*y%p
        a,b=x%p,x//p;c,f=y%p,y//p
        return (a*c-b*f)%p + p*((a*f+b*c)%p)
    D={};x=1
    for i in range(q-1):assert x not in D;D[x]=i%n;x=mul(x,g)
    assert x==1 and len(D)==q-1 and 0 not in D and (q-1)%n==0
    e=D[p-1]
    return e,{(b,D[u-u%p+(u%p+1)%p]) for u,b in D.items() if u!=p-1}


def lift(T,a,n=6):
    e,R=T; B={b for b,c in R}|{e};G={(b+a*i)%n for b in B for i in range(n)}
    return e,R|{(b,0) for b in G}|{(b,b) for b in G}|{(e,b) for b in G}


def combine(T,U,n=6):
    e,R=T;f,S=U
    return (e+f)%n,{((a+c)%n,(b+d)%n) for (a,b) in R for (c,d) in S}


def canon(T,n=6):
    e,R=T
    assert {b for b,c in R}==set(range(n))
    return e,min(tuple(sum(1<<j for j in {a*c%n for b,c in R if a*b%n==i})+((1<<n) if i==e else 0) for i in range(n)) for a in range(n) if gcd(a,n)==1)


def witnesses7():
    def Q(p,k,a,*gens):return local(p,k,1,a,gens)
    V=Q(2,3,1,(3,0),(5,0)); S=(3,{(0,0),(3,0),(3,3)})
    return [V,Q(7,1,1,(3,4)),Q(13,1,0,(2,1)),Q(2,3,1,(3,3),(5,3)),Q(3,2,1,(2,2)),Q(61,1,0,(2,1)),
        lift(finite(7,2,9),0),local(2,2,0,1,[(3,3)]),
        lift(S,1),Q(7,1,0,(3,1)),Q(3,2,0,(2,1)),Q(31,1,0,(3,1)),Q(3,2,1,(2,3)),Q(19,1,0,(2,1)),Q(43,1,0,(3,1)),Q(2,3,1,(3,3),(5,0)),Q(3,2,1,(2,1)),
        combine(Q(2,3,2,(3,0),(5,0)),S),combine(Q(3,2,0,(2,2)),S),Q(2,3,1,(3,0),(5,3)),Q(67,1,0,(2,1)),combine(V,Q(2,3,0,(3,0),(5,3))),combine(Q(2,3,2,(3,0),(5,0)),Q(3,2,1,(2,3))),Q(103,1,0,(5,1)),
        local(3,2,0,0,[(2,3),(4,2)]),local(3,3,0,0,[(2,3),(4,0),(10,2)]),local(3,3,2,0,[(2,1),(4,0)])]


def main():
    C6=census(5,0);F6={r for r in C6 if r[0]==63}
    W6={canon(T,5)[1] for T in [local(2,1,1,1,[],5),lift(finite(11,1,2,5),0,5),lift(finite(31,1,3,5),0,5)]}
    assert len(C6)==16 and F6==W6 and len(W6)==3
    print('order 6:',len(C6),'abstract;',len(F6),'infinite:',sorted(F6))
    C7={e:census(6,e) for e in [0,3]};F7={(e,r) for e in C7 for r in C7[e] if r[e]==127}
    W7={canon(T) for T in witnesses7()}
    assert [len(C7[e]) for e in [0,3]]==[136,141] and len(F7)==64 and len(W7)==27 and W7<=F7
    print('order 7:',sum(map(len,C7.values())),'abstract;',len(F7),'full opposite;',len(W7),'explicit infinite quotients')
    for e,r in sorted(W7):print(e,r)
if __name__=='__main__':main()
