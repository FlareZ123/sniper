#!/usr/bin/env python3
"""One-saving sharp chronological cores and exact affine residual constraints, n=9 or 10."""
from itertools import permutations, combinations
from collections import Counter
from pathlib import Path
import sys
import os
N=int(os.environ.get('A17_BASE_N','9'))
assert N in (9,10)
M=N*(N-1)//2

def xor(xs):
    z=0
    for x in xs:z^=x
    return z

def dot(x,y):return (x&y).bit_count()&1

def rank(xs):return len(basis(xs))

def basis(xs):
    b={}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in b:x^=b[h]
            else:b[h]=x;break
    return b

def nullspace(xs,n):
    b=basis(xs);out=[]
    for j in range(n):
        if j in b:continue
        x=1<<j
        for h,v in sorted(b.items()):
            if dot(v,x):x^=1<<h
        assert all(not dot(v,x) for v in b.values())
        out.append(x)
    return out

def matvec(A,x):return xor(a for i,a in enumerate(A) if x>>i&1)

def ebit(i,j):
    if i>j:i,j=j,i
    return j*(j-1)//2+i

def graph(word,flags):
    n=len(word);pa=list(range(n+1));edges=[]
    def root(i):
        while pa[i]!=i:i=pa[i]
        return i
    def join(i,j):pa[root(i)]=root(j)
    for v in range(max(word)+1):
        a,b,c=[i for i,x in enumerate(word) if x==v]
        u,w,t=[flags[i] for i in (a,b,c)]
        es=[(a+u,b+1-w),(b+w,c+1-t),(c+t,a+1-u)]
        for i,j in es:join(i,j)
        edges.append(es)
    path=root(0);assert root(n)==path
    roots=[path]+sorted(set(root(i) for i in range(n+1))-{path})
    comp=[roots.index(root(i)) for i in range(n+1)]
    inc=[[comp[i] for i,j in es] for es in edges]
    return comp,inc,len(roots)-1

def comps(total,k):
    if k==1:yield (total,);return
    for x in range(total+1):
        for t in comps(total-x,k-1):yield (x,)+t

def patterns():
    stats=Counter()
    for m in (1,2):
        for word in sorted(set(permutations(tuple(i for i in range(m) for _ in range(3))))):
            if word[0]!=0:continue
            for bits in range(1<<(3*m)):
                flags=tuple(bits>>i&1 for i in range(3*m));c,inc,cycles=graph(word,flags)
                if cycles!=m+1 or any(len(set(a))!=3 for a in inc):continue
                stats[m,'cores']+=1
                for js in combinations(range(1,cycles+1),3-m):
                    gaps=[i for i,x in enumerate(c) if x==0 or x in js]
                    for lens in comps(N-m,len(gaps)):
                        lengths=dict(zip(gaps,lens));w=[];f=[];v=m
                        for i in range(3*m+1):
                            for _ in range(lengths.get(i,0)):
                                w.extend([v]*3);f.extend([1,0,1]);v+=1
                            if i<3*m:w.append(word[i]);f.append(flags[i])
                        assert v==N and len(w)==3*N
                        stats[m,'expanded']+=1
                        yield tuple(w),tuple(f),m
    print('pattern enumeration',dict(stats),file=sys.stderr)
    assert stats=={(1,'cores'):1,(1,'expanded'):165,(2,'cores'):6,(2,'expanded'):2832}

