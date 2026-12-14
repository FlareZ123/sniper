"""Finite arithmetic for the all-gcd quartic slope theorem.
Python 3 standard library only.  The unbounded reductions are in the proof.
"""
from math import gcd,lcm,isqrt
from collections import defaultdict
from itertools import product

# p=7: upper bound on the grouped coefficient energy after first mismatch.
def min_sq(s,k):
    if not k:return 0 if s==0 else 10**9
    q,r=divmod(abs(s),k)
    return (k-r)*q*q+r*(q+1)**2

def grouped_bound(e,s0,s1,cap,special):
    # (parity, fixed sum, maximum free slots) for each special residue.
    best=-1
    for xs in product(*(range(-isqrt(e*k),isqrt(e*k)+1) for p,v,k in special)):
        c=sum(min_sq(x,k) for x,(p,v,k) in zip(xs,special))
        if c>e:continue
        res=[s0,s1]
        for x,(p,v,k) in zip(xs,special):res[p]-=x
        if sum(map(abs,res))>e-c:continue
        q=sum((v+x)**2 for x,(p,v,k) in zip(xs,special))+cap*(e-c)
        best=max(best,q)
    return best

def seven():
    cases=[(32,-1,21,4,[(0,8,3),(1,-5,3)]),
           (18,1,7,4,[(0,7,3),(0,-1,3),(1,2,3),(1,7,3)]),
           (42,-1,13,2,[(0,8,1),(1,3,1)])]
    result=[grouped_bound(*a) for a in cases]
    assert result==[278,287,214] and max(result)<305
    print('p=7 grouped upper bounds',result)

# p=3: exact enumeration of normalized norm-9 multiplier polynomials.
def parts(n,m=1):
    if n==0:yield ()
    else:
        for x in range(m,n+1):
            for rest in parts(n-x,x):yield (x,)+rest

def divisors(n):
    a=[];b=[]
    for x in range(1,isqrt(n)+1):
        if n%x==0:
            a.append(x)
            if x*x!=n:b.append(n//x)
    return a+b[::-1]

def orbit_types(d):
    neg=(d%2==0);n=d//2 if neg else d
    unused=set(range(n));out=defaultdict(list)
    while unused:
        i=min(unused);x=i;v={}
        while x%n not in v:
            r=x%n;v[r]=1 if not neg or x<n else -1
            unused.discard(r);x=x*3%d
        if x!=i:continue # negative return cannot support invariant polynomial
        length=len(v)
        if length>9:continue
        order=lcm(*(d//gcd(d,j) for j in v))
        out[length].append((v,order))
    return n,neg,out

def norm9(v,n,neg):
    out=defaultdict(int)
    for i,a in v.items():
        for j,b in v.items():
            k=i-j;out[k%n]+=a*b*(-1 if neg and k<0 else 1)
    return out[0]==9 and all(k==0 or x==0 for k,x in out.items())

def search(d,patterns):
    n,neg,orb=orbit_types(d);res=[];tested=0
    for pat in sorted(patterns):
        if any(sum(1 for l,m in pat if l==L)>len(orb[L]) for L in set(l for l,m in pat)):continue
        v={};used=set()
        def dfs(i,ord,last):
            nonlocal tested
            if i==len(pat):
                if ord!=d:return
                tested+=1
                if norm9(v,n,neg):res.append(tuple(sorted(v.items())))
                return
            L,m=pat[i]
            start=last+1 if i and pat[i-1]==pat[i] else 0
            for j in range(start,len(orb[L])):
                if (L,j) in used:continue
                w,o=orb[L][j];used.add((L,j))
                for sign in ([1] if i==0 else [1,-1]):
                    for k,x in w.items():v[k]=m*sign*x
                    dfs(i+1,lcm(ord,o),j)
                for k in w:del v[k]
                used.remove((L,j))
        dfs(0,1,-1)
    return tested,res

# Exact elementary F_3 polynomial arithmetic (low coefficient first).
def trim(a):
    a=list(x%3 for x in a)
    while a and not a[-1]:a.pop()
    return a

def divrem(a,b):
    a=trim(a);b=trim(b);assert b
    q=[0]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        k=len(a)-len(b);c=a[-1]*pow(b[-1],-1,3)%3;q[k]=c
        for i,x in enumerate(b):a[k+i]=(a[k+i]-c*x)%3
        a=trim(a)
    return trim(q),a

def exactdiv(a,b):
    q,r=divrem(a,b);assert not r
    return q

def pgcd(a,b):
    a=trim(a);b=trim(b)
    while b:a,b=b,divrem(a,b)[1]
    return [(x*pow(a[-1],-1,3))%3 for x in a] if a else []

def pmul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%3
    return trim(c)

def switched_pattern(d,w):
    r=d//2 if d%2==0 else d
    U=[1]+[0]*(r-1)+[1]
    W=[0]*(2*r);bar=[0]*(2*r)
    for i,c in w:
        j=i*(1 if d%2==0 else 2)
        W[j]+=c;bar[-j%(2*r)]+=c
    missing=exactdiv(U,pgcd(U,W));double=exactdiv(U,pgcd(U,bar))
    assert pgcd(missing,double)==[1] and len(missing)==len(double)>1
    V=pmul(exactdiv(U,missing),double)
    assert len(V)==r+1 and V[-1]==1 and V[0]!=0
    S=pmul(pmul(V,V),pmul(V,V))
    return r,sum(bool(c) for c in S)

def three():
    pats=set()
    for p in parts(9):pats.add(tuple((l,1) for l in p))
    for p in parts(5):pats.add(tuple(sorted(((1,2),)+tuple((l,1) for l in p))))
    for p in parts(2):pats.add(tuple(sorted(((1,1),)+tuple((l,2) for l in p))))
    pats.add(((1,3),))
    ds=defaultdict(set)
    for pat in pats:
        d=lcm(*(3**l-1 for l,m in pat))
        for e in divisors(d):ds[e].add(pat)
    assert len(pats)==40 and len(ds)==74
    tot=0;goodall={}
    for d,pat in sorted(ds.items()):
        c,res=search(d,pat);tot+=c
        if res:goodall[d]=res
    assert tot==5707
    counts={d:len(ws) for d,ws in goodall.items()}
    assert counts=={1:1,8:2,11:2,13:8,20:2,22:2,26:8,40:4,80:8}
    assert goodall[1]==[((0,3),)]
    print('norm-9 candidates',tot,'survivors by order',counts)
    table={}
    for d,ws in goodall.items():
        if d==1:continue
        patterns=[switched_pattern(d,w) for w in ws]
        assert all(r<=40 and n>=13 for r,n in patterns)
        table[d]=(patterns[0][0],min(n for r,n in patterns))
    assert table=={8:(4,13),11:(11,34),13:(13,31),20:(10,25),22:(11,34),26:(13,31),40:(20,52),80:(40,109)}
    print('order: (effective period, min nonzero coefficients)',table)

if __name__=='__main__':
    seven();three()
