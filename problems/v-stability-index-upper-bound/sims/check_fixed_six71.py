"""All-j>=125 exact arithmetic for fixed six-variable endpoint obstruction."""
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
J=125;m=Aff(80,7);d=2*m;R1=Aff(123,-3);R2=Aff(94,-27)
S=[Aff()]+[Aff(5*i,7*i//16-1) for i in range(1,17)]
T=[Aff()]+[Aff(16*i,7*i//5-1) for i in range(1,6)]
checks=[]
def ge(x):return x.a>=0 and x(J)>=0
def ceiling(x):
    q=(x(J)+d(J)-1)//d(J)
    assert ge(q*d-x) and ge(x-(q-1)*d-1),(x,q)
    checks.append((x,q));return q
def gain(p,s,t,f,g):return f+g+15*p-ceiling(s+7*t-R1+p*m)-ceiling(29*s+t-R2+29*p*m)
def verify():
    assert ge(R1) and ge(d-1-R1) and ge(R2) and ge(d-1-R2)
    for X in (S,T):
        for a,b in zip(X,X[1:]):assert ge(b-a-1)
    assert S[-1]==T[-1]==m-1
    for p in (0,1):
        M=[[gain(p,s,t,i,k) for k,t in enumerate(T)] for i,s in enumerate(S)]
        for i,row in enumerate(M):
            for k,g in enumerate(row):
                assert g<=2 or (p==1 and i==16 and k==5 and g==3)
        assert M[16][5]==2+p
        assert (M[0][5],M[16][0])==((2,2) if p==0 else (1,1))
        assert max(M[0][:(6 if p else 5)])<=1
        assert max(row[0] for row in M[:(17 if p else 16)])<=1
        Rs=[gain(p,m-2,t,15,k) for k,t in enumerate(T)]
        Rt=[gain(p,s,m-2,i,4) for i,s in enumerate(S)]
        assert max(Rs[:(5 if p else 6)])<=1 and max(Rt[:(16 if p else 17)])<=1
        if p:assert Rs[-1]==Rt[-1]==2
        if '--tables' in sys.argv:
            print('p',p,'rows')
            print('\n'.join(''.join(map(str,row)) for row in M));print('source rows',Rs,Rt)
    assert S[15]+m+7*T[4]-R1==3*d+1
    assert 29*(S[14]+m)+T[4]-R2==27*d+1
    assert gain(1,S[15],T[4],15,4)==2 and gain(1,S[14],T[4],14,4)==2
    assert ge(m-3-S[15]) and ge(m-3-S[14]) and ge(m-1-T[4])
    for s,t,c0,c1 in [(2*m-2,m-1,4,29),(m-1,2*m-2,7,15),(m-1,m-1,4,15),(2*m-1,m-1,4,29),(2*m-1,m-2,4,29),(m-1,2*m-1,7,15),(m-2,2*m-1,7,15)]:
        assert ceiling(s+7*t-R1)==c0 and ceiling(29*s+t-R2)==c1
    return len(checks)
def lean():
    print('''import Std
namespace FixedSixEndpoint71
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
    for index in range(0,len(unique),40):
        print(f'theorem block_{index//40} (j : Int) (hj : {J} <= j) :')
        print(' ∧\n'.join(f'    cdiv {x.lean()} (160*j+14) = {q}' for x,q in unique[index:index+40])+' := by')
        print('  repeat (first | apply And.intro | apply cdiv_eq <;> omega)')
        print(f'#print axioms block_{index//40}')
    print('end FixedSixEndpoint71')
if __name__=='__main__':
    n=verify()
    if '--lean' in sys.argv:lean()
    else:print(f'PASS: {n} affine ceiling checks, {len(set(checks))} distinct, for every integer j>={J}')
