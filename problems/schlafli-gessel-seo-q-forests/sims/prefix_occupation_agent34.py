"""Exact scalar and direct-path diagnostics for prefix-occupation-agent34.md."""
from fractions import Fraction as F
from random import Random
from math import comb
from collections import Counter
from itertools import combinations

def paths(h,j):
    def walk(a,i,st):
        if a==h+1:
            if i==h: yield st
            return
        if i<a: return
        for u in range(2):
            for v in range(2):
                for w in range(h-i-u-v+1):
                    yield from walk(a+1,i+u+v+w,st+[(i,u,v,w)])
    yield from walk(1,j,[])

def check(h,j,st):
    L=[]; s=0
    for a,(i,u,v,w) in enumerate(st,1):
        L.extend(range(i+u+v-a+1,i+u+v+w-a+2));s+=w
    R=max(L); b=j+s+2; cnt=Counter(L)
    for d in range(1,R):
        assert cnt[d]>0;cnt[d]-=1
    tail=0
    for d in range(R,0,-1):
        tail+=cnt[d]
        assert tail<=h+s+1-R-max(0,d-b)
    Q=sum(d*d*t for d,t in cnt.items())
    bound=F(R*R*(h+s+1-R))-F(max(0,R-b)**2*(2*R+b),3)
    assert Q<=bound<=(h+2)**2*(F(4*h+71*(j+s),75)+2)

def constants():
    l=F(87,100); t=F(8,25)
    a=l/(1-l**4); b=(l*l*(1+l*l)/(1-l*l)**2-l*l)/2
    c=l**3/8*(16*l**4*(1+l**4)/(1-l**4)**3+12*l**4/(1-l**4)**2+2/(1-l**4))
    for A,f,d in [(F(4,75),3,1),(F(1),2,2)]:
        B=4*A+2; C=4*A+16
        v=[(f*t/l+A*a/(4*t))*2/d,(f+(A*b/t+B*a)/(4*t))*2/d,((A*c/t**2+B*b/t+C*a)/(4*t))*2/d,((B*c/t**2+C*b/t)/(4*t))*2/d,(C*c/t**2/(4*t))*2/d]
        assert v[0]<F(12,5)
        assert all(x>0 for x in v[1:])
        assert sum(v[i]*F(100)**(1-i) for i in range(1,5))<42
    assert F(4,75)+F(71,75)*F(3,4)>4*(1+2*F(3,4))**3/75-F(3,4)**3/3

def deletion():
    for h in range(1,12):
        for j in range(1,h+1):
            left={}; right={}
            for J in combinations(range(h-1),j-1):
                D=tuple(sorted(2*i+3+sum(a>i for a in J) for i in range(h-1) if i not in J))
                e=h*h-j*(h-j)+sum(h-2-i for i in J)-(j-1)*(j-2)//2
                left[D]=e
            for D in combinations(range(j+2,2*h),h-j):
                if any(a+1==b for a,b in zip(D,D[1:])): continue
                right[D]=j*j+j-h+sum(D)
            assert left==right

def main():
    constants(); deletion(); N=0
    for h in range(1,9):
        for j in range(1,h+1):
            for st in paths(h,j): check(h,j,st); N+=1
    rng=Random(3404)
    for t in range(10000):
        h=rng.randint(1,300);j=rng.randint(1,h);i=j;st=[]
        for a in range(1,h+1):
            u=rng.randrange(2) if i<h else 0
            v=rng.randrange(2) if i+u<h else 0
            w=rng.randint(max(0,min(h,a+1)-i-u-v),h-i-u-v)
            st.append((i,u,v,w));i+=u+v+w
        assert i==h;check(h,j,st)
    print('PASS occupation path bounds:',N,'exhaustive, 10000 seeded; rational scalar constants PASS')
if __name__=='__main__':main()
