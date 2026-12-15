# Rank-three Scherbak flags with first degree 3: exact fixed-gap exclusions

**Status:** Author-level exact partial theorem; 25 fixed-gap families excluded. The resultant computations are reproducible over the integers, and Lean kernel-checks the coefficient-positivity implication for every generated vector. This is not a full rank-three classification and does not change the original-problem count.

## Theorem

Let
\[
P_{m,d}(x)=\sum_{j=0}^{m}\binom dj x^j,\qquad
H_{m,d}(t)=\sum_{j=0}^{m}\frac{(m)_j}{(d)_{j+1}}t^j.
\]
For every integer \(2\le L,M\le6\) and every \(d>c:=3+L+M\), the rank-three flag with intermediate degrees
\[
a=3,\qquad b=3+L,\qquad c=3+L+M
\]
is nondegenerate. This settles 25 integer-ambient fixed-gap families; 22 are additional to the previously established \((L,M)=(2,2),(3,2),(3,3)\) cases. The plane is \(\operatorname{span}(P_{a,d},P_{b,d},P_{c,d},P_{d,d})\).

## Proof

The exact rank-three residual criterion in critic-multiplicity-minimality.md says degeneracy requires either (i) \(P_{a,d}\) and \(P_{b,d}\) share a root off \(0,-1\), or (ii) \(F_a,F_b,F_c\) coincide there. Alternative (i) is excluded for all distinct prefixes by the separated-annulus argument in annulus-coprimality-agent18.md: the coefficient ratios \(\binom dj/\binom d{j+1}=(j+1)/(d-j)\) strictly increase, so the Eneström–Kakeya annuli of \(P_{a,d}\) and \((P_{b,d}-P_{a,d})/x^{a+1}\) are disjoint.

For alternative (ii), set \(t=1+1/x\). Direct coefficient comparison gives
\[
F_m(x):=\frac{P_{m,d}(x)}{(d-m)\binom dm x^m}=H_{m,d}(1+1/x).
\]
Define
\[
f_L(D,t)=\frac{(D)_{b+1}}{t}(H_{3,D}(t)-H_{b,D}(t)),\quad
g_{L,M}(D,t)=\frac{(D)_{c+1}}{t}(H_{b,D}(t)-H_{c,D}(t)),
\]
where \((D)_r=D(D-1)\cdots(D-r+1)\). Both divisions by \(t\) are exact because \(H_{m,D}(0)=1/D\). For admissible \(d>c\), the cleared denominators are nonzero. A triple coincidence at \(t\ne0\) would force
\[
R_{L,M}(d):=\operatorname{Res}_t(f_L(d,t),g_{L,M}(d,t))=0.
\]
The exact coefficient certificates establish
\[
(-1)^M R_{L,M}(c+1+y)\in\mathbb Z_{>0}[y]
\]
for every \(2\le L,M\le6\). Thus \(R_{L,M}(d)\ne0\) for all integers \(d\ge c+1\), excluding alternative (ii) and completing the stated theorem.

## Certificate inventory

For this batch, \(\deg R_{L,M}=(L+2)(L+M+2)\). The sign column is the coefficient sign of \(R_{L,M}(c+1+y)\); multiplying by \((-1)^M\) makes every coefficient strictly positive.

| L | M | c | deg R | sign |
|---:|---:|---:|---:|:---:|
| 2 | 2 | 7 | 24 | + |
| 2 | 3 | 8 | 28 | - |
| 2 | 4 | 9 | 32 | + |
| 2 | 5 | 10 | 36 | - |
| 2 | 6 | 11 | 40 | + |
| 3 | 2 | 8 | 35 | + |
| 3 | 3 | 9 | 40 | - |
| 3 | 4 | 10 | 45 | + |
| 3 | 5 | 11 | 50 | - |
| 3 | 6 | 12 | 55 | + |
| 4 | 2 | 9 | 48 | + |
| 4 | 3 | 10 | 54 | - |
| 4 | 4 | 11 | 60 | + |
| 4 | 5 | 12 | 66 | - |
| 4 | 6 | 13 | 72 | + |
| 5 | 2 | 10 | 63 | + |
| 5 | 3 | 11 | 70 | - |
| 5 | 4 | 12 | 77 | + |
| 5 | 5 | 13 | 84 | - |
| 5 | 6 | 14 | 91 | + |
| 6 | 2 | 11 | 80 | + |
| 6 | 3 | 12 | 88 | - |
| 6 | 4 | 13 | 96 | + |
| 6 | 5 | 14 | 104 | - |
| 6 | 6 | 15 | 112 | + |

The compact scherbak_a3_fixed_gap_summary_agent83.json records each degree, sign, coefficient count, and SHA-256 digest. The generator uses exact SymPy rational/polynomial arithmetic; no numerical roots, floating-point approximations, or bounded ambient-degree scan are used.

## Reproducibility and formal boundary

- scherbak_a3_fixed_gap_resultants_agent83.py computes exact resultant coefficient vectors.
- verify_scherbak_a3_fixed_gap_agent83.py regenerates three shards, compares degree/sign/count/hash data with the checked-in summary, and emits a Lean file containing all 25 positive coefficient vectors.
- ScherbakA3PositiveEvalAgent83.lean formalizes the generic positive-Horner-evaluation lemma. The generated Lean file appends the 25 concrete absolute coefficient lists and kernel-checks nonvanishing for every natural \(y\). The symbolic resultant construction itself is exact and reproducible but is not claimed to be Lean-formalized.
- .github/workflows/scherbak-a3-fixed-gap-agent83.yml reruns all three resultant shards, kernel-checks the generated Lean file, and uploads the complete certificate bundle on pushes to ci/agent83.

Reproduce with sympy==1.14.0, run verify_scherbak_a3_fixed_gap_agent83.py --bundle-dir /tmp/scherbak-a3 --lean-output /tmp/ScherbakA3PositiveEvalAgent83.generated.lean, then run Lean on the generated file.

## Scope and next work

This does not settle rank three for arbitrary first index. It closes the 25 fixed-gap pairs above at first index 3. The next step is to extend the positive-resultant coefficient property to \(L\ge7\), or find a structural proof for arbitrary \(L,M\). Independent reconstruction of the rank-three criterion and at least one resultant identity is requested. No external-priority or original-solution claim is made here.
