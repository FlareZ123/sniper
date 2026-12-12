from itertools import product, combinations
from math import gcd

d=46
u=(2,14,22,0,0,0,1,7)
v=(0,0,0,2,6,32,5,1)
grid=list(product(range(46),range(23)))

def residues(r,s,t):
    return tuple((x+s*a+t*b)%d for x,a,b in zip(r,u,v))

def capacity(a):
    assert min(a)>=0
    best=0
    for p in range(min(x//z for x,z in zip(a,u) if z)+1):
        for q in range(min(x//z for x,z in zip(a,v) if z)+1):
            b=[x-p*y-q*z for x,y,z in zip(a,u,v)]
            if min(b)>=0: best=max(best,p+q+sum(x//d for x in b))
    return best

def witness(r,S,T,expected):
    assert min(sum(residues(r,s,t)) for s,t in grid)==sum(r)
    hits=[]
    for i in range(len(r)):
        h=next((s,t) for s,t in product(range(S+1),range(T+1))
               if sum(residues(r,s,t))==sum(r) and residues(r,s,t)[i]==d-1)
        hits.append(h)
    a=tuple(S*x+T*y+z for x,y,z in zip(u,v,r))
    k=S+T+1
    assert sum(a)-d*k+1==expected
    for m in (0,1,46,87):
        b=list(a); b[0]+=m*d
        assert capacity(b)==k+m-1
        for i in range(len(b)):
            c=b.copy(); c[i]+=1
            assert capacity(c)==k+m
    print("socle",a,"power",k,"defect",expected,"tight hits",hits)

def greedy(y,order):
    z=[residues(y,s,t) for s,t in grid]
    B=[(sum(a)-sum(y))//d for a in z]
    assert all(b>=0 for b in B)
    delta=[0]*len(y)
    for i in order:
        delta[i]=min([d-1-y[i]]+[d-1-a[i] for a,b in zip(z,B) if b==0])
        B=[b-int(a[i]+delta[i]>=d) for a,b in zip(z,B)]
    r=tuple(x+dx for x,dx in zip(y,delta))
    assert min(sum(residues(r,s,t)) for s,t in grid)==sum(r)
    for i,x in enumerate(r):
        if x<d-1:
            a=list(r);a[i]+=1
            assert min(sum(residues(a,s,t)) for s,t in grid)<sum(a)
    return r

def dominance_fail(w,c):
    m=23
    target=[s-(m+c*(s+1)+1)//(2*m)-int(s>=m-2) for s in range(m)]
    for i,j in combinations(range(len(w)),2):
        z=[m-a+gcd(m,a) if k in (i,j) else gcd(m,a) for k,a in enumerate(w)]
        caps=[sum((a*s-b)//m+1 for a,b in zip(w,z)) for s in range(m)]
        print("carry pair",i,j,"phase",z,"violation",next((s,caps[s],target[s]) for s in range(m) if caps[s]<target[s]))

if __name__=="__main__":
    old=(91,615,991,101,275,1407,252,344)
    assert sum(old)-46*87+1==75
    y=tuple((a-45*b-22*c)%46 for a,b,c in zip(old,u,v))
    assert y==(1,31,1,11,5,13,5,7)
    assert greedy(y,[3,6,7,5,2,1,4,0])==(3,39,1,45,7,13,5,7)
    witness((3,39,1,45,7,13,5,7),25,14,75)
    witness((11,9,3,13,3,7,45,22),23,17,68)
    dominance_fail((1,7,11),7)
    dominance_fail((1,3,16),5)
    print("PASS")
