"""All-j>=5 affine ceiling certificate for the fixed nine-variable family.
All inequalities are checked at 5 and by nonnegative slope, not by sampling.
Optional --lean emits kernel replay.
"""
from dataclasses import dataclass
import sys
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
    def lean(x):return f'({x.a} * j + ({x.b}))'

m=Aff(12,11);d=2*m;R1=Aff(14,6);R2=Aff(14,2)
S=[Aff(),Aff(2,0),Aff(4,2),Aff(8,6),m-1]
T=[Aff(),Aff(3,1),Aff(6,4),m-1]
G0=[[0,1,1,2],[1,2,1,1],[1,2,2,2],[1,1,2,2],[2,1,2,2]]
G1=[[1,0,1,1],[0,1,2,2],[1,2,2,2],[1,2,2,2],[1,2,2,3]]
checks=[]
def ge(x):return x.a>=0 and x(5)>=0
def ceiling(x):
    q=(x(5)+d(5)-1)//d(5)
    assert ge(q*d-x) and ge(x-(q-1)*d-1),(x,q)
    checks.append((x,q));return q
def gain(p,s,t,f,g):
    return f+g+3*p-ceiling(s+3*t-R1+p*m)-ceiling(5*s+t-R2+5*p*m)
def verify():
    for X in (S,T):
        for a,b in zip(X,X[1:]):assert ge(b-a-1)
    U3=Aff(6,4);U5=Aff(10,8);V3=Aff(9,7)
    assert ge(U3-S[2]-1) and ge(S[3]-U3-1)
    assert ge(U5-S[3]-1) and ge(m-3-U5)
    assert ge(V3-T[2]-1) and ge(m-3-V3)
    for p,M in enumerate((G0,G1)):
        for i,s in enumerate(S):
            for k,t in enumerate(T):assert gain(p,s,t,i,k)==M[i][k]
    for p,R in enumerate(([1,0,1,1],[0,1,1,2])):
        for k,t in enumerate(T):assert gain(p,m-2,t,3,k)==R[k]
    for p,R in enumerate(([1,1,1,1,1],[0,1,1,1,2])):
        for i,s in enumerate(S):assert gain(p,s,m-2,i,2)==R[i]
    for s,t,f,g in [(U3,T[2],2,2),(U5,T[2],3,2),(S[2],V3,2,2)]:assert gain(0,s,t,f,g)==2
    assert S[3]+3*T[2]+m-R1==d+1
    assert 5*S[2]+T[2]+5*m-R2==3*d+1
    assert gain(1,S[3],T[2],3,2)==2 and gain(1,S[2],T[2],2,2)==2
    for s,t,c0,c1 in [(2*m-2,m-1,2,5),(m-1,2*m-2,3,3),(m-1,m-1,2,3),(2*m-1,m-1,2,5),(2*m-1,m-2,2,5),(m-1,2*m-1,3,3),(m-2,2*m-1,3,3)]:
        assert ceiling(s+3*t-R1)==c0 and ceiling(5*s+t-R2)==c1
    return len(checks)
def lean():
    print('''import Std
namespace FixedNineEndpoint71
set_option maxHeartbeats 0

def cdiv (x d : Int) : Int := (x+d-1)/d

theorem cdiv_eq (x d q : Int) (hd : 0 < d)
    (hl : (q-1)*d < x) (hu : x <= q*d) : cdiv x d = q := by
  unfold cdiv
  apply Int.le_antisymm
  · apply (Int.ediv_le_iff_le_mul hd).2
    omega
  · apply (Int.le_ediv_iff_mul_le hd).2
    have he : (q-1)*d = q*d-d := by rw [Int.sub_mul, Int.one_mul]
    omega
''')
    unique=list(dict.fromkeys(checks))
    print('theorem all_affine_ceilings (j : Int) (hj : 5 <= j) :')
    print(' ∧\n'.join(f'    cdiv {x.lean()} (24*j+22) = {q}' for x,q in unique)+' := by')
    print('  repeat (first | apply And.intro | apply cdiv_eq <;> omega)')
    print('#print axioms cdiv_eq\n#print axioms all_affine_ceilings\nend FixedNineEndpoint71')
if __name__=='__main__':
    n=verify()
    if '--lean' in sys.argv:lean()
    else:print(f'PASS: {n} affine ceiling checks, {len(set(checks))} distinct, for every integer j>=5')
