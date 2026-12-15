#!/usr/bin/env python3
"""Exact local checks for A43's colored cochain and signed-energy repair."""
from itertools import combinations, permutations, product
V=range(4)
T=tuple(combinations(V,3))
E=tuple(combinations(V,2))
P=(((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2)))
def parity(xs):
    return (-1)**sum(x>y for i,x in enumerate(xs) for y in xs[i+1:])
def L(A):
    a,b,c,d=A
    return a+b-c-d,a-b+c-d,a-b-c+d
def check_energy():
    count=0
    for a in product((-1,1),repeat=4):
        odd=(sum(x<0 for x in a)%2)==1
        ls=L(a)
        for bits in product((0,1),repeat=4):
            if sum(bits)%2!=odd:continue
            t=dict(zip(T,bits))
            def tv(*xs):return t[tuple(sorted(xs))]
            for spin in product((-1,1),repeat=6):
                w=dict(zip(E,spin))
                def ww(i,j):return w[min(i,j),max(i,j)]*(1 if i<j else -1)
                new=[];h=0;s=0;bad=0;split=0
                for idx,((i,j),(k,l)) in enumerate(P):
                    q=(i,j,k,l);aa=tuple(parity(q)*a[x] for x in q)
                    old=aa[0]+aa[1]-aa[2]-aa[3]
                    assert abs(old)==abs(ls[idx])
                    d=tv(i,j,k)-tv(i,j,l);f=tv(i,k,l)-tv(j,k,l)
                    x=ww(i,j);y=ww(k,l);val=old+2*(d*x-f*y)
                    assert val%4==0
                    b=(val//4)%2;new.append(b)
                    if odd:
                        assert abs(old)==2 and abs(d)+abs(f)==1
                        h+=(old//2)*(d*x-f*y)
                        assert 2*b==1+(old//2)*(d*x-f*y)
                    elif d or f:
                        assert sum(bits)==2 and abs(d)==abs(f)==1
                        split+=1;oldb=(old//4)%2
                        s+=(-1)**oldb*d*f*x*y
                        assert 2*b==1-(-1)**oldb*d*f*x*y
                    else:assert b==(old//4)%2
                if not odd and sum(bits)==2:
                    assert split==2
                    c=0
                    for ((i,j),(k,l)) in P:
                        if tv(i,j,k)==tv(i,j,l) and tv(i,k,l)==tv(j,k,l):
                            q=(i,j,k,l);aa=tuple(parity(q)*a[x] for x in q)
                            c+=int(aa[0]+aa[1]-aa[2]-aa[3]!=0)
                    assert c in (0,1)
                    bad=int(not any(ls) or c==1)
                e=int(not odd and any(ls))
                assert 2*sum(new)==2*e+3*odd+2*bad+h-s
                count+=1
    print('signed energy masks/spins:',count)
def check_colors():
    count=0
    for colors in product(range(4),repeat=4):
        if len(set(colors[:3]))!=3 or len({colors[0],colors[1],colors[3]})!=3:continue
        used=sorted(set(colors));orders=list(permutations(used))
        for a in product((-1,1),repeat=4):
            if sum(x<0 for x in a)%2:continue
            ls=L(a);bad=int(not any(ls) or ls[0]!=0);cost=0
            for order in orders:
                rank={c:i for i,c in enumerate(order)}
                def w(x,y):
                    assert colors[x]!=colors[y]
                    return 1 if rank[colors[x]]<rank[colors[y]] else -1
                flips=(w(0,2)!=w(1,3),w(0,3)!=w(1,2))
                b2=int(ls[1]!=0);b3=int(ls[2]!=0)
                change=(b2^flips[0])+(b3^flips[1])-b2-b3
                cost+=change
                if colors[2]==colors[3]:
                    between=min(rank[colors[0]],rank[colors[1]])<rank[colors[2]]<max(rank[colors[0]],rank[colors[1]])
                    assert flips==(between,between)
                    assert change==2*bad*between
            if colors[2]==colors[3]:assert 3*cost==2*bad*len(orders)
            else:assert cost==bad*len(orders)
            count+=1
    print('proper-color local profiles:',count)
def check_components():
    for mask in range(16):
        ts=[t for j,t in enumerate(T) if mask>>j&1]
        assert all(len(set(a)&set(b))==2 for a,b in combinations(ts,2))
    for n in range(4,20):
        for d in range(n-1):
            assert d*(n-2-d)<=(n-2)**2//4
    print('component incidence and degree bound: PASS')
if __name__=='__main__':
    check_energy();check_colors();check_components()
