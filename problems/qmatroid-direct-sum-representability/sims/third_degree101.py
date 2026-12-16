from math import isqrt

# Base-p polynomial-quotient arithmetic, low coefficients first.
def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def digits(a,p,k):
    z=[]
    for _ in range(k): z.append(a%p);a//=p
    return z

def enc(z,p):
    a=0
    for c in reversed(z):a=a*p+c%p
    return a

def divrem(f,g,p):
    f=list(f)
    while f and f[-1]==0:f.pop()
    while len(f)>=len(g):
        a=f[-1]*pow(g[-1],-1,p)%p;k=len(f)-len(g)
        for i,b in enumerate(g):f[i+k]=(f[i+k]-a*b)%p
        while f and f[-1]==0:f.pop()
    return f

def modulus(p,h):
    if h==1:return [0,1]
    for c in range(1,p**h):
        f=digits(c,p,h)+[1]
        if f[0]==0:continue
        if all(divrem(f,digits(b,p,d)+[1],p) for d in range(1,h//2+1) for b in range(p**d)):
            return f
    raise AssertionError

class Field:
    def __init__(self,p,h):
        self.p=p;self.h=h;self.q=p**h;self.f=modulus(p,h)
    def add(self,a,b):return enc([(x+y)%self.p for x,y in zip(digits(a,self.p,self.h),digits(b,self.p,self.h))],self.p)
    def neg(self,a):return enc([-x for x in digits(a,self.p,self.h)],self.p)
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):
        p,h=self.p,self.h
        x=digits(a,p,h);y=digits(b,p,h);z=[0]*(2*h-1)
        for i in range(h):
            for j in range(h):z[i+j]+=x[i]*y[j]
        z=divrem([v%p for v in z],self.f,p)
        return enc(z,p)
    def c(self,a):return a%self.p
    def pow(self,a,n):
        b=1
        while n:
            if n&1:b=self.mul(a,b)
            n//=2;a=self.mul(a,a)
        return b
    def sc(self,a,b):return self.mul(a,self.c(b))
    def values(self,x):
        return [x,self.sub(self.sc(x,4),self.c(3)),self.sub(self.c(4),self.sc(x,3)),self.neg(self.mul(self.sub(self.sc(x,3),1),self.sub(x,self.c(3))))]
    def allowed(self,x):
        if not x or x==1:return False
        if self.q%3==1 and self.pow(x,3)==self.neg(1):return False
        return all(y and self.pow(y,(self.q-1)//2)==1 for y in self.values(x))

def check_twist(F,d,a,c,ns):
    q=F.q
    assert F.pow(ns,(q-1)//2)==F.neg(1)
    def add(x,y):return F.add(x%q,y%q)+q*F.add(x//q,y//q)
    def neg(x):return F.neg(x%q)+q*F.neg(x//q)
    def mul(x,y):
        u,v=x%q,x//q;w,z=y%q,y//q
        return F.add(F.mul(u,w),F.mul(ns,F.mul(v,z)))+q*F.add(F.mul(u,z),F.mul(v,w))
    def powe(x,n):
        y=1
        while n:
            if n&1:y=mul(y,x)
            n//=2;x=mul(x,x)
        return y
    def div(x,y):assert y;return mul(x,powe(y,q*q-2))
    b=a%q+q*F.neg(a//q)
    assert (q*q-1)%d==0 and a and c and add(mul(a,b),c)!=0
    H={powe(x,d) for x in range(1,q*q)}
    assert len(H)==(q*q-1)//d
    for z in H|{0}:
        num=add(mul(a,z),1);den=add(mul(c,z),neg(b))
        assert num and den and div(num,den) not in H,(q,d,z)
    assert div(a,c) not in H
    return True

if __name__=='__main__':
    failed=[];passed=0
    for p in range(5,841,2):
        if not prime(p):continue
        h=1
        while p**h<841:
            q=p**h
            if q>=29:
                F=Field(p,h)
                xs=[x for x in range(q) if F.allowed(x)]
                if xs:passed+=1
                else:failed.append(q)
                print(q,p,h,F.f,len(xs),xs[0] if xs else '-')
            h+=1
    assert passed==142 and sorted(failed)==[31,37,47,67]
    for q,d,a,c,ns in [(37,12,438,18,2),(47,16,51,17,5),(67,22,958,48,2),(31,12,267,4,3)]:
        assert check_twist(Field(q,1),d,a,c,ns)
    print("PASS: 142 cubic character witnesses, three direct cubic twists, one replacement degree-12 twist.")
