"""Independent exact checks for Agent42's packing Property o extensions.
Run: python3 packing_extensions42.py [max_k_for_literal_check]
Standard library only. Integer/fraction arithmetic, no search assumptions.
"""
from fractions import Fraction as Q
from itertools import permutations, combinations
from math import comb, factorial, prod
import sys


def moments(k):
    return [Q(2**j, factorial(j))*prod(Q(k-j+1+2*i, k+1+i)
            for i in range(j)) for j in range(k+1)]


def mass(k):
    a = moments(k)
    t = [sum((-1)**(j-h)*comb(j,h)*a[j] for j in range(h,k+1))
         for h in range(k+1)]
    assert sum(t)==1 and min(t)>=0
    for r in range(k+1):
        assert a[r]==sum(comb(h,r)*t[h] for h in range(r,k+1))
        assert sum(t[r:])<=a[r]<=Q(2**r,factorial(r))
    return a,t


def direct_moments(k):
    out=[Q(0) for _ in range(k+1)]
    for mask in range(1<<k):
        retained=[-1]+[i for i in range(k) if mask>>i&1]+[k]
        gaps=[b-a-1 for a,b in zip(retained,retained[1:])]
        h=sum(gaps)
        out[h]+=Q(factorial(k)*prod(comb(2*r,r) for r in gaps),factorial(k+h))
    return out


def gains(k):
    M=k-4; q=(k-1)//3; p=[1]; G=H=0
    for _ in range(q):
        G+=(M+1)*sum(c*factorial(M-j) for j,c in enumerate(p))
        H-=sum(j*c*factorial(M-j) for j,c in enumerate(p))
        b=[0]*(len(p)+2)
        for i,c in enumerate(p):
            for j,d in enumerate((1,-3,1)):
                b[i+j]+=c*d
        p=b
    return G,H


def insert(p,x,i):
    return p[:i]+(x,)+p[i:]


def projection(p,S):
    return tuple(x for x in p if x in S)


def clash(p,q):
    return projection(p,set(q))!=projection(q,set(p))


def place(rho,block,s):
    return rho[:s]+block+rho[s:]


def place_two(rho,block,s,z,u):
    assert s!=u
    out=[]
    for i in range(len(rho)+1):
        if i==s: out.extend(block)
        if i==u: out.append(z)
        if i<len(rho):out.append(rho[i])
    return tuple(out)


def add_group(projected,common,petal,edges):
    """Use distinct slots of the common anchor order for the common petal."""
    common=set(common)
    assert len({projection(p,common) for p in projected})==1
    assert len(projected)<=len(common)+1
    for col,p in enumerate(projected):
        anchors=[i for i,x in enumerate(p) if x in common]
        pos=anchors[col] if col<len(anchors) else len(p)
        edges.append(insert(p,petal,pos))


