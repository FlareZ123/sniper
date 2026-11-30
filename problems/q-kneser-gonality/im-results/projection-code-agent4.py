#!/usr/bin/env python3
"""Exact certificates for six 4-space centers in dimension 12."""
from fractions import Fraction

class Field:
    def __init__(self, p, m, poly):
        self.p, self.m, self.Q = p, m, p**m
        Q = self.Q
        digits = [tuple((a//p**i)%p for i in range(m)) for a in range(Q)]
        self.sub = [[sum(((x-y)%p)*p**i for i,(x,y) in enumerate(zip(a,b)))
                     for b in digits] for a in digits]
        self.mul = []
        for a in digits:
            row=[]
            for b in digits:
                c=[0]*(2*m-1)
                for i,x in enumerate(a):
                    for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%p
                for i in range(2*m-2,m-1,-1):
                    for j,x in enumerate(poly): c[i-m+j]=(c[i-m+j]-c[i]*x)%p
                row.append(sum(c[i]*p**i for i in range(m)))
            self.mul.append(row)
        # Every nonzero element has an inverse: verifies that the quotient is a field.
        self.inv=[0]+[self.mul[a].index(1) for a in range(1,Q)]
    def power(self,a,n):
        ans=1
        while n:
            if n&1: ans=self.mul[ans][a]
            a=self.mul[a][a]; n//=2
        return ans

BASE=[(1,0,0),(0,1,0),(0,0,1),(1,1,1)]
CASES=[(2,2,4,[1,1,0,0],[(1,14,15),(1,13,6)]),
       (3,3,4,[2,1,0,0],[(1,75,9),(1,35,51)]),
       (4,2,8,[1,1,0,1,1,0,0,0],[(1,231,10),(1,177,227)])]

def check(q,p,m,poly,last):
    F=Field(p,m,poly); Q=F.Q; mul,sub,inv=F.mul,F.sub,F.inv
    assert Q==q**4
    subfield={a for a in range(Q) if F.power(a,q)==a}; assert len(subfield)==q
    G=BASE+last; assert len(set(G))==6
    points=[(1,a,b) for a in range(Q) for b in range(Q)] + [(0,1,a) for a in range(Q)]+[(0,0,1)]
    def det(x,y):
        # Negative of det of homogeneous representatives (1,x), (1,y), infinity=(0,1).
        if x==Q: return 1 if y!=Q else 0
        if y==Q: return p-1
        return sub[x][y]
    for P in points:
        i=next(i for i in range(3) if P[i]); j,k=[x for x in range(3) if x!=i]
        slopes=[]
        for v in G:
            a=sub[v[j]][mul[P[j]][v[i]]]; b=sub[v[k]][mul[P[k]][v[i]]]
            if a or b:
                t=mul[b][inv[a]] if a else Q
                if t not in slopes: slopes.append(t)
        assert len(slopes)>=4, (q,P,slopes)
        if len(slopes)>q+1: continue
        a,b,c=slopes[:3]; cb=det(c,b); ca=det(c,a)
        assert any(mul[mul[det(t,a)][cb]][inv[mul[det(t,b)][ca]]] not in subfield
                   for t in slopes[3:]), (q,P,slopes)
    print(f'q={q}: all {len(points)} quotient kernels pass')

if __name__=='__main__':
    for args in CASES: check(*args)
    q=5; Q=q**4
    bound=Fraction((Q*Q+Q+1)*Q*(Q*Q-1),q*(q*q-1))*Fraction((q+1)*Q-q,Q*Q)**6
    simple=Fraction((q+1)**6,q**7)*Fraction(q*q,q*q-1)*Fraction(Q,Q-1)
    assert bound<simple<1
    print('q=5 bound:',float(bound),'uniform envelope:',float(simple))
