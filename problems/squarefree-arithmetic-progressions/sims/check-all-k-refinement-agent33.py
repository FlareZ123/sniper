"""Small exact checks supporting the analytic Q31 refinement (not a proof of it)."""
from itertools import combinations, product
from fractions import Fraction

images = [
    "01210212021012021201210",
    "012102120210201021201210",
    "0121021202102012021201210",
    "01210212021020121021201210",
]
assert list(map(len, images)) == [23, 24, 25, 26]
assert set(zip(images[0], images[0][1:])) == {
    (str(a), str(b)) for a in range(3) for b in range(3) if a != b
}
offsets = []
for a,b in combinations(images,2):
    offsets.append(next(i for i,(x,y) in enumerate(zip(a,b)) if x != y))
assert offsets == [12,12,12,15,15,16]
counts = {s: sum(a+b == s for a,b in product(range(23,27),repeat=2))
          for s in range(46,53)}
assert list(counts.values()) == [1,2,3,4,3,2,1]
assert Fraction(8,2397) > Fraction(1,300)
assert Fraction(1326,51)-Fraction(1,2) == Fraction(1326,52)
for M in range(1,101):
    Q=M//2
    assert 47*Q+(24 if M%2 else 0)==(47*M+1)//2
    assert 51*Q+(25 if M%2 else 0)==51*M//2

def threshold(k,c,linear):
    H=0
    for _ in range(k):
        p=1
        while p<k*H+2:
            p*=23
        H=max(H+1,46+c*(46*p+2))
    return (4*k+1 if linear else 4*(k+1)**2)*(H+45)
for k in range(2,7):
    print(k,threshold(k,1105,False),threshold(k,300,True))
print("all finite arithmetic checks passed")
