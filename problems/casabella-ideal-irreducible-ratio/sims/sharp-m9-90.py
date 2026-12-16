"""Exact small-profile bound and separate mask validation for sharp m=9.
Python standard library only. The finite masks corroborate the unbounded
outer/dead/divisibility theorems; the genus 3..15 arithmetic is the finite
part of the rigorous global upper-bound proof.
"""
from fractions import Fraction as Q
from itertools import product

def ideals(u,v):
    return [(3*a+1,3*b+2) for a in range(u+1) for b in range(v+1)
            if b<=a+u and a<=b+v+1]

def dead(A,x,t0,t1):
    i=x%3
    a,b=A if i==1 else A[::-1]
    t,d=(t0,t1) if i==1 else (t1,t0)
    d0=min(d,x+t)
    return x+a<d0 and b<d0-max(x-a,0)

def divides(A,U):
    a,b=A;r,s=U
    return a>=r and b>=s and (a==r or a+r>=s) and (b==s or b+s>=r)

def bound(u,v):
    I=ideals(u,v);T=(3*u+1,3*v+2);N=len(I)
    gaps=[3*a+1 for a in range(u)]+[3*b+2 for b in range(v)]
    ds=[int(A!=T)+sum(dead(A,x,*T) for x in gaps) for A in I]
    C=sum(n*n for n in ds)
    O=sum(not divides(A,U) and not divides(U,A) for A,U in product(I,repeat=2))
    return N,C,O,Q(C+O,2*N**3)

def profiles(lo,hi):
    return [(u,g-u) for g in range(lo,hi+1) for u in range(1,g)
            if g-u<=2*u and u<=2*(g-u)+1]

def bound_certificate():
    ps=profiles(3,15);assert len(ps)==48
    vals=[(bound(u,v)[3],u,v) for u,v in ps]
    assert max(vals)==(Q(11,216),2,1)
    assert max(vals)[0]<Q(7,128)
    assert Q(173,3249)<Q(7,128)
    print('48 exact small-profile bounds PASS; max 11/216; large-genus bound 173/3249')

# Independent literal conductor-truncated mask arithmetic.
def add(A,B,c):
    out=0
    while A:
        p=A&-A;i=p.bit_length()-1;A-=p;out|=B<<i
    return out&((1<<c)-1)

def colon(U,A,c):
    return sum(1<<i for i in range(c) if ((A<<i)&((1<<c)-1))&~U==0)

def mins(U,T,c):
    return [i for i in range(c) if (U>>i)&1 and all(not((T>>j)&1 and (U>>(i-j))&1) for j in range(1,i+1))]

def masks(u,v):
    t0,t1=3*u+1,3*v+2;c=max(t0,t1)-2
    def mask(A):return sum(1<<n for n in range(c) if n>=(0,*A)[n%3])
    T=mask((t0,t1));dic={mask(A):A for A in ideals(u,v)}
    return T,c,dic

def outer_red(A,U1,U2,I,T,c,pairs):
    for B,C in pairs[A]:
        for V in I:
            if add(V,C,c)!=U1:continue
            P=colon(U2,C,c);Q_=colon(U2,B,c);D=colon(U2,V,c)
            Ps=[P^(1<<z) for z in mins(U2,T,c)] if B==A and V==U1 and P==U2 else [P]
            for p in Ps:
                if add(p,C,c)|add(Q_,B,c)|add(V,D,c)==U2:return True
    return False

def literal_certificate():
    nd=np=no=nt=0
    for u,v in profiles(2,10):
        T,c,inv=masks(u,v);I=list(inv);nt+=1
        pairs={A:[(B,C) for B in I for C in I if add(B,C,c)==A] for A in I}
        ds={}
        for U in I:
            gs=mins(U,T,c);mask=sum(1<<g for g in gs);ds[U]=[]
            for A in I:
                dr=not add(colon(U,A,c),A,c)&mask
                expected=A!=T if U==T else len(gs)==2 and dead(inv[A],gs[1],3*u+1,3*v+2)
                assert dr==expected,(u,v,inv[A],inv[U],dr,expected);nd+=1
                if dr:ds[U].append(A)
                assert divides(inv[A],inv[U])==any(B==A for B,C in pairs[U]);np+=1
        for U2 in I:
            for A,U1 in product(ds[U2],repeat=2):
                expected=U2==T and not divides(inv[A],inv[U1]) and not divides(inv[U1],inv[A])
                assert expected==(not outer_red(A,U1,U2,I,T,c,pairs)),(u,v,inv[A],inv[U1],inv[U2]);no+=1
    assert (nt,nd,np,no)==(24,10651,10651,20928)
    print('T',nt,'dead',nd,'divides',np,'outer hard candidates',no,'PASS')

if __name__=='__main__':
    bound_certificate();literal_certificate()
