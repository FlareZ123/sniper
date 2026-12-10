"""All-parameter affine arithmetic certificate for the unbounded unit-private family.
Each form is slope*j+intercept. All checks prove inequalities on j>=2,
not a sample.
"""
from dataclasses import dataclass

@dataclass(frozen=True)
class Aff:
    a:int=0
    b:int=0
    def __add__(x,y):
        if isinstance(y,int):y=Aff(0,y)
        return Aff(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return Aff(-x.a,-x.b)
    def __sub__(x,y):return x+-y
    def __rsub__(x,y):return -x+y
    def __mul__(x,k):return Aff(k*x.a,k*x.b)
    __rmul__=__mul__
    def __call__(x,j):return x.a*j+x.b

m=Aff(13,9);d=2*m;a=Aff(4,3);b=Aff(6,4);c=2*a
S=[Aff(),Aff(0,1),a,c,m-1];T=[Aff(),Aff(0,1),b,m-1]
G0=[[0,1,1,2],[1,2,2,2],[1,2,2,2],[1,2,2,2],[2,2,2,2]]
G1=[[0,0,1,1],[0,1,2,2],[1,2,2,2],[1,2,2,2],[1,2,2,3]]
checks=[]

def ge(x):return x.a>=0 and x(2)>=0

def ceiling(x):
    q=(x(2)+d(2)-1)//d(2)
    assert ge(q*d-x) and ge(x-(q-1)*d-1),(x,q)
    checks.append((x,q))
    return q

def gain(p,s,t,f,g):
    if p==0:x=s+3*t-m+1;y=5*s+t-m
    else:x=s+3*t+1;y=5*s+t
    return f+g-ceiling(x)-ceiling(y)+p

def verify():
    assert ge(a-2) and ge(c-a-2) and ge(m-3-c-1)
    assert ge(b-2) and ge(m-3-b-1)
    assert 5*a+b==2*m+1 and c+3*b==2*m
    for p,M in enumerate((G0,G1)):
        for i,s in enumerate(S):
            for k,t in enumerate(T):assert gain(p,s,t,i,k)==M[i][k]
    for p,R in enumerate(([1,1,1,1],[0,1,1,2])):
        for k,t in enumerate(T):assert gain(p,m-2,t,3,k)==R[k]
    for p,R in enumerate(([1,1,1,1,1],[0,1,1,1,2])):
        for i,s in enumerate(S):assert gain(p,s,m-2,i,2)==R[i]
    for s,t,f,g in [(a-1,b,1,2),(c-1,b,2,2),(m-3,m-1,3,3),(a,b-1,2,1),(m-1,m-3,4,2)]:
        assert gain(1,s,t,f,g)==2
    return len(checks)

if __name__=='__main__':
    n=verify()
    print(f'PASS: {n} affine ceiling checks for every integer j>=2')
