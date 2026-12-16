"""Integer-only replay for the 213467-element deterministic NCI counterexample."""
from collections import Counter
from itertools import combinations
V, R, G, W, N, DELETED = 4161, 65, 57, 13, 189, 57
D = [0,1,49,88,134,231,252,297,449,457,464,475,522,606,786,841,
     1013,1136,1141,1153,1215,1253,1255,1351,1394,1426,1429,1454,1498,
     1521,1580,1686,1715,1757,1847,2022,2151,2167,2181,2203,2244,2297,
     2465,2576,2742,2825,2935,2962,3016,3124,3279,3340,3525,3535,3559,
     3650,3683,3759,3763,3772,3955,4041,4105,4111,4142]
assert len(D)==len(set(D))==R
assert all(0<=d<V for d in D)
assert sorted((x-y)%V for x in D for y in D if x!=y)==list(range(1,V))
assert Counter(d%G for d in D)=={i:9 if i==1 else 1 for i in range(G)}
marks=sorted([d for d in D if d%G==1]+[d for d in D if d%G!=1][:4])
assert marks==[0,1,49,88,134,457,1141,1255,1426,2167,3535,3763,4105]
triples=sorted({tuple(sorted((a+i)%13 for a in b)) for b in [(0,1,4),(0,2,7)] for i in range(13)})
assert len(triples)==26
assert sorted(e for b in triples for e in combinations(b,2))==list(combinations(range(13),2))
chosen=triples[:14]
covered={e for b in chosen for e in combinations(b,2)}
edges=[e for e in combinations(range(13),2) if e not in covered]+chosen
assert len(edges)==50 and sum(len(e)-1 for e in edges)==64
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
ROWS=[(-16,10,16,-3,-3,2,12,6,18,0),
      (-28,28,28,-6,-3,-4,0,0,24,36),
      (-8,8,8,-2,-1,0,4,0,8,8)]
for A,B,C,E,F,J,z,la,mu,nu in ROWS:
    assert min(z,la,mu,nu)>=0 and 2*z+la+mu+nu>0
    for x in range(R+1):
        for y in range(R+1-x):
            lhs=A+B*x+C*y+E*x*(x-1)+F*y*(y-1)+J*x*y
            rhs=(z+la)*(x>=2)+(z+mu)*(y>=2)+z*(x==y==1)+nu*(x+y>=2)
            assert lhs<=rhs
for h in (3,4,5):
    for x in range(R+1):
        assert 2*h*(x-1)-x*(x-1)<=h*(h-1)*(x>=2)
def ceildiv(a,b): return -(-a//b)
def H(t): return W*t-max(0,t-G)
def single(t):
    return max(ceildiv(2*h*(R*t-V)-t*(t-1),h*(h-1)) for h in (3,4,5))-H(t)
def joint(s,t,row):
    A,B,C,E,F,J,z,la,mu,nu=row
    return ceildiv(A*V+B*R*s+C*R*t+E*s*(s-1)+F*t*(t-1)+J*s*t-(z+la)*H(s)-(z+mu)*H(t)-nu*H(s+t),2*z+la+mu+nu)
profiles=[(s,t) for s in range(1,N) for t in range(s,N) if s+t>=N]
assert len(profiles)==8930
residual=[(s,t) for s,t in profiles if max(single(s),single(t),single(s+t))<58]
assert len(residual)==2450
minimum=min(max(single(s),single(t),single(s+t),*(joint(s,t,row) for row in ROWS)) for s,t in profiles)
assert minimum==58
full=V+51*V+2
reduced=V+51*(V-DELETED)+2
assert full==216374 and reduced==213467 and DELETED<minimum
assert V-1-64*(V-DELETED)==-258496
print('PASS: 4160 ordered differences; 57 Baer groups; 50-edge gadget; 3 exact local rows; 8930 splits; 2450 residuals; minimum',minimum,'full',full,'delete',DELETED,'reduced',reduced)
