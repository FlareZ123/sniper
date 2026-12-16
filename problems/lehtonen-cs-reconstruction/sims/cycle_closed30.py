"""Boundary hole formula and carry restoration for A81's three-cycle quotient."""
from math import gcd
from marked_ladder_check30 import unit

def boundary_holes(a,b,s):
    q,r=divmod(b,a+1)
    assert 1<=r<=a and s==a+q-1 and b%a
    h,e=divmod(b,a);P=a*a;B=a*b-1
    if r==a and e==1:
        assert q==1 and h==2 and a%2
        if a==3:return {(J*P-v)%B for J in [2,3] for v in range(1,a+1)}
        if a==5:return {(J*P-a)%B for J in [2,3]}
        return set()
    return {((j+1)*P-v)%B for j in range(max(1,s-h),h+1) for v in range(1,r+1)}

def closed_cycle(a,b,s):
    A=b-a*a;B=a*b-1;D=gcd(A,B)
    if (a-1)%D:return False
    q,r=divmod(b,a+1)
    if s>a+q-1:return True
    assert s==a+q-1 and b%a
    k=a-q-1;h,e=divmod(b,a)
    if r==a and e==1:return a!=3
    if k==1 and r>=3:return False
    if k==2 and r>=4:return r<=D
    return True

def literal_holes(a,b,s):
    P=a*a;B=a*b-1;C=(a+1)*s-b
    covered=bytearray(B)
    for j in range(1,s+1):
        start=P*j%B;end=start+C+1
        if end<=B:covered[start:end]=b'\1'*(C+1)
        else:
            covered[start:]=b'\1'*(B-start)
            covered[:end-B]=b'\1'*(end-B)
    return {t for t,v in enumerate(covered) if not v}

class DSU:
    def __init__(self,n):self.p=list(range(n))
    def find(self,i):
        while self.p[i]!=i:self.p[i]=self.p[self.p[i]];i=self.p[i]
        return i
    def union(self,i,j):
        i=self.find(i);j=self.find(j)
        if i!=j:self.p[j]=i

def literal_cycle(a,b,s,H):
    A=b-a*a;B=a*b-1;d=DSU(B)
    for t in range(B):
        if t not in H:d.union(t,(t+A)%B)
    return all(d.find(a*x%B)==d.find((x-A*min(s,x//b))%B) for x in range(1,(1+a+b)*s))

def check(Amax=32):
    n=n_holes=n_fail=0
    for a in range(2,Amax+1):
        for q in range(1,a):
            s=a+q-1
            for r in range(1,a+1):
                b=(a+1)*q+r;A=b-a*a;B=a*b-1;D=gcd(A,B)
                if not unit(a,b,s) or b%a==0 or (a-1)%D:continue
                H=boundary_holes(a,b,s)
                assert H==literal_holes(a,b,s),(a,b,s,H,literal_holes(a,b,s))
                R0=(a*a+a+1)*s-a*a*a
                for t in H:
                    good=False
                    for sign in (-1,1):
                        z=(t+sign*a*A)%B;w=t if sign==-1 else z
                        if 1<=w<=R0 and 1<=(w+A)%B<=R0 and z not in H:good=True
                    assert good,(a,b,s,t)
                    n_holes+=1
                x=closed_cycle(a,b,s)
                y=max((sum(t%D==v for t in H) for v in range(D)),default=0)<=1
                assert x==y==literal_cycle(a,b,s,H),(a,b,s,x,y)
                n+=1;n_fail+=not x
    print('boundary cases',n,'holes repaired',n_holes,'cycle failures',n_fail)
if __name__=='__main__':check()
