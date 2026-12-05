#!/usr/bin/env python3
"""Independent literal verification of sparse binary-parent ternary shuffle."""
from itertools import permutations, product, combinations_with_replacement
from collections import Counter
from math import comb, factorial, prod
from fractions import Fraction as Q
import random, importlib.util, argparse
F,M,L=0,1,2

def chain(labels,late):
    if not labels:return []
    a=max(labels); sub=chain([x for x in labels if x!=a],True)
    return [(a,F)]+(sub+[(a,M)] if late else [(a,M)]+sub)+[(a,L)]

def shuffle(word,tokens,gaps):
    arr=[[] for _ in range(len(word)+1)]
    for tok,j in zip(tokens,gaps):arr[j].append(tok)
    out=[]
    for j in range(len(word)+1):
        out.extend(arr[j])
        if j<len(word):out.append(word[j])
    return out

def check(w):
    labels=sorted({a for a,t in w});k=max(labels)
    f={a:w.index((a,F)) for a in labels};m={a:w.index((a,M)) for a in labels};l={a:w.index((a,L)) for a in labels}
    assert w[0]==(k,F) and w[-1]==(k,L)
    assert all(f[a]<m[a]<l[a] for a in labels)
    p={a:min((b for b in labels if f[b]<f[a]<l[a]<l[b]),default=k+1) for a in labels}
    assert all(a<p[a] for a in labels) and p[k]==k+1
    assert all(b>a for a in labels for b in labels if f[b]<f[a]<l[a]<l[b])
    ev=[a if t!=M else p[a] for a,t in w if not (a==k and t==M)]
    ef={a:ev.index(a) for a in labels};el={a:len(ev)-1-ev[::-1].index(a) for a in labels}
    assert all(sum(x==b for x in ev[ef[a]+1:el[a]])<=1 for a in labels for b in labels if a<b)
    for a in labels:
        if a==k:continue
        j=m[a]-(m[k]<m[a]);b=p[a]
        witnesses=[c for c in labels if c<b and ef[c]<j<el[c]]
        assert witnesses and max(witnesses,key=lambda c:el[c])==a
    deg=Counter(p[a] for a in labels if a!=k)
    assert max(deg.values(),default=0)<=2
    return sum(v==2 for v in deg.values())

def all_build(X,Y,Z,top,k,late=True):
    r=len(top);x=X[0][0];z=Z[-1][0]
    assert X[:2]==[(x,F),(x,M)] and Z[-2:]==[(z,M),(z,L)]
    left=list(range(2,len(X)+1))
    right=[i for i in range(len(Z)+1) if i!=len(Z)-1]
    for gx in combinations_with_replacement(left,r):
        A=shuffle(X,[(a,F) for a in reversed(top)],gx)
        for order in permutations(top):
            for gy in combinations_with_replacement(range(len(Y)+1),r):
                B=shuffle(Y,[(a,M) for a in order],gy)
                for gz0 in combinations_with_replacement(right,r-1):
                    C=shuffle(Z,[(a,L) for a in top],gz0+(len(Z),))
                    mid=A+B+C
                    yield [(k,F)]+(mid+[(k,M)] if late else [(k,M)]+mid)+[(k,L)]

def random_build(labels,depth,rng,late=True):
    if depth<=0 or len(labels)<5:return chain(labels,late),0
    k=max(labels);r=max(1,(len(labels)-1)//max(2,depth+1));r=min(r,len(labels)-4)
    top=sorted(labels)[-r-1:-1];other=[a for a in labels if a!=k and a not in top];rng.shuffle(other)
    l=len(other)//3;m=(len(other)-l)//2
    X,bx=random_build(other[:l],depth-1,rng,False);Y,by=random_build(other[l:l+m],depth-1,rng,True);Z,bz=random_build(other[l+m:],depth-1,rng,True)
    def gapset(eligible,n):return sorted(rng.choices(eligible,k=n))
    A=shuffle(X,[(a,F) for a in reversed(top)],gapset(list(range(2,len(X)+1)),r))
    order=top[:];rng.shuffle(order);B=shuffle(Y,[(a,M) for a in order],gapset(list(range(len(Y)+1)),r))
    C=shuffle(Z,[(a,L) for a in top],gapset([i for i in range(len(Z)+1) if i!=len(Z)-1],r-1)+[len(Z)])
    mid=A+B+C;w=[(k,F)]+(mid+[(k,M)] if late else [(k,M)]+mid)+[(k,L)]
    return w,bx+by+bz+2

def poly_mul(a,b,N):
    c=[Q(0)]*N
    for i,x in enumerate(a):
        for j,y in enumerate(b[:N-i]):c[i+j]+=x*y
    return c

def tree_series(N,cap):
    B=[Q(0)]*(N+1)
    def H():
        h=[Q(1)]+[Q(0)]*N;p=h[:]
        for i in range(cap):p=poly_mul(p,B,N+1);h=[a+b for a,b in zip(h,p)]
        return h
    for n in range(1,N+1):B[n]=Q(3*n-2,n)*H()[n-1]
    return H()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--literal');args=ap.parse_args()
    total=0
    for l,m,s,r in [(1,1,1,1),(1,1,1,2),(1,1,1,3),(2,1,1,1),(1,2,2,1),(2,2,2,1)]:
        k=1+l+m+s+r;top=list(range(k-r,k));labels=list(range(1,k-r));seen=set()
        for order in permutations(labels):
            if list(order[:l])!=sorted(order[:l]) or list(order[l:l+m])!=sorted(order[l:l+m]) or list(order[l+m:])!=sorted(order[l+m:]):continue
            X=chain(order[:l],False);Y=chain(order[l:l+m],True);Z=chain(order[l+m:],True)
            for w in all_build(X,Y,Z,top,k):
                assert check(w)==2
                w=tuple(w);assert w not in seen;seen.add(w)
        expect=factorial(l+m+s)//(factorial(l)*factorial(m)*factorial(s))*factorial(r)*comb(3*l+r-2,r)*comb(3*m+r,r)*comb(3*s+r-2,r-1)
        assert len(seen)==expect,(l,m,s,r,len(seen),expect);total+=expect
    rng=random.Random(7419)
    for trial in range(500):
        w,b=random_build(list(range(1,rng.randint(6,140))),rng.randint(1,5),rng)
        assert check(w)==b
    print('binary shuffles PASS',total,'exact constructed words, 500 seeded recursive samples')
    if args.literal:
        spec=importlib.util.spec_from_file_location('literal',args.literal);a=importlib.util.module_from_spec(spec);spec.loader.exec_module(a)
        for k in range(2,7):
            hist=Counter()
            for w in a.endpoints(k):
                out=a.placements(w,k)
                if out is None:continue
                f={x:w.index(x) for x in range(1,k+1)};l={x:len(w)-1-w[::-1].index(x) for x in range(1,k+1)}
                p={x:min(y for y in range(x+1,k+1) if f[y]<f[x]<l[x]<l[y]) for x in range(1,k)}
                deg=max(Counter(p.values()).values(),default=0)
                m,e,c=out;hist[deg,e]+=c
            assert sum(v for (d,e),v in hist.items() if d<=1)==prod(3*j-5 for j in range(2,k+1))
            for cap in range(1,4):
                assert sum(v for (d,e),v in hist.items() if d<=cap and e==0)==factorial(k-1)*tree_series(k-1,cap)[k-1]
            print('literal PASS',k,'chain',sum(v for (d,e),v in hist.items() if d<=1),'binary t0',sum(v for (d,e),v in hist.items() if d<=2 and e==0))
if __name__=='__main__':main()
