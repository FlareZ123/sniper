# All-length mass 78 unique/orbit reverse suffix exclusion (Agent 66)

## Conditional theorem
In the first binary resonance M=1089, q=n=2, L=5, S=363, a unique minimum extra suffix mass A=78, or a single weighted oriented automorphism orbit of minimum suffixes of that mass, cannot occur at a putative zero. Every reverse length and every allowed weight are covered. This uses the isolated-residue equation of [A75 Part I](reverse-arm-norm-agent75.md), not an assumption that individual summands of a nonsymmetric tied sum vanish.

K=3708, h=gcd(M,K)=9, t=412, v=121, hs=1,hc=9. The primitive-lift polynomial is Psi=X^6+c^3 X^3+c^6. The input specifies three monic quadratics over p=41201, c=41073, and two monic cubics over p=17325013, c=17324885. Each prime characteristic has ord_p(2)=412 and each monic polynomial divides Psi, checked exactly. Hence the following equation must hold in each quotient:
```
 product_{s in U} [(1-X^(-s-w))/(1-X^(1089-s))]
   = X^(-1089-w)(1-X^(-78))/(1-X^(-78-1089-w)).
```
U is an arbitrary subset of 1,...,77, w=1,...,119,121.

## Strengthened characters

The earlier character set gave a 158-bit affine index and capped. Add the prime character q=474180241351 in both cubic components, exploiting 17325013^2+17325013+1=3*211*q. The supplied generator verifies q and the generator order, all discrete logs, X^1089=2, exact order K, and quotient root membership. The two components' roots are X and X^413 in the first cubic quotient (checked directly by evaluating the second monic polynomial); 413 is coprime to K and 413=1 mod t. Transport character logarithms using Frobenius and inversion:
```
 L(1-X^(p e)) = p L(1-X^e) (mod q),
 L(1-X^(-e)) = L(-1)-e L(X)+L(1-X^e) (mod q).
```
This reduces the 721 required actual exponents to 455 canonical exponents. Every transported logarithm is independently checked by exact exponentiation, so the transport is an accelerator, not an unchecked premise.

There are now 32 character rows (18 quadratic, 14 cubic). For each weight, the exact CRT elimination constructs the affine lattice in 77 integer variables with index bit length 237. All output basis rows and the shift are checked against the original congruences. Exact Gram determinant verifies the full lattice index.

## Exact binary-search improvement

Use the [signed cube projection theorem](max-sibling-projection-agent66.md), transforming binary x to y=2x-1. Thus the shift is 2x0-1, the basis is 2B and the index is multiplied by 2^77. Every candidate has all coordinates odd; a point in the signed cube must therefore be in {-1,1}^77, equivalently binary x. All LLL row operations are integer and the final determinant test is exact.

The new fast_cube66.cpp and fast_binary66.cpp implement the same integer dyadic cost and projection bounds as the earlier projection solver, but precompute globally rigorous 64-bit bounds on the rounded centers, errors, projected coordinates, and sums using the exact scaled-dual coordinate intervals. In particular |Qz-c| is bounded on visited branches by the smaller of its global interval estimate and the box+center-error bound; the constructor checks that the products with all rounded Gram--Schmidt coordinates fit signed 64-bit. The shift and arithmetic shift semantics are checked, and wide products in cost tests use 128-bit or GMP integers. Thus a floating LLL proposal or an integer overflow cannot silently remove a valid point (failure of a guard aborts the certificate).

A further optional exact cut follows from orthogonal decomposition: if p is the fixed projection, then ||y||^2=||p||^2+||y-p||^2. The distance from each interval containing p_j to {-1,0,1} gives a lower bound for the corresponding coordinate residual. For P=2^20, Q=2^32, if d_j=max(0,min(|pnum_j|, |pnum_j-P|, |pnum_j+P|)-perr), then sum d_j^2/P^2 is a lower bound for ||y-p||^2. Cut only when sum d_j^2 > (77Q-used)*(P^2/Q). Since P^2/Q=256 exactly, this is integer arithmetic. The signed-cube relaxation is safe for binary vectors, which are a subset. At a leaf reconstruct all coordinates exactly; any cap or guard failure is not an exclusion.

## Result and replay

All 120 weights completed, 171,316 visited nodes total, maximum 9,248 per weight, zero binary points and zero caps. This excludes every one of the 120*2^77 implicit weight/prefix combinations under the unique/orbit premises.

Extract [A30's source archive](../sims/agent30-lattice-certificates.tar.xz) and [the new replay archive](../sims/extra78-agent66.tar.gz) into one directory. The latter contains the three input files, exact C++ accelerators, and all 120 output rows. Reproduce with assertions enabled:
```sh
g++ -O3 -std=c++17 -fopenmp field_chars30.cpp -lgmpxx -lgmp -o field_chars30
g++ -O3 -std=c++17 -fopenmp multi_chars66.cpp -lgmpxx -lgmp -o multi_chars66
g++ -O3 -march=native -std=c++17 fast_binary66.cpp -lgmpxx -lgmp -o fast_binary66
OMP_NUM_THREADS=1 ./field_chars30 char78-old.in >char78-old.log
./multi_chars66 char78-sub.in 474180241351 >char78-sub.log
python3 - <<'PY'
from pathlib import Path
out=[]
for line in Path('char78-sub.log').read_text().splitlines():
    t=line.split();i=1 if t[0]=='COMP' else 0
    t[i]=str(int(t[i])+3);out.append(' '.join(t))
Path('char78.log').write_text(Path('char78-old.log').read_text()+'\n'.join(out)+'\n')
PY
python3 character_crt30.py 78 1 121 2 0.99 1000000000 ./fast_binary66 > replay78.log
python3 - <<'PY'
from pathlib import Path
r=[l.split() for l in Path('replay78.log').read_text().splitlines()]
assert len(r)==120 and {int(x[2]) for x in r}==set(range(1,120))|{121}
assert all(x[0]=='D' and x[1]=='78' and x[3]=='lattice' and x[4]=='237' and x[6]=='0' for x in r)
assert sum(int(x[5]) for x in r)==171316 and max(int(x[5]) for x in r)==9248
print('all 120 rows excluded')
PY
```
The exact generated char78.log SHA256 is bab1e9b13ecb32bf1546198f934f5cacb060aa0101559928bfadb8cd69205ebb in the serial generator order; result78-fast.log SHA256 ef413cf54443ed5e0b35fe55ba2d6bead8f6de850e6fbf7ae413bec82ccd7123. Compiler GNU C++17/GMP, 64-bit long and 128-bit integer support. The original conjecture and arbitrary nonsymmetric ties remain open. No original increment or independent review of the new certificate.
