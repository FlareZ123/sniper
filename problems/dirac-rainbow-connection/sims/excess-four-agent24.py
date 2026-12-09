"""Local cyclic affine pattern and exact global certificates for excess four."""
from itertools import combinations
from fractions import Fraction as Q

def check(h,d):
    classes=[frozenset((i,(-i-d)%h)) for i in range(h) if i<=(-i-d)%h]
    pats=[]
    full=(1<<h)-1
    targetmask=full^(1<<((-d)%h))
    def mask(s):return sum(1<<i for i in s)
    def rot(s,i):return ((s<<i)|(s>>(h-i)))&full
    for k in (1,2):
        for c in combinations(range(len(classes)),k):
            F=frozenset().union(*(classes[i] for i in c)); fm=mask(F)
            cm=sum(1<<i for i in c)
            pats.append((cm,F,fm))
    cases=0
    for k in range(4):
        for c in combinations(range(len(classes)),k):
            Y=frozenset().union(*(classes[i] for i in c))
            if len(Y)>(4 if h<26 else 5):continue
            ym=mask(Y);used=0;good=0
            for cm,F,fm in pats:
                if cm&used or fm&ym:continue
                A=full^(fm|ym)
                sums=0
                for f in F:sums|=rot(A,f)
                if sums&targetmask!=targetmask:continue
                used|=cm;good+=1
                if good==3:break
            if good<3:
                valid=[]
                for cm,F,fm in pats:
                    if fm&ym:continue
                    A=full^(fm|ym);sums=0
                    for f in F:sums|=rot(A,f)
                    if sums&targetmask==targetmask:valid.append(cm)
                assert any(not(a&b or a&c or b&c) for a,b,c in combinations(valid,3)),(h,d,Y,len(valid))
            cases+=1
    return cases

cases=0
for h in range(21,71):
    for d in range(1+(h%2==0)):cases+=check(h,d)
print('cyclic small-hole affine cases',cases)

def deficit(t):
    c=10
    ordinary=c*t+(4*t*t-2*t)//3
    small=2*c*t+max(0,2*t-c)**2//4
    half=max((t-l)*(20 if l<=6 else 25 if l<=8 else max(50,8*l+15))+l*(c+l) for l in range(0,t,2))
    return max(ordinary,small,half)

def V(k):
    E=4+k
    return Q(3 if (E+1)%6==0 else 2,2**(E-E//6+1))

H=Q(0)
for k in range(1,129):
    a=V(k-1)-2*V(k)+V(k+1)
    assert a>=0
    d=deficit(2*k)
    assert d<=40*k*k+160*k
    H+=a*d/4
j=64
M0=Q(2,2**j); M1=Q(2*j+2,2**j); M2=Q(2*j*j+4*j+6,2**j)
H+=Q(3,4)*(320*M2+1120*M1+680*M0)
assert H<Q(4,5)
for l,delta in [(3,Q(1,16)),(4,Q(1,16)),(5,Q(1,64))]:
    for k in range(16):
        E=4+k
        assert Q(1,2**(E-E//l))-V(k)<=delta
    E=20
    assert Q(1,2**(E-E//l))<delta
assert Q(4,5)+Q(1,16)+Q(1,16)+2*Q(1,64)<1
print('global envelope',float(H),'total strict upper bound',Q(4,5)+Q(5,32))