def data(word,flags):
    n=len(word);p=[[i for i,w in enumerate(word) if w==v] for v in range(N)]
    P=[sum(1<<i for i in s) for s in p]
    E=[(1<<a)^(1<<b) for a,b,c in p]+[(1<<b)^(1<<c) for a,b,c in p]
    A=[flags[i]<<i for i in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            if word[i]==word[j]:
                b=int(i==p[word[i]][0] and j==p[word[i]][2])
            else:b=int(word[i]<word[j]) # base code 0: larger block label points to smaller
            if b:A[i]|=1<<j;A[j]|=1<<i
    AE=[matvec(A,e) for e in E]
    er=rank(sum(dot(e,a)<<i for i,e in enumerate(E)) for a in AE)
    if er!=N-1 or rank(AE)!=N+1:return None
    K=nullspace(AE,n)
    px=[sum(dot(q,x)<<i for i,q in enumerate(P)) for x in K]
    equations=[]
    for i,x in enumerate(K):
        for j in range(i,len(K)):
            y=K[j];u,v=px[i],px[j]
            coeff=(u&v)<<M
            for a in range(N):
                for b in range(a+1,N):
                    if ((u>>a&1)&(v>>b&1))^((u>>b&1)&(v>>a&1)):coeff|=1<<ebit(a,b)
            equations.append((coeff,dot(matvec(A,x),y)))
    return A,P,E,K,equations

def eliminate(eqs):
    b={}
    for a,c in eqs:
        while a:
            h=a.bit_length()-1
            if h in b:a^=b[h][0];c^=b[h][1]
            else:b[h]=(a,c);break
        if not a and c:return None
    # Base-only rows; use fully reduced form for canonical deduplication.
    for h in sorted(b):
        if h>=M:break
        a,c=b[h]
        for j in list(b):
            if j>h and b[j][0]>>h&1:
                b[j]=(b[j][0]^a,b[j][1]^c)
    return tuple(b[h] for h in sorted(b,reverse=True) if h<M)

def build(A,P,code,t):
    B=list(A)
    for i in range(N):
        if t>>i&1:
            for k in range(3*N):
                if P[i]>>k&1:B[k]^=P[i]
        for j in range(i+1,N):
            if code>>ebit(i,j)&1:
                for k in range(3*N):
                    if P[i]>>k&1:B[k]^=P[j]
                    if P[j]>>k&1:B[k]^=P[i]
    return B

def verify(word,flags,code):
    A,P,E,K,eqs=data(word,flags)
    for t in range(1<<N):
        z=code|(t<<M)
        if all(dot(a,z)==b for a,b in eqs):
            B=build(A,P,code,t)
            assert rank(B)==N+3
            assert any(B[i]>>i&1 for i in range(3*N)), 'nonalternating needed'
            positions=[[i for i,v in enumerate(word) if v==a] for a in range(N)]
            for i in range(3*N):
                for j in range(i+1,3*N):
                    a,b=word[i],word[j]
                    if a==b:
                        backward=(i==positions[a][0] and j==positions[a][2])^(t>>a&1)
                    else:
                        backward=(a<b)^(code>>ebit(a,b)&1)
                    assert (B[i]>>j&1)==backward==(B[j]>>i&1)
                assert (B[i]>>i&1)==(flags[i]^(t>>word[i]&1))
            return t,B
    raise ValueError('no local orientation completion')

def main():
    if len(sys.argv)>1 and sys.argv[1]=='verify':
        assert N==9
        results=Path(sys.argv[2] if len(sys.argv)>2 else 'nine17_results.txt')
        positive=[]
        for line in results.read_text().splitlines():
            v=line.split()
            if v[0]!='YES':continue
            _,code,i,x,w,f,p,*_=v
            t,B=verify(tuple(map(int,w)),tuple(map(int,f)),int(x))
            # The positive labelled code must equal the stated relabelling.
            p=list(map(int,p));assert sorted(p)==list(range(N))
            y=0
            for a in range(N):
                for b in range(a+1,N):
                    y|=(((int(code)>>ebit(p[a],p[b]))&1)^(p[a]>p[b]))<<ebit(a,b)
            assert y==int(x)
            positive.append(int(code))
            print(code,'t',t,'rank',rank(B),'diagonal',sum(((b>>i)&1)<<i for i,b in enumerate(B)))
        assert positive==[51560056100]
        return
    out=Path(sys.argv[1] if len(sys.argv)>1 else 'nine17_constraints.txt');d={};stats=Counter()
    for w,f,m in patterns():
        z=data(w,f)
        if z is None:continue
        stats[m,'rank']+=1
        eq=eliminate(z[-1])
        if eq is None:continue
        stats[m,'consistent']+=1
        d.setdefault(eq,(w,f,m))
    print('rank-filtered',dict(stats),'unique affine systems',len(d),'ranks',dict(Counter(len(x) for x in d)),file=sys.stderr)
    if N==9:
        assert stats=={(1,'rank'):156,(1,'consistent'):156,(2,'rank'):536,(2,'consistent'):536}
        assert len(d)==162 and Counter(len(x) for x in d)=={21:49,20:78,19:35}
    else:
        assert stats=={(1,'rank'):210,(1,'consistent'):210,(2,'rank'):666,(2,'consistent'):666}
        assert len(d)==221 and Counter(len(x) for x in d)=={28:60,27:105,26:56}
    with out.open('w') as F:
        for i,(eq,(w,f,m)) in enumerate(d.items()):
            print(i,m,''.join(map(str,w)),''.join(map(str,f)),len(eq),*(a|(b<<M) for a,b in eq),file=F)
if __name__=='__main__':main()
