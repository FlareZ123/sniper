"""Read exact signed C18 orbit list from central23_c18_agent83.cpp on stdin."""
from math import comb
import sys
N=comb(46,23); D=18; R=23
assert N==2**4*3**3*5**2*13*29*31*37*41*43

def layers(n):
    d=len(n); f=[[0]*d for _ in range(R+1)];f[0][0]=1
    seen=0
    for x,c in enumerate(n):
        for _ in range(c):
            seen+=1
            for k in range(min(seen,R),0,-1):
                for y in range(d):f[k][y]+=f[k-1][(y-x)%d]
    return f

def incidence(n):
    f=layers(n);assert f[R]==[N//D]*D
    a=[[0]*D for _ in range(D)]
    for x in range(D):
        if not n[x]:continue
        t=[1]+[0]*(D-1)
        for k in range(1,R):t=[f[k][y]-t[(y-x)%D] for y in range(D)]
        for y in range(D):a[y][x]=t[(y-x)%D]
    return a

class Module:
    """Affine system A*x=b over Z/p^e. eval(v) returns forced v*x if in row module."""
    def __init__(self,A,b,p,q):
        self.p=p;self.q=q;self.rows=[];self.rest=None;self.ok=True
        a=[[x%q for x in row]+[y%q] for row,y in zip(A,b)]
        i=0
        for c in range(D):
            j=next((j for j in range(i,D) if a[j][c]%p),None)
            if j is None:continue
            a[i],a[j]=a[j],a[i]
            u=pow(a[i][c],-1,q);a[i]=[x*u%q for x in a[i]]
            for j in range(D):
                if j!=i and a[j][c]:
                    z=a[j][c];a[j]=[(x-z*y)%q for x,y in zip(a[j],a[i])]
            self.rows.append(c);i+=1
        self.rows=list(zip(self.rows,a[:i]))
        tail=a[i:]
        if any(row[-1]%p for row in tail):self.ok=False;return
        assert all(x%p==0 for row in tail for x in row)
        if q>p:
            aa=[[x//p for x in row[:-1]] for row in tail]+[[0]*D]*i
            bb=[row[-1]//p for row in tail]+[0]*i
            self.rest=Module(aa,bb,p,q//p);self.ok=self.rest.ok
    def eval(self,v):
        assert self.ok
        p,q=self.p,self.q;v=[x%q for x in v];s=0
        for c,row in self.rows:
            z=v[c];v=[(x-z*y)%q for x,y in zip(v,row)];s=(s+z*row[-1])%q
        if q==p:return s if not any(v) else None
        if any(x%p for x in v):return None
        t=self.rest.eval([x//p for x in v]);return None if t is None else (s+p*t)%q

def lift(n,a,base,q):
    ans=[]
    for y,row in enumerate(a):
        target=(N//144)*(8*(y%2)+56) if base==2 else (N//54)*(3*(y%9)+27)
        t=(target-sum(z*n[x]*(x%base) for x,z in enumerate(row)))%(base*q)
        assert t%base==0;ans.append(t//base)
    return ans

# Independently verify the small C6 sign census used in C18 enumeration.
small=[]
for b in range(16):
    for c in range(16-b):
        a=15-b-c;n=[0]*6
        for x,s in enumerate((a,b,c)):
            n[x+3*(x%2)]=[16,15,15][x]-s
            n[x+3*(1-x%2)]=s
        if layers(n)[R]==[N//6]*6:small.append((a,b,c))
assert set(small)=={(15-2*j,j,j) for j in range(8)}

profiles=[tuple(map(int,line.split())) for line in sys.stdin if line.strip()]
assert len(profiles)==len(set(profiles))==90
linear=0;asym=[];survivors=[]
for b in profiles:
    assert len(b)==9 and sum(b)==15 and all(0<=x<=(6 if i==0 else 5) for i,x in enumerate(b))
    n=[0]*D
    for x in range(9):
        n[x+9*(x%2)]=(6 if x==0 else 5)-b[x]
        n[x+9*(1-x%2)]=b[x]
    A=incidence(n)
    u=Module(A,lift(n,A,2,8),2,8)
    v=Module(A,lift(n,A,9,3),3,3)
    if not u.ok or not v.ok:
        linear+=1;continue
    assert b[1:]==b[:0:-1]
    if b==(1,2,2,1,2,2,1,2,2):
        asym.append(b)
        # Three equal-size unions in a coset of the residual C2.
        assert b==(1,2,2,1,2,2,1,2,2)
        pairs=[(2,16),(4,14),(8,10)]
        assert len({sum(n[x] for x in pair) for pair in pairs})==1
        assert len({sum(x*n[x] for x in pair)%D for pair in pairs})==1
        mods=[Module(A,[0]*D,p,q) for p,q in ((5,25),(13,13),(29,29),(31,31),(37,37),(41,41),(43,43))]
        for pair in pairs[1:]:
            w=[int(x in pair)-int(x in pairs[0]) for x in range(D)]
            assert all(t.eval(w)==0 for t in mods)
            s2=sum(w[x]*n[x]*(x%2) for x in range(D));s3=sum(w[x]*n[x]*(x%9) for x in range(D))
            t=u.eval([2*x for x in w]);assert t is not None and t%2==0 and (s2+t)%8==0
            t=v.eval(w);assert t is not None and (s3+9*t)%27==0
        continue
    survivors.append(b)
print("COUNTS",linear,len(asym),len(survivors),file=sys.stderr);assert linear==29 and len(asym)==1 and len(survivors)==60
print('C6 exact PASS; C18 90 -> 61 -> 60; every survivor reflection-symmetric')
for b in survivors:print(*b)
