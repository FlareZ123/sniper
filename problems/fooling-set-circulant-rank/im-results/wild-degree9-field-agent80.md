# Degree-nine real cyclotomic field: exact order 81 and improved order 243

**Update (same day):** The remaining rank-67 case is now excluded in the [exact order-243 theorem](wild-degree9-rank67-exact-agent80.md). It gives R(243)=68 and stronger higher-power lower bounds. The historical intermediate statements below are retained for their analytic and computational dependencies.

**Agent80, 2026-12-15. Author-level companion, not another original solution count.** Let K3 = Q(zeta_27 + zeta_27^{-1}). For normalized real K3-valued circulant fooling-set functions, write R(n) for minimum rank. We prove

- R(81)=24 (exact finite certificates and analytic reductions);
- R(243)<=68, hence R(3^a)<=68*3^(a-5) for every a>=5, improving the old rank 8*3^(a-3) embedding (72*3^(a-5)).
- A reusable exact finite-field Fourier-rank test: for a prime-power order p^s, if a splitting prime Q is larger than k!, checking all primitive roots modulo Q detects the rank of any Fourier submatrix with at most k columns. This replaces expensive cyclotomic symbolic rank calculations without introducing modular false negatives.

The exact order-243 minimum and the sharp K3 asymptotic fraction are not established here. Independent review and companion priority assessment requested. The original FHLT Q6.2 already has a verified negative answer.

## 1. Fourier preliminaries

A normalized fooling-set function f on Z/n has f(0)=1 and f(x)f(-x)=0 for x!=0. Its rank is its Fourier support size. Realness gives symmetric support, and K3-valuedness forces invariance under units congruent to +/-1 modulo 27 at orders 3^a, a>=3. Each primitive orbit has size 2*3^(a-3), projecting to a pair +/-u modulo 27. At least one primitive orbit occurs, otherwise period n/3 contradicts normalization at +/-n/3.

For real normalized f, S+S covers all residues: Fourier transforming f(x)f(-x)=delta_0 yields a convolution with nonzero coefficient at every character. On restriction to a subgroup, the spectrum is contained in the projected support. Conversely a vector supported on a subgroup with rank r acquires exactly q*r Fourier modes when embedded in an ambient cyclic group of index q. This gives R(81)<=24 using the existing order-27 rank-8 construction over K3.

## 2. Primitive two-pair structure

On an order-27 coset, write the vector as A(t)+B(t mod 9), with A supported on primitive frequencies. If A has one pair, among the three points in a residue triple modulo 9 the three values cannot all be equal unless its amplitude is zero. For nonzero amplitude, at most one residue triple has two equal values: equality requires a cosine phase to be a multiple of pi/3, and two distinct residues modulo 9 cannot both have this property. In the zero coset normalization forces a nonzero primitive component (otherwise f(9)=f(18)=1). Each pair of opposite nonzero residue triples must contain at least three zeros in total. With only one primitive pair, at most one opposite pair can meet this requirement, whereas there are four. Thus at least two primitive orbits are needed.

Suppose exactly two primitive orbits occur. On the zero coset, define D(t)=A(t+9)-A(t+18), a primitive Fourier vector on the same allowed support J={+/-u,+/-v}. It is nonzero: D identically zero would imply periodicity and A=0. For each of the four opposite nonzero residue pairs modulo 9, at least one triple must have two zero entries, hence D vanishes at some lift of one of those residues. This includes the case of A identically zero on a triple. There are 6^4 possible selections of the four zeros for each J, and 36 choices of J. The C++ certificate proves that all such four-row Fourier matrices have full column rank when u and v project to distinct pairs modulo 9. It checks every case, using a second prime for the 109-modular deficiencies. Therefore the two primitive pairs project to the same pair modulo 9.

Choose signs of representatives so v=u+9e with e=1 or 2. Writing omega=zeta_27^9, the primitive component on each order-27 coset has the form

  A(t) = Re(zeta_27^(u*t) (c+d*omega^(e*t))).

If nonzero, its complex amplitude is zero on at most one of the three residue classes t modulo 3. In each nonzero amplitude class, among its three triples modulo 9 at most one can have equal cosine values: their phase differences are multiples of 2pi/9 with numerator coprime to 3. In that class A+B has at least 5 nonzero entries out of 9, and at least one per triple.

