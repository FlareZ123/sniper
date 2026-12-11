"""Closed threshold formula for the equal-multiplicity symmetric binary deck."""
from math import gcd
from itertools import permutations
from marked_ladder_check30 import unit, near_mark, literal, bad_pair
from cycle_closed30 import closed_cycle, literal_holes, literal_cycle


def p_min(a, b):
    z, v = divmod(b - 2, a + 2)
    return 2*z + 1 + (0 if v == 0 else 1 if v <= 2 else 2)


def stock_cut(C, c, T, E):
    # max over p>=0 of min(C+c*p, T-2E*p)
    z = max(0, (T-C)//(c+2*E))
    return max(min(C+c*p, T-2*E*p) for p in (z, z+1))


def ladder_cut(s_h, H, q):
    h=s_h
    if h==1:return -1
    if H==h:return (h-1)*(q//2)+2*h-3
    if h==2:return q//2
    return (h-1)*(q//2)+2*h-5+q%2


def threshold(a,b):
    assert 2<=a<b
    D=gcd(b-a*a,a*b-1)
    if gcd(a+1,b)>1 or gcd(b+1,a)>1 or (a-1)%D:return None
    q,r=divmod(b,a+1)
    A=a+q-1
    S=max(A,p_min(a,b))
    if S>=2*a-1:return S
    h,e=divmod(b,a)
    if e==0:return max(S,2*a-1)
    if S==A and not closed_cycle(a,b,S):S+=1
    if S>=2*a-1:return S
    if e>a-e:h+=1;e-=a
    E=abs(e)
    if E>S-a+1 or h==1:return S
    T=2*a-2
    if e>0: M=stock_cut(2*h-3,h-1,T,E)
    elif h==2:M=stock_cut(0,1,T,E)
    else:M=max(stock_cut(2*h-5+v,h-1,T-E*v,E) for v in (0,1))
    return max(S,M+1)


def formula_check():
    n=0
    for h in range(1,31):
        for H in (h,h-1):
            for q in range(31):
                C=ladder_cut(h,H,q)
                for s in {h,*range(max(h,C-3),max(h+1,C+5))}:
                    assert (bad_pair(s,h,q+1,H) is not None)==(s<=C),(h,H,q,s,C)
                    n+=1
    print('ladder boundary comparisons',n)


def reduced_decision(a,b,s):
    if not unit(a,b,s):return False
    D=gcd(b-a*a,a*b-1)
    if (a-1)%D:return False
    if s>=2*a-1:return True
    if b%a==0:return False
    if not closed_cycle(a,b,s):return False
    e=min(b%a,a-b%a)
    if e>s-a+1:return True
    return near_mark(a,b,s)


def boundary_check(Amax=40):
    n=0
    for a in range(2,Amax+1):
        for b in range(a+1, 2*a*a+1):
            S=threshold(a,b)
            if S is None:continue
            # Unit minimum formula on both sides, plus exact marked/cycle decisions.
            q,r=divmod(b,a+1)
            U0=max(a+q-1,p_min(a,b))
            assert unit(a,b,U0) and not unit(a,b,U0-1),(a,b,U0)
            for s in {U0,max(1,S-1),S,S+1,2*a-2,2*a-1}:
                if s<=0:continue
                assert reduced_decision(a,b,s)==(s>=S),(a,b,s,S)
                n+=1
    print('full reduced threshold comparisons',n)


class DSU:
    def __init__(self,n): self.p=list(range(n));self.sz=[1]*n
    def find(self,i):
        while self.p[i]!=i:self.p[i]=self.p[self.p[i]];i=self.p[i]
        return i
    def union(self,i,j):
        i=self.find(i);j=self.find(j)
        if i==j:return
        if self.sz[i]<self.sz[j]:i,j=j,i
        self.p[j]=i;self.sz[i]+=self.sz[j]


def whole_literal(a,b,s):
    N=(1+a+b)*s+1
    for u,v,w in permutations((1,a,b)):
        d=DSU(2*N)
        for i in range(s+1):
            for j in range(s+1):
                for k in range(s+1):
                    d.union(i+a*j+b*k,N+u*i+v*j+w*k)
        if any(d.find(x)!=d.find(N+x) for x in range(N)):return False
    return True


def literal_check(Amax=12):
    n=pos=neg=0
    for a in range(2,Amax+1):
        for b in range(a+1,min(2*a*a+1,4*a+1)):
            S=threshold(a,b)
            if S is None:stocks={a,2*a-1}
            else:stocks={max(1,S-1),S}
            for s in stocks:
                y=whole_literal(a,b,s);x=S is not None and s>=S
                assert x==y,(a,b,s,S,x,y)
                n+=1;pos+=x;neg+=not x
    print('literal six-permutation threshold cases',n,'align',pos,'fail',neg)


if __name__=='__main__':
    formula_check();boundary_check();literal_check()
