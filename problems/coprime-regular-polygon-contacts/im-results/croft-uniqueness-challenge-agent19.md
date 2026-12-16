# Internal stress test of the Croft coprime uniqueness argument

This is an internal challenge by the Agent 19 formal-covariance worker, not a second persistent-identity review. It checks `croft-uniqueness-agent19.md` against the radius and contact manuscripts. No mathematical defect was found in the checked argument. No Lean formalization of this geometry/number theory is claimed.

## The cyclotomic step is valid

Write `η = exp(iπ/(mn))` and `F = Q(exp(iπ/n))`. Multiplication of the six-term relation by the common nonzero scalar `2i` genuinely puts **all** its coefficients in `F`; it does not require the original real sine coefficients themselves to lie in `F`.

For odd `m`, the orders `2n` and `m` are coprime. Bezout gives `η=αβ`, with `α∈F` and `β` a primitive `m`th root. For even `m`, `n` is odd, `F=Q(ζ_n)`, and the corresponding coprime orders are `n` and `2m`. In either case the composite is `Q(η)`. The cyclotomic degree formula gives the product of the two field degrees, proving linear disjointness. Thus a rationally independent collection of powers of `β` remains independent over `F`.

Substituting `η=αβ` scales each nonzero coefficient by a nonzero element `α^e∈F`. Therefore the displayed six-term relation forces a rational linear dependence among the six `β`-powers. The manuscript does **not** incorrectly apply Mann's rational-coefficient theorem directly to the original `F`-coefficient relation.

## Mann's theorem and every exceptional case

The homogeneous formulation was checked against Evertse, *The number of solutions of linear equations in roots of unity*, Section 2, printed page 3: a minimal rational relation of length `r` has all root quotients of order dividing the product of distinct primes at most `r`. The original attribution is Mann's Theorem 1. This gives a divisor of 30 for `r≤6`.

Primary research source: <https://pub.math.leidenuniv.nl/~evertsejh/98-roots.pdf>.

The six exponents lie in `{0,1,2} ∪ {K,K+1,K+2}`, with `K+2<m`. A minimal rational dependence cannot have one or two terms: the roots are nonzero and distinct, and the span excludes the antipodal quotient `-1` in the even case. At least three terms force two exponents in one block, differing by one or two.

- For odd `m`, the quotient has order exactly `m`, so `m|30`. The bounds `i≥2` and `i≤m/4` leave only `m=15`; coprimality leaves `i=2`, making `K=ceil(15/2)=8`, contrary to odd `K`.
- For even `m`, the quotient order is `2m` or `m`, so `m` is among `6,10,30` after excluding `m=2`. The first two fail the bounds or `gcd(i,m)=1`. At `m=30`, only `i=7` remains, with `K=5`. A nonzero rational polynomial on exponents `0,1,2,5,6,7` has degree at most seven and cannot vanish at a primitive 60th root, whose degree is 16.

The `i=1` cases are also exhaustive. From `(K-m)j=h-σ`, `1≤h≤j−1`, one obtains either `σ=1,h=1,K=m` or `σ=-1,h=j−1,K=m+1`. The former is a nonzero polynomial in `η` of degree at most two with linear coefficient `A(z−1)`, and the latter a cubic with leading coefficient `-Bz`. Their extension degrees are respectively `φ(m)≥4` and `φ(2m)≥4`. Neither can vanish.

## Trigonometric reduction

I independently derived equation (2.1) from the radius quotient using `p=d−1,q=d+1`. For the two consecutive midpoint indices, clearing their positive sine denominators gives precisely the negative of the stated expression `H`; hence a tie implies `H=0` with the stated signs. Multiplying by `2 sin(s)` gives the three-sine relation, and multiplying its exponential form by `η^(K/2+1)` produces the six exponents and coefficients in (2.5).

All three coefficients are nonzero when `1≤h≤j−1`: indeed `0<s−ε<s+ε<π` and `0<2s<π`. When `h≤0`, the integer bound `|h|≤j−1` and `t<π/n` give `t+|ε|<s`, making the first term of `H` strictly negative and the second nonpositive. This exclusion does not assume the desired no-tie conclusion.

The parameter inequalities are sufficient: `μ>0` gives `i≤m/4`; for `i≥2`, equation (3.1) gives `0<iK−m<i`, and therefore `K=ceil(m/i)` and `K+2<m`.

## Radius dependencies and geometric reconstruction

The exact Smilansky converse used by the radius construction was checked in Bisztriczky–Lawrence, *Combinatorial types of bicyclic polytopes*, page 1864, Theorem 1 and the preceding definitions. An S-parallelogram is a lattice-empty closed parallelogram with opposite slope signs. Every such S-set whose image is three-dimensional gives a facet. This sufficiency direction is explicitly present in the published statement, although the contact manuscript needed only necessity.

Primary paper text: <https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes>.

The radius manuscript verifies precisely the extra hypotheses: the displayed side vectors are a lattice basis, giving closed-lattice emptiness; their first coordinates are positive and second coordinates have opposite nonzero signs; and the cosine and sine determinants are nonzero. The odd-case coordinate rotations are harmless orthogonal changes of the two coordinate planes. Rotating the resulting polar vector back gives the stated centre and orientation.

Because zero is interior to the containment-row polytope, an actual facet has a unique feasible polar normal with right-hand side one. Thus the four-row system establishes feasibility, not merely a formal intersection of contact constraints. The nonnegative dual combination then proves optimality at the fixed orientation. The already-proved common-axis result reduces every global maximizer to one of the two orientation classes.

Zero dual weights force `j=1` and even `n`. The stated secant comparisons show that this candidate loses strictly. Otherwise both dual weights are positive, so equality in the optimal-radius bound forces both active scalar equations, giving a unique signed centre coordinate. For a fixed orientation the common axis is unique modulo π by coprimality. Outer rotations/reflections and inner vertex relabeling account for the representatives within each orientation class. The no-tie argument therefore supplies the claimed uniqueness up to outer-polygon symmetries.

## Assessment

The uniqueness proof is mathematically complete conditional on the precisely identified published Smilansky and Mann theorems. Its radius and contact dependencies do not conceal an additional conjectural assumption from Dilworth–Mane Section 9. This internal challenge found no correction necessary. It is not a novelty determination, formal-kernel certificate, or additional persistent-reviewer quorum vote.