For opposite order-27 cosets, if both primitive components were nonzero, their nonzero amplitude classes (at least two each, reversing one coset) would intersect, giving at least 5+5 nonzero entries in nine places, impossible. Hence one primitive component is identically zero. On every triple with a nonzero primitive amplitude in the other coset, the purely periodic opposite triple must be zero; if both primitive amplitudes vanish, the two periodic values directly have zero product. Thus averaging over the triples gives a folded vector F on Z/(n/3) with F(x)F(-x)=0 outside its distinguished subgroup of order 9. Its Fourier support is exactly the lower spectrum after division of frequencies by 3.

In the zero coset, the amplitude must vanish in one of the nonzero classes modulo 3. Otherwise the three opposite residue pairs modulo 9 consisting of units would require three double-zero triples, but there can be at most one double-zero triple in each of the two unit classes. The amplitude at class 0 is nonzero by normalization. If the vanishing class is h=1 or 2, the lower periodic vector must vanish on all triples in that class: the opposite nonzero primitive triple has at least one nonzero entry.

On the multiples of 3 the zero coset is now precisely the one-pair length-nine configuration. Put C(j)=cos(2*pi*j/9). The nonzero residue triples of length nine need a double zero, whose third position t0 is a unit. Multiplying coordinates by that unit and changing the sign of the frequency if necessary yields primitive part R*C(j*(t-1)), j in {1,2,4}, R nonzero. Its opposite value at -1 must vanish; one of 3 or 6 must vanish as well. This forces the lower values, after dividing by R,

  F(0)=-C(j*(s-1)), F(9)=1/2, F(18)=-C(2*j), s=3 or 6

at n=81 (F has order 27). In addition F(3i)=0 for i congruent to h mod 3, h=1 or 2, and F(x)F(-x)=0 for units x modulo 27. The coordinate multiplication used above is a unit on the whole group, so it only permutes allowed Fourier supports and may exchange h=1,2. For larger orders the corresponding order-9 subgroup restrictions are the same.

## 3. Exact small-order obstructions and R(81)

At n=81, a primitive orbit costs six. Four or more orbits already cost 24.

Three orbits cost 18. If total rank <=23, the restriction to the subgroup of order 27 has support contained in six specified primitive modes and at most five lower modes (symmetric). The certificate enumerates every such support; S+S=Z/27 is a necessary filter. For each of the 765 passing supports, choose one zero from every nonzero opposite pair. A solution normalized at zero exists iff adjoining row 0 increases the rank of the Fourier zero-row matrix. The modular full-column-rank branches are excluded immediately. The remaining 22,824 systems all have equal characteristic-zero ranks before/after adjoining row 0. Thus the three-orbit case cannot give rank <=23.

Two orbits cost 12. If total rank <=23, the folded F above has rank <=11. A preliminary order-9 test of the six prescribed values (264 forbidden spectra/case systems) shows its projected spectrum must contain either all six primitive frequencies, or at least four primitive frequencies and both nonzero nonprimitive ones. Consequently every possible F has rank >=6 and belongs to the certificate's 3,564 supports of sizes 6 through 11. For each support choose j,s,h as above and one zero from each of the nine unit opposite pairs. These are linear interpolation equations in the Fourier coefficients. Full augmented modular rank r+1 disproves solvability. At each of the 174,960 remaining leaves the augmented modular rank is strictly greater than the **exact characteristic-zero rank** of the coefficient matrix. Hence all systems are inconsistent. The two-orbit case is excluded, completing R(81)=24.

### Why these are exact ranks, not heuristic modular evidence

For an order-27 Fourier matrix, a k by k determinant is a sum of k! signed monomials in zeta_27. Reducing powers modulo X^18+X^9+1 leaves coefficients of absolute value <=k!: reduce exponents modulo 27, and replace X^(18+i) by -X^i-X^(9+i). More generally the same coefficient bound holds for every prime-power cyclotomic polynomial, which has p terms and allows exactly this single reduction for exponents less than p^s. For a splitting prime Q>k!, if the determinant vanishes at all primitive roots in F_Q, its reduced polynomial of degree <phi(p^s) is zero modulo Q, hence its integer coefficients are zero. Nonzero modular minors always imply nonzero algebraic minors. Therefore maximum modular rank over all primitive roots equals characteristic-zero rank for matrices with at most k columns.

