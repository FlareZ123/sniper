import sympy as s
from math import factorial, prod
import itertools, time, sys
D,Z=s.symbols('d z')
fall=lambda m,j: factorial(m)//factorial(m-j) if j<=m else 0

def main(limit):
    start=time.monotonic(); totalp=totalt=0; found=[]
    for c in range(1,limit+1):
        Q=[s.Poly(sum(fall(m,j)*prod(D-i for i in range(j+1,m+1))*Z**j for j in range(m+1)),Z,D) for m in range(c+1)]
        H={(a,b):s.Poly(sum((fall(b,j)-fall(a,j))*prod(D-i for i in range(j+1,b+1))*Z**(j-1) for j in range(1,b+1)),Z,D) for b in range(1,c+1) for a in range(b)}
        for a in range(c):
            R=s.Poly(s.resultant(Q[a],Q[c],Z),D)
            assert not R.is_zero
            assert R.eval(c)!=0
            roots=[int(r) for r in R.ground_roots() if r.is_Integer and r>c]
            totalp+=1
            if roots: found.append(('pair',a,c,roots));print(found[-1],flush=True)
        for a,b in itertools.combinations(range(c),2):
            R=s.Poly(s.resultant(H[a,b],H[a,c],Z),D)
            assert not R.is_zero
            assert R.eval(c)!=0
            roots=[int(r) for r in R.ground_roots() if r.is_Integer and r>c]
            totalt+=1
            if roots: found.append(('triple',a,b,c,roots));print(found[-1],flush=True)
        print(f'c={c} pairs={totalp} triples={totalt} exceptions={len(found)} elapsed={time.monotonic()-start:.3f}',flush=True)
    assert not found,found

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 10)
