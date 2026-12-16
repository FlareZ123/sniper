#!/usr/bin/env python3
"""Finite diagnostics for the uniform proof in ovoid-and-affine-halfspin-agent38.md.
No external packages. The triality equations are the ten bilinear/quadratic
relations of Brouwer--Van Maldeghem, Strongly Regular Graphs, Lemma 3.3.2.
The q=2 checks are exhaustive for the fixed nonsingular displacement; q=3
checks the full outer degree on a deterministic selection of fibres and all
inner degree counts on selected edges. The proof does not depend on these tests.
"""
from itertools import product
import random


def add(a,b,q): return tuple((x+y)%q for x,y in zip(a,b))
def sub(a,b,q): return tuple((x-y)%q for x,y in zip(a,b))
def dot(a,b,q): return sum(x*y for x,y in zip(a,b))%q

def Q(a,q): return dot(a[:4],a[4:][::-1],q)
def B(a,b,q): return (Q(add(a,b,q),q)-Q(a,q)-Q(b,q))%q

def bilins(x,y,q):
    a,b,c,d,e,f,g,h=x
    A,B,C,D,E,F,G,H=y
    return tuple(v%q for v in (
        a*H+b*B+c*C+d*D,
        a*G-b*A-f*D+e*C,
        a*F+g*D-c*A-e*B,
        a*E-g*C+f*B-d*A,
        h*D-b*F+c*G-e*H,
        h*C+b*E-f*H-d*G,
        h*B-g*H-c*E+d*F,
        h*A+g*G+f*F+e*E,
    ))

def rref(rows,q,n=8):
    a=[list(r) for r in rows]
    piv=[]
    for i in range(n):
        p=next((k for k in range(len(piv),len(a)) if a[k][i]%q),None)
        if p is None: continue
        j=len(piv); a[p],a[j]=a[j],a[p]
        v=pow(a[j][i]%q,-1,q);a[j]=[x*v%q for x in a[j]]
        for k,r in enumerate(a):
            if k!=j and r[i]%q:
                c=r[i]%q;a[k]=[(x-c*y)%q for x,y in zip(r,a[j])]
        piv.append(i)
    return [tuple(r) for r in a[:len(piv)]],piv

def nullspace(rows,q,n=8):
    a,p=rref(rows,q,n)
    out=[]
    for j in range(n):
        if j in p: continue
        x=[0]*n;x[j]=1
        for k,i in enumerate(p):x[i]=-a[k][j]%q
        out.append(tuple(x))
    return out

def span(basis,q):
    return {tuple(sum(a*b for a,b in zip(cs,col))%q for col in zip(*basis)) for cs in product(range(q),repeat=len(basis))}

def normalize(x,q):
    c=next((a for a in x if a),None)
    if c is None: return x
    u=pow(c,-1,q);return tuple(a*u%q for a in x)

def perfect(left,right,neighbors):
    """Deterministic augmenting paths; verifies every endpoint and edge."""
    matched={}
    for a in left:
        seen=set()
        def visit(u):
            for v in neighbors[u]:
                if v in seen:continue
                seen.add(v)
                if v not in matched or visit(matched[v]):
                    matched[v]=u;return True
            return False
        assert visit(a)
    assert set(matched)==set(right) and set(matched.values())==set(left)
    assert all(v in neighbors[u] for v,u in matched.items())
    return {u:v for v,u in matched.items()}

def halfspin(q):
    Z=(0,)*8; E=[tuple(int(i==j) for i in range(8)) for j in range(8)]
    w=add(E[0],E[7],q);assert Q(w,q)==1
    Y=[x for x in product(range(q),repeat=8) if x!=Z and Q(x,q)==0]
    dirs=sorted(set(normalize(y,q) for y in Y)); W={}; bases={}
    for y in dirs:
        rows=list(zip(*(bilins(x,y,q) for x in E)))
        basis=nullspace(rows,q);assert len(basis)==4
        W[y]=span(basis,q);bases[y]=basis
        assert len(W[y])==q**4 and all(Q(x,q)==0 and not any(bilins(x,y,q)) for x in W[y])
    sel=dirs if q==2 else random.Random(38).sample(dirs,12)
    G={}
    for y in sel:
        outs=[]
        for z in dirs:
            if z==y or B(y,z,q):continue
            I=W[y]&W[z]
            assert len(I)==q*q
            if all(B(w,i,q)==0 for i in I):outs.append(z)
        assert len(outs)==q*(q*q+q+1)
        G[y]=outs
    if q==2:
        matching=perfect(dirs,dirs,G)
        pairs=list(matching.items())
    else:
        pairs=[(y,z) for y in sel for z in G[y][:2]]
    checked=0
    for y,z in pairs:
        for c in range(1,q):
            zz=tuple(c*a%q for a in z)
            delta=normalize(sub(y,zz,q),q)
            assert (W[y]&W[z]) <= W[delta]
            D={x:[v for v in sorted(W[z]) if sub(sub(x,w,q),v,q) in W[delta]] for x in sorted(W[y])}
            assert all(len(vs)==q*q for vs in D.values())
            assert all(sum(v in vs for vs in D.values())==q*q for v in W[z])
            M=perfect(sorted(W[y]),sorted(W[z]),D)
            for x,v in M.items():
                assert Q(sub(sub(x,w,q),v,q),q)==0
                assert not any(bilins(sub(sub(x,w,q),v,q),sub(y,zz,q),q))
            checked+=len(M)
    print('halfspin',q,'directions',len(dirs),'outer rows',len(sel),'inner matched edges',checked)

class F:
    def __init__(self,m,poly):self.q=1<<m;self.poly=poly
    def mul(self,a,b):
        c=0
        while b:
            if b&1:c^=a
            b>>=1;a<<=1
            if a&self.q:a^=self.poly
        return c
    def power(self,a,n):
        r=1
        while n:
            if n&1:r=self.mul(r,a)
            a=self.mul(a,a);n>>=1
        return r
    def scale(self,a,v):return tuple(self.mul(a,b) for b in v)
    def plus(self,u,v):return tuple(a^b for a,b in zip(u,v))
    def B(self,u,v):return self.mul(u[0],v[3])^self.mul(u[3],v[0])^self.mul(u[1],v[2])^self.mul(u[2],v[1])
    def norm(self,v):
        a=next((a for a in v if a),0)
        return self.scale(self.power(a,self.q-2),v) if a else v

def ovoid(m,poly):
    f=F(m,poly);q=f.q;theta=1<<((m+1)//2)
    O={(0,0,0,1)}
    for a,b in product(range(q),repeat=2):
        O.add((1,a,b,f.mul(a,b)^f.power(a,theta+2)^f.power(b,theta)))
    assert len(O)==q*q+1 and all(f.B(a,b)!=0 for a in O for b in O if a!=b)
    S={f.scale(c,a) for a in O for c in range(1,q)}
    t=(0,0,1,0);assert t not in S
    H=[x for x in S if f.B(x,t)==0]
    assert len(H)==(q+1)*(q-1)
    D={x:[y for y in H if f.plus(t,f.plus(x,y)) in S] for x in H}
    assert all(len(vs)==q for vs in D.values())
    perfect(H,H,D)
    print('ovoid',q,'tangent vertices',len(H),'degree',q)

if __name__=='__main__':
    for m,poly in [(1,3),(3,11),(5,37)]:ovoid(m,poly)
    for q in (2,3):halfspin(q)
