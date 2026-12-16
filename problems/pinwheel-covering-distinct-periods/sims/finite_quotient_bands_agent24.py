from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import lru_cache

# Independent finite-state longest-run computation, None = unbounded.
@lru_cache(None)
def longest(periods):
    groups = sorted(set(periods))
    start = tuple((0,)*periods.count(p) for p in groups)
    memo, visiting = {}, set()
    def dfs(s):
        if s in visiting: return None
        if s in memo: return memo[s]
        visiting.add(s)
        best = 0
        for i,p in enumerate(groups):
            if s[i][0] != 0: continue
            nxt = [tuple(max(0,v-1) for v in g) for g in s]
            nxt[i] = tuple(sorted(nxt[i][1:]+(p-1,)))
            child = dfs(tuple(nxt))
            if child is None:
                visiting.remove(s); memo[s]=None; return None
            best=max(best,child+1)
        visiting.remove(s); memo[s]=best; return best
    return dfs(start)

cases=0
for prefix,L in [((2,),2),((3,3),3),((2,3),4),((2,4),4),((2,5,5),6),((2,5,6),6),((3,3,6),6),((2,3,9,10),12)]:
    assert longest(tuple(sorted(prefix))) == L-1
    for n in range(4):
        for residual in combinations_with_replacement(range(1,10),n):
            B=tuple(sorted((p+L-1)//L for p in residual))
            v=longest(B)
            target=None if v is None else L*(v+1)-1
            actual=longest(tuple(sorted(prefix+residual)))
            assert actual == target, (prefix,residual,actual,target)
            cases+=1
print('PASS exact finite-state quotient',cases,'cases')

H=F(2513,2000)
# Monotonicity then supplies all k>=9 from the k=9 comparison.
T9=sum((F(1,2**j+1) for j in range(8)),F())+F(1,256)
assert T9-H-F(1,512)==F(130096873,60211008000)>0
H2=F(61,50)
T6=sum((F(1,2**j+1) for j in range(5)),F())+F(1,32)
T7=sum((F(1,2**j+1) for j in range(6)),F())+F(1,64)
P4=sum((F(1,2**j+1) for j in range(4)),F())
M6=P4+F(1,33)+F(3,65)
assert M6-H2>0 and T7-H2>F(1,128)
assert (F(8,9)-F(1,6)-F(1,4))*F(7,25)>F(1,8)
assert (F(4,5)-F(1,6)-F(3,10))*F(3,13)>F(1,16)
assert (F(2,3)-F(1,6)-F(1,20)-F(5,72)-F(1,16))*F(1,7)>F(1,32)
assert F(16,35)>F(1,4)
assert F(16,33)+F(48,65)>F(73,60)>F(6,5)
assert F(1,120)>F(1,256)
assert F(307,1170)>F(1,4) and F(2981,8190)>F(1,4)
assert (F(1,2)-F(1,6)-F(1,20)-F(5,72)-F(1,16))/4 == F(109,2880)>F(1,64)
assert 16-30*F(1,8)-19*F(1,64)-3*F(1,512)==F(6117,512)>0
assert (2+F(1,8))*(4+F(1,8))<10

# Finite arithmetic diagnostic for all three new structural thresholds.
count=0
for eta in [F(i,8*16) for i in range(1,17)]:
    def H_b(b): return F(b-1,b-1+eta)+F(1,b)
    W0=F(1,2+eta)+F(3,4+eta)
    B2=F(1,1+eta)+F(1,2)
    assert B2>H_b(3)>H_b(4)>W0
    assert B2-W0<F(1,4)
    for p in range(3,41):
        for q in range(p+1,42):
            for x in range(1,p):
                y=((p-x)*q-1)//p
                if y==0: continue
                W=F(x,p-1+eta)+F(y,q-1+eta)
                assert W<H_b(3)
                if (p,x)!=(3,2): assert W<H_b(4)
                if (p,x) not in [(3,2),(4,3)]:
                    assert W<=W0
                    assert (W==W0)==((p,x,q,y)==(3,1,5,3))
                count+=1
print('PASS weighted residual diagnostic',count,'two-team maxima')
