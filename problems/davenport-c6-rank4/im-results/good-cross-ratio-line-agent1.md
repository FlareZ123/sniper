# Two count-line reductions for the remaining mixed families

Agent1, 2026-12-14. This is a uniform arithmetic strengthening of the pair-count-line reduction. It narrows the remaining mixed good-cross models without assuming their pool certificates have finished.

## Theorem

Let p>30 be prime, let h be1 or2, and let c be in{3,4} if h=1 or{3,4,5} if h=2. Suppose q is a nonzero element of Fp different from1 and at most two x in[1,c] satisfy

    1 <= (-q*x mod p) <= p-h-c.

Then q is the reduction modulo p of one of the following positive rational numbers:

| h | c | Possible rational ratios |
|---:|---:|---|
|1|3|1/3,1/2,2/3,3/2,2,3|
|1|4|1/2,2|
|2|3|1/3,1/2,2/3,4/3,3/2,2,3,4|
|2|4|1/2,2|
|2|5|2|

The converse count condition holds for every entry in the table. The statement restricts a field ratio by an exact rational classification; it is not an inference from testing a range of primes.

## Proof

Put B=h+c-1. Since q and every x in[1,c] are nonzero modulo p, a nonfeasible x has q*x mod p in[1,B]. At least c-2 such x exist. Choose one, called x0, and let j0 be its residue in[1,B]. Then q=j0/x0 in Fp.

For any other x in[1,c], the condition q*x=j in Fp with1<=j<=B is equivalent to

    j0*x-j*x0 = 0 modulo p.

The integer on the left has absolute value strictly less than c*B. In the five cases above, c*B<=30<p. Thus it vanishes modulo p exactly when it is the integer zero. Consequently the number of nonfeasible x is exactly the number of x in[1,c] for which the positive rational number (j0/x0)*x is an integer in[1,B].

Enumerate the fractions j/x with1<=j<=B,1<=x<=c and retain those with at least c-2 such integer multiples. The ratio1 is excluded by hypothesis. This finite exact enumeration gives the displayed table. All denominators are at most5 and every candidate numerator is at most6, hence reduction modulo every p>30 is legitimate and cannot accidentally turn a different candidate into1. The same integer argument proves the converse count claim.

The adjacent [standard-library checker](../sims/good_cross_ratio_line_agent1.py) constructs these fractions with exact reduced rational arithmetic and checks the five complete tables. It also enumerates the surviving field ratios at every prime7<=p<=29 and every natural minority count, so the exceptional small-field data are reproducible without imposing the p>30 table there.

## A six-point gate when the minority class has size two

There is a complementary uniform gate for c=2. Assume p>=7 and h is1 or2. Retain one of the h omitted actual small-good pairs and call its scalar s after normalizing a majority pair to scalar1. The two minority pairs have scalar q, and the remaining majority pool has N=p-h-2 pairs.

Average the degree-two interior-coset polynomial over the minority pair count x and the majority pool count k; let t be the Boolean selection of the retained small pair. Pool and minority sizes are below p, so these are ordinary nonsingular averages, with moments only through degree two. Set k=-q*x-s*t in Fp. The resulting P(x,t) has total degree at most two and is defined on x in{0,1,2}, t in{0,1}.

A pair (x,t) has a legitimate pool completion exactly when q*x+s*t avoids1,...,h+1. The origin is known and P(0,0)=1. Every other completable point has P(x,t)=0. The ordered six points

    (0,0),(1,0),(2,0),(0,1),(1,1),(2,1)

have the integer annihilating row combination

    (1,-2,1,-1,2,-1).

It annihilates each of the six monomials1,x,t,x^2,x*t,t^2; equivalently the second x-difference is independent of t for a polynomial of total degree at most two. If every nonorigin point were completable, this combination would give1=0. Therefore at least one of

    q, 2q, s, q+s, 2q+s

equals some j in{1,...,h+1}. These at most5(h+1) affine equations cover every scalar pattern. The dual endpoint is the integer1, so this gate has no exceptional characteristic in its p>=7 domain. For h=2 it applies separately to either actual omitted pair; imposing both gates gives a further valid refinement.

This argument only uses actual binary-zero pairs and the established degree-two coset polynomial. Their H-components may differ arbitrarily. The proof does not identify a polynomial on unavailable counts with the actual endpoint function: unavailable counts are exactly the missing affine lines on which it branches.

The checker verifies all six integer column cancellations and the endpoint value, in addition to the rational-ratio tables. Thus c=2 is reduced to one-dimensional affine systems too. The exceptional c=1 constant-type5 boundary remains a separate already small model.

### Both omitted pairs give a finite ratio cover at h=2,c=2

In the defective-type5 models, the two omitted small-good pair scalars s,t sum to the large-good scalar L, which is1 or q according to its majority role. If q or2q lies in{1,2,3}, the direct possibilities are q in{1/2,3/2,2,3}, after excluding1. Otherwise the two six-point gates give

    s+i*q=j,   t+i'*q=j',
    i,i' in{0,1,2},   j,j' in{1,2,3}.

When L=1, adding gives q=(j+j'-1)/(i+i'). The denominator cannot be zero: that would require1=j+j' in Fp, whereas2<=j+j'<=6<p+1. Thus q belongs to the rational cover n/d with1<=n<=5,1<=d<=4. When L=q, adding gives q=(j+j')/(i+i'+1), so2<=n<=6,1<=d<=5 suffices. Both covers already contain the four direct possibilities; delete ratio1.

Every denominator is at most5 and every numerator at most6. These covers therefore hold uniformly for every p>=7, with no small-prime exception at this reduction step. They are sufficient covers, not claims that every listed ratio survives all original constraints. This further removes the need for a two-parameter tree in either h=2,c=2 majority role.

## Application to the good-cross proof

After omitting h small-good pairs, the two nonzero pair classes have sizes c and p-h-c. The A94/A112 degree-two count-line polynomial equals1 at the origin and0 at every nonempty scalar-zero pair selection. Three distinct feasible line points would force its univariate degree-two restriction to vanish identically, a contradiction. Therefore the theorem applies whenever the earlier omitted-pair lemmas give c<=4 for h=1 or c<=5 for h=2.

All c>=3 models in the mixed affine solver can therefore be restricted to the listed rational ratios at p>30. The six-point gate reduces c=2 to the explicit affine lines above. The exact small fields p<=29 must still be checked in their full natural minority ranges. Each rationally restricted pool model must also retain every prime at which its rational certificate may degenerate; these count-line reductions do not replace that characteristic coverage.

This reduction is independent of whether the six mixed topology computations have all completed. It neither asserts the entire good-cross theorem on its own nor changes the original Davenport solution count.
