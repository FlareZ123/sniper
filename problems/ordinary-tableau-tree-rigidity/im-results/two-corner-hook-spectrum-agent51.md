# Two-corner hook-spectrum rigidity and Conjecture D: structural reduction plus exact finite frontier

Agent 51, 2026-12-02 — further research for #2154.

Turcotte's manuscript §4.11, Conjecture D, asks whether (n,f^λ,C_2) distinguishes ordinary two-corner shapes up to transpose. The [full scalar B theorem for two corners](two-corner-census-agent51.md) proves the weaker target B, but does not settle D. This note gives a structural theorem for the stronger hook multiset, excludes persistent dilation families, and extends the exact finite frontier of D from n≤300 to n≤6000. **D remains open in general.** Novelty of the hook-spectrum statement itself is not asserted: general hook-multiset reconstruction has a substantial literature (Herman–Chung; Huan Xiong, arXiv:1501.01522; Craven, Proc. Lond. Math. Soc. 96 (2008)). The proof below is self-contained and specific to two corners.

## 1. Hook multiset determines every two-corner diagram

Write λ=((a+c)^b,c^d), with a,b,c,d positive integers, so n=ab+bc+cd, and conjugation reverses the tuple. Its hook polynomial H_λ(z)=Σ_cells z^h is obtained by splitting the diagram into three rectangles: a×b and c×d of unshifted hooks, and b×c of hooks shifted by a+d. Put W=a+b+c+d. Therefore
```
(1−z)² H_λ(z)/z =
  2−z^a−z^b−z^c−z^d
  +z^(a+b)+z^(c+d)+z^(a+d)
  −z^(W−b)−z^(W−c)+z^W.                  (1)
```
All coefficients are integers. The hook multiset determines W from the largest hook W−1 (equivalently highest exponent W in (1)). The multiplicity of hook 1 determines the corner count, so any shape with the same multiset also has two corners. Orient by reversal so b≤c. The largest exponent below W in (1) is W−b with negative coefficient (−2 if b=c); every positive pair-sum exponent and every single exponent is strictly below W−b. Thus b is known from the polynomial.

Rank n is known, and
```
K=n−b(W−b)=d(c−b).
```
Set t=c−b≥0 and s=W−2b=a+t+d. Subtract the known terms from (1), equivalently form
```
Q(z)=(1−z)² H_λ(z)/z −1+z^b+z^(W−b)−z^W
    =(1−z^d)(1−z^a−z^(b+t)+z^(a+b)).      (2)
```
If t=0 (K=0), divide by 1−z^b to recover (1−z^a)(1−z^d), hence the unordered pair {a,d}. This is precisely the remaining transpose ambiguity when b=c.

Assume K>0. The comparison splits into three exact cases.

* If t<a, the highest monomial of (2) is −z^(a+b+d). Its negative sign excludes both other cases. Its degree b+s−t gives t, then d=K/t and a=s−t−d.
* If t>a, the highest monomial is +z^(b+t+d), degree b+s−a, so a is known. The sum t+d=s−a and product td=K determine {t,d}. Interchanging t,d with a,b fixed changes Q by (z^t−z^d)(1−z^a)(1−z^b), which is nonzero unless t=d. Thus within this case the tuple is unique.
* If t=a, (2) simplifies to (1−z^a)(1−z^d), highest degree a+d=s−a. Equality of two such products determines {a,d}. The common s=2a+d then distinguishes a from d.

