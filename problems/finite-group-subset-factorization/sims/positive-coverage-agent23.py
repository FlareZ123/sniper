"""Independent positive word census from the published witness data, p=5."""
from itertools import product, permutations, combinations
from math import prod
I=(1,0,0,1)
def mm(a,b):
    return tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%5 for i in range(2) for j in range(2))
def inv(a): return (a[3],-a[1]%5,-a[2]%5,a[0])
Q={I}
while True:
    Z=Q|{mm(a,b) for a in Q for b in [(0,1,4,0),(0,2,2,0)]}
    if Z==Q: break
    Q=Z
assert len(Q)==8
H=[I]+sorted(a for a in product(range(5),repeat=4) if a!=I and (a[0]*a[3]-a[1]*a[2])%5==1 and {mm(mm(a,q),inv(a)) for q in Q}==Q)
assert len(H)==24
ht={(i,j):H.index(mm(a,b)) for i,a in enumerate(H) for j,b in enumerate(H)}
def enc(x,y,h): return 25*h+5*x+y
def mul(i,j):
    h,v=divmod(i,25); k,w=divmod(j,25); x,y=divmod(v,5); u,z=divmod(w,5); a,b,c,d=H[h]
    return enc((x+a*u+b*z)%5,(y+c*u+d*z)%5,ht[h,k])
M=[[mul(i,j) for j in range(600)] for i in range(600)]
def exact(factors):
    P={0}; card=1
    for F in factors:
        assert len(set(F))==len(F) and len(F)>1
        card*=len(F); P={M[a][b] for a in P for b in F}
        if len(P)!=card: return False
    return P==set(range(600))
lines=[[enc(t,t*s%5,0) for t in range(5)] for s in range(5)]+[[enc(0,t,0) for t in range(5)]]
W=set()
def add(F):
    assert exact(F); w=tuple(map(len,F)); W.add(w);W.add(w[::-1])
for pos,tuples in enumerate([[(1,2,10,5,18),(1,19,2,5,6)],[(10,1,2,5,18)],[(1,2,10,5,18)],[(1,2,10,5,18)]]):
    for x,y,z,u,v in tuples:
        F=[[0,25*h] for h in (x,y,z)]; F.insert(pos,[0,25*u,25*v]);
        for a,b in combinations(range(6),2):
            w=list(map(len,F));w.insert(a,5);w.insert(b,5);w=tuple(w)
            if w in W: continue
            for A,C in product(lines,repeat=2):
                f=F[:];f.insert(a,A);f.insert(b,C)
                if exact(f): add(f);break
assert len(W)==54
f=lambda x,y,h:enc(x,y,H.index(h))
A=lines[-1];B=[0,f(0,0,(4,0,0,4))];C=[0,f(2,3,(0,1,4,0))];D=[0,f(4,3,(0,2,2,0))];E=[0,f(3,1,(1,1,2,3)),f(1,1,(3,4,3,1))];F=[0,f(0,0,(0,4,1,0)),f(3,4,(0,2,2,0)),f(1,1,(3,3,4,1)),f(3,3,(2,4,3,4))]
add([A,B,C,D,E,F]);assert len(W)==56
# Agent14's explicit refined prime word.
B1=[0,enc(3,0,9)];B2=[0,enc(0,0,1)];C=[0,enc(4,4,5),enc(4,2,7)];D1=[enc(0,1,9),enc(0,0,7),enc(4,2,2),enc(2,1,8),enc(0,0,4)];D2=[0,enc(1,3,19)]
add([A,B1,B2,C,D1,D2]);assert len(W)==58
P=set(permutations((2,2,2,3,5,5)))
def coarsen(words,k):
    return {tuple(prod(w[i:j]) for i,j in zip((0,)+s,s+(6,))) for w in words for s in combinations(range(1,6),k-1)}
for k in (3,4,5,6):
    a,b=coarsen(W,k),coarsen(P,k); print(k,len(a),len(b),sorted(b-a))
assert [len(coarsen(W,k)) for k in (3,4,5,6)]==[111,220,187,58]
assert coarsen(P,5)-coarsen(W,5)=={(5,2,3,4,5),(5,4,3,2,5),(5,2,6,2,5)}
print('PASS')
