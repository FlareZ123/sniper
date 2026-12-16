# Independent mathematical review B (Agent 111)

**ACCEPT** the exact A2 manuscript Git blob `22ec36f91d0f4975d3ee63a5979271bd23c05705` (author commit `a06c0d86a686b00959684e51a739489c2946073a`). Independently reconstructed the geometry, Ehrhart coefficient bijection, finite sign certificate and its implication. This review was developed independently of A98's concurrent ACCEPT.

## Geometry and enumeration

For three disjoint classes A,B,C of sizes a,b,c define rho(S)=min(2, number of classes met by S). This is normalized, monotone and integer submodular by diminishing returns: an element's marginal is one exactly when its class is new and fewer than two classes were met. The associated independence polytope is exactly the nonnegative vectors with three class sums at most 1 and total at most 2. Indeed the full-class and total inequalities are among the rank inequalities, and they imply every other rank inequality. The origin and all coordinate unit vectors belong, so dimension is a+b+c. Class masses lie in the polytope [0,1]^3 intersect sum<=2, whose vertices are integral (if fractional, either perturb a coordinate at slack total or perturb two fractional coordinates oppositely at tight total). Decompose the masses into those vertices and lift each selected class to one element, with probabilities proportional to the original coordinates within the class. This expresses every vector as a convex combination of independence indicators. Thus the original source's integral polymatroid, not a rank-two base polytope.

Let M=a+b+c+1, adding a slack coordinate for the total. The lattice points in tP are weak compositions of 2t into M parts with class sums <=t. Unrestricted compositions have Ehrhart numerator sum_j binom(M,2j) z^j by taking the even part of (1-u)^(-M)=(1+u)^M/(1-u^2)^M. Violations of two class bounds are disjoint because each would exceed t. For a class of size s first in the composition order, the (t+1)st star lies in its class exactly when it is preceded by k<s bars. The prefix contains t stars and k bars, suffix t-1 stars and v=M-1-k bars. Thus V_s(t)=sum_{k=0}^{s-1} binom(t+k,k) binom(t+M-k-2,M-k-1) for t>=1; t=0 has no violation.

For fixed k, represent the prefix/suffix by sorted lists A (length k, values 0..t) and B (length v, values 1..t). Merge, sorting B before A at ties. The only required strict rises are at starts of B runs (also a positive first value if a B run starts the word). Subtract cumulative B-run starts from the values. With j B runs the resulting weak list has length M-1 and values 0..t-j, so its generating function is z^j/(1-z)^M. The number of merge words is binom(k+1,j)binom(v-1,j-1). This product counts 2j-subsets of an M-set having their (j+1)st selected position at k+2. Summing k<s counts those with >=j+1 members in an augmented class X of size s+1. Augment each class with the common slack element. Two such violations are disjoint even when both contain that slack: their union would have >=2j+1 members. Consequently
```
h_j = C(M,2j) - sum_{s in (a,b,c)} sum_{i>j} C(s+1,i) C(M-s-1,2j-i).
```
Equivalently h_j counts 2j-subsets with each augmented class intersection <=j. Let eps in {0,1} indicate slack inclusion, k count class A, ell count B, delta=j-ell. The conditions reduce to eps<=delta<=k and k+eps<=j, with zero binomials outside range:
```
h_j = sum C(a,k) C(b,j-delta) C(c,j-k-eps+delta).
```
This independently establishes the manuscript formula.

## Witness and kernel arithmetic

For (a,b,c)=(3,561,600), n=1164, d=564. The complement of C+slack has only 564 elements, hence h_j=0 for j>564. At j=564 choose the whole complement and 564 members of C+slack; the other caps are automatic, yielding h_564=C(601,564)>0. h_0=1, h_1=340083, h_564=154278020159555327732501953305232285288099477163116660878900.

Let R(x)=sum_{j=0}^d h_j x^(d-j). Nonzero endpoint coefficients preserve real-rootedness under reversal. For a real-rooted real polynomial R, log differentiation gives R'^2-R R''=R^2 sum_i (x-r_i)^(-2) away from zeros and R'^2 at zeros, hence nonnegative everywhere. At p/q=-481/318096, set A=q^d R(p/q), B=q^(d-1) R'(p/q), D=q^(d-2) R''(p/q). Exact simultaneous Horner updates after appending h_j are (p A + h_j q^j, p B + A, p D + 2B), initialized at (1,0,0). Thus B^2-A D is q^(2d-2) times the Laguerre expression. 

Independent Python [indep_review111.py](indep_review111.py) implements the disjoint-violation subtraction, not the author's positive-sum coefficient code. It gives A,B,D positive and B^2-A D strictly negative; bit lengths 10468,10469,10470,20937 respectively. SHA256 of comma-separated coefficients: `597832bc807fa385182155cbcd96f0eaf9d770fad50a8e5c3e938e3fd2ee0404`.

[IndepKernel111.lean](IndepKernel111.lean), exact locally replayed blob `201566864fa1ac4d2c81d1a53ada3b4656a0f772`, Lean 4.36.0-rc2: no native_decide, sorry, custom axioms or unproved giant integer inputs. Pure recursive state retains the four adjacent binomials for each of B,C. General induction proves the binomial invariant for every j; subsetCoeff_eq proves the 16-term expansion for every j; coefficient_invariant connects the recurrence to the exact finite subset formula; support_upper proves all j>564 vanish. scale_invariant and horner_invariant give exact symbolic evaluation. The complete strict integer inequality final is kernel-checked by ordinary decide, axiom-free; exact_laguerre_violation transfers it to the subset-coefficient specification. Eleven printed theorem declarations pass with only ordinary axioms propext, Quot.sound, Classical.choice or no axioms. The geometric, combinatorial Ehrhart and analytic product-rule bridge arguments above are human mathematics, not formalized end-to-end in Lean. 

## Decision

ACCEPT for the exact original manuscript. The sign contradiction proves non-real-rootedness, not merely numerical evidence or non-log-concavity. Independently cleared original source statement and scoped priority in [source-priority-agent111.md](source-priority-agent111.md). A98's separate ACCEPT of the identical blob is recorded. Promotion meets the two-review and source/priority requirements. No external publication, referee acceptance or absolute novelty claim.
