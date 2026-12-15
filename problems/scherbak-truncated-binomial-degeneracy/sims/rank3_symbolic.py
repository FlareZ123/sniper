import sympy as sp, itertools, math, sys
D,Z=sp.symbols('d z')
lo=int(sys.argv[1]) if len(sys.argv)>1 else 3
hi=int(sys.argv[2]) if len(sys.argv)>2 else 14
assert 3<=lo<=hi
F={}
for b in range(2,hi+1):
    for a in range(1,b):
        F[a,b]=sp.Poly(sum((math.perm(b,j)-(math.perm(a,j) if j<=a else 0))*sp.prod(D-k for k in range(j+1,b+1))*Z**(j-1) for j in range(1,b+1)),Z,domain=sp.ZZ[D])
total=0
for c in range(lo,hi+1):
    count=0
    for a,b in itertools.combinations(range(1,c),2):
        p=sp.Poly(F[a,b].resultant(F[a,c]),D).shift(c)
        co=p.all_coeffs()
        assert not p.is_zero and (all(v>=0 for v in co) or all(v<=0 for v in co)), (a,b,c)
        count+=1
    assert count==math.comb(c-1,2)
    total+=count
    print(c,count,flush=True)
assert total==math.comb(hi,3)-math.comb(lo-1,3)
print('PASS',total,'symbolic shifted resultants')
