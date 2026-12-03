#!/usr/bin/env python3
"""Exact replay of shared CRT/derangement permanent encodings.
No external dependencies. Large constructions are checked by integer identities;
small weighted/unweighted boards are checked by an independent subset DP.
"""
from math import factorial, gcd, isqrt
from random import Random
from itertools import product


def derangements(r):
    a=1
    for j in range(1,r+1):
        a=j*a+(-1)**j
    return a


def per(A,mod=None):
    n=len(A)
    assert all(len(row)==n for row in A)
    dp={0:1}
    for row in A:
        nxt={}
        for mask,c in dp.items():
            for j,x in enumerate(row):
                if x and not (mask>>j&1):
                    new=mask|(1<<j)
                    v=nxt.get(new,0)+c*x
                    nxt[new]=v if mod is None else v%mod
        dp=nxt
    return dp.get((1<<n)-1,0)


def cof(A,j):
    return per([row[:j]+row[j+1:] for row in A])


def split_row(A,i,h):
    """Split nonnegative weighted row into h+1 binary rows, h new columns."""
    row=A[i]
    assert all(0<=x<1<<h for x in row)
    n=len(row)
    extra=[[0]*n+[int(l<=j+1) for j in range(1,h+1)] for l in range(1,h+2)]
    for l in range(2,h+2):
        extra[l-1][:n]=[(x>>(l-2))&1 for x in row]
    return [r+[0]*h for r in A[:i]]+extra+[r+[0]*h for r in A[i+1:]]


def pair_data(k,r):
    D=derangements(r); E=D+derangements(r-1)
    sig=r*E-(r+1)*D
    assert abs(sig)==1
    M=factorial(k);W=(k+2)*M+2;A0=(r+1)*W
    center=A0*(D+E)
    lo=min(center,center+sig*W);hi=max(center,center+sig*W)
    L=lo+(1-lo)%M
    q=[L+i*M for i in range(k)]
    assert q[-1]+1<=hi and q[0]>=D
    def repr_(v):
        t=(v-center)*sig
        assert 0<=t<=W
        a=A0+r*t;b=A0-(r+1)*t
        assert a>=0 and b>=0 and a*E+b*D==v
        return a,b
    return q,[repr_(v) for v in q],[repr_(v+1) for v in q],((2*r+1)*W).bit_length()


