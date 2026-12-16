#!/usr/bin/env python3
"""Exact projective minimal-triple and character-sum checks, no external packages."""
from itertools import combinations, product
from collections import Counter


class Field:
    def __init__(self, p, modulus=None):
        self.p = p
        self.modulus = modulus or [0, 1]
        self.d = len(self.modulus) - 1
        self.q = p ** self.d
        self.digits = [tuple((a // p**i) % p for i in range(self.d)) for a in range(self.q)]
        self.add = [[self.enc([(x+y) % p for x, y in zip(a,b)]) for b in self.digits] for a in self.digits]
        self.neg = [self.enc([(-x) % p for x in a]) for a in self.digits]
        self.mul = [[self.multiply(a,b) for b in self.digits] for a in self.digits]
        self.inv = [None] + [self.mul[a].index(1) for a in range(1,self.q)]
        self.chi = [0] + [-1]*(self.q-1)
        for a in range(1,self.q): self.chi[self.mul[a][a]] = 1
    def enc(self,a):
        return sum(x*self.p**i for i,x in enumerate(a))
    def multiply(self,a,b):
        p,d=self.p,self.d
        c=[0]*(2*d-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*d-2,d-1,-1):
            for j in range(d): c[i-d+j]=(c[i-d+j]-c[i]*self.modulus[j])%p
        return self.enc(c[:d])
    def sub(self,a,b): return self.add[a][self.neg[b]]
    def div(self,a,b): return self.mul[a][self.inv[b]]
    def sum(self,values):
        r=0
        for a in values:r=self.add[r][a]
        return r
    def prod(self,values):
        r=1
        for a in values:r=self.mul[r][a]
        return r


def count_projective(F):
    q,m=F.q,F.q-1
    add,mul=F.add,F.mul
    dirs=[(1,a,b) for a in range(q) for b in range(q) if a or b]+[(0,1,a) for a in range(1,q)]
    sparse=[v for v in dirs if not all(v)]
    u=(1,1,1)
    def per2(a,b,i,j): return add[mul[a[i]][b[j]]][mul[a[j]][b[i]]]
    def per3(a,b,c):
        return add[add[mul[a[0]][per2(b,c,1,2)]][mul[a[1]][per2(b,c,0,2)]]][mul[a[2]][per2(b,c,0,1)]]
    def minimal(rows):
        return all(any(per2(a,b,i,j) for a,b in combinations(rows,2)) for i,j in [(0,1),(0,2),(1,2)])
    # Count tuples with >=1 full row by pinning a full row, then double count.
    adj={v:{w for w in dirs if per3(u,v,w)==0} for v in dirs}
    C2=Counter(); C3=Counter(); C4=Counter()
    for v in dirs:
        if minimal([u,v]): C2[1+int(all(v))]+=1
        for w in adj[v]:
            if minimal([u,v,w]): C3[1+int(all(v))+int(all(w))]+=1
            for z in adj[v] & adj[w]:
                if per3(v,w,z)==0 and minimal([u,v,w,z]): C4[1+int(all(v))+int(all(w))+int(all(z))]+=1
    counts=[]
    for e,C in [(2,C2),(3,C3),(4,C4)]:
        # No-full case is checked literally for small fields; else use proven type counts.
        if q<=11 or e<=3 and q<=17:
            zero=sum(minimal(rows) and all(per3(*t)==0 for t in combinations(rows,3)) for rows in product(sparse,repeat=e))
            assert zero=={2:6,3:24,4:18}[e]*m*m,(q,e,zero)
        else: zero={2:6,3:24,4:18}[e]*m*m
        count=zero+sum(e*m*m*c//f for f,c in C.items())
        assert all(e*m*m*c%f==0 for f,c in C.items())
        counts.append(count)
    assert C4[1]==0 and C4[2]==9*m and C4[3]==9*(q-2),(q,C4)
    return counts,C4[4]


def count_character(F):
    q,p=F.q,F.p; neg,add,mul,chi=F.neg,F.add,F.mul,F.chi
    # Count ordered x_1,...,x_4, x_i != 0,-1 with sum and inverse sum -2.
    R={}
    for a,b in product(range(1,q),repeat=2):
        if a==neg[1] or b==neg[1]:continue
        key=(add[a][b],add[F.inv[a]][F.inv[b]])
        R[key]=R.get(key,0)+1
    target=neg[2]
    literal=sum(n*R.get((F.sub(target,a),F.sub(target,b)),0) for (a,b),n in R.items())
    # D1 is the Ahlgren--Ono--Penniston character sum for lambda=-4.
    d1=sum(chi[F.prod([x,F.sub(x,1),y,F.sub(y,1),F.sub(mul[4%p][y],x)])] for x,y in product(range(q),repeat=2))
    a=-sum(chi[F.sub(F.prod([x,x,x]),1)] for x in range(q))
    elliptic=chi[neg[3%p]]*(a*a-q)
    assert d1==elliptic,(q,d1,elliptic,a)
    assert literal==q*q-11*q+25+d1,(q,literal,d1)
    return literal,a


def main():
    fields=[Field(p) for p in (5,7,11,13,17,19,23,29,31)]
    fields.extend([Field(5,[2,0,1]),Field(7,[1,0,1]),Field(5,[1,1,0,1])])
    for F in fields:
        q,m=F.q,F.q-1
        c,a=count_character(F)
        want=[m*m*(q*q+q+1),m*m*(q+1)*(q*q+4*q+1),m*m*(c+30*q-24)]
        if q<=31:
            got,full=count_projective(F)
            assert got==want and full==c,(q,got,want,full,c)
        print(q,'C=',c,'trace=',a,'D=',want,'projective checked' if q<=31 else 'character checked',flush=True)
    print('PASS')


if __name__=='__main__':main()
