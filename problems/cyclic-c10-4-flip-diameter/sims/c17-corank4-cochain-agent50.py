"""Integer-only fixed-witness certificate for diameter C(17,12)."""
from itertools import combinations
from math import comb
n,L,k=17,7,84
A=25608129217847388203944392267052565707660029016665630234899200
B=15133022575755178897598304418763559660146334525047178271
ENCODED="-------------0------------0---------0++------000++-----0++++---0+++++--++++++0++++++++++00++++++0++++++++-----------0+---------0++-----0+++++----0+++++---0+++++00+++++++++++++++++++00+++++++++++++-------0++++-----0+++++---0++++++-0+++++++++++++0+++++++++0++++++++++0+++0++++---0+++++++--0++0++0+-0+++++++++++0+++++++++++++0++++0+++0++++++++--++++++0+000+++++++++++++++0+++++++++++++++++++++++++0++++++0+++++++0+++++++++++++++++++++++++++00-++++++++++0++0++++++++++++++++++0---+++++++++++++++++++++0+-----++++++++++0+++-0-----+++0-0-0---------------------------"
def separated(t):
    return min([b-a for a,b in zip(t,t[1:])]+[n+t[0]-t[-1]])>=2
faces=[t for t in combinations(range(n),L) if separated(t)]
assert len(faces)==204
def intertwines(a,b):
    return (all(a[i]<b[i] and (i+1==L or b[i]<a[i+1]) for i in range(L))
         or all(b[i]<a[i] and (i+1==L or a[i]<b[i+1]) for i in range(L)))
def decode(x):
    assert x>>len(faces)==0
    T={f for i,f in enumerate(faces) if x>>i&1}
    assert len(T)==k
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
    return T
TA,TB=decode(A),decode(B)
omitted=list(combinations(range(n),4))
assert len(ENCODED)==comb(n-1,3)
z=dict(zip((o for o in omitted if 0 in o),map({"-":-1,"0":0,"+":1}.__getitem__,ENCODED),strict=True))
def weight(o):return z.get(o,0)
for R in combinations(range(n),3):
    Q=[v for v in range(n) if v not in R]
    assert abs(sum((-1)**i*weight(tuple(sorted(R+(x,)))) for i,x in enumerate(Q)))<=1
def chain(T):
    return [o for o in omitted if all(t in T for t in faces if not set(t).intersection(o))]
CA,CB=chain(TA),chain(TB)
assert len(CA)==len(CB)==210
wA,wB=sum(map(weight,CA)),sum(map(weight,CB))
assert (wA,wB)==(-34,64)
assert wB-wA==2*k-(2*L*k+n-1)//n==98
assert max(sum(v in t for t in TA)+sum(v in t for t in TB) for v in range(n))==70
print("Integer cochain:",len(z),"weights;",comb(n,3),"circuit inequalities;",len(CA),len(CB),"cells;",wA,wB,"potential; exact diameter",wB-wA)