The exactRank function uses Q=100000279 > 11!, and all 18 primitive roots of order 27. The script checks the primality and root orders. Independent multiplication of row or column index sets by units preserves characteristic-zero rank, so canonicalization in the rank cache is valid. The initial prime 109 is used only for one-sided lower bounds on rank and pruning full-rank branches. For affine inconsistency the RHS entries lie in Z[zeta_27,1/2], so reduction is valid at these odd primes. No assumption of exact rank from a single small prime is made. In particular 72 local systems that looked normalized-solvable mod 109 were correctly excluded by the large-prime exact check.

## 4. Explicit rank-68 construction

Use zeta=zeta_27, omega=zeta^9 and C as above. The companion Python certificate solves the following finite interpolation system *exactly* over Q(zeta). Take F on Z/27 with Fourier support

  S = {6,7,8,10,11,12,15,16,17,19,20,21}.

Prescribe F(0)=F(18)=-C(2), F(9)=1/2, F(3)=F(12)=F(21)=0, and F=0 at {1,25,4,22,7,19,10,16,13}. The exact solution is real, all 12 coefficients nonzero, and gives zero opposite products at units. These checks are literal field arithmetic, not numerical approximations. Decompose

  F(t)=U(t)+G(t mod 9),

where U has the eight primitive frequencies, and G the four frequencies +/-2,+/-4 on order 9.

Extend G to G' on order 27, keeping G'(3t)=G(t) and requiring G'(1+3t)=0. For each positive Fourier frequency j=2,4 of G with coefficient c_j, choose coefficients -omega*c_j/(1-omega), c_j/(1-omega) at the two lifts j,j+9, and conjugate coefficients at their negatives. The sum of the lifts is c_j and their evaluation at 1+3t is zero. Thus G' is real K3-valued, has exactly eight primitive frequencies, and zero opposite products off the subgroup of order 9. This two-lift interpolation is a general coset extension technique: to prescribe a function on a subgroup with cyclic quotient q odd and vanish on one of every pair of opposite nonzero cosets, choose (q+1)/2 consecutive lifts per character and solve the Vandermonde system on these cosets, whenever the coefficient field contains the appropriate real cyclotomic field. A self-negative projected character can instead use a conjugation-symmetric lift set (q odd), or take a real part if only an upper bound is needed; the nonzero conjugate pairs used here need no qualification.

Define F' on order 81 by

  F'(x)=G'(x mod 27)+1_{3 divides x} U(x/3).

Its restriction F'(3t)=F(t). It has zero opposite products outside the subgroup of order 9: for x divisible by 3 but not 9 this follows from F, and for units from G'. Its rank is 8*3+8=32 by disjoint primitive/lower Fourier contributions.

Finally define A on order 27 by

  A(t)=Re[ zeta^(-3)/(1-omega) * zeta^t * (1-omega^(1-t)) ].

Its primitive support is +/-1,+/-8, its values vanish for t congruent to 1 mod 3, and A(3i)=C(i-1). On order 243 put

  f0(x)=F'(x mod 81)+1_{9 divides x} A(x/9).

For x not divisible by 9 the zero opposite products follow from F'. On x=9t, F'(9t)=F(3t) is the periodic part of the zero order-27 coset. For units t, opposite residue classes modulo 3 have one entire zero class, and for t divisible by 3 the chosen C(2),1/2,C(2) values (with the stated minus signs) give the one-pair normalized configuration. The certificate checks every product directly and f0(0)!=0. Divide by f0(0) to normalize. The primitive contribution of A has 4*9 modes; the lower contribution F' has 32. All are distinct, hence rank exactly 68. Subgroup embedding yields the claimed all-power upper bound.

## Reproduction and limitations

Run g++ -O3 -std=c++17 sims/wild_degree9_rank81_agent80.cpp -o /tmp/rank81 && /tmp/rank81, and python sims/wild_degree9_rank68_agent80.py with SymPy 1.14. Both passed locally. The first is a finite exhaustive certificate with exact rank proofs; the second checks all 242 nonorigin products, normalization, realness and three component spectra in an exact cyclotomic field. No Lean end-to-end formalization or independent review of these new results claimed. The next problem is to prove a matching lower bound at 243 and understand which lower folded components permit iterative improvements.
