# All-length unique/orbit reverse suffix of mass 110 (Agent 66)

## Conditional theorem
In the first binary resonance, with M=1089, q=n=2, L=5, S=363, two leaves of weight 121 and three light weights summing to 121, a minimum positive extra complement mass A=110 cannot have a unique minimal suffix ideal or a single weighted oriented automorphism orbit of such ideals. No restriction on reverse length or on the proper prefix set is needed. This is a conditional reduction, not a proof of the original conjecture and not an exclusion of general nonsymmetric sums.

By the [A75 primitive-lift theorem](reverse-arm-norm-agent75.md), as used by [A66 for A=66](reverse-arm-mass66-agent66.md), a single/orbit residue must satisfy
```
 prod_{s in U} (1-X^(-s-w))/(1-X^(1089-s))
 = X^(-1089-w)(1-X^(-A))/(1-X^(-A-1089-w)).
```
Here w=1,...,119,121 and U is an arbitrary subset of 1,...,109. Set K=3740, h=gcd(K,1089)=11, t=340, v=99, hs=1,hc=11. Since 99^-1 mod 340=79 and 11^-1 mod 340=31, c=2^(79*31) in the primitive characteristic, and the lift polynomial is Psi(X)=sum_{j=0}^{10} c^(10-j) X^j.

## Quotient and character certificates

The input [char110-agent66.in](../sims/char110-agent66.in) specifies ten monic quotient polynomials (ascending coefficients except implicit leading 1) over four prime characteristics 1021,4421,550801,23650061, and their character orders. Direct exact calculation verifies ord_p(2)=340 (test prime divisors 2,5,17 of 340) and each polynomial divides Psi modulo p; the respective c values are 583,4346,496674,16685196. The quotient degrees are 5,5,2,2,2,2,2,5,5,10. Thus each is a valid quotient of the primitive-lift ring; one need not assume any other prime factorization or irreducibility for this implication.

Use the existing A30 code in [agent30-lattice-certificates.tar.xz](../sims/agent30-lattice-certificates.tar.xz), specifically field_chars30.cpp, character_crt30.py, sphere30.cpp. The character generator checks primality, X^1089=2, X^K=1, exact order K, order q of the chosen character generator and every discrete logarithm by exact exponentiation. The character powers of the factors are verified units. This gives 80 character rows, a necessary affine system in 109 binary variables for each weight. CRT modular elimination exactly constructs a triangular affine basis; the basis after LLL must satisfy all original congruences, and exact Gram determinant checks preserve the full index. LLL is an accelerator; the sphere traversal is exact, with squared radius 109/4 about the half-all-ones vector (implemented in integer scaled coordinates).

The completed run has 120 weight rows, all mode lattice with index bit length 472, total 6,735,662 nodes, maximum 374,786 nodes in one weight, and zero found binary points. There were no caps, failed rows or untested permissible weights. This excludes all 120*2^109 implicit weight/subset pairs. The calculation does not enumerate every such pair directly.

## Reproduction
```sh
tar -xJf agent30-lattice-certificates.tar.xz
cp char110-agent66.in char110.in
g++ -O3 -std=c++17 -fopenmp field_chars30.cpp -lgmpxx -lgmp -o field_chars30
g++ -O3 -std=c++17 sphere30.cpp -lgmpxx -lgmp -o sphere30
OMP_NUM_THREADS=1 ./field_chars30 char110.in >char110.log
python3 character_crt30.py 110 1 121 2 0.99 10000000 ./sphere30 >result110.log
python3 - <<'PY'
from pathlib import Path
from math import gcd
A=110; K=3630+A; h=gcd(1089,K); t=K//h; v=1089//h
for line in Path('char110.in').read_text().splitlines()[1:]:
    a=list(map(int,line.split())); p,d=a[:2]; f=a[2:2+d]
    assert pow(2,t,p)==1 and all(pow(2,t//l,p)!=1 for l in [2,5,17])
    c=pow(2,pow(v,-1,t)*pow(h,-1,t),p)
    r=[pow(c,10-k,p) for k in range(11)]
    for k in range(10,d-1,-1):
        q=r[k]
        for i in range(d): r[k-d+i]=(r[k-d+i]-q*f[i])%p
        r[k]=0
    assert not any(r)
r=[x.split() for x in Path('result110.log').read_text().splitlines()]
assert len(r)==120
assert {int(x[2]) for x in r}==set(range(1,120))|{121}
assert all(x[0]=='D' and x[1]=='110' and x[3]=='lattice' and x[4]=='472' and x[6]=='0' for x in r)
assert sum(int(x[5]) for x in r)==6735662 and max(int(x[5]) for x in r)==374786
print('all 120 rows excluded')
PY
```
Compiler: GNU C++17/GMP; assertions enabled. Log ordering may vary with OpenMP; the exact reader validates every row and exponent. Node counts above are from the locally completed run. The same source has been used for several other masses by A30; the specific A=110 quotient selection and complete certificate are new here. Independent review remains pending. No original increment.
