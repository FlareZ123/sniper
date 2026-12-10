"""Exact all-s radius-two heterogeneous PST arithmetic for finite edge bound."""
from fractions import Fraction
from math import gcd,isqrt,prod
from itertools import combinations
from collections import Counter

def fractions(bound):
    return sorted((4*a*b,b-a,b+a) for a in range(1,isqrt(bound//4)+1) for b in range(a+1,bound//(4*a)+1) if (a+b)%2 and gcd(a,b)==1)

def center_profiles(s, bound):
    # All gaps except possibly one are >=24, since x_j >1/2 for j>=2.
    # For any individual gap the others have product >=8*24^(s-2).
    fs=fractions(bound//(4*8*24**(s-2)))
    def rec(start,left,g,items):
        if left==0:
            vals=sorted(items,key=lambda q:Fraction(q[1],q[2]))
            if 2*vals[1][1]**2>vals[1][2]**2:
                yield g,vals
            return
        for i in range(start,len(fs)):
            q=fs[i];gg=g*q[0]
            if gg*q[0]**(left-1)*4>bound:break
            # At most one root <=1/2.
            if 2*q[1]**2<=q[2]**2 and any(2*r[1]**2<=r[2]**2 for r in items):continue
            yield from rec(i+1,left-1,gg,items+[q])
    yield from rec(0,s,1,[])

def center_degrees(vals,B,K):
    s=len(vals)
    def rec(i,left,prodL,ls):
        g,u,v=vals[i];lo=max(2,v*v//g+1)
        if i==s-1:
            L=left+1
            if L>=lo and (not ls or L>ls[-1]) and K%(prodL*L)==0:yield ls+[L]
            return
        gn,un,vn=vals[i+1];hi=(vn*vn-1)//gn # strict L < vn^2/gn
        for L in range(lo,hi+1):
            if ls and L<=ls[-1]:continue
            if left%(L-1) or K%(prodL*L):continue
            yield from rec(i+1,left//(L-1),prodL*L,ls+[L])
    yield from rec(0,B,1,[])

def center_search(s,bound):
    counts=Counter();witnesses=[]
    for g,vals in center_profiles(s,bound):
        counts['fraction_profiles']+=1
        U=prod(u*u for _,u,v in vals);V=prod(v*v for _,u,v in vals)
        for l in range(2,bound//(2*g)+1,2):
            counts['spectral']+=1
            m=2*l*g;B=l*U;K=2*l*V
            for ls in center_degrees(vals,B,K):
                d=K//prod(ls)
                if d<s+2 or d>m//2+2:continue
                counts['integer_degrees']+=1
                ks=[]
                for L in ls:
                    den=L*(L-1)*prod(L-A for A in ls if A!=L)
                    num=2*l*prod(L*gap-v*v for gap,u,v in vals)
                    if num%den or num//den<=0:break
                    ks.append(num//den)
                if len(ks)<s:continue
                assert sum(ks)==d-2
                assert 2+sum(k*L for k,L in zip(ks,ls))==m
                counts['witness']+=1;witnesses.append((m,vals,l,ls,ks,d))
    return counts,sorted(witnesses)

def divisors(n):
    ds=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            ds.append(i)
            if i*i!=n:ds.append(n//i)
    return sorted(ds)

def off_profiles(s,M):
    # Distinct odd fractions have smallest gaps 8,16,24,32, ...
    # For s=2,3 these exact lower bounds on the other gaps suffice.
    fs=fractions(M//(2*prod([8,16,24][:s-1])))
    for items in combinations(fs,s):
        g=prod(t[0] for t in items)
        if 2*g>M:continue
        vals=sorted(items,key=lambda q:Fraction(q[1],q[2]))
        if s>=3 and 2*vals[2][1]**2<=vals[2][2]**2:continue
        yield g,vals

def off_degrees(t,H):
    if t==1:
        L=3-H
        if L>=2 and L!=3:yield [L]
    elif t==2:
        if H<0:yield [2,3-H]
        if H>0:
            for f in divisors(H):
                g=H//f
                if f>=g:break
                yield [3+f,3+g]
    else:raise ValueError('only t<=2 needed for stated edge bound')

def off_search(s,M):
    c=Counter();w=[];t=s-1
    for g,vals in off_profiles(s,M):
        c['fraction_profiles']+=1
        U=prod(u*u for _,u,v in vals);V=prod(v*v for _,u,v in vals)
        A=prod(2*v*v-3*u*u for _,u,v in vals)
        for l in range(1,M//(2*g)+1):
            c['spectral']+=1
            if l*A%3 or 2*l*V%3:continue
            H=l*A//3
            m=2*l*g
            for ls in off_degrees(t,H):
                P=prod(ls);Q=prod(L-1 for L in ls)
                if 2*l*V%(3*P) or l*U%Q:continue
                d=2*l*V//(3*P);a=l*U//Q
                if d<=a+t:continue
                c['integer_degrees']+=1
                bs=[]
                for L in ls:
                    den=L*(L-3)*(L-1)*prod(L-J for J in ls if J!=L)
                    num=2*l*prod(L*gap-v*v for gap,u,v in vals)
                    if num%den or num//den<=0:break
                    bs.append(num//den)
                if len(bs)<t:continue
                assert d==1+a+sum(bs)
                assert m==3+a+sum(b*L for b,L in zip(bs,ls))
                c['witness']+=1;w.append((m,vals,l,ls,a,bs,d))
    return c,sorted(w)

if __name__ == '__main__':
    # The analytical support-count bounds in the manuscript justify these ranges.
    expected_center=(1155840, [(840,1,29),(344,41,45)], 2, [3,1682], [662,686], 1350)
    expected_off=(36480, [(152,17,21),(40,9,11)], 3, [18], 4131, [1797], 5929)
    for s in (2,3,4):
        c,w=center_search(s,1155840)
        print('center',s,dict(c),w,flush=True)
        assert w==([expected_center] if s==2 else [])
    for s in (2,3):
        c,w=off_search(s,36480)
        print('off',s,dict(c),w,flush=True)
        assert w==([expected_off] if s==2 else [])
    print('EXACT THRESHOLD CERTIFICATES PASS',flush=True)
