"""Independent exact marked-map and Pell induced interval replay, no floats."""
from fractions import Fraction as F
from math import isqrt
from functools import total_ordering
@total_ordering
class Q:
    r=0
    def __init__(self,a=0,b=0):self.a=F(a);self.b=F(b)
    def __add__(self,y):
        y=y if isinstance(y,Q) else Q(y);return Q(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):return Q(-self.a,-self.b)
    def __sub__(self,y):return self+-asQ(y)
    def __rsub__(self,y):return asQ(y)+-self
    def __mul__(self,y):
        y=asQ(y);return Q(self.a*y.a+self.r*self.b*y.b,self.a*y.b+self.b*y.a)
    __rmul__=__mul__
    def __truediv__(self,y):
        y=asQ(y);return self*Q(y.a,-y.b)*F(1,y.a*y.a-self.r*y.b*y.b)
    def __eq__(self,y):y=asQ(y);return self.a==y.a and self.b==y.b
    def __lt__(self,y):
        z=self-asQ(y);a,b=z.a,z.b
        if a==0:return b<0
        if b==0:return a<0
        if a<0 and b<0:return True
        if a>0 and b>0:return False
        return a*a<self.r*b*b if a>0 else a*a>self.r*b*b
    def floor(self):
        D=10**30;S=isqrt(self.r*D*D);q=(self.a+self.b*F(S,D))//1
        while self<q:q-=1
        while not self<q+1:q+=1
        assert q<=self<q+1;return q
    def mod(self):return self-self.floor()
    def __repr__(self):return f'({self.a},{self.b})'
def asQ(y):return y if isinstance(y,Q) else Q(y)

def check(s,sign):
    r=s*s+sign;Q.r=r;alpha=Q(0,1);c=alpha/r;theta=alpha-s;beta=theta*sign;e=beta*beta
    w=c*(s if sign==1 else s-1);d=w+2*beta-1
    breaks=sorted((j*c).mod() for j in range(r));lo=1-c
    i=sum(t<=lo for t in breaks)-1
    C=min([r*lo-i]+[r*t-j for j,t in enumerate(breaks) if t>=lo])
    W=[]
    for i,(l,u) in enumerate(zip(breaks,breaks[1:]+[Q(1)])):
        v=min(u,(C+i)/r)
        if l<v:
            if W and W[-1][1]==l:W[-1]=(W[-1][0],v)
            else:W.append((l,v))
    if sign==1:
        expected=[(j*c,j*c+(s-j)*beta/r) for j in range(s)]
        atoms=[(j*c,(j+1)*c,1,0,2*s*s-s+j+2,s-j-1) for j in range(s-1)]
        atoms += [((s-1)*c,w-beta,1,0,2*s*s+1,0),(w-beta,1-beta,2,1,4*s*s+s+2,0),(1-beta,w,1,1,2*s*s+s+1,0)]
        psi=lambda y:e*(y+1-w)
    else:
        expected=[(j*c+(s-1)*beta*c,j*c+(s-1)*beta*c+(j+1)*beta/r) for j in range(s-1)]
        atoms=[(Q(0),d,2,-1,4*s*s-2*s,s-2),(d,beta,3,-1,6*s*s-2*s-1,s-2),(beta,c,1,0,2*s*s-s+1,s-2)]
        atoms += [(j*c,(j+1)*c,1,0,2*s*s-s+1+j,s-2-j) for j in range(1,s-1)]
        psi=lambda y:e*(1+y)
    assert W==expected,(r,W,expected)
    assert atoms[0][0]==0 and atoms[-1][1]==w and all(l<u for l,u,*_ in atoms)
    assert all(x[1]==y[0] for x,y in zip(atoms,atoms[1:]))
    def shifted_interval(l,u,n):
        z=l+n*theta;f=z.floor();return z-f,u+n*theta-f
    for l,u,n,m,g,k in atoms:
        for h in range(1,n):
            v,z=shifted_interval(l,u,h)
            assert w<=v and z<=1,(r,l,u,h,v,z)
        v,z=shifted_interval(l,u,n)
        assert 0<=v<z<=w and v==l+n*theta-m and z==u+n*theta-m
    B0,B1=psi(Q(0)),psi(w)
    assert 0<=B0<B1<=w
    counts=[];wordlengths=[]
    for l,u,n,m,g,k in atoms:
        a,b=psi(l),psi(u);L=(4*s*s+sign)*n+2*s*m
        count=[0]*len(atoms);h=0;steps=0
        while True:
            idx=next((i for i,(x,y,*_) in enumerate(atoms) if x<=a<b<=y),None)
            assert idx is not None,(r,l,u,a,b)
            x,y,ni,mi,*_=atoms[idx];count[idx]+=1;steps+=1
            a+=ni*theta-mi;b+=ni*theta-mi;h+=ni
            assert h<=L
            if h==L:
                assert a==psi(l+n*theta-m) and b==psi(u+n*theta-m)
                assert B0<=a<b<=B1
                break
            assert b<=B0 or B1<=a,(r,l,u,h,a,b)
        counts.append(count);wordlengths.append(steps)
    v=[b-a for a,b,*_ in atoms]
    assert all(sum(counts[j][i]*v[j] for j in range(len(v)))==v[i]/e for i in range(len(v)))
    P=[[int(x>0) for x in row] for row in counts]
    for n in range(1,len(P)**2+1):
        if all(all(row) for row in P):break
        P=[[int(any(P[i][k] and counts[k][j] for k in range(len(P)))) for j in range(len(P))] for i in range(len(P))]
    else:raise AssertionError(('not primitive',r))
    return len(atoms),sum(wordlengths),n
if __name__=='__main__':
    for s in range(1,13):
        for sign in [1,-1]:
            if s==1 and sign==-1:continue
            print(s*s+sign,check(s,sign),flush=True)
