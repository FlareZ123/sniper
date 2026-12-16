"""Exact all-j>=5 ceiling certificate for earlier same-defect occurrence in fixed n=9."""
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
m=Aff(12,11);d=2*m;R1=Aff(21,20);R2=Aff(13,6)
S=[Aff(),Aff(2,0),Aff(8,6),Aff(10,8),m-1]
T=[Aff(),Aff(2,2),Aff(5,5),Aff(11,11)]
M=[[0,1,2,2],[1,2,2,2],[0,1,1,2],[1,2,2,2],[2,2,2,2]]
checks=[]
def ge(x):return x.a>=0 and x(5)>=0
def ceiling(x):
    q=(x(5)+d(5)-1)//d(5)
    assert ge(q*d-x) and ge(x-(q-1)*d-1),(x,q)
    checks.append((x,q));return q
def gain(s,t,f,g):return f+g-ceiling(s+3*t-R1)-ceiling(5*s+t-R2)
def verify():
    for X in (S,T):
        for a,b in zip(X,X[1:]):assert ge(b-a-1)
    assert ge(T[1]-1) and ge(m-1-T[3])
    for i,s in enumerate(S):
        for k,t in enumerate(T):assert gain(s,t,i,k)==M[i][k]
    for s,t,f,g in [(m-2,T[3],3,3),(Aff(4,2),T[2],1,2),(Aff(6,4),T[2],1,2),(S[3],Aff(8,8),3,2),(S[3],Aff(11,10),3,2)]:
        assert ge(s-S[f]) and (f==4 or ge(S[f+1]-s-1))
        assert ge(t-T[g]) and (g==3 or ge(T[g+1]-t-1))
        assert gain(s,t,f,g)==2
    assert S[4]+3*T[3]-R1==d+1
    assert 5*S[3]+T[3]-R2==2*d+1
    assert ceiling(4*(m-1)-R1)==2 and ceiling(6*(m-1)-R2)==3
    return len(checks)
def lean():
    print('''import Std
namespace EarlierFixedNine71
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
    print('#print axioms cdiv_eq\n#print axioms all_affine_ceilings\nend EarlierFixedNine71')
if __name__=='__main__':
    n=verify()
    if '--lean' in sys.argv:lean()
    else:print(f'PASS: {n} affine ceiling checks, {len(set(checks))} distinct, for every integer j>=5')
