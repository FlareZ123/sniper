#!/usr/bin/env python3
"""Exact rank-layer and Hall checks for four finite-field matrix graphs.

No third-party packages. Prime q only in this finite diagnostic; the theorem
uses arbitrary prime powers. Hermitian q^2 arithmetic uses an irreducible
quadratic over F_q. All possible middle-layer pairs are searched, not sampled.
"""
from itertools import product


class Field:
    def __init__(self, q, quadratic=False):
        self.q = q
        self.size = q*q if quadratic else q
        self.ext = quadratic
        self.nr = next((a for a in range(1, q) if pow(a, (q-1)//2, q) == q-1), 0) if q > 2 else 1
        self.add = [[self._add(a,b) for b in range(self.size)] for a in range(self.size)]
        self.mul = [[self._mul(a,b) for b in range(self.size)] for a in range(self.size)]
        self.neg = [next(b for b in range(self.size) if self.add[a][b] == 0) for a in range(self.size)]
        self.inv = [0]+[next(b for b in range(1,self.size) if self.mul[a][b] == 1) for a in range(1,self.size)]
        self.conj = [self.power(a,q) if quadratic else a for a in range(self.size)]

    def _add(self,a,b):
        q=self.q
        return (a%q+b%q)%q+q*((a//q+b//q)%q)

    def _mul(self,a,b):
        q=self.q
        a0,a1,b0,b1=a%q,a//q,b%q,b//q
        if self.ext and q==2:  # theta^2 = theta + 1
            return (a0*b0+a1*b1)%q+q*((a0*b1+a1*b0+a1*b1)%q)
        return (a0*b0+self.nr*a1*b1)%q+q*((a0*b1+a1*b0)%q)

    def power(self,a,n):
        b=1
        while n:
            if n&1:b=self.mul[b][a]
            a=self.mul[a][a]; n//=2
        return b

    def minus(self,A,X):
        return tuple(self.add[a][self.neg[x]] for a,x in zip(A,X))

    def rank(self,A,r,s):
        M=[list(A[i*s:(i+1)*s]) for i in range(r)]
        add,mul,neg,inv=self.add,self.mul,self.neg,self.inv
        k=0
        for j in range(s):
            i=next((i for i in range(k,r) if M[i][j]),None)
            if i is None:continue
            M[k],M[i]=M[i],M[k]
            v=inv[M[k][j]]
            M[k]=[mul[v][x] for x in M[k]]
            for i in range(k+1,r):
                c=neg[M[i][j]]
                if c:M[i]=[add[x][mul[c][y]] for x,y in zip(M[i],M[k])]
            k+=1
            if k==r:break
        return k


def projective(F,r):
    for i in range(r):
        for tail in product(range(F.size),repeat=r-i-1):
            yield (0,)*i+(1,)+tail


def neighbors(kind,F,r,s):
    if kind=='bilinear':
        return [tuple(F.mul[a][b] for a in u for b in v) for u in projective(F,r)
                for v in product(range(F.size),repeat=s) if any(v)]
    if kind in ('hermitian','symmetric'):
        return [tuple(F.mul[c][F.mul[a][F.conj[b]]] for a in u for b in u)
                for u in projective(F,r) for c in range(1,F.q)]
    # Wedge u,v. Each support plane generated with u projective; deduplicate.
    return sorted({tuple(F.add[F.mul[a][d]][F.neg[F.mul[c][b]]] for a,c in zip(u,v) for b,d in zip(u,v))
                   for u in projective(F,r) for v in product(range(F.size),repeat=r)
                   if any(v) } - {(0,)*(r*r)})


def gaussian2(q,n):
    return (q**n-1)*(q**(n-1)-1)//((q*q-1)*(q-1)) if n>=2 else 0


def expected(kind,q,r,s,d,disc=1):
    if kind=='bilinear':
        return ((q**r-1)*(q**s-1)//(q-1), (q**d-1)*q**(d-1)//(q-1), (q**r-q**d)*(q**s-q**d)//(q-1))
    if kind=='hermitian':
        return ((q**(2*r)-1)//(q+1), q**(d-1)*(q**d-(-1)**d)//(q+1), (q**(2*r)-q**(2*d))//(q+1))
    if kind=='symmetric':
        sign=1 if pow(((-1)**(d//2)*disc)%q,(q-1)//2,q)==1 else -1
        G=q**(d-1)-(sign*q**(d//2-1) if d%2==0 else 0)
        return q**r-1,G,q**r-q**d
    return ((q-1)*gaussian2(q,r), q**(2*d-2)*(q**(2*d)-1)//(q*q-1), (q-1)*q**(4*d)*gaussian2(q,r-2*d))


def perfect(edges):
    match={}
    def aug(i,seen):
        for j in edges[i]:
            if j in seen:continue
            seen.add(j)
            if j not in match or aug(match[j],seen):
                match[j]=i;return True
        return False
    return all(aug(i,set()) for i in sorted(range(len(edges)),key=lambda i:len(edges[i])))


def check(kind,q,r,s,disc=1):
    F=Field(q,kind=='hermitian'); S=neighbors(kind,F,r,s)
    assert len(S)==len(set(S)); unit=2 if kind=='alternating' else 1
    assert all(F.rank(X,r,s)==unit for X in S)
    cases=pairs=0
    for d in range(1,min(r,s)//unit+1):
        B=[0]*(r*s)
        if unit==1:
            for i in range(d):B[i*s+i]=disc if i==d-1 else 1
        else:
            for i in range(d):B[(2*i)*s+2*i+1]=1;B[(2*i+1)*s+2*i]=F.neg[1]
        layers={-1:[],0:[],1:[]}
        for X in S:
            R=F.minus(B,X); rank=F.rank(R,r,s)
            assert rank%unit==0
            layers[rank//unit-d].append((X,R))
        V,G,P=expected(kind,q,r,s,d,disc)
        assert (len(S),len(layers[-1]),len(layers[1]))==(V,G,P),(kind,q,r,s,d,tuple(map(len,layers.values())),(V,G,P))
        mid=layers[0]
        edges=[[j for j,(Z,_) in enumerate(mid) if F.rank(F.minus(R,Z),r,s)==unit*(d-1)] for X,R in mid]
        assert perfect(edges),(kind,q,r,s,d,'middle Hall')
        pairs+=len(mid)**2
        # Plus matching is Z=-X, since rank(B-X-(-X))=rank(B).
        plus={X for X,R in layers[1]}
        for X,R in layers[1]:
            negX=tuple(F.neg[a] for a in X)
            assert negX in plus and F.rank(F.minus(R,negX),r,s)==unit*d
        cases+=1
    print(kind,q,r,s,'disc',disc,'degree',len(S),'distance cases',cases,'literal middle pairs',pairs,flush=True)
    return cases,pairs


if __name__=='__main__':
    configs=[('bilinear',q,r,s) for q,r,s in [(2,1,1),(2,2,3),(2,3,4),(2,4,4),(3,1,3),(3,2,2),(3,2,3),(5,2,2)]]
    configs += [('alternating',q,r,r) for q,r in [(2,2),(2,3),(2,4),(2,5),(3,2),(3,3),(3,4),(5,3)]]
    configs += [('hermitian',q,r,r) for q,r in [(2,1),(2,2),(2,3),(2,4),(3,1),(3,2),(3,3),(5,2)]]
    configs += [('symmetric',q,r,r,disc) for q,r in [(3,1),(3,2),(3,3),(3,4),(5,2),(5,3)] for disc in (1,Field(q).nr)]
    total=[0,0]
    for config in configs:
        a,b=check(*config);total[0]+=a;total[1]+=b
    print('PASS:',len(configs),'graphs,',total[0],'distance cases,',total[1],'literal middle-pair rank tests')
