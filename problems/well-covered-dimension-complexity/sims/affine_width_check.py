#!/usr/bin/env python3
"""Exact affine-basis DP for well-covering systems on arbitrary cut trees."""
from fractions import Fraction
from random import Random
from itertools import combinations

def bits(mask):
    while mask:
        x=mask&-mask; mask^=x; yield x.bit_length()-1

class Basis:
    def __init__(self,n,p=0):
        self.n=n; self.p=p; self.piv={}; self.points=[]
    def add(self,x):
        v={i:1 if self.p else Fraction(1) for i in bits(x|(1<<self.n))}
        p=self.p
        while v:
            j=min(v); c=v[j]
            if j not in self.piv:
                inv=pow(c,-1,p) if p else 1/c
                self.piv[j]={k:(y*inv%p if p else y*inv) for k,y in v.items()}
                self.points.append(x); return True
            for k,y in self.piv[j].items():
                z=v.get(k,0)-c*y
                if p: z%=p
                if z:v[k]=z
                elif k in v:del v[k]
        return False
    def extend(self,pts):
        for x in pts:self.add(x)
    def __len__(self):return len(self.points)

def prod(a,b):
    a0=a.points[0]; b0=b.points[0]
    yield from (x|b0 for x in a.points)
    yield from (a0|y for y in b.points[1:])

def add_state(D,state,pts,n,p):
    if state not in D:D[state]=Basis(n,p)
    D[state].extend(pts)

def neighborhood(A,x):
    out=0
    for i in bits(x):out|=A[i]
    return out

def signatures(A,X,Y):
    D={0}
    for i in bits(X):
        r=A[i]&Y
        D|={s|r for s in D}
    return D

def cut_basis(A,T,p=0):
    n=len(A); V=(1<<n)-1
    def visit(t):
        if isinstance(t,int):
            X=1<<t; Y=V^X; D={}
            add_state(D,(A[t]&Y,0),[X],n,p)
            if A[t]&Y:add_state(D,(0,X),[0],n,p)
            return X,D
        L,D1=visit(t[0]); R,D2=visit(t[1]); assert not L&R
        X=L|R; Y=V^X; D={}
        ps1={a for a,_ in D1}; ps2={a for a,_ in D2}
        for q in signatures(A,Y,X):
            for s in ps1:
                for t in ps2:
                    q1=(q|t)&L; q2=(q|s)&R
                    if (s,q1) not in D1 or (t,q2) not in D2:continue
                    add_state(D,((s|t)&Y,q),prod(D1[s,q1],D2[t,q2]),n,p)
        return X,D
    if not n:return [0]
    X,D=visit(T);assert X==V
    return D[0,0].points

def expression_basis(expr,n,p=0):
    def visit(e):
        op=e[0]; D={}
        if op=='v':
            _,v,i=e; b=1<<i
            add_state(D,(b,0),[1<<v],n,p)
            add_state(D,(0,b),[0],n,p)
        elif op=='u':
            for (s1,u1),a in visit(e[1]).items():
                for (s2,u2),b in visit(e[2]).items():
                    add_state(D,(s1|s2,u1|u2),prod(a,b),n,p)
        elif op=='j':
            _,sub,i,j=e; a,b=1<<i,1<<j
            assert i!=j
            for (s,u),base in visit(sub).items():
                if s&a and s&b:continue
                if s&a:u&=~b
                if s&b:u&=~a
                add_state(D,(s,u),base.points,n,p)
        elif op=='r':
            _,sub,i,j=e; a,b=1<<i,1<<j
            def move(m):return (m&~a)|b if m&a else m
            for (s,u),base in visit(sub).items():
                add_state(D,(move(s),move(u)),base.points,n,p)
        else:raise ValueError(op)
        return D
    B=Basis(n,p)
    for (s,u),b in visit(expr).items():
        if not u:B.extend(b.points)
    return B.points

def graph_of_expression(expr,n):
    A=[0]*n
    def visit(e):
        if e[0]=='v':return {e[1]:e[2]}
        if e[0]=='u':return visit(e[1])|visit(e[2])
        labs=visit(e[1]);i,j=e[2:]
        if e[0]=='j':
            for v in labs:
                if labs[v]==i:
                    for w in labs:
                        if labs[w]==j:A[v]|=1<<w;A[w]|=1<<v
        else:
            for v in labs:
                if labs[v]==i:labs[v]=j
        return labs
    assert len(visit(expr))==n
    return A

def brute_mis(A):
    V=(1<<len(A))-1
    for S in range(V+1):
        N=neighborhood(A,S)
        if not N&S and N|S==V:yield S

def random_tree(xs,rng):
    if len(xs)==1:return xs[0]
    k=rng.randrange(1,len(xs))
    return random_tree(xs[:k],rng),random_tree(xs[k:],rng)

def random_expr(xs,k,rng):
    if len(xs)==1:e=('v',xs[0],rng.randrange(k))
    else:
        s=rng.randrange(1,len(xs))
        e=('u',random_expr(xs[:s],k,rng),random_expr(xs[s:],k,rng))
    for _ in range(rng.randrange(4)):
        i,j=rng.sample(range(k),2)
        e=(rng.choice(['j','r']),e,i,j)
    return e

def verify(A,ps,field):
    B=Basis(len(A),field); B.extend(ps)
    assert len(B)==len(ps)
    for x in ps:
        N=neighborhood(A,x);assert not N&x and N|x==(1<<len(A))-1
    for x in brute_mis(A):assert not B.add(x)

def run():
    rng=Random(181126);counts=[0,0]
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for e in range(1<<len(E)):
            A=[0]*n
            for j in bits(e):
                a,b=E[j];A[a]|=1<<b;A[b]|=1<<a
            xs=list(range(n));rng.shuffle(xs);T=random_tree(xs,rng)
            for p in (0,2,3):verify(A,cut_basis(A,T,p),p)
            counts[0]+=1
    for _ in range(500):
        n=rng.randrange(1,13);k=rng.randrange(2,5)
        xs=list(range(n));rng.shuffle(xs);E=random_expr(xs,k,rng)
        A=graph_of_expression(E,n);T=random_tree(xs,rng)
        for p in (0,2,3,5):
            verify(A,expression_basis(E,n,p),p)
            verify(A,cut_basis(A,T,p),p)
        counts[1]+=1
    print('PASS cut-tree labelled graphs and dual random expression tests:',counts,flush=True)

if __name__=='__main__':run()
