from fractions import Fraction as Q
W = (14, 21, 9, 19)
D = 46608440292533742348236717243602531558253093722435436561349111800102746939786021251
N = (10782025551712221410165389075877595130468930743620362805609501154340769595769509231,
     17743005838957980627915327462194541650932603311600695711446412799294175517565323787,
     26448454324957019876901143428015998924568941689471490570940877577315808168711248419, D)
X = tuple(Q(n,D) for n in N)
r = (Q(137,250), Q(1,4), Q(137,250), Q(1,4))
A, B, C, E = (23,21,85,64), (31,21,85,64), (31,20,85,64), (23,20,85,64)
word = [A]*9 + [B] + [C]*5 + [E] + [A]*5
states = []
lo, hi = [Q(10)]*2, [Q(0)]*2
x = X
for mode in word:
    assert 0 < x[0] < x[1] < x[2] < x[3] == 1
    assert x not in states
    states.append(x)
    y = []
    for i in range(4):
        mask = num = den = 0
        for j in range(4):
            for k, s in enumerate((1,-1)):
                dist = abs(x[i]-s*x[j])
                assert dist != r[i]
                g = int(i in (0,2))
                if dist < r[i]:
                    mask |= 1 << (2*j+k)
                    num += W[j]*s*x[j]
                    den += W[j]
                    hi[g] = max(hi[g],dist)
                else:
                    lo[g] = min(lo[g],dist)
        assert mask == mode[i] and den > 0
        y.append(num/den)
    x = tuple(y)
assert x == X
assert hi[0] < Q(249,1000) < r[1] < Q(276,1000) < lo[0]
assert hi[1] < Q(547,1000) < r[0] < Q(549,1000) < lo[1]
print('PASS: 126 agents, 2 radii, least period 21, 672 strict comparisons')
