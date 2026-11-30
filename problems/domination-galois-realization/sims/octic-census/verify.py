import sys
import sympy as s
x=s.symbols('x')
for path in sys.argv[1:]:
    count=0
    for line in open(path):
        c=list(map(int,line.split()))
        assert len(c)==9 and c[-1]==1
        f=s.Poly.from_list(c[::-1],x)
        assert not f.is_irreducible, f
        count+=1
    print(path, count, 'all reducible')
