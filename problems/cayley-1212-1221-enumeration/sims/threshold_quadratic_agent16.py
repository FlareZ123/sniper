from fractions import Fraction as Q
from functools import lru_cache

# Truncated exact formal series, coefficients in Q.
N=6
class S:
    def __init__(self,x=0):
        if isinstance(x,S): self.a=x.a
        elif isinstance(x,(tuple,list)): self.a=tuple(map(Q,x[:N]))+(Q(0),)*max(0,N-len(x))
        else: self.a=(Q(x),)+(Q(0),)*(N-1)
    def __add__(self,y): return S([a+b for a,b in zip(self.a,S(y).a)])
    __radd__=__add__
    def __neg__(self): return S([-a for a in self.a])
    def __sub__(self,y): return self+-S(y)
    def __rsub__(self,y): return S(y)+-self
    def __mul__(self,y):
        y=S(y); return S([sum(self.a[j]*y.a[i-j] for j in range(i+1)) for i in range(N)])
    __rmul__=__mul__
    def inv(self):
        a=self.a; b=[1/a[0]]
        for i in range(1,N): b.append(-sum(a[j]*b[i-j] for j in range(1,i+1))/a[0])
        return S(b)
    def __truediv__(self,y): return self*S(y).inv()
    def __rtruediv__(self,y): return S(y)*self.inv()
    def __pow__(self,p):
        if p<0:return self.inv()**(-p)
        a=S(1)
        for _ in range(p):a=a*self
        return a
    def sqrt1(self):
        assert self.a[0]==1
        a=[Q(1)]
        for i in range(1,N):a.append((self.a[i]-sum(a[j]*a[i-j] for j in range(1,i)))/2)
        return S(a)

def eval_diag(a,b,n0,n1,n2,s):
    delta=(a*a-4*b*b*s).sqrt1()
    H=2*b/(a+delta)
    h=s*H
    return n2(S(0))/b+(n0(s)+n1(s)+n2(s))/(a-b*(1+s))+(H*H*n0(h)+H*n1(h)+n2(h))/(H*(H-1)*delta)

def formula(z,prim):
    s=S([0,1]); R=1/(1-z); t=z*R
    if not prim:
        A=lambda Y:1/((1-Y)*(1-t*Y))
        B=lambda Y:1/((1-Y)*(1-t*Y)**2)
        D=lambda Y:(1+t*Y)/((1-Y)*(1-t*Y)*(1-t*t*Y))
        n0=n2=B;n1=lambda Y:2*D(Y)
        diag=eval_diag(S(1),t,n0,n1,n2,s)
        non=2*z*z*R**3/(1-s)+z**3*R**4*(4*A(s)+2*B(s)-1)+2*z**4*R**5*D(s)
        H2=z*z*R**2/(1-s)+z*z*R**3/((1-s)*(1-t*s))
        return non+z**4*R**5*diag-H2
    v=z*z; W=1+z
    A=lambda Y:z*Y/((1-Y)*(1-v*Y))
    B=lambda Y:(1+z*Y)**2/((1-Y)*(1-v*Y)**2)
    D=lambda Y:v*Y*(1+v*Y)/((1-Y)*(1-v*Y)*(1-v*v*Y))
    E=lambda Y:(1/(1-Y)-2*z/(1-v*Y)+v/(1-v*v*Y))/(1-z)**2
    n0=lambda Y:z*Y*B(Y)
    n1=lambda Y:(z+2*v*Y)*B(Y)+2*(1+z*Y)*E(Y)
    n2=lambda Y:z*(1+(1+2*z)*Y)*B(Y)
    diag=eval_diag(1-v*(1+2*z)*s,v,n0,n1,n2,s)
    non=2*v*W**3/(1-s)+4*z**3*W**3*A(s)+z**3*W**2*(2*B(s)-1)+2*z**4*W**3*D(s)
    H2=(2*v+z**3*(1+s))/((1-s)*(1-v*s))
    return non+z**4*W**2*diag-H2

def direct(z,q,k,prim):
    # Independent status/marked-count transfer. Geometric self loops summed exactly.
    pairs=[(a,b) for a in range(k) for b in range(a+1,k)]
    @lru_cache(None)
    def go(st,ct,seen,last):
        val=Q(all(x==2 for x in st) and seen); nself=0
        for b in range(k):
            if prim and b==last:continue
            if b==k-1: opts=[st]; se=True
            else:
                se=seen
                if st[b]==0: nxt=[1,2]
                elif st[b]==1: nxt=[1,2]
                else: continue
                opts=[st[:b]+(u,)+st[b+1:] for u in nxt]
            c=tuple(ct[i]+int(B==b and st[A]==1) for i,(A,B) in enumerate(pairs))
            if any(u>q for u in c):continue
            for u in opts:
                state=(u,c,se,b if prim else -1)
                if state==(st,ct,seen,last):nself+=1
                else:val+=z*go(*state)
        return val/(1-z*nself)
    return go((0,)*(k-1),(0,)*len(pairs),False,-1)

if __name__=='__main__':
    tests=0
    for z in [Q(1,7),Q(1,4),Q(2,7),Q(3,10)]:
        for prim in (False,True):
            a=formula(z,prim).a
            for q in range(N):
                b=direct(z,q,3,prim)
                assert a[q]==b,(z,prim,q,a[q],b)
                tests+=1
    print(f'PASS {tests} exact rational evaluations of both quadratic formulas versus independent capped status transfer')