def crt(q,m,c):
    P=1
    for v in q:P*=v
    assert P>=m
    b=[v+1 for v in q];T=sum(b)
    w=[b_i*(P//v) for b_i,v in zip(b,q)]
    c0=(c-T*P)%m
    x=[c0*pow(w_i,-1,v)%v for v,w_i in zip(q,w)]
    num=sum(x_i*w_i for x_i,w_i in zip(x,w))-c0
    assert num%P==0 and 0<=num//P<T
    x0=T-num//P
    assert (x0*P+sum(x_i*w_i for x_i,w_i in zip(x,w)))%m==c%m
    return [x0]+x, [P]+w


def core(r,pairs,second):
    """Literal weighted rectangular core, column 0 is shared surplus."""
    k=len(pairs);n=k*(r+2)
    A=[[0]*(n+1) for _ in range(n)]
    z=[];split=[]
    for i,((a,b),(c,d)) in enumerate(zip(pairs,second)):
        off=i*(r+2);cols=off+1
        for j in range(r):
            for l in range(r): A[off+j][cols+l]=int(j!=l)
            A[off+j][cols+r]=1
        bot=off+r;last=bot+1
        A[bot][cols]=a;A[bot][cols+r]=b;A[bot][0]=1
        A[last][cols]=c;A[last][cols+r]=d;A[last][cols+r+1]=1
        z.append(cols+r+1);split.extend([bot,last])
    return A,[0]+z,split


def add_tree(A,roots,tree):
    """tree=[(parent index, weight)], root index 0. Return groups of columns."""
    groups=[]
    for root in roots:
        ids=[root]
        for parent,weight in tree:
            j=len(A[0]) if A else 1
            for row in A:row.append(0)
            new=[0]*(j+1);new[j]=1;new[ids[parent]]=weight
            A.append(new);ids.append(j)
        groups.append(ids)
    return groups


def scalar_plan(m,d):
    """Concrete integer parameter choice: near stated asymptotic upper bound."""
    H=(m-1).bit_length()
    if d>=H:return None
    ell=(H+1).bit_length()
    U=max(isqrt(d*H)+1,(H+ell*ell-1)//(ell*ell))
    r=4
    while derangements(r).bit_length()<=U:r+=1
    D=derangements(r);k=1;P=D
    while P<m:k+=1;P*=D
    return k,r


def direct_toy(r,qs,tree,m,target):
    D=derangements(r);E=D+derangements(r-1)
    def repr_(v):
        for a in range(v//E+1):
            if (v-a*E)%D==0:return a,(v-a*E)//D
        raise AssertionError('toy q not representable')
    A,roots,rows=core(r,[repr_(v) for v in qs],[repr_(v+1) for v in qs])
    P=1
    for q in qs:P*=q
    weights=[P]+[(q+1)*P//q for q in qs]
    assert [cof(A,j) for j in roots]==weights
    groups=add_tree(A,roots,tree)
    beta=[1]
    for parent,w in tree:beta.append(beta[parent]*w)
    for root,grp in zip(weights,groups):assert [cof(A,j) for j in grp]==[root*b for b in beta]
    # Verify row splitting after basis construction, in reverse row order.
    for i in sorted(rows,reverse=True): A=split_row(A,i,max(A[i]).bit_length())
    for root,grp in zip(weights,groups):assert [cof(A,j) for j in grp]==[root*b for b in beta]
    xs=[crt(qs,m,c)[0] for c in target]
    row=[0]*len(A[0])
    for i,grp in enumerate(groups):
        for j,col in enumerate(grp):row[col]=xs[j][i]
    A.append(row)
    actual=sum(c*b for c,b in zip(target,beta))%m
    assert per(A,m)==actual
    A=split_row(A,len(A)-1,max(row).bit_length())
    assert per(A,m)==actual
    assert all(x in {0,1}|{w for _,w in tree} for row in A for x in row)
    return len(A)


def main():
    rng=Random(519237)
    split_checks=0
    for n in range(1,5):
        for h in range(1,5):
            for j in range(8):
                A=[[rng.randrange(4) for _ in range(n+1)] for _ in range(n)]
                i=rng.randrange(n);A[i]=[rng.randrange(1<<h) for _ in A[i]]
                B=split_row(A,i,h)
                for col in range(n+1):assert cof(A,col)==cof(B,col);split_checks+=1
    der_checks=0
    for r in range(2,9):
        A=[[int(i!=j) for j in range(r)]+[1] for i in range(r)]
        D=derangements(r);E=D+derangements(r-1)
        assert cof(A,r)==D and all(cof(A,j)==E for j in range(r));der_checks+=r+1
    pair_checks=0;crt_checks=0;plans=0
    for k in range(1,15):
        for r in range(2,12):
            q,pairs,second,h=pair_data(k,r)
            assert all(gcd(a,b)==1 for i,a in enumerate(q) for b in q[:i])
            assert all(max(a,b)<1<<h for a,b in pairs+second)
            P=1
            for v in q:P*=v
            for m in {2,3,7,12,P,max(2,P-1),rng.randrange(2,P+1)}:
                for _ in range(4):crt(q,m,rng.randrange(m));crt_checks+=1
            pair_checks+=1
    for H in [2,3,4,8,16,32,64,128,256,512,1024,4096,16384]:
        m=(1<<H)-1
        for d in [1,2,3,7,max(1,H//100),max(1,H//4),H,2*H]:
            plan=scalar_plan(m,d)
            if plan:
                k,r=plan;q,a,b,h=pair_data(k,r);P=1
                for v in q:P*=v
                assert P>=m
                for _ in range(2):crt(q,m,rng.randrange(m));crt_checks+=1
            plans+=1
    # Literal small boards use hand-sized representable coprime moduli.
    literal=[]
    for m in range(2,4):
        for c in range(m):literal.append(direct_toy(2,[3],[],m,[c]))
    for a,b in product(range(3),repeat=2):literal.append(direct_toy(2,[3],[(0,2)],3,[a,b]))
    for m in [4,5,6]:
        for c in range(m):literal.append(direct_toy(2,[2,3],[],m,[c]))
    literal.append(direct_toy(2,[2,3],[(0,2),(0,3)],6,[1,3,5]))
    print('PASS',f'split_cofactors={split_checks}',f'derangement_cofactors={der_checks}',
          f'pair_plans={pair_checks}',f'CRT_coordinates={crt_checks}',f'parameter_plans={plans}',
          f'literal_boards={len(literal)}',f'max_literal_size={max(literal)}')

if __name__=='__main__':main()
