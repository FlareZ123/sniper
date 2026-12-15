"""Exact rational certificate for the nine-bead replacement lemma."""
from fractions import Fraction as F
from math import comb

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a
def add(a,b):
    return trim([ (a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                   for i in range(max(len(a),len(b))) ])
def scale(a,c): return trim([c*x for x in a])
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)
def power(a,n):
    b=[F(1)]
    for _ in range(n): b=mul(a,b)
    return b
class R:
    def __init__(self,a,b=(1,)):
        self.a=list(map(F,a)); self.b=list(map(F,b))
    def __add__(self,o):
        if not isinstance(o,R): o=R([o])
        return R(add(mul(self.a,o.b),mul(o.a,self.b)),mul(self.b,o.b))
    __radd__=__add__
    def __neg__(self): return R(scale(self.a,-1),self.b)
    def __sub__(self,o): return self+-o
    def __rsub__(self,o): return -self+o
    def __mul__(self,o):
        if not isinstance(o,R): o=R([o])
        return R(mul(self.a,o.a),mul(self.b,o.b))
    __rmul__=__mul__
    def __truediv__(self,o):
        if not isinstance(o,R): o=R([o])
        return R(mul(self.a,o.b),mul(self.b,o.a))
    def __rtruediv__(self,o): return R([o])/self
    def __pow__(self,n): return R(power(self.a,n),power(self.b,n))
    def equal(self,o): return mul(self.a,o.b)==mul(o.a,self.b)
def shift(a,L,U):
    out=[F(0)]
    for i,c in enumerate(a): out=add(out,scale(power([L,U-L],i),c))
    return out
def bernstein(a,L,U):
    t=shift(a,L,U); n=len(a)-1
    t=t+[F(0)]*(n+1-len(t))
    return [sum(t[i]*F(comb(k,i),comb(n,i)) for i in range(k+1))
            for k in range(n+1)]
def inverse(M):
    n=len(M)
    X=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        k=next(k for k in range(i,n) if X[k][i])
        X[i],X[k]=X[k],X[i]
        p=X[i][i]; X[i]=[x/p for x in X[i]]
        for j in range(n):
            if j!=i:
                p=X[j][i]; X[j]=[x-p*y for x,y in zip(X[j],X[i])]
    return [row[n:] for row in X]
def bead():
    n=9; p=0; q=1
    E=[(i,j) for i in range(n) for j in range(i+1,n) if (i,j)!=(p,q)]
    L=[[0]*n for _ in range(n)]
    for i,j in E:
        L[i][i]+=1; L[j][j]+=1; L[i][j]-=1; L[j][i]-=1
    v=[i for i in range(n) if i!=q]
    M=inverse([[L[i][j] for j in v] for i in v])
    U=[[F(0)]*n for _ in range(n)]
    for i,k in enumerate(v):
        for j,l in enumerate(v): U[k][l]=M[i][j]
    t=[U[i][p] for i in range(n)]; a=t[p]
    J=sum((U[i][i]-U[j][i])**2+(U[j][j]-U[i][j])**2 for i,j in E)
    C1=sum((t[i]*(U[i][i]-U[j][i])-t[j]*(U[j][j]-U[i][j]))*(t[i]-t[j]) for i,j in E)
    C2=a*a+sum((t[i]**2+t[j]**2)*(t[i]-t[j])**2 for i,j in E)
    assert (a,J,C1,C2)==(F(2,7),F(212,189),F(3,49),F(34,343))
    return a,J,C1,C2
def main():
    a,J,c1,c2=bead(); r=R([0,1]); x=1+r; D=2+a+r
    P=2*(1/x-1/D); Q=1/x**2-1/D**2
    E=J+((1+a)**2+x**2+c2)/D**2-2*c1/D
    B=9*F(1674427,8769900)
    base=B-E+Q*(r*r+2*r**3/3)-P*2*r*r/3
    m1=base-(P/r-Q)*49*r**3/192
    m2=base-(P/r-Q)*r/3
    mt=B-E-P*(r+r*r)/2+Q*(r*r+2*r**3/3)
    p1=[39911345152,132425235712,46280360976,-79183538351,-24958437392]
    p2=[-5082734528,7913203860,780607551,-1559902337]
    pt=[2494459072,-3089213168,-3855915489,-305720186,97608763]
    d1=scale(mul(power([1,1],2),power([16,7],2)),1262865600)
    d2=scale(mul([1,1],power([16,7],2)),78929100)
    dt=scale(mul(power([1,1],2),power([16,7],2)),78929100)
    assert m1.equal(R(p1,d1)) and m2.equal(R(p2,d2)) and mt.equal(R(pt,dt))
    b1=bernstein(p1,F(0),F(8,7)); b2=bernstein(p2,F(8,7),F(2))
    bt=shift(pt,F(17,2),F(19,2))
    assert min(b1)>0 and min(b2)>0 and min(bt)>0
    print("bead coefficients",a,J,c1,c2)
    print("Bernstein I",b1)
    print("Bernstein II",b2)
    print("tail shifted powers",bt)
    print("PASS exact polynomial identities and strict positivity")
if __name__=="__main__": main()
