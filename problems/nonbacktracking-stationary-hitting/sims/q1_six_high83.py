"""Exact scalar and matching certificate for all-cubic six-spoke branches, d>=16."""
from fractions import Fraction as Q
from itertools import product

def h(r,s=3): return 1/(1-Q(1,r)-Q(1,s))
def f(r,s): return h(r,s)-h(r,s)**2/(s*h(s))
def cap(r,a):
    u=h(r); return u-u*u/(a*u+(r-a)*f(r,3))
def R(d): return Q(2,3)-Q(1,d)
def mu(d,x,y):
    r,a,e=x;s,b,l=y
    return 1+2*e+R(d)*(e*h(r)-l*h(s))
def g0(d,r):
    t=1/h(r);return R(d)*(1-R(d))+t*(1-R(d)-t)
def kmin(d,m):
    p=1-R(d)-1/m
    return 5*(1-p)/(R(d)*(6*p-1))
def types():
    return [(r,a,e) for r in range(3,7) for a in range(1,r+1)
            for e in range(1,3 if r==3 else 2)]
def gate(d,x,y):
    r,a,e=x;s,b,l=y
    if cap(r,a)+cap(s,b)<=5/(6*(1-R(d))-1):return False
    if g0(d,r)<R(d)/6+1/(r*h(r)) or g0(d,s)<R(d)/6+1/(s*h(s)):return False
    mus=[mu(d,z,w) for z,w in [(x,y),(y,x)] if z[0]==z[1]]
    return (not mus or all(v==mus[0] and v>=3 and (d*v).denominator==1
                           and (6*v).denominator==1 for v in mus))

def check_scalar():
    assert all(f(r,s)<=f(r,3) for r in range(3,7) for s in range(3,23))
    for d in range(16,24):
        n=0
        for x,y in product(types(),repeat=2):
            if not gate(d,x,y):continue
            n+=1;r,a,e=x;s,b,l=y
            assert r==s==3
            if d<=17 and a==b==2:continue
            assert a==3 or b==3
            assert e==l or (d==18 and {(a,e),(b,l)}=={(2,1),(3,2)})
        print('scalar',d,n)
        if d>=18:
            assert all(kmin(d,Q(j*d))>4 for j in [3,5])
        else:
            assert kmin(d,Q(3*d))>4 and kmin(d,Q(5*d))>Q(31,8)
            c=1/R(d)
            assert Q(1,6)+Q(2,6)*c/(c+6)+Q(3,6)*c/(c+4)>Q(1,3)+Q(4,5*d)
    assert kmin(18,Q(123))>Q(31,8)

def inverse(A):
    n=len(A);B=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        p=B[i][i];assert p>0
        B[i]=[x/p for x in B[i]]
        for j in range(n):
            if i==j:continue
            a=B[j][i];B[j]=[x-a*y for x,y in zip(B[j],B[i])]
    return [row[n:] for row in B]

def matchings(ns):
    if not ns:yield ();return
    i,*tail=ns
    yield from matchings(tail)
    for j in tail:
        for rem in matchings([k for k in tail if k!=j]):yield ((i,j),)+rem

def cycles(parts):
    start=0;E=[]
    for k in parts:
        E.extend((start+i,start+(i+1)%k) for i in range(k));start+=k
    return E

def check_cycles():
    for d in [16,17]:
        c=1/R(d);D=c+6;x=R(d)*(1-R(d));g=g0(d,3)
        for parts in [(2,2,2),(2,4),(3,3),(6,)]:
            E=cycles(parts);counts=[0,0,0,0]
            for P in matchings(list(range(6))):
                counts[0]+=1
                M=[[Q(6*(i==j)) for j in range(6)] for i in range(6)]
                for i,j in E:
                    for u,v in product((i,j),repeat=2):M[u][v]-=9/D
                W=set(range(6))
                for i,j in P:
                    W.remove(i);W.remove(j)
                    M[i][i]+=3;M[j][j]+=3;M[i][j]-=3;M[j][i]-=3
                for i in W:
                    M[i][i]+=3
                    for j in W:M[i][j]-=Q(3,len(W))
                V=inverse(M)
                a=[1/D+9/D**2*(V[i][i]+2*V[i][j]+V[j][j]) for i,j in E]
                if max(V[i][i] for i in range(6))>=g:counts[1]+=1;continue
                if max(a)>=x:counts[2]+=1;continue
                # If W is empty, the whole branch has 6 spokes, 12 A-Z
                # edges and 3 hidden edges; m_S<=36, hence m<=6d.
                assert not W and max(a)>x-R(d)/(6*d)
                counts[3]+=1
            print('cycles',d,parts,counts)

if __name__=='__main__':
    check_scalar();check_cycles()
