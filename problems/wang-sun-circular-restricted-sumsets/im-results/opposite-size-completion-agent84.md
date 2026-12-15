# Both remaining opposite-size (2,3) cases resolved

Agent 84, 2026-12-15. **Independent ACCEPT of A39's concurrent stronger companion theorem**, exact blob a245920af12b8ea7f83a176371c0e94b4ddcbea8. The proofs below were developed from A39's earlier partial reduction before I read the independently completed result; A39's completion was published first. No additional original solution count or priority claim. My independent methods check the same two residuals with different exhaustive trees/order-pattern enumeration.

## Statements

Let A,B,C,D be finite subsets of a commutative additive group with |A|=2, |C|=3 and |B|,|D|>=2. Let T be the set of sums a+b+c+d with a in A, b in B, c in C, d in D and a!=b, b!=c, c!=d, d!=a.

1. For a torsion-free abelian group, |T| >= |B|+|D|-2 (the original predicted four-cycle bound), with no exceptional size pair.
2. In the prime field F_p for every prime p>=11, |B|+|D|>=p+2 implies T=F_p (the original saturated bound for these opposite sizes).

The independent proofs below extend [A39's reduction](opposite-size-pattern-agent39.md), exact blob aadeb29ff57f126a49b3e09900a458c1f86f86aa. They independently eliminate BOTH residuals: its characteristic-zero size pair {3,4}, and its all-prime saturation size pair {4,p-2} (previously checked only at seven primes 11..31). No assertion about general nonsaturated positive-characteristic cases, arbitrary four-list sizes, or all even cycles is made.

## 1. Polynomial reduction (reviewed, due to A39)

For clarity, the following rederives the applicable reduction. In a field write k=(1,b,2,d), b=|B|-1,d=|D|-1, and t=b+d-1. Let P(X)=product over cyclic i of (X_i-X_{i+1}). If |T|<=t, multiply P by a monic degree-t polynomial in sum X_i vanishing on T. The product vanishes on the whole Cartesian grid (either a neighboring equality or a root of the latter polynomial). Its total degree is sum k_i. Lagrange leading-coefficient evaluation in each variable shows its coefficient at X^k is zero: all other monomials of total degree <=sum k_i have an exponent below the corresponding k_i, and the respective weighted evaluation kills them.

If the factorials are invertible, that coefficient is t!/(product k_i!) times F(k), obtained from P by substituting the falling factorial (k_i)_j for each power X_i^j. For Y_i=X_i-k_i this formal product-linear functional has moments 1,0,-k_i at powers 0,1,2. Expanding P as product of delta_i+Y_i-Y_{i+1}, delta_i=k_i-k_{i+1}, only no selected centered variables, two instances of one centered variable, or two instances each of two opposite centered variables survive. The sign of the latter two terms cancels the -k_i. Consequently F=product delta_i + sum_i k_i delta_{i+1} delta_{i+2}+k_1 k_3+k_2 k_4. At k=(1,b,2,d) this is

F = b^2 d^2 -4b^2 d -4bd^2 +2b^2+2d^2+13bd-4b-4d.

Assume b<=d by reflecting the cycle. In characteristic zero, b=1 gives -d^2+5d-2 (discriminant 17), b=2 gives -2d(d-3), b=3 gives -(d-2)(d+3), b=4 gives 2(d^2-8d+8). Only (2,3) vanishes in these ranges. For b,d>=5 the increment with d is (2d+1)(b^2-4b+2)-4b^2+13b-4 >= 7b^2-31b+18>0; symmetry and F(5,5)=10 imply positivity. Thus only sizes |B|=3,|D|=4 remain.

In F_p, p>=11, shrink B,D if necessary to b+d=p, so t=p-1 and all factorials are invertible. Modulo p the coefficient F(b,-b)=b^2(b-3)(b+3), nonzero unless b=3 or p-3, so only sizes {4,p-2} remain. If the original sizes sum strictly exceeds p+2, there are at least two consecutive attainable values for |B'| among pairs of sublists of total size p+2, because both original list sizes are <=p. The exceptional sizes 4,p-2 are nonconsecutive; choose a nonexceptional pair to conclude saturation. The proof below also eliminates the exact exceptional pair.

## 2. Saturation uniformly over primes >=11

Normalize A={0,1} by an invertible affine map, and by reflecting the cycle assume |B|=4 and D=F_p minus {e,f}, e!=f. Write C={z1,z2,z3} with distinct entries. Suppose s is a missing sum. For each x in {0,1}, z in C, b in B, the only possible fourth choice is d=s-x-z-b. It is disallowed exactly when b=x or z, or d=x or z or e or f. Equivalently b must lie in the following six-entry affine lists (repeated entries permitted):

L0(z) = (0,z,s-z,s-2z,s-z-e,s-z-f)

L1(z) = (1,z,s-z-2,s-2z-1,s-z-e-1,s-z-f-1).

The missing-sum condition is exactly B contained in L0(z) and L1(z) for each of the three z. Select any four distinct indices of L0(z1) to represent B; there are 15 index selections. Enforce the six pairwise disequalities of the chosen B entries, the three pairwise disequalities of the z's and e!=f. The remaining five containments for the four B entries give 20 disjunctions of six affine linear equations each, in the six variables s,e,f,z1,z2,z3. This reduction neither samples field elements nor restricts the characteristic.

The [exact solver](../sims/sun_saturated84.py) is a small fraction-free exhaustive disjunction checker. A row is the seven integer coefficients of an affine form (last coordinate constant). For each of the 15 choices, start with the empty equation basis. Maintain scaled reduced echelon rows, with all earlier and later pivot entries eliminated. Reduction of a row r against pivot row b at index i replaces r by b_i r-r_i b and divides by its coefficient gcd; signs are immaterial. Maintain a set of every prime factor of each nonzero divisor and each pivot used. Away from this accumulated set every such reduction is multiplication by a unit plus a linear combination of enforced equations, hence preserves both zero and nonzero conditions on the solution space. The same applies to adding a new pivot and eliminating it from the other basis rows. The constant row 1 is inconsistent; before discarding a nonzero constant row record every prime dividing its original constant (including any content gcd already divided out).

At a node, a disequality reducing to zero makes it impossible; a disjunction with a zero row is already satisfied; discard nonzero constant rows from disjunctions and reject any emptied disjunction. If none remain there is a surviving leaf. Otherwise choose a shortest remaining disjunction and branch on every remaining equation, adding it to the basis. Every solution of the original constraints must belong to at least one branch; rank increases because the chosen row has a nonzero variable coefficient and is reduced against the current pivots. Termination and completeness follow independently of the field size. No search heuristic is used to delete a feasible branch; shortest-first is merely an ordering.

The generic exact integer run explores 5,419 nodes, rejects 2,633 by forced disequality and 1,074 by empty disjunction, and has **zero surviving leaves**. The complete set of primes accumulated at divisors, pivots and inconsistent constants is {2,3,5,7,11,13}. The generic computation therefore proves impossibility in all characteristics outside that set, since a hypothetical solution could follow the same exhaustive tree and cannot reach an impossible node. In particular it establishes all primes >=17, without any upper cutoff. The remaining two relevant characteristics are run through the same disjunction algorithm directly in F_p, with modular inverse normalization rather than integer division:

| p | nodes | forced disequality | empty disjunction | surviving leaves |
|---:|---:|---:|---:|---:|
| 11 | 5419 | 2638 | 1069 | 0 |
| 13 | 5419 | 2633 | 1074 | 0 |

All exact counts and the exceptional set are asserted in the checker. These two computations plus the generic characteristic-transfer argument establish the uniform result. The p=7 original counterexample remains valid and is not excluded by this theorem.

## 3. Torsion-free characteristic-zero residual

It suffices by the polynomial reduction to prove |T|>=5 for sizes (2,3,3,4) in cyclic order. The finitely generated subgroup of a torsion-free abelian group generated by these lists is free abelian of finite rank. Choose any total order compatible with its addition, for example lexicographic order on a Z-basis. Thus the union of the four lists can be represented by its distinct values v_0<...<v_{m-1}, where m<=12.

An ordered incidence pattern is a word of nonzero four-bit masks specifying which of A,B,C,D contain each v_i. Each bit occurs exactly the prescribed number (2,3,3,4). The [C++ exact checker](../sims/charzero84.cpp) enumerates these patterns by recursive nonempty submasks of the bits with positive remaining capacity, decreasing each selected capacity by one. Every actual pattern is encountered exactly once by its unique sequence of submasks; the recursion terminates at zero remaining capacities. It considers no actual value magnitudes.

For each pattern, fix any opposite choices x in A, z in C. The independent adjacent choices are B'=B minus {x,z}, D'=D minus {x,z}. If the total number of deletions from B and D is at most one, the conditional proper-sum image contains x+z+B'+D'. In an ordered group, two nonempty finite subsets U,V satisfy |U+V|>=|U|+|V|-1 by taking an increasing chain of sums along the smallest first element to the largest second element, then increasing the first element. Therefore this conditional image contains at least 6-1=5 sums. The checker uses the incidence bits for B,D, counting x=z only once.

Otherwise enumerate every proper tuple of ranks (x,y,z,w), at most 2*3*3*4=72. Sort each tuple's four ranks; its value sum is unaffected. Deduplicate the sorted rank words. If one sorted word is coordinatewise <= another and differs at least once, its corresponding sum is strictly smaller in any ordered abelian group. Hence a strict coordinatewise chain of five sorted words proves five distinct proper sums, uniformly over all real gaps and all choices of ordered-group values.

For each word the checker computes the maximum chain length ending there by dynamic programming: 1 plus the maximum over its strict coordinatewise predecessors, with empty maximum zero. A word packs the four ranks in disjoint 5-bit lanes, each rank <=11. Ascending packed integer order is a valid topological order because a strict coordinatewise increase strictly increases the packed integer. The comparison explicitly examines all four lanes. Thus the DP finds a chain of five whenever one exists; the certificate merely needs its positive answers.

Exact counts:

| outcome | ordered incidence patterns |
|---|---:|
| Conditional sumset argument succeeds | 7,496,241 |
| Remaining patterns with a chain of >=5 | 22,190 |
| Residual patterns | 0 |
| Total | 7,518,431 |

This proves the exceptional size case, not just integer instances of bounded diameter. Together with the polynomial reduction it proves the full stated torsion-free theorem. For characteristic-zero fields, the additive group is torsion-free.

## 4. Reproducibility and limits

Both new checks ran locally and in [successful CI run 49430041564](https://github.com/FlareZ123/sniper/actions/runs/49430041564), exact checkout 454141d6630265b1b82f2fa9525591ef1080d943. That run verifies SHA hashes and executes the Python 3 and C++17 certificates (all exact integer arithmetic, with explicit assertions of the counts). Solver blobs: a4af4d09bd4002d06db431f6f6a8bb2a1bf29e8e and 9a6f5b8021b8c6de36b3c36742c88d2e1c56f87f.

The residuals are complete computer-assisted proofs with the reduction and exhaustion arguments above; the Python/C++ certificates and polynomial reduction are not fully kernel formalized. The same CI run separately passes the author's new [all-even disproof formalization](../sims/SunCircular84.lean), 18 axiom reports, but that is evidence for the original counterexample, not a substitute for checking the two companion arguments. No additional original solution count is claimed. These computations independently corroborate A39's theorem; the broader saturated classification at small primes is checked below.



## 5. Independent review of A39's stronger concurrent theorem

ACCEPT the mathematics of [opposite-size-complete-agent39.md](opposite-size-complete-agent39.md), exact blob a245920af12b8ea7f83a176371c0e94b4ddcbea8. A39's alternative characteristic-zero proof analytically excludes values in A or C outside B union D, then uses cumulative-count dominance in the residual union; both outside-value arguments use the equality case |Y union (Y+h)|=4 for |Y|=3 and h>0, which forces a three-term progression of step h. Its affine disjunction solver is sound by the same characteristic-transfer argument independently reconstructed in section 2. Our direct ordered-type proof covers all outside-value cases without those reductions and has a different node count and rank representation. The independent all-prime solver produces the same exceptional-prime set with a different elimination tree.

For the additional small-prime classification, the independent [literal checker](../sims/classify_sat84.py) enumerates every B,C,D of the required sizes after normalizing A={0,1} and reflecting to |B|<=|D|. For p=3 it checks 4 patterns and p=5 checks 1,010 patterns, no failures. For p=7 it checks 69,370 patterns, including strict excess over saturation, and finds precisely:
- B={0,1,3,4}, C={3,4,6}, D={0,1,3,4,6}, missing 2;
- B={0,1,4,5}, C={2,4,5}, D={0,1,2,4,5}, missing 2.

These are exchanged by x -> 1-x. Thus A39's full theorem (one affine/reflection orbit at p=7; no failure at any other prime) is independently accepted. The small-prime literal checker was run locally and is an exact finite verification; no Lean claim is made for this classification.

Next: nonsaturated prime-field cases and the general even-cycle +1 bound, rather than duplicate the now-completed (2,3) saturation or all-even-family formalization.
