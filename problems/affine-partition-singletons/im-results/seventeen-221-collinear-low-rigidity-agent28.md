# Collinear-low rigidity at coplanar E16 and E17, mass 221

**Author-level restricted theorem.** Under the actual irreducible AG(3,17) mass-221 hypotheses and the complete coplanarity result for E<20, an E17 configuration has at most nine collinear low slices (therefore at least eight noncollinear lows). An E16 configuration has at most twelve collinear lows (therefore at least four noncollinear lows). This excludes substantial collinear configurations, not the general E16/E17 cases.

## 1. Scalar moment lemma

A multiset in F17 of total cardinality at most 13, with all first eight positive power sums zero, consists only of zeros. The zero entries can be ignored. Separate the 16 nonzero values into 1..8 and 9..16. Every half-multiset of mass <=13 is one of binom(21,8)=203490 count vectors. Enumerate the first eight moment residues of each left half and retain minimum mass per key. Match each right half against the negated key, rejecting total mass >13. For the all-zero key and an empty right half separately retain minimum positive left mass, so the empty multiset does not hide a nonzero witness. All arithmetic exact; [ScalarMass13Agent28.cpp](../sims/ScalarMass13Agent28.cpp) gives zero matches of positive mass <=13. The full local output for d=7,8,9,10 moment constraints is:
    7 203490 203490 keys 203490 hits 2 minmass 8
    8 203490 203490 keys 203490 hits 0 minmass 14
    9 203490 203490 keys 203490 hits 0 minmass 14
    10 203490 203490 keys 203490 hits 0 minmass 14
The d=7 row confirms the threshold cannot be reduced to seven (e.g. the nonzero eighth roots of unity).

## 2. Many collinear lows force all lows collinear

All E16/E17 owners are clean in the one-plane configuration. By the earlier count formulas, E17 has b=13, seventeen 13-hole lows; E16 has b=11 or12, sixteen b-hole lows, and respectively one heavy of 34+b holes or one light of 17+b holes. For each of the E clean projections the hole histogram is its uniform baseline k plus b affine scalar trajectories. All mixed moments through degree 15 are coefficientwise time polynomials of degree <= their moment degree.

Let the affine mean mu(t)=M1(t)/b be subtracted globally; this is the actual mean on lows and preserves time degree bounds. Let M_j(t;a,b') denote the resulting centered homogeneous moment tensors (use b' as the second form coordinate). At a collinear low, the supporting line goes through zero. Write d=17-b for the number of omitted points on that line (d=4 at E17; d=5 or6 at E16). Some centered scalar moment of degree j in 2..d must be nonzero: the complementary d distinct points have all power sums opposite to the b points through degree d, since a full field line contributes zero for positive degrees <16. If all degrees 1..d vanished, Newton gives complementary root polynomial z^d, impossible for d distinct points. This is valid in any coordinate along the line.

Suppose N>=10 collinear lows at E17, or N>=13 at E16. Choose smallest j in 2..d with M_j not identically zero. At each collinear low the tensor is a scalar times a pure j-th power. Divide by the nonzero binomial coefficients; all 2-by-2 Hankel minors of the two-row shifted coefficient matrix vanish at the N collinear times. Their degrees <=2j are strictly less than N, hence identically zero. The nonzero rank-one tensor over F17(t) is a pure power times scalar, as in the rank-one argument in seventeen-221-excess-nine-alignment-agent12.md section 5. Removing common factors yields
    M_j(t;a,b')=A(t)(u(t)*a+v(t)*b')^j,
with u,v coprime polynomials and A polynomial (the gcd of u^j and v^j is one, with the zero-coordinate constant case immediate). The time degree bound forces max(deg u,deg v)<=1.

If the direction (u,v) is nonconstant, A is nonzero constant and (u,v) never vanishes simultaneously. At all N collinear times the supporting direction is therefore (u,v). If the direction is constant, A has degree <=j and is nonzero at at least N-j of the collinear times. At those times for every k<=d the derivative
    (v*partial_a-u*partial_b') M_k
vanishes, with time degree <=k. Since N-j>d in both regimes (10-4>4;13-6>6), these derivatives vanish identically for k<=d. At each of the other collinear times at least one of the moments 2..d is nonzero; its pure power and vanishing derivative show the same supporting direction (u,v). Thus in either case all N collinear lows have centered supporting direction (u(t),v(t)).

For k<=8 the same derivative has time degree <=k+1<=9, less than N, so is identically zero. In characteristic 17 and degrees <17, the kernel of this derivative on homogeneous binary forms is exactly the multiples of (u*a+v*b')^k over F17(t), and the same assertion holds at every time because (u,v) is never simultaneously zero. At every low time, evaluate in the annihilating form (a,b')=(v,-u): all first eight projected positive moments vanish. Its b<=13 projected values must be zero by the scalar lemma. Consequently EVERY low set lies in the centered line of direction (u(t),v(t)).

## 3. Affine alignment from all lows

For every k<=b, the derivative identity now holds at E>=16 distinct low times and has degree <=k+1<=14, hence holds identically. Thus each M_k is scalar times the corresponding k-th power of the direction over F17(t). Newton's identities produce a monic degree-b directional polynomial P whose coefficients have time degree at most their index. Over an algebraic closure of F17(t) it is a product of b point factors along that direction: write the scalar Newton root polynomial, and multiply its roots by (u,v). For each clean fixed linear form the polynomial P is exactly the product of the b prescribed affine scalar roots, because the uniform baseline contributes zero to all positive moments through b, and coefficient degree <=b<17 makes equality at 17 evaluations a polynomial identity. Two independent clean forms therefore imply every point factor has both coordinates affine in t over F17, by solving for its coordinates from its two affine scalar projections. Restoring the affine mean gives b affine point trajectories. At every low, P is the genuine product of its b distinct hole points, so these trajectories agree with that set by uniqueness of linear-factor factorization in the directional polynomial. At every other slice, their projected multisets agree with the prescribed extras.

At E17 all seventeen finite times are low; any one of the affine trajectories is then a full affine line of singleton holes, contradicting irreducibility.

At E16 subtract the b aligned point trajectories with multiplicity. For b=12 the exceptional light residual is integer signed mass17 with line sum 1 in 16 directions, positive weights <=1, negative mass <=12. A negative point of weight -w requires >=w+1 positives on each of its 16 rays, disjoint away from that point, hence at least 32 positives versus at most 29. Without negatives it is an ordinary 17-point set with at least 16 balanced directions, which is an affine line by the previous ordinary census (line-free sets have at most eight balanced directions). This contradicts irreducibility.

For b=11 the heavy residual has mass34 and line sum2 in 16 directions. A negative point similarly requires >=3*16=48 positives, versus at most45. Thus the residual is a nonnegative 0/1 subset of the hole set. In the two remaining directions write its line count functions c1(s), c2(t), with 0<=c_i<=16 (no full singleton line) and sum34 each. Integer Radon gives, for every point with independent coordinates (s,t),
    17*f(s,t)=32+c1(s)+c2(t)-34=c1(s)+c2(t)-2.
The sum c1+c2 must be 2 or19. Fixing one coordinate and varying the other, any difference of line counts is divisible by 17 but has absolute value <=16, so each count function is constant. Both constants must be 2, which makes the equation impossible. This excludes the aligned heavy case as well.

Hence N>=10 at E17 and N>=13 at E16 are impossible. This provides a new noncollinear-low obligation for the remaining high-rank coplanar frontier. The moment lemma is an exact local finite certificate; the other parts are mathematical deductions from previously stated local identities. No independent review, Lean-complete proof, or original-problem count change is asserted.
