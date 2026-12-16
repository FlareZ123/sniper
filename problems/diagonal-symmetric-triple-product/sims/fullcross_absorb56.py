#!/usr/bin/env python3
"""Literal witness diagnostics for absorption of an odd full-cross atom.

The path construction and two-switch reduction are those of Agent108's
odd-semicircle/odd-pair proofs. All final claims here check actual permutations.
The unbounded binary cut lemma is independently proved in FullCrossAbsorb56.lean.
Cases explicitly covered by the existing m<=12 census are not recounted.
"""
from collections import Counter
from itertools import permutations, product, combinations
import random


def rep(w):
    n=len(w);x=[-1]*(2*n)
    for i,(a,b) in enumerate(map(lambda t:divmod(t,2),w)):
        j=(i+1)%n
        x[2*i+a]=2*i+b
        x[2*j+1-w[j]//2]=2*i+1-b
    assert sorted(x)==list(range(2*n))
    return x


def cycles(x,V=None):
    rem=set(range(len(x))) if V is None else set(V);out=[]
    while rem:
        a=min(rem);c=[];i=a
        while i in rem:
            rem.remove(i);c.append(i);i=x[i]
        assert i==a
        out.append(c)
    return out


def iseven(w):return len(cycles(rep(w)))%2==0

def paired(x):return all(v%2==0 for v in Counter(map(len,cycles(x))).values())

def canonical(w):
    n=len(w);v=tuple(2*(1-w[-i%n]//2)+1-w[(-i-1)%n]%2 for i in range(n))
    return w==min(q[i:]+q[:i] for q in (w,v) for i in range(n))


def connected(y,V,bases):
    B=set(bases);lab=lambda v:v%2 if v//2 in B else v+2
    adj={lab(v):set() for v in V}
    for v in V:
        a,b=lab(v),lab(y[v]);adj[a].add(b);adj[b].add(a)
    if not adj:return False
    todo=[next(iter(adj))];seen=set(todo)
    while todo:
        for b in adj[todo.pop()]-seen:seen.add(b);todo.append(b)
    return seen==set(adj)


def reduce_color(y,h,V,B):
    # The A108 singleton switching lemma: one neutral and one reducing
    # diagonal swap always suffice to decrease an odd cycle count >1 by 2.
    assert connected(y,V,B)
    def swap(a,b):
        for e in (0,1):
            i,j=2*a+e,2*b+e;y[i],y[j]=y[j],y[i]
        h[a],h[b]=h[b],h[a]
    sw=list(combinations(B,2));c=len(cycles(y,V));assert c%2
    while c>1:
        found=False
        for a,b in sw:
            swap(a,b)
            if len(cycles(y,V))==c-2:found=True;break
            swap(a,b)
        if not found:
            for a,b in sw:
                swap(a,b)
                for d,e in sw:
                    swap(d,e)
                    if len(cycles(y,V))==c-2:found=True;break
                    swap(d,e)
                if found:break
                swap(a,b)
        assert found,('switch',y,V,B,c)
        c-=2


def setup(words,specs):
    """An odd-arc partition. None means the whole component is red.
    Return a literal permutation, its full-color base matching and split ports.
    """
    M=sum(map(len,words));x=[];g=[-1]*M;R=set();offset=0
    for w,spec in zip(words,specs):
        n=len(w);N=2*n;xx=rep(w);x.extend(2*offset+i for i in xx)
        if spec is None:
            R.update(range(2*offset,2*(offset+n)))
            for i in range(n):g[offset+i]=offset+i
            offset+=n;continue
        start,lengths=spec;assert sum(lengths)==N and len(lengths)%2==0
        z=tuple(u for t in w for u in divmod(t,2));s=start
        edges=[]
        for i in range(n):
            edges.extend([(2*i+z[2*i],2*i+z[2*i+1]),
              (2*((i+1)%n)+1-z[2*((i+1)%n)],2*i+1-z[2*i+1])])
        for c,L in enumerate(lengths):
            assert L>0 and L%2
            if c%2==0:
                R.update(2*offset+edges[(s+j)%N][0] for j in range(L))
            nodes=[(s+j)%N for j in range(L+1)]
            if nodes[0]%2:nodes.reverse()
            assert nodes[0]%2==0 and nodes[-1]%2==1
            for j in range(1,L,2):
                o,i=offset+nodes[j]//2,offset+nodes[j+1]//2
                assert g[o]==-1;g[o]=i
            s+=L
        offset+=n
    RO={x[v] for v in R}
    def port(V,i):
        a=[e for e in (0,1) if 2*i+e in V]
        return a[0] if len(a)==1 else None
    I=[i for i in range(M) if port(R,i) is not None]
    O=[i for i in range(M) if port(RO,i) is not None]
    assert len(I)==len(O) and all(g[o]==-1 for o in O)
    return x,g,R,I,O,port,RO


def match_and_reduce(words,specs,mode):
    x,g0,R,I,O,port,RO=setup(words,specs);M=len(x)//2;B=set(range(2*M))-R
    for p in permutations(I):
        if not all(port(RO,o)==port(R,i) for o,i in zip(O,p)):continue
        g=g0.copy()
        for o,i in zip(O,p):g[o]=i
        assert sorted(g)==list(range(M))
        y=[2*g[t//2]+t%2 for t in x]
        assert {y[v] for v in R}==R
        if paired(y):return g
        if mode=='constant':continue
        if len(R)!=len(B):continue
        cs=[cycles(y,V) for V in (R,B)]
        assert len(cs[0])%2==len(cs[1])%2
        d=1-len(cs[0])%2
        if mode=='four' and d:continue
        freezes=[]
        for V,C in zip((R,B),cs):
            full=[i for i in range(M) if 2*i in V and 2*i+1 in V]
            fixed=[c[0] for c in C if len(c)==1 and c[0]//2 in full]
            for fs in combinations(fixed,d):
                v=V-set(fs);bb=[i for i in full if i not in {f//2 for f in fs}]
                if len(cycles(y,v))==1 or connected(y,v,bb):
                    freezes.append((v,bb));break
            else:break
        if len(freezes)!=2:continue
        h=list(range(M))
        for V,bb in freezes:
            if len(cycles(y,V))>1:reduce_color(y,h,V,bb)
        g=[h[t] for t in g];yy=[2*g[t//2]+t%2 for t in x]
        assert paired(yy),(words,specs,mode,Counter(map(len,cycles(yy))))
        return g
    return None


def specifications(w,a,b):
    m=len(w);s=a+b;z=tuple(u for t in w for u in divmod(t,2));N=2*m
    assert s%2==1 and s>=3 and iseven(w)
    if m%2==0:
        if m<6 and s==3:return None # old exact census / size<6
        mode='even';L=m-1;target=s+1;gs=[]
        for j in range(N):
            if z[j]!=z[(j+L)%N]:continue
            if s==3 and len({z[(j+L+i)%N] for i in range(1,N-L)})<2:continue
            gs.append((j,(L,N-L)))
    elif len(set(z))==1 and m>=3:
        mode='constant';target=s+1;gs=[(0,(m-2,m+2))]
    elif m<7:
        if s<m+4:return None # all these cases have total size<=12
        mode='whole';target=s-m;gs=[None]
    elif s==3 and m<11:return None # old exact census at total 10 or 12
    else:
        mode='four';target=s+1;gs=[]
        for j in range(N):
            for l in range(3,m-3,2):
                for k in range(3,m-1,2):
                    q=(j+l)%N;t=(q+k)%N;u=(t+m-1-l)%N
                    if z[j]^z[q]^z[t]^z[u]:continue
                    if s==3 and not any(z[(start+i)%N]!=z[(start+i+1)%N]
                        for start,length in ((q,k),(u,m+1-k)) for i in range(1,length,2)):
                        continue
                    gs.append((j,(l,k,m-1-l,m+1-k)))
                    break
                if gs:break
            if gs:break
    assert gs,(w,a,b,mode)
    # Any even total in the range [2,2s-2] is a sum of two positive odd arc lengths.
    ls=[(l,target-l) for l in range(1,2*a,2) if 1<=target-l<2*b and (target-l)%2]
    assert ls
    return mode,gs,ls


def witness(w,a,b):
    data=specifications(w,a,b)
    if data is None:return False
    mode,gs,ls=data;words=[w,(1,)*a,(1,)*b]
    for G in gs:
        for l,k in ls:
            for j,h in product((0,1),repeat=2):
                spec=[G,(j,(l,2*a-l)),(h,(k,2*b-k))]
                g=match_and_reduce(words,spec,mode)
                if g is not None:return True
    raise AssertionError(('no witness',w,a,b,mode))


def main():
    n=0;skips=0
    for m in range(1,8):
        for w in product(range(4),repeat=m):
            if not canonical(w) or not iseven(w):continue
            for a,b in [(1,2),(1,4),(2,3),(1,6),(2,5),(3,4)]:
                if m+a+b<6:continue
                if witness(w,a,b):n+=1
                else:skips+=1
    print('exact canonical G through 7, six odd full atoms',n,'PASS; prior census cases skipped',skips,flush=True)
    rng=random.Random(560921);n=0
    while n<300:
        m=rng.randrange(2,34);w=tuple(rng.randrange(4) for _ in range(m))
        if not iseven(w):continue
        a=rng.randrange(1,14);b=rng.randrange(1,14)
        if (a+b)%2!=1 or m+a+b<6:continue
        if witness(w,a,b):n+=1
    print('seeded arbitrary G and odd full atom',n,'PASS',flush=True)
    n=0
    for m in range(11,42,2):
        for a,b in [(1,2),(1,4),(2,3)]:
            for q in range(1,m,2):
                # Alternation with two straight edges, one in each matching.
                z=[i%2 for i in range(2*m)]
                for i in range(1,q+1):z[i]^=1
                w=tuple(2*z[2*i]+z[2*i+1] for i in range(m))
                if iseven(w) and witness(w,a,b):n+=1
    print('near-full odd G stress',n,'PASS',flush=True)
    n=0
    for m in range(3,30,2):
        for a,b in [(1,2),(1,4),(2,3),(7,8)]:
            assert witness((0,)*m,a,b);n+=1
    print('rank-zero odd G explicit paths',n,'PASS',flush=True)

if __name__=='__main__':main()
