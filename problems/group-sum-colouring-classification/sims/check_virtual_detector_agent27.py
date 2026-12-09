#!/usr/bin/env python3
"""Exact diagnostics for virtual nowhere-zero detector gadgets.
No external dependencies. All arithmetic is integer or Fraction.
"""
from fractions import Fraction as F
from itertools import product
from math import prod

class Group:
    def __init__(self, moduli):
        self.mods=moduli
        self.el=list(product(*(range(d) for d in moduli)))
        self.h=len(self.el); self.zero=self.el[0]; self.nz=self.el[1:]
    def add(self,*xs):
        return tuple(sum(x[i] for x in xs)%d for i,d in enumerate(self.mods))
    def mul(self,c,x):return tuple(c*a%d for a,d in zip(x,self.mods))
    def conv(self,a,b):
        out={x:F(0) for x in self.el}
        for x,y in product(self.el,repeat=2):out[self.add(x,y)]+=a[x]*b[y]
        return out

def local_checks(H):
    h=H.h;Q=h-1; checks=0
    for a,q in product(H.nz,H.el):
        direct=int(H.add(a,q)!=a)
        two=sum(H.add(a,q)!=H.add(a,b) and H.add(a,b)!=b for b in H.nz)
        assert direct+two==Q;checks+=1
    # Literal path with optional direct or two-edge pendant at midpoint.
    # Collapse the two-edge pendant's final label only by explicit sum.
    for a,b in product(H.nz,repeat=2):
        base=H.add(a,b)
        for U,V in product(H.el,repeat=2):
            value=F(int(base!=U and base!=V))
            for c in H.nz:
                W=H.add(base,c)
                if W==U or W==V:continue
                direct=int(W!=c)
                two=sum(W!=H.add(c,d) and H.add(c,d)!=d for d in H.nz)
                value+=F(direct+two,Q)
            assert value-(h-2)==int(U==V);checks+=1
    delta={x:F(int(x==H.zero)) for x in H.el}
    T={x:F(int(x!=H.zero)) for x in H.el}
    power=delta
    for r in range(7):
        beta=(F(1,Q**r)-(-1)**r)/h
        alpha=(-1)**r+beta
        inv={x:alpha*delta[x]+beta*T[x] for x in H.el}
        assert H.conv(power,inv)==delta;checks+=1
        power=H.conv(power,T)
    return checks

def circuit(P):
    c=1; gates=[]
    for bit in bin(P)[3:]:
        gates.append((c,c,2*c));c*=2
        if bit=='1':gates.append((c,1,c+1));c+=1
    assert c==P and len(gates)<=2*(P.bit_length()-1)
    # Occurrence graph: each gate is (input leaf, input leaf, output center).
    groups={};A=[]
    for j,(a,b,c) in enumerate(gates):
        u,v,w=3*j,3*j+1,3*j+2
        groups.setdefault(a,[]).append(u);groups.setdefault(b,[]).append(v)
        groups.setdefault(c,[]).insert(0,w);A.extend([(u,w),(v,w)])
    zero=3*len(gates);groups[P].append(zero)
    E=[]
    for vs in groups.values():E.extend(zip(vs,vs[1:]))
    assert len(E)==2*len(gates)
    degA=[0]*(zero+1);degE=[0]*(zero+1)
    for u,v in A:degA[u]+=1;degA[v]+=1
    for u,v in E:degE[u]+=1;degE[v]+=1
    assert max(a+b+(b>0) for a,b in zip(degA,degE))<=4
    return gates,groups,A,E

def circuit_checks(H):
    checks=0
    for P in range(2,10):
        gates,groups,_,_=circuit(P)
        keys=list(groups);idx={v:i for i,v in enumerate(keys)}
        inputs={a for a,b,c in gates}|{b for a,b,c in gates}
        direct=0
        for zs in product(H.el,repeat=len(keys)):
            if zs[idx[P]]!=H.zero or any(zs[idx[c]]==H.zero for c in inputs):continue
            if all(H.add(zs[idx[a]],zs[idx[b]])==zs[idx[c]] for a,b,c in gates):direct+=1
        predicted=sum(H.mul(P,x)==H.zero and all(H.mul(c,x)!=H.zero for c in inputs) for x in H.el)
        assert direct==predicted;checks+=1
    return checks

def literal_count(H,n,edges):
    ans=0
    for labels in product(H.nz,repeat=len(edges)):
        w=[H.zero]*n
        for (u,v),a in zip(edges,labels):w[u]=H.add(w[u],a);w[v]=H.add(w[v],a)
        if all(w[u]!=w[v] for u,v in edges):ans+=1
    return ans

# Build literal graph branches for one F edge; fresh vertices per stub.
def stub(n,edges,v,kind):
    if kind==0:return n,edges[:]
    if kind==1:return n+1,edges+[(v,n)]
    if kind==2:return n+2,edges+[(v,n),(n,n+1)]
    raise ValueError(kind)

def literal_one_equality(H):
    Q=H.h-1;h=H.h
    # Base A is a 2-edge star, equality F joins its leaves 0 and 1.
    # Z counts nonzero equal leaf labels, hence Q exactly.
    base=[(0,2),(1,2)];branches=[]
    for kind in (0,1,2):
        n,e=stub(4,base+[(0,3),(1,3)],3,kind)
        branches.append((F(1) if kind==0 else F(1,Q),n,e))
    for i,j in product((1,2),repeat=2):
        n,e=stub(3,base,0,i);n,e=stub(n,e,1,j)
        branches.append((F(-(h-2),Q*Q),n,e))
    coeff={0:F(-(h-2),Q),1:F(1,Q*Q),2:F(1,Q*Q)}
    value=F(0);count=0
    for (c,n,e),i,j in product(branches,(0,1,2),(0,1,2)):
        if not c*coeff[i]*coeff[j]:continue
        nn,ee=stub(n,e,0,i);nn,ee=stub(nn,ee,1,j)
        value+=c*coeff[i]*coeff[j]*literal_count(H,nn,ee);count+=1
    assert value==Q,(H.mods,value,Q)
    return count

if __name__=='__main__':
    groups=[(2,),(3,),(4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2),(9,),(3,3),(12,),(6,2)]
    a=b=0
    for mods in groups:
        H=Group(mods);a+=local_checks(H)
        if H.h<=9:b+=circuit_checks(H)
    c=sum(literal_one_equality(Group(m)) for m in ((2,),(3,),(4,),(2,2)))
    for P in range(2,10001):circuit(P)
    print(f'PASS {a} local gadget/convolution checks, {b} direct addition-circuit counts, {c} literal graph branches, 9999 size/degree checks')
