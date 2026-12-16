#!/usr/bin/env python3
"""Exact diagnostics for rational-rank-three-agent139.md; Python stdlib only.
The theorem is proved in the manuscript; these are finite cross-checks, not
an exhaustive classification or a proof of the N-rational input promise.
"""
from fractions import Fraction as Q
from itertools import product
from random import Random
from collections import Counter

rng = Random(139)

def mul(A,B):
    return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*B)) for row in A)

def mat(a,d,f,b,e,c):
    return ((Q(a),Q(b),Q(c)),(Q(0),Q(d),Q(e)),(Q(0),Q(0),Q(f)))

I=mat(1,1,1,0,0,0)

def matrix(w,ms):
    p=I
    for a in w:p=mul(p,ms[a])
    return p

def value(w,ms,L,R):
    return mul(mul((L,),matrix(w,ms)),tuple((x,) for x in R))[0][0]

def power(A,n):
    p=I
    for _ in range(n):p=mul(p,A)
    return p

def coeffpq(X,V,Y,L,R,p,q):
    def f(i,j):return mul(mul((L,),mul(mul(power(X,i),V),power(Y,j))),tuple((x,) for x in R))[0][0]
    return f(p+1,q+1)-f(p+1,q)-f(p,q+1)+f(p,q)

def edge_min(v,t,ms,U):
    # all b_s,e_s nonnegative and commutative core
    z,zp=ms[v],ms[t]
    lin=[ms[s][0][2] - ms[s][0][1]*ms[s][1][2]/2 + z[0][1]*ms[s][1][2]+ms[s][0][1]*zp[1][2] for s in U]
    sq=[ms[s][0][1]*ms[s][1][2]/2 for s in U]
    # coordinate forward differences q*(2*n+1)+linear, mixed terms >=0
    lim=[]
    for q,l in zip(sq,lin):
        if q==0:
            if l<0:raise ValueError('unbounded')
            lim.append(0)
        else:
            n=0
            while q*(2*n+1)+l<0:n+=1
            lim.append(n)
    def cost(u):
        M=matrix(u,ms)
        return M[0][2]+z[0][1]*M[1][2]+M[0][1]*zp[1][2]+z[0][1]*zp[1][2]+zp[0][2]
    return min((cost(''.join(s*n for s,n in zip(U,ns))), ''.join(s*n for s,n in zip(U,ns))) for ns in product(*(range(k+1) for k in lim)))

def distances(Z,minima):
    d={(a,b): (min(Q(0),minima[a,b][0]) if a==b else minima[a,b][0]) for a in Z for b in Z}
    path={(a,b): ([a] if a==b and d[a,b]==0 else [a,b]) for a in Z for b in Z}
    for k in Z:
        for a in Z:
            for b in Z:
                new=d[a,k]+d[k,b]
                if new<d[a,b]:
                    d[a,b]=new;path[a,b]=path[a,k]+path[k,b][1:]
    if any(d[a,a]<0 for a in Z):raise ValueError('negative cycle')
    return d,path

def check_decomposition(w,ms,L,R,Z,minima,d,path):
    N=len(w)
    A=next((i for i,a in enumerate(w) if not ms[a][0][0]),N)
    F=max((i for i,a in enumerate(w) if not ms[a][2][2]),default=-1)
    if F>A:
        M=matrix(w,ms)
        qsum=Q(0)
        for i in range(A+1):
            for j in range(max(F,i+1),len(w)):
                if all(ms[a][1][1] for a in w[i+1:j]):
                    qsum+=ms[w[i]][0][1]*ms[w[j]][1][2]
        assert M[0][0]==M[2][2]==0 and M[0][2]==qsum
        assert value(w,ms,L,R)==L[0]*R[2]*qsum+L[0]*R[1]*M[0][1]+L[1]*R[2]*M[1][2]+L[1]*R[1]*M[1][1]
        return 0
    K=L[0]*R[2]
    if F==A:
        P,T=w[:A],w[A+1:]
        alpha=mul((L,),matrix(P,ms))[0][1]
        delta=mul(matrix(T,ms),tuple((x,) for x in R))[1][0]
        M=ms[w[A]]
        assert value(w,ms,L,R)==(L[0]*M[0][1]+alpha*M[1][1])*delta+(L[0]*M[0][2]+alpha*M[1][2])*R[2]
        return 1
    P,C,T=w[:F+1],w[F+1:A],w[A:]
    left=mul((L,),matrix(P,ms))[0]
    right=tuple(v[0] for v in mul(matrix(T,ms),tuple((x,) for x in R)))
    x,r=left[1]/L[0],left[2]/L[0]
    y,s=right[1]/R[2],right[0]/R[2]
    M=matrix(C,ms)
    assert value(w,ms,L,R)/K==r+s+x*y*M[1][1]+y*M[0][1]+x*M[1][2]+M[0][2]
    cuts=[i for i,a in enumerate(C) if not ms[a][1][1]]
    if not cuts:return 2
    us=[C[a+1:b] for a,b in zip([-1]+cuts,cuts+[len(C)])]
    zs=[C[i] for i in cuts]
    mats=[matrix(u,ms) for u in us]
    b0,e0,c0=mats[0][0][1],mats[0][1][2],mats[0][0][2]
    bm,em,cm=mats[-1][0][1],mats[-1][1][2],mats[-1][0][2]
    z0,zm=ms[zs[0]],ms[zs[-1]]
    R0=r+s+y*(zm[0][1]+bm)+x*(e0+z0[1][2])+c0+b0*z0[1][2]+z0[0][2]+cm+zm[0][1]*em
    edges=[]
    for i,(z,zp) in enumerate(zip(zs,zs[1:]),1):
        mm=mats[i]
        W=mm[0][2]+ms[z][0][1]*mm[1][2]+mm[0][1]*ms[zp][1][2]+ms[z][0][1]*ms[zp][1][2]+ms[zp][0][2]
        assert W>=minima[z,zp][0]
        edges.append(W+d[zs[0],z]-d[zs[0],zp])
        assert edges[-1]>=0
    boundary=R0+d[zs[0],zs[-1]]
    assert value(w,ms,L,R)/K==boundary+sum(edges)
    p=path[zs[0],zs[-1]]
    mid=p[0]+''.join(minima[z,zp][1]+zp for z,zp in zip(p,p[1:]))
    # The boundary remainder is not just formally normalized: it equals
    # the original series on a modified word having the same exterior data.
    assert value(P+us[0]+mid+us[-1]+T,ms,L,R)/K==boundary
    return 3

