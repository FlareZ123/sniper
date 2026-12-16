"""Exact independent checks for Agent7 pair-profile inversion (stdlib only).
Shapes use x for a leaf and parentheses for unordered rooted children;
a | joins two centroid halves. All arithmetic in moments is rational.
"""
from functools import lru_cache
from collections import Counter
from itertools import combinations
from fractions import Fraction
from math import comb
import random

@lru_cache(None)
def rooted(n):
    if n == 1:
        return ('x',)
    opts = [(k,t) for k in range(1,n) for t in rooted(k)]
    ans = []
    def rec(rem,i,kids):
        if rem == 0:
            if len(kids)>=2:
                ans.append('('+''.join(kids)+')')
            return
        for j in range(i,len(opts)):
            k,t=opts[j]
            if k>rem: break
            rec(rem-k,j,kids+[t])
    rec(n,0,[])
    return tuple(ans)

def unrooted(n):
    opts=[(k,t) for k in range(1,(n+1)//2) for t in rooted(k)]
    def rec(rem,i,kids):
        if rem==0:
            if len(kids)>=3: yield '('+''.join(kids)+')'
            return
        for j in range(i,len(opts)):
            k,t=opts[j]
            if k>rem: break
            yield from rec(rem-k,j,kids+[t])
    yield from rec(n,0,[])
    if n%2==0:
        opts=rooted(n//2)
        for i,a in enumerate(opts):
            for b in opts[i:]: yield a+'|'+b

def splits(shape):
    k=0; edges=[]; stack=[]
    for c in shape:
        if c=='(': stack.append(0)
        elif c=='x':
            b=1<<k; k+=1; edges.append(b); stack[-1]|=b
        elif c==')':
            b=stack.pop()
            if stack: edges.append(b); stack[-1]|=b
            elif '|' in shape and k==shape.split('|')[0].count('x'):
                edges.append(b)
    return k,edges

def profile(n,edges,weights=None):
    if weights is None: weights=[1]*len(edges)
    full=(1<<n)-1; L=Counter(); Q=Counter(); H=Counter()
    for S,w in zip(edges,weights):
        a=min(S.bit_count(),n-S.bit_count()); L[a]+=w; Q[a]+=w*w
    for (S,w),(T,v) in combinations(zip(edges,weights),2):
        choices=[(A,B) for A in (S,full^S) for B in (T,full^T) if not A&B]
        assert len(choices)==1
        A,B=choices[0]; a,b=sorted((A.bit_count(),B.bit_count()))
        H[a,b]+=w*v
    return tuple(sorted(L.items())),tuple(sorted(Q.items())),tuple(sorted(H.items()))

def invert(F,n,max_a):
    G={}; M={}
    for j in range(1,n+1):
        for a in range(1,min(j,max_a)+1):
            G[a,j]=F[a,j]-sum(comb(a,b)*G[b,j] for b in range(1,a))
    for a in range(1,max_a+1):
        for u in range(a,n+1):
            M[a,u]=comb(n,a)*comb(n-a,u-a)*(G[a,u]-sum(
                Fraction(comb(u-a,v-a)*M[a,v],comb(n,a)*comb(n-a,v-a))
                for v in range(a,u)))
    return M

def submasks(A):
    B=A
    while B:
        yield B
        B=(B-1)&A

def check_inversion(shape,seed):
    n,edges=splits(shape); full=(1<<n)-1; rng=random.Random(seed)
    weights=[rng.randint(1,20) for _ in edges]
    directed=[(S,w) for S,w in zip(edges,weights)]+[(full^S,w) for S,w in zip(edges,weights)]
    ds=[sum(w for S,w in directed if S&A==S) for A in range(1<<n)]
    F={}
    for j in range(1,n+1):
        for i in range(1,j+1):
            s=sum(ds[A]*ds[B] for B in range(1<<n) if B.bit_count()==j
                  for A in submasks(B) if A.bit_count()==i)
            F[i,j]=Fraction(s,comb(n,j)*comb(j,i))
    M=invert(F,n,n)
    direct=Counter()
    for S,w in directed:
        for T,v in directed:
            direct[S.bit_count(),(S|T).bit_count()]+=w*v
    assert all(v==direct[k] for k,v in M.items())
    H={}
    for a in range(1,n):
        for b in range(1,n-a):
            c=n-a-b
            H[a,b]=(M[a,a+b]+M[b,a+b]-M[c,c+a])/2
    L,Q,P=map(dict,profile(n,edges,weights))
    assert all(v==(2 if a==b else 1)*P.get(tuple(sorted((a,b))),0) for (a,b),v in H.items())
    for a in range(1,n):
        q=M[a,a]-sum(H.get((n-a,b),0) for b in range(1,a))
        assert q==(2 if 2*a==n else 1)*Q.get(min(a,n-a),0)

def check_third(shape,seed):
    n,edges=splits(shape); m=n//2; full=(1<<n)-1
    rng=random.Random(seed); central=[]; small=[]
    for S in edges:
        a=S.bit_count()
        if a>n-a: S^=full; a=n-a
        if a==m: central.append(S)
        elif a>1: small.append((S,rng.randrange(1,20)))
    assert n%2==0 and len(central)==1
    if len({S.bit_count() for S,w in small})!=len(small): return False
    C=central[0]; w=rng.randrange(1,20)
    Y=[sum(v for S,v in small if S&A==S) for A in range(1<<n)]
    J=[int(A in (C,full^C)) for A in range(1<<n)]
    X=[y+w*j for y,j in zip(Y,J)]
    def moment(i,j,mode):
        total=0
        for B in range(1<<n):
            if B.bit_count()!=m: continue
            for T in submasks(B):
                if T.bit_count()!=j: continue
                for A in submasks(T):
                    if A.bit_count()!=i: continue
                    if mode==0: total+=X[A]*X[T]*X[B]
                    elif mode==1: total+=Y[A]*Y[T]*Y[B]
                    elif mode==2: total+=X[A]*X[B]-Y[A]*Y[B]
        return Fraction(total,comb(n,m)*comb(m,j)*comb(j,i))
    F={}
    for j in range(1,m+1):
        for i in range(1,min(j,m-1)+1):
            diff=moment(i,j,0)-moment(i,j,1)
            f=diff/w if j<m else (diff-w*moment(i,j,2))/(2*w)
            F[i,j]=comb(n,m)*f
    M=invert(F,m,m-1)
    direct=Counter()
    for S,v in small:
        for T,z in small:
            if (S|T)&C==S|T or (S|T)&(full^C)==S|T:
                direct[S.bit_count(),(S|T).bit_count()]+=v*z
    assert all(val==direct[key] for key,val in M.items())
    return True

def main():
    inv=0
    for n in range(3,9):
        seen={}; collisions=0; ct=0
        for s in unrooted(n):
            k,e=splits(s); assert k==n; p=profile(k,e)
            if p in seen: collisions+=1
            else: seen[p]=s
            if ct<4:
                check_inversion(s,n*100+ct); inv+=1
            ct+=1
        assert collisions==(1 if n==8 else 0)
        print('unit census',n,ct,collisions)
    assert inv==18
    print('weighted exact second inversions',inv)
    count=0
    for n in (6,8,10):
        for s in unrooted(n):
            if '|' in s and check_third(s,n+count): count+=1
    assert count==23
    print('weighted conditional third inversions',count)
    cases=[(8,4,'(xxxx)|((xx)(xx))','(xx(xx))|(xx(xx))'),
           (9,4,'(x(xxxx)((xx)(xx)))','(x(xx(xx))(xx(xx)))'),
           (10,5,'(xxxxx)|((xx)(xxx))','(xxx(xx))|(xx(xxx))')]
    for n,m,a,b in cases:
        ea=splits(a)[1]; eb=splits(b)[1]
        assert profile(n,ea)==profile(n,eb)
        full=(1<<n)-1
        def moment3(e):
            return Fraction(sum(sum(int(S&A==S or (full^S)&A==full^S) for S in e)**3
                                for A in range(1<<n) if A.bit_count()==m),comb(n,m))
        assert moment3(ea)-moment3(eb)==Fraction(6,comb(n,m))
        print('collision and exact third separation',n,m,Fraction(6,comb(n,m)))
    print('PASS')

if __name__=='__main__':
    main()
