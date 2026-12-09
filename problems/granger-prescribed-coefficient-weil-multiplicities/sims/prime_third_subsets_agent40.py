#!/usr/bin/env python3
"""Exact endpoint and partial-target checks; pure Python standard library."""
from itertools import product
from collections import defaultdict
from math import factorial


def inv(a,p): return pow(a%p,-1,p)
def eta(a,p): return 0 if a%p==0 else (1 if pow(a%p,(p-1)//2,p)==1 else -1)
def hist_rational(H): return len(set(H[1:]))==1

def check_endpoint(p):
    groups=defaultdict(list)
    moment_map={}
    for a,s in product(range(1,p),range(p)):
        H=tuple(sum((a*x**3+s*x)%p==z for x in range(p)) for z in range(p))
        w=s**3*inv(a,p)%p
        expected=('w',w) if s else (('mono',pow(a,(p-1)//3,p)) if p%3==1 else ('mono',0))
        groups[H].append(expected)
        if p==7 or s:
            d=2 if p==7 else 4
            coeff=[sum(H[x]*pow(x,j,p) for x in range(p))*inv(factorial(j),p)%p for j in range(1,d+3)]
            assert all(c==0 for c in coeff[:d-1]) and coeff[d-1]
            c,e=coeff[d-1],coeff[d+1]
            if p==7:
                assert c== -a*a*inv(2,p)%p
                assert e*inv(c,p)%p == (a*a+4*w)*inv(12,p)%p
            else:
                assert c== -4*a**3*s*inv(24,p)%p
                assert e*inv(c,p)%p == w*inv(8,p)%p
        moment_map.setdefault(expected,H)
        assert moment_map[expected]==H
    assert all(len(set(g))==1 for g in groups.values())
    assert len(groups)==len(moment_map)
    # group each character with its depressed cubic spectral class, with the
    # monomial +/-sqrt(-p) added to both corresponding quadratic groups when p=3 mod 4.
    chars=defaultdict(list)
    for a,b,c in product(range(p),repeat=3):
        if a:
            s=(c-b*b*inv(3*a,p))%p
            if s: chars[('w',s**3*inv(a,p)%p)].append((a,b,c))
            elif p%3==1: chars[('mono',pow(a,(p-1)//3,p))].append((a,b,c))
            elif p%4==3:
                for sign in (-1,1): chars[('quad',sign)].append((a,b,c))
            else: chars[('mono',0)].append((a,b,c))
        elif b: chars[('quad',eta(b,p))].append((a,b,c))
    valid={mask:{key:True for key in product(range(p),repeat=len(mask))} for mask in ((0,1,2),(0,2),(1,2),(2,))}
    for group,C in chars.items():
        marg={mask:defaultdict(lambda:[0]*p) for mask in valid}
        for u,t,h in product(range(p),repeat=3):
            v=(u*u-2*t)%p; z=(u**3-3*u*t+3*h)%p
            H=[0]*p
            for a,b,c in C: H[-(a*z+b*v+c*u)%p]+=1
            for mask,M in marg.items():
                k=tuple((u,t,h)[i] for i in mask); A=M[k]
                for j in range(p): A[j]+=H[j]
        for mask,M in marg.items():
            for k,H in M.items(): valid[mask][k] &= hist_rational(H)
        if group[0]=='w':
            w=group[1]
            for u,h in product(range(p),repeat=2):
                D=(u**3*inv(4,p)+3*h)%p
                H=[0]*p
                for s in range(1,p): H[-(u*s+s**3*D*inv(w,p))%p]+=p
                assert len({x-y for x,y in zip(H,marg[(0,2)][(u,h)])})==1
            for h in range(p):
                H=[0]*p
                for s in range(1,p):
                    for x in range(p): H[-(3*h*s**3*inv(w,p)+x+x**3*inv(4*w,p))%p]+=p
                assert len({x-y for x,y in zip(H,marg[(2,)][(h,)])})==1
            assert not any(hist_rational(H) for H in marg[(1,2)].values())
            assert not any(hist_rational(H) for H in marg[(2,)].values())
    for mask,A in valid.items():
        for key,b in A.items():
            if mask==(0,1,2):
                u,t,h=key; exp=(u!=0 and (u**4+12*u*h-12*t*t)%p==0) or (u==t==0 and (p%3==2 or h==0))
            elif mask==(0,2):
                u,h=key; exp=(u!=0 and (u**3+12*h)%p==0) or (u==0 and (p%3==2 or h==0))
            else: exp=False
            assert b==exp,(p,mask,key,b,exp)
    print(f'p={p}: {len(groups)} exact cubic classes, {p**3} full targets; valid by masks '+str({mask:sum(A.values()) for mask,A in valid.items()}))


def check_moment(p):
    N=p-1
    if p%3==1: i,j,k,D=0,N//6,N//2,2*N//3
    else: b=(N-4)//6; i,j,k,D=2,b,N//2,4*b+4
    assert i+j+k==D<N
    # symbolic support: inspect every multinomial composition at the witness degree.
    surviving=[]
    for I in range(D+1):
        for J in range(D-I+1):
            for K in range(D-I-J+1):
                for L in range(D-I-J-K+1):
                    M=D-I-J-K-L; a=I+3*J+K; b=2*K+L
                    if a and b and a%N==b%N==(2*L+3*M)%N==0: surviving.append((I,J,K,L,M))
    assert surviving==[(i,j,k,0,0)],(p,surviving)
    # Direct independent field moments on four t,h choices, two w choices.
    trials=0
    for w in (1,2):
        pred=-(factorial(D)//(factorial(i)*factorial(j)*factorial(k)))*pow(inv(4*w,p),j,p)*pow(inv(3*w,p),k,p)%p
        assert pred
        for t,h in ((0,0),(0,1),(1,0),(2,3)):
            res=sum(pow((x+x**3*inv(4*w,p)+x*y*y*inv(3*w,p)-2*t*y*s*s*inv(w,p)+3*h*s**3*inv(w,p))%p,D,p) for x,y,s in product(range(p),range(p),range(1,p)))%p
            assert res==pred,(p,w,t,h,res,pred)
            trials+=1
    print(f'p={p}: unique degree-{D} moment term {surviving[0]}, {trials} independent exact field-sum checks PASS')

if __name__=='__main__':
    for p in (7,11): check_endpoint(p)
    for p in (7,11,13,17,19,23,29,31,37,41,43): check_moment(p)
    print('PASS')
