# No game enumeration: direct 9-point attack certificate, all translations.
from itertools import combinations
N=27
coords=[(i%3,(i//3)%3,i//9) for i in range(N)]
idx={v:i for i,v in enumerate(coords)}
def add(a,b):return tuple((x+y)%3 for x,y in zip(a,b))
def scale(k,a):return tuple(k*x%3 for x in a)
def u(a):x,y,z=a;return z,(x+z)%3,y
def mult(a,b):return add(add(scale(a[0],b),scale(a[1],u(b))),scale(a[2],u(u(b))))
squares={mult(a,a) for a in coords[1:]}
O=[[add(coords[j],scale(2,coords[i])) in squares for j in range(N)] for i in range(N)]
S=(9,1,11,15,0)
assert all(O[j][i] for i,j in combinations(S,2))
C=set(S)
def defenders(C,a):return {i for i in C if O[i][a]}
assert defenders(C,2)=={1,9}
C1=C-{1}|{2}; C2=C-{9}|{2}
assert defenders(C1,6)=={11};assert defenders(C1-{11}|{6},23)==set()
assert defenders(C2,7)==set()
H=C|{2,6,7,23}
D={add(coords[i],scale(2,coords[j])) for i,j in combinations(H,2)}
D|={scale(2,v) for v in D}
print('squares:',sorted(idx[v] for v in squares));print('support:',sorted(H),'nonzero differences:',len(D));assert len(D)==26
# literal all 2952 choices of removed set through size 3.
for r in range(4):
    n=0
    for rem in combinations(range(N),r):
        n+=1
        assert any(not set(rem)&{idx[add(coords[i],v)] for i in H} for v in coords)
    print('deletions',r,n)
print('PASS: forced TT5 and losing tree survive every <=3 deletion set.')
