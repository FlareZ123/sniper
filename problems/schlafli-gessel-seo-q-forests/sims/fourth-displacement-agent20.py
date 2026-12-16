#!/usr/bin/env python3
"""Exact fourth-order rational identity and local path cancellation diagnostics.
Uses SymPy and third-displacement-agent20.py in the same directory.
The manuscript's generic identity and injections prove unbounded indices.
"""
import importlib.util
from pathlib import Path
from itertools import product, combinations
from collections import defaultdict, Counter
from time import perf_counter
import sympy as S

q,a,z,s=S.symbols('q a z s')
r=q-1

def Q(P,j):return S.prod((P/q**i-1)/(q**(i+1)-1) for i in range(j))
def br(P):return (P-1)/(q-1)
def elem(start,length,n,k):return sum((-1)**(k-j)*S.binomial(n-j,k-j).expand(func=True)*start**j*q**(j*(j-1)//2)*Q(length,j) for j in range(k+1))
def ratio(j):return S.prod((z/q**i-1)/(a*q**(i+1)-1) for i in range(j))
def direct(k):return sum(a**j*q**(j*(j-1)//2)*(a*z/q**h)**(j-h)*ratio(j)*Q(a*q**j,h)*Q(z/q**j,h)*q**(h*(h-1)//2)*S.prod(q**i-1 for i in range(1,h+1))*Q(a*q**j,j-h)*elem(a*q**j,z/q**j,s-j,k-j) for j in range(k+1) for h in range(j+1))
def candidate(k):return sum((a*z)**j*q**(-j*(j+1)//2)*Q(z,j)*elem(a*a*z,z/q**j,s-j,k-j) for j in range(k+1))

def verify_identity():
    R=r*a*a*z/q*br(a*z/q)*br(z)*br(z/q)/br(a*q)
    U=a*z
    X=U/q**2*br(U/q**2);Y=U/q**2*br(z/q**2);W=U/q**2*br(U/q)
    X2=U**2/q**5*Q(U/q**2,2);Y2=U**2/q**5*Q(z/q**2,2);W2=U**2/q**5*Q(U/q,2)
    A=U**2/q**3-1
    C1=X+Y-W
    C2=X2+Y2-W2-C1*A+X*Y-W*(X+Y)+W**2
    E1=elem(a*a*z,z/q**2,s-2,1)
    E2=elem(a*a*z,z/q**2,s-2,2)
    R2=r**2*a**4*z**2/q*Q(U/q**2,2)*S.prod(br(z/q**j) for j in range(4))/(br(a*q)*br(a*q**2))
    chi=U**2/q**6*br(q**4)-U/q**4*br(q**2)-1
    special2=r*(q+1)*U**4/q**7*Q(z,2)
    special3=r*(q+1)*(q**2+q+1)*U**5/q**12*Q(z,3)
    D=24*q**64*S.prod(a*q**j-1 for j in range(1,5))*S.prod(q**j-1 for j in range(1,5))**4
    Dfac=S.factor(D)
    diff=direct(4)-candidate(4)-special2*(E1-chi)-special3-R*(E2+E1*C1+C2)-R2
    total=S.Poly(0,q,a,z,s)
    terms=S.Add.make_args(S.expand_mul(diff,deep=False))
    for term in terms:total+=S.Poly(S.cancel(Dfac*term),q,a,z,s)
    assert total.is_zero
    print('PASS generic fourth-order identity:',len(terms),'rational terms',flush=True)
    # Generic local scalar identities, including boundary h=1 by specialization.
    P=S.symbols('P') # q^h
    c=P/q*br(P);b=P**2/q**3*Q(P,2);A=P**2/q-1
    chi=P**2/q**4*br(q**4)-P/q**3*br(q**2)-1
    assert S.cancel(c+A-chi-P/q**3*br(P/q))==0
    assert S.cancel(c*(c+A-chi)-b-P**2/q**4*Q(P,2))==0
    assert S.expand(q*(1+q+2*q**2+q**3+q**4)-(1+q)*(1+q+q**2))==q**5+q**4+q**3-q**2-q-1
    print('PASS generic local scalar identities',flush=True)


def path(x,y,steps):
    p=[(x,y)]
    for d in steps:x+=1;y+=d;p.append((x,y))
    return tuple(p)

def disjoint(F):
    seen=set()
    for p in F:
        if seen.intersection(p):return False
        seen.update(p)
    return True

def init(p):
    L=0
    for (_,y),(_,z) in zip(p,p[1:]):
        if z-y!=1:break
        L+=1
    return L

def verify_long4():
    prior=[()]+[path(0,y,ss) for y in range(1,7) for ss in product((1,2),repeat=4)]
    later2=[()]+[path(2,0,ss) for ss in product((1,2),repeat=2)]
    later3=[()]+[path(3,0,(d,)) for d in (1,2)]
    groups=defaultdict(set);count=0
    for ss in product((1,2),repeat=3):
        w=sum(ss)
        if w<5:continue
        old=((0,0),(4,4));other=path(1,0,ss)
        for A,C,D in product(prior,later2,later3):
            if not disjoint((A,old,other,C,D)):continue
            assert not A or A[-1][1]>w
            assert not C or C[-1][1]<4
            p=((0,0),)+path(2,2,(w-4,2)) # (1,2) for 5; (2,2) for 6
            h=((1,0),(3,2),(4,4))
            newC=C
            if C and C[1][1]==2:
                assert C[-1][1]==3
                newC=path(2,0,(1,2))
            assert disjoint((A,p,h,newC,D)),(ss,A,C,D)
            groups[(A,p,h,newC,D)].add((ss,C));count+=1
    assert all(len(v)<=6 for v in groups.values())
    print('PASS long4 local patterns:',count,'negative families,',len(groups),'images, max preimages',max(map(len,groups.values())),flush=True)

# Import the independent ordinary-path family enumerator from the previous band.
spec=importlib.util.spec_from_file_location('third',Path(__file__).with_name('third-displacement-agent20.py'))
third=importlib.util.module_from_spec(spec);spec.loader.exec_module(third)
families=third.families

def residual(I,J,H,assign,p=None):
    cols=(I,J);inds=[tuple(i for i in range(len(H)) if i==p or assign[i]!=a) for a in range(2)]
    F=[families(tuple(H[i] for i in inds[a]),tuple(cols[a][i] for i in inds[a])) for a in range(2)]
    return inds,F

def verify_denominators():
    ct=Counter()
    for n in range(1,4):
        lists=list(combinations(range(6),n))
        for I,J in product(lists,repeat=2):
            M=tuple(min(i,j) for i,j in zip(I,J));ass=tuple(0 if i<=j else 1 for i,j in zip(I,J))
            inds,F=residual(I,J,M,ass)
            minpairs=list(product(*F))
            for p,m in enumerate(M):
                h=m-1
                if h<1:continue
                a=ass[p];b=1-a;bp=inds[b].index(p)
                # Every special length-two sorted family either has its exact
                # unblocked inverse or a retained neighbor with a first unit step.
                expected=set()
                for pair in minpairs:
                    P=pair[b][bp]
                    if init(P)<2:continue
                    if h in M:
                        j=M.index(h);side=1-ass[j];pos=inds[side].index(j)
                        Q=pair[side][pos]
                        assert init(Q)>=1
                        ct['blocked']+=1
                    else:
                        H=list(M);H[p]=h
                        ip=tuple(i for i in range(n) if i==p or ass[i]!=a).index(p)
                        G=[list(x) for x in pair]
                        pivot=path(-h,0,(2,)+(1,)*(h-1))
                        G[a].insert(ip,pivot);G[b][bp]=((-h,0),)+P[2:]
                        assert all(disjoint(x) for x in G)
                        expected.add(tuple(tuple(x) for x in G));ct['unblocked']+=1
                if h in M:continue
                H=list(M);H[p]=h;inds1,F1=residual(I,J,H,ass,p)
                ap=inds1[a].index(p);bp1=inds1[b].index(p)
                found=set();shift_images=set();long3_images=defaultdict(set)
                for pair in product(*F1):
                    P=pair[a][ap];Q=pair[b][bp1];l,j=init(P),init(Q)
                    if l==j==0:
                        found.add(pair)
                        G=[list(x) for x in pair];del G[a][ap]
                        G[b][bp1]=((-m,0),(-h,1))+Q[1:]
                        assert tuple(tuple(x) for x in G) in minpairs
                        ct['00']+=1
                    elif l==1 and j==0:
                        G=[list(x) for x in pair];G[a][ap]=(P[0],(-h+1,2))+P[2:]
                        assert all(disjoint(x) for x in G)
                        im=tuple(tuple(x) for x in G);assert im not in shift_images
                        shift_images.add(im);ct['10']+=1
                    elif l<=1 and j==1:
                        G=[list(x) for x in pair];del G[a][ap]
                        G[b][bp1]=((-m,0),(-h,1),(-h+1,2))+Q[2:]
                        im=tuple(tuple(x) for x in G);assert im in minpairs
                        assert l not in long3_images[im];long3_images[im].add(l)
                        ct['01' if l==0 else '11']+=1
                assert found==expected
                assert shift_images<=found
                assert all(len(x)<=2 for x in long3_images.values())
    print('PASS denominator mappings:',dict(ct),flush=True)

if __name__=='__main__':
    verify_identity();verify_long4();verify_denominators()
