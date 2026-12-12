"""Explicit all-order ORS schedule, D(n)<=2n+[n mod 4 in {2,3}].
Pure Python; graph checker exercises every elementary peel for each tested n.
"""
from itertools import combinations
from math import gcd
import argparse

def norm(n,r):
    r%=n
    return min(r,n-r)

def e(a,b): return tuple(sorted((a,b)))

def construct(n, verify=True):
    live={e(a,b) for a,b in combinations(range(n),2)} if verify else None
    cuts=[]
    def peel(u,v,w,z): # delete u-z and v-w
        u,v,w,z=(i%n for i in (u,v,w,z))
        if verify:
            assert len({u,v,w,z})==4
            assert all(e(a,b) in live for a,b in combinations((u,v,w,z),2))
            live.remove(e(u,z)); live.remove(e(v,w))
        cuts.append((u,v,w,z))
    if n<5: return cuts,live
    h=n//2
    S=set(range(1,(n-1)//2+1))
    if n%2==0:
        for x in range(0,h-1,2): peel(x,x+1,x+h+1,x+h)
    def double(a,b):
        a,b=sorted((a,b));c,d=norm(n,a+b),b-a
        assert len({a,b,c,d})==4 and {a,b,c,d}<=S
        for x in range(n): peel(x,x+a,x+b,x+a+b)
        S.difference_update((c,d))
    def single(r,c=1):
        sides={c,norm(n,r-c),norm(n,r+c)}
        assert r not in sides and {r}|sides<=S
        # Consecutive starts along each c-orbit, pair disjoint E_r edges.
        for i in range(gcd(n,c)):
            orbit=[];x=i
            while True:
                orbit.append(x);x=(x+c)%n
                if x==i:break
            for a,b in zip(orbit[::2],orbit[1::2]):peel(a,b,b+r,a+r)
        S.remove(r)
    m=(n-1)//2
    if m>=9:
        double(2,m-2);L=m-1
        while L>=12:
            double(1,L-1);double(3,L-4);L-=4
        assert S==set(range(1,L+1))-{L-3}
        if L==8:
            single(2);double(1,7);double(3,4)
        elif L==9:
            double(1,8);double(3,5);double(1,4)
        elif L==10:
            single(9);double(2,8);double(3,5);double(1,4)
        elif L==11:
            double(1,10);double(2,5);double(4,6);double(1,5)
        else: raise AssertionError(L)
    elif m==2: pass
    elif m==3: single(2)
    elif m==4: double(1,3)
    elif m==5: single(2);double(1,4)
    elif m==6: double(1,5);double(2,3)
    elif m==7:
        if n==15: double(2,7);single(2);double(3,4)
        else: single(3);double(5,7);double(1,6)
    elif m==8:
        if n==17:double(1,4);double(6,7);double(2,8)
        else:double(1,4);double(6,8);double(1,7)
    assert len(S)==2
    D=n*(n-1)//2-2*len(cuts)
    assert D==2*n+int(n%4 in (2,3)),(n,D,S)
    if verify: assert len(live)==D
    return cuts,live

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=200);a=p.parse_args()
    count=0
    for n in range(1,a.max_n+1):
        path,g=construct(n);count+=len(path)
        assert n*(n-1)//2-2*len(path)<=2*n+int(n%4 in (2,3))
    print(f'PASS: n=1..{a.max_n}, {count} elementary legal K4 peels; all residue bounds.')