def cycle_check():
    # A finite labeled digraph, deterministic transitions per label.
    n=rng.randrange(1,9);A=5;weights=[[rng.randrange(6) for _ in range(3)] for _ in range(A)]
    T=[[rng.randrange(n) for _ in range(A)] for _ in range(n)]
    w=[rng.randrange(A) for _ in range(rng.randrange(150))]
    stack=[0];edges=[];cycles=Counter()
    for a in w:
        q=T[stack[-1]][a]
        if q in stack:
            k=stack.index(q);cyc=tuple(edges[k:]+[(stack[-1],a,q)])
            cycles[cyc]+=1;stack=stack[:k+1];edges=edges[:k]
        else:
            edges.append((stack[-1],a,q));stack.append(q)
    end=stack[-1]
    todo=set(cycles);base=edges[:];visited=set(stack)
    while todo:
        c=next((c for c in todo if any(e[0] in visited for e in c)),None)
        assert c is not None
        j=next(j for j,e in enumerate(c) if e[0] in visited)
        c0=c[j:]+c[:j]
        k=next((k for k,e in enumerate(base) if e[0]==c0[0][0]),len(base))
        if k==len(base):assert end==c0[0][0]
        base[k:k]=c0;visited.update(e[0] for e in c);todo.remove(c)
    for c in cycles:
        # independently pump each used type by 0--3 further traversals
        k=next((k for k,e in enumerate(base) if e[0]==c[0][0]),len(base))
        if k==len(base):assert end==c[0][0]
        base[k:k]=list(c)*rng.randrange(4)
    q=0
    for a,b,c in base:
        assert a==q and T[a][b]==c
        q=c
    assert q==end
    # Exact original decomposition of edge/letter count vectors.
    orig=Counter(w);out=Counter(e[1] for e in edges)
    for c,m in cycles.items():
        for e in c:out[e[1]]+=m
    assert orig==out

def main():
    mixed=0
    for _ in range(3000):
        r=lambda:rng.randrange(-4,5)
        X=mat(1,1,rng.randrange(2),r(),r(),r())
        Y=mat(rng.randrange(2),1,1,r(),r(),r())
        V=mat(*(rng.choice([-1,0,1]) for _ in range(3)),r(),r(),r())
        L=(Q(r()),Q(r()),Q(r()));R=(Q(r()),Q(r()),Q(r()))
        p,q=rng.randrange(1,6),rng.randrange(1,6)
        assert coeffpq(X,V,Y,L,R,p,q)==L[0]*R[2]*X[0][1]*V[1][1]*Y[1][2]
        mixed+=1
    counts=Counter();cases=0;negative=0
    for trial in range(300):
        U='ab';Z='xy';ms={}
        # Core b=e, signed c; all U square coefficients positive.
        for a in U:
            b=rng.randrange(1,4);ms[a]=mat(1,1,1,b,b,rng.randrange(-5,5))
        for a in Z:ms[a]=mat(1,0,1,rng.randrange(5),rng.randrange(5),rng.randrange(-5,9))
        # Explicit family with a negative edge and a zero total cycle.
        if trial==0:
            U='a';ms={'a':mat(1,1,1,1,1,-1),'x':mat(1,0,1,0,0,1),'y':mat(1,0,1,4,1,-1)}
        for a,(i,j,k) in zip('pqrst',[(0,1,1),(1,1,0),(0,0,0),(1,0,0),(0,1,0)]):
            ms[a]=mat(i,j,k,rng.randrange(5),rng.randrange(5),rng.randrange(-8,9))
        minima={(a,b):edge_min(a,b,ms,U) for a in Z for b in Z}
        try:d,path=distances(Z,minima)
        except ValueError:continue
        cases+=1;negative+=sum(m[0]<0 for m in minima.values())
        L=(Q(rng.randrange(1,4)),Q(rng.randrange(5)),Q(rng.randrange(-6,7)))
        R=(Q(rng.randrange(-6,7)),Q(rng.randrange(5)),Q(rng.randrange(1,4)))
        for _ in range(70):
            w=''.join(rng.choices(list(ms),k=rng.randrange(14)))
            counts[check_decomposition(w,ms,L,R,Z,minima,d,path)]+=1
        for _ in range(20):
            w='q'+''.join(rng.choices(U+Z,k=rng.randrange(1,20)))+'p'
            counts[check_decomposition(w,ms,L,R,Z,minima,d,path)]+=1
    for _ in range(5000):cycle_check()
    print('mixed-coefficient identities:',mixed)
    print('no-negative-cycle signed models:',cases,'negative individual edge minima:',negative)
    print('word decomposition checks by boundary case (0=F>A,1=F=A,2=no reset,3=reset):',dict(counts))
    print('cycle-erasure reconstructions: 5000; all assertions passed')

if __name__=='__main__':main()