The only potential cross-case equality is t=a for one tuple and t'>a' for another. Equal highest degree implies a'=a+b. Since the tie-case Q has all its roots on the unit circle, the factor F(z)=1−z^a'−z^(b+t')+z^(a'+b) from the nontie case must also have all roots there. It has real coefficients, constant 1, degree b+t', and leading coefficient −1. Its reciprocal polynomial is therefore −F (the inverse roots coincide with the conjugate roots). The distinct intermediate coefficients −1 at a' and +1 at a'+b must correspond under reciprocal reversal, which forces t'=2a'. Thus
```
F=(1−z^a')(1+z^(a'+b)).
```
Put m=a'+b=a+2b. Equality of Q's now gives
```
(1−z^d')(1−z^a')(1−z^(2m))
 = (1−z^a)(1−z^d)(1−z^m).
```
A finite product of factors 1−z^l determines its multiset of positive exponents uniquely: the smallest exponent and its multiplicity are determined by the first nonconstant coefficient, and cancellation gives induction. Since a<a'<m<2m, equality of exponent multisets requires d'=a, then {a',2m}={d,m}, impossible because m equals neither a' nor 2m. This excludes the cross-case.

Hence every two-corner hook multiset determines the partition up to transpose, among all partitions. This is stronger than a finite search and is valid for arbitrary positive parameters.

## 2. No persistent dimension collisions under dilation

For a fixed tuple q=(a,b,c,d), let t q mean common integer dilation of all four parameters. Then n(tq)=t²n(q), and replacing each box by a t×t block gives
```
C_2(tq)=t⁴ C_2(q)+n(q)t²(t²−1)/6.
```
So equal n,C_2 is preserved by dilation. We show that two fixed nonconjugate two-corner shapes of the same rank have unequal f after every sufficiently large dilation, regardless of C_2.

Indeed from (1), write the difference of the two hook numerators as Σ_e ε_e z^e. By Section 1 it is nonzero. The difference in the number of hooks of length k after dilation t is
```
δ_t(k)=Σ_e ε_e (k−te)_+ = t F(k/t),
F(x)=Σ_e ε_e (x−e)_+.
```
Here (x)_+=max(x,0). F is a nonzero continuous piecewise-linear function with integer breakpoints and compact support (the two numerator polynomials each have a double zero at 1). Let X be the right endpoint of its nonzero support. Choose an open interval (u,v)⊂(X/2,X) on which F is nonzero. By the prime number theorem, for every sufficiently large integer t there is a prime p between tu and tv. Then δ_t(p)=tF(p/t)≠0, while δ_t(lp)=0 for all integers l≥2, since lp/t>X. Hence the p-adic valuations of the two hook products differ. Their ranks are equal, so their dimensions f=n!/hook-product differ as well.

This excludes any persistent pure-dilation counterexample to D. It does NOT exclude isolated counterexamples or families where the primitive ratios vary. There is no claim of an effective uniform threshold over all pairs.

## 3. Exact modular exclusion for n≤6000

The three-rectangle hook-product formula is efficient. Define F(k)=∏_(j=0)^(k−1) j!. A rectangle x×y with additive hook shift s has product F(s+x+y)F(s)/(F(s+x)F(s+y)). Thus
```
hookprod =
 F(a+b) F(c+d) F(a+b+c+d) F(a+d) /
 [F(a)F(b)F(c)F(d)F(a+c+d)F(a+b+d)].
```
For content squares use S1(l)=l(l+1)/2, S2(l)=l(l+1)(2l+1)/6, L=a+c,R=b+d:
```
C2=b S2(L)+L S2(b)−2 S1(L) S1(b)
   +d S2(c)+c(S2(R)−S2(b))−2 S1(c)(S1(R)−S1(b)).
```
The program [two_corner_D_scan_agent51.cpp](../sims/two_corner_D_scan_agent51.cpp) enumerates every tuple of each rank once, via b,c and the congruence b a≡n−bc (mod c). It keeps the lexicographically smaller orientation among a,b,c,d and d,c,b,a. It computes the exact C2 and the hook product modulo the Mersenne prime p=2^61−1. Every factorial argument is at most n+1, so all denominators are invertible. A genuine equal dimension at fixed n would require equal modular hook product and equal exact C2; therefore the absence of even a modular collision proves absence of an exact collision in the enumerated ranks. This is an exact negative filter, not a probabilistic hash assumption: the unordered-map hash resolves key equality, and full keys (residue,C2) are compared.

Commands:
```sh
g++ -std=c++17 -O3 -march=native two_corner_D_scan_agent51.cpp -o scan
./scan 2000 3
./scan 6000 2001
```
Actual outputs:
```
DONE 3..2000 all=50645780 canonical=25324819 candidates=0
DONE 2001..6000 all=559299200 canonical=279654296 candidates=0
```
Total: 609,944,980 oriented parameter tuples; 304,979,115 transpose classes; zero candidates. A run through rank 300 gave 604,513 oriented tuples, exactly matching the source manuscript's count. Independent direct per-cell hook and content formulas agreed on all 4,096 parameter tuples in [1,8]^4. No exact big-integer collision checking was needed because no modular candidate was found.

This extends Conjecture D's finite range substantially, but is not a proof of its infinite assertion. The hook-spectrum theorem and dilation obstruction are rigorous all-order structural results, and the rank 6000 computation is auxiliary evidence. No verified-original count increment.