def triple_regions(k,extended=True):
    n=k-1; A=set(range(n)); z=n; petal=k; used=set(); edges=[]; extra=0
    for t in range(n//3):
        B=tuple(range(3*t,3*t+3)); a,b,c=B; C=A-set(B)
        forbidden={(u,v) for j in range(t) for u,v in combinations(range(3*j,3*j+3),2)}
        for rho in permutations(C):
            hits=[i+1 for i,(u,v) in enumerate(zip(rho,rho[1:])) if (u,v) in forbidden]
            if not hits: slots=range(len(rho)+1)
            elif extended and len(hits)==1:slots=hits;extra+=1
            else:continue
            for s in slots:
                center=place(rho,B,s)
                R={insert(tuple(x for x in center if x!=i),i,j) for i in B for j in range(n)}
                assert len(R)==3*n-4 and not used&R
                used|=R
                before=len(edges)
                for u in range(len(rho)+1):
                    if u==s:continue
                    P=[place_two(rho,tuple(x for x in B if x!=i),s,z,u) for i in B]
                    add_group(P,C|{z},petal,edges);petal+=1
                for blocks in [((b,z,c),(z,a,c),(z,a,b)),((b,c,z),(a,c,z),(a,z,b))]:
                    P=[place(rho,p,s) for p in blocks]
                    add_group(P,C|{z},petal,edges);petal+=1
                assert len(edges)-before==len(R)+1
    for p in permutations(A):
        if p not in used:edges.append(p+(petal,));petal+=1
    return edges,extra


# Four-line local template.  The label 4 is the extra anchor z here.
LINES=((1,2,3),(0,3,2),(1,0,3),(0,1,2))
GROUPS=(
    ((4,1,2,3),(4,0,3,2),(4,1,0,3),(4,0,1,2)),
    ((1,4,2,3),(0,4,3,2),(1,0,4,3),(0,1,4,2)),
    ((1,2,3,4),(0,3,2,4),(1,0,3,4),(0,1,2,4)),
)
RELABEL=(2,3,1,0)


def local_quad():
    R={insert(p,i,j) for i,p in enumerate(LINES) for j in range(4)}
    assert len(R)==10
    R2={tuple(RELABEL[x] for x in p) for p in R}
    assert not R&R2
    for g in GROUPS:
        for i,p in enumerate(g):
            assert tuple(x for x in p if x!=4)==LINES[i]
    for a,b in combinations(GROUPS,2):
        assert all(clash(p,q) for p in a for q in b)
    return R,R2


def quadruple_regions(k):
    assert k>=7
    n=k-1; A=set(range(n)); z=n; petal=k; used=set(); edges=[]
    B=(0,1,2,3); C=A-set(B)
    for lab in [B,RELABEL]:
        lines=[tuple(lab[x] for x in p) for p in LINES]
        groups=[[tuple(z if x==4 else lab[x] for x in p) for p in g] for g in GROUPS]
        for rho in permutations(C):
            for s in range(len(rho)+1):
                R={insert(place(rho,p,s),i,j) for i,p in zip(lab,lines) for j in range(n)}
                assert len(R)==4*n-6 and not R&used
                used|=R;before=len(edges)
                for u in range(len(rho)+1):
                    if u==s:continue
                    P=[place_two(rho,p,s,z,u) for p in lines]
                    add_group(P,C|{z},petal,edges);petal+=1
                for g in groups:
                    P=[place(rho,p,s) for p in g]
                    add_group(P,C|{z},petal,edges);petal+=1
                assert len(edges)-before==len(R)+2
    for p in permutations(A):
        if p not in used:edges.append(p+(petal,));petal+=1
    return edges


def check_packing(k,edges):
    # Each edge has one private/group petal and k-1 core vertices.
    # Compare literal directed orders on core and, for shared petals, their slots.
    E=[]; supports=set()
    for p in edges:
        assert len(p)==len(set(p))==k
        petals=[x for x in p if x>=k];assert len(petals)==1
        x=petals[0];core=[v for v in p if v<k]
        support=(sum(1<<v for v in core),x)
        assert support not in supports;supports.add(support)
        fwd=sum(1<<(u*k+v) for u,v in combinations(core,2))
        rev=sum(1<<(v*k+u) for u,v in combinations(core,2))
        before=sum(1<<v for v in p[:p.index(x)])
        after=sum(1<<v for v in p[p.index(x)+1:])
        E.append((fwd,rev,x,before,after))
    for i,(f,r,x,b,a) in enumerate(E):
        for f2,r2,y,b2,a2 in E[:i]:
            assert f&r2 or (x==y and (b&a2 or a&b2))
    return len(E)*(len(E)-1)//2


def main():
    max_k=int(sys.argv[1]) if len(sys.argv)>1 else 8
    for k in range(2,81):
        a,t=mass(k)
        if k<=12:assert a==direct_moments(k)
        if k<=8: print('moments',k,'bounds',[int(factorial(k)*sum(t[r:])) for r in range(1,k+1)])
    assert len(local_quad()[0])==10
    for k in range(5,max_k+1):
        G,H=gains(k)
        E,extra=triple_regions(k)
        assert extra==H and len(E)==factorial(k-1)+G+H
        print('triple',k,'G',G,'H',H,'edges',len(E),'pairs',check_packing(k,E),flush=True)
        if k>=7:
            E=quadruple_regions(k)
            assert len(E)==factorial(k-1)+4*factorial(k-4)
            print('quad',k,'edges',len(E),'pairs',check_packing(k,E),flush=True)
    print('PASS: exact moments, both replacement constructions, literal pair incompatibility')

if __name__=='__main__':main()
