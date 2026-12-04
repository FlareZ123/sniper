from fractions import Fraction as F

def row_sort(a):
    return sorted(map(tuple,a))

def col_sort(a):
    return list(zip(*sorted(zip(*a))))

def time(a, first='row'):
    a=list(map(tuple,a))
    for t in range(1,2*min(len(a),len(a[0]))+3):
        a=(row_sort if (t%2==1)==(first=='row') else col_sort)(a)
        if a==row_sort(a) and a==col_sort(a): return t
    raise AssertionError('termination bound')

def witness(n):
    a=[[1]*n for _ in range(n)]
    for i,j in [(0,0),(0,2),(n-1,1),(n-2,n-1)]+[(i,j) for i in range(1,n-2) for j in (i+1,i+2)]:
        a[i][j]=0
    return list(map(tuple,a))

for n in range(3,81):
    a=witness(n)
    at=list(zip(*a))
    assert len(set(a))==n and len(set(at))==n
    assert all(any(row) for row in a+at)
    assert time(a)==2*n-3
    assert time(at,'col')==2*n-3
print('PASS path witnesses n=3..80, both orientations')

states={tuple(range(1,7)):1}
for v in range(128):
    nxt={}
    for rem,w in states.items():
        nxt[rem]=nxt.get(rem,0)+w
        bits=[((v>>j)&1,(v>>(j-1))&1) for j in rem]
        if (1,0) not in bits:
            nr=tuple(j for j,p in zip(rem,bits) if p[0]==p[1])
            nxt[nr]=nxt.get(nr,0)+w
    states=nxt
p=F(states[()],2**128)
u=F(sum(states.values()),2**128)
lo=p-F(1,2**63)
assert p==F(601034929054762475808439601861885671,1329227995784915872903807060280344576)
assert u==F(38466235459504798464251687332287719009,85070591730234615865843651857942052864)
assert lo>F('0.45216842480047849264') and u<F('0.45216842480047849290')
print('PASS independent tuple-state occupancy bracket')
