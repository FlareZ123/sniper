# Independent review A107: Lin–Fu 4.3 and a shorter raw Stirling-operator proof

**Mathematical ACCEPT**, **original-source PASS**, **bounded scoped priority CLEAR** (2026-12-13). Exact reviewed A115 [manuscript](../results/last-entry-agent115.md) Git blob `dc59d1101c46ec6014ae4cc44ac076afa81e9def`. This is a first independent nonauthor review unless another review has landed concurrently. One additional distinct nonauthor ACCEPT required for promotion. Do not increment the count before satisfying that gate.

## Exact statement and source

Lin–Fu, *On 12-underlined-0-avoiding inversion and ascent sequences*, [arXiv:2003.11813v1](https://arxiv.org/pdf/2003.11813), p. 11 Conj. 4.3, EJC 93 (2021), 103282, DOI 10.1016/j.ejc.2020.103282. The permutation statistic last is n minus its final entry, inversion last is its actual final entry (p.9 §3.2). The target permutation pattern has precisely its first two adjacent positions bonded (23-1-4); inversion 12-0 requires its first two adjacent with later smaller entry. RTL records are strict. Prop. 3.4 on p.9 explicitly proves equality of the joint (last,zero,rmin) distributions of 110 and 12-0. Thus the manuscript proves exactly the original pair via an explicitly published theorem. Direct indexed primary PDF text at pages 9 and 11 checked; screenshot endpoint failed. Beaton–Britt arXiv:2612.16039v1 (Dec 10 2026) proves powered Catalan counts and other statistics, not last-entry joint. Bounded exact-title/conjecture/pattern-statistics searches using both search engines surfaced source, other unrelated inversion-statistic results, and prior powered Catalan special cases; no prior full pair theorem found. The Bell last=0 stratum is expressly known in the source and not claimed novel. This is distinct from verified Conj. 4.2 (does not include last entry). No claim of exhaustive world priority or external peer review.

## Independent combinatorial reconstruction

1. Appending t+1 to a rank permutation of d+t entries (increment every old entry >t) has complement last d. Any new forbidden 23-1-4 must use the final entry as the largest fourth letter; its old ascent top is <=t. Thus the allowed parents are exactly P_(d,t). Old right maxima below or at t disappear, those above persist, and the final record contributes b. Appending d to a 110-avoider excludes precisely old repeated values >d; only old strict right minima <d remain plus final d. Both append maps invert by deleting final entry and rank-compressing as applicable, proving equality of the original pair iff the two truncated parent enumerators agree.
2. In minimum split L1R, the only crossing forbidden four-pattern starts with adjacent ascent in L, ends in R, and is equivalent to an ascent top in L smaller than max R (use 1 and max R). The extra low triple constraint forces every ascent top in L above the global low cutoff; R obeys its own low triple constraint. When R has h>=1 high labels, its max is high number h+s where s is the number of left highs below it, so choose h-1 of the h+s-1 preceding highs; low subset choice independently binomial in t. Left records survive and are counted iff above both cutoffs, giving U_(d-h-s,t-k+s). If h=0 only s=0 is used, including empty R. Thus (2), with no spurious h=0 terms. For U rather than P, nonempty R must begin high, so its contribution is B at the low cutoff; exact identity (L) changes it to U_(h-1,k+1)+(b-1)U_(h-1,k). Empty R gives U_d. This gives (3) and smaller high counts only. At t=0 vs cutoff 1, exactly the permutations ending in 1 change the record weight, by b-1 times arbitrary parent weight. This is (4), including size 1.
3. The appendix (L) is precisely the b-only specialization of the frozen A63 proof `17227c982f2f7d05c6354c8d715a80316a191e4c`, which I independently reconstructed in [review](four-statistic-review-agent107.md). Checked its recurrences, size/degree boundaries, T discrepancy cancellation, fixed-label-partition C, unary root deletion. No unproved new tree assertion is introduced. In particular for t>=2 the contracted 1 cannot be parent of max n by the parent bound; discrepancy for degrees >=2 propagates and degree one is minus their sum. C matches each fixed L/R label partition and right-block condition; applying T gives L including l=1 unit.
4. Inversion left extension prepend 0, raise old positives, select old zeros to raise to 1. Inverse unique; only new forbidden triples not already in old sequence would be selected-selected-unselected among old zeros. For k old zeros and 1<=j<=k resulting zeros, select exactly one of first j zeros and all later; no selection gives k+1. If j<k, last zero selected in all j choices, while j=k exactly one selects last. Old positive right minima survive shifted, strict zero remains, new 1 is strict record iff last zero selected. High-repeat condition transports exactly because child >d+1 iff shifted old positive >d. At d=0 distinct-positive inversion sequences biject to set partitions by disjoint increasing predecessor paths. Their k zero count is Stirling S(t,k). First extension counts only strict zero, hence factor b for all choices; subsequently use f_m continuation weights, matching the manuscript's f/g recurrences, including unique child of empty parent. At k=0 the formal f recurrence is an algebraic extension, not a claim about a nonempty inversion parent. For all actual positive k it is exact.
5. The initial J boundary is valid: at total d both high-repeat restrictions vacuous; the only additional counted value is d-1, which must be final and maximal. Delete it, giving every 110 parent of size d-1 with unchanged smaller strict records. Thus J_d(0)=J_(d-1)'(0)+(b-1)J_(d-1)(0). Base d=0 corresponds to Bell EGF. At d>=1 compare initial values, then the U equations (lower d terms only) and P equations (only xP_d uses P_d), giving coefficientwise first-order uniqueness. Multiplication by b from append gives original pair.

## Independent simpler proof of the formal bridge

We avoid the normalized polynomial transform and inverses of Q,A,H,V,U. This provides a second rigorous derivation of the new crucial step, not a finite numerical check.

Use sequences f(k) for k>=0 and define R f(k)=f(k+1)+k f(k), X f(k)=f(k)+k f(k-1) (second term zero for k=0), E_0=R-X. Let f_0=g_0=1, w_0=0, f_(m+1)=f(k+1)+(k+b-1)f(k)+b sum_(j<k) j f(j), g_(m+1)=b(f(k+1)+sum_(j<=k) j f(j)), w_(m+1)=(R-1)f_m. Direct substitution with the prefix-sum difference gives
```
f_m = g_m+(1-b)w_m,
E_0 f_m = (E_0+b X)w_m,
E_0 g_m = b R w_m,
R X-X R = X.
```
All identities hold at k=0 as well. Hence w_(m+1)=(R+b-1)w_m+(X-1)g_m, so
```
E_0 g_(m+1) = R²g_m+(b-1)X Rg_m-Rg_m.              (R)
```
Indeed apply bR to the w equation, replace bRw_m by E_0g_m, commute R X=X R+X, and simplify E_0=R-X. This is equivalent to (7) of A115, directly without a normalized transform. For the boundary put h_m(k)=f_m(k+1). The f/g formulas give h_0=g_0 and h_(m+1)=R h_m+g_(m+1), g_(m+1)(0)=b h_m(0).

Define T(f)_t=(R^t f)(0). For Kronecker sequences delta_j, R delta_(j+1)=delta_j+(j+1)delta_(j+1), R delta_0=0. Thus T(delta_j)_t is exactly S(t,j), and T depends only on f(0..t), so T(f)_t=sum_(k<=t) S(t,k) f(k). Let T(f)(z) be its EGF. T(Rf)=T(f)' and T(Xf)=x T(f), x=e^z: since RX=XR+X, T(Xf)_0=f(0) and T(Xf)_{t+1}=T(XRf)_t+T(Xf)_t, exactly Leibniz coefficients for exp(z) multiplication. Thus J_m=T(g_m) is precisely the inversion enumerator, J_0'=x J_0 because R1=X1, J_0(0)=1. Identity (R) becomes
```
J_(m+1)' - x J_(m+1) = J_m'' + ((b-1)x-1) J_m'.    (RC)
```
This raw identity suffices.

For a self-contained associative formal operator algebra over K=Q(b), act on K[[z]]((u)), formal Laurent series in u bounded below, with D=d/dz-u^(-1), y=u sum_(s>=0) u^s (d/dz)^s. Then D y=y D=-1. Normal operator series sum_(d>=d0) a_d(z)y^d act well-defined coefficientwise, because y^d raises u-order by d and each fixed coefficient sees finitely many terms. Applying to 1 gives exactly sum a_d(z)u^d, hence normal symbols are unique. D a-a D=a', y a=a y+y a' y, so iterating yields y^h a=sum_(s>=0) binom(h+s-1,s)a^(s)y^(h+s) for h>=1 (binomial convolution by Pascal). Negative powers use finite Leibniz. This proves closure under associative composition, with normal-symbol product equal to the manuscript's explicit triangular convolutions. Leading coefficient of nonzero product is the product of leading coefficients; K[[z]] is a domain, giving cancellation. In particular no analytic convergence or inverse of a general operator is needed.

Set Q=sum_(m>=0) J_m y^m, W=[D,Q], H=D+b x-1. From (RC) plus the y^(-1) boundary J_0'=xJ_0, coefficient comparison gives
```
H W=x D Q.                                         (A)
```
There is a unique U of order >=0 with Q U=W: successively solve each coefficient using the unit J_0, whose constant term is 1. U_0=x. Thus D Q=Q(D+U). Let Z=[D,U]+(b-1)U. From [D,x]=x and [D,H]=bx,
```
Q[D,U] = D W-W(D+U),
H Q[D,U] = (D H-bx)W-H W(D+U)
          = D x D Q-bx W-x D Q(D+U)
          = x D Q-bx W,
H Q Z = b x Q D.
```
Right multiply by (1-yU) and use D y=-1:
```
H Q Z(1-yU)=b x Q(D+U)=b x D Q=b H Q U.
```
Cancel H Q. Rearrange to [D,U]=U+([D,U]+(b-1)U)yU, exactly (3) in normal coefficients.

For the initial evaluation, put R0=-yQ, so D R0=Q and its coefficients r_0=0, r_(m+1)=r_m'-J_m. From h_(m+1)=R h_m+g_(m+1), T transform and induction give r_(m+1)=-T(h_m), hence J_(m+1)(0)+b r_(m+1)(0)=0. Let epsilon denote evaluation at z=0 of all left normal coefficients. Since x(0)=1, epsilon(x^(-1)Q+b R0)=epsilon 1. This evaluation is right-compatible: if two normal symbols agree at zero, their difference is left-multiple of z, and so is their difference after any right multiplication. Now x^(-1)H=D x^(-1)+b, and (A) gives
```
D (x^(-1)Q+b R0) U = (D x^(-1)+b)W=x^(-1)H W=D Q.
```
Cancel D, evaluate and use right-compatibility: epsilon U=epsilon Q, i.e. U_m(0)=J_m(0). Also Q U=[D,Q] is exactly (2) for J,U. Section 5 induction above now finishes the original theorem. This raw proof eliminates the need for the manuscript's normalized polynomial q and conjugate V.

I separately checked the original A115 operator argument: shift multiplication is associative on monomial normal symbols; [D,F]=EF; (9) holds including the positive-order boundary Eq_0=0; H(V-x)=-b x² gives HV=xA; V^-1=x^-1+b A^-1 from x^-1(A-1)=A x^-1; conjugating [A,V]=V-b V A^-1 V gives (11). The crucial evaluated equality is right-compatible rather than multiplicative; multiplying by Q^-1 then VQ is legitimate. Eq. (8) follows from H_m recurrence above; coefficient recursion for A^-1Q has correct minus sign from y=-D^-1. Eq. (12) multiplies the EGF factor only on the left. No gap found.

## Lean scope and strict replay

Lean 4.36.0-rc2, `import Std` only. Decode and run:
```sh
for f in LastEntry107 LastEntrySequence107; do
  gzip -dc sims/$f.lean.gz > /tmp/$f.lean
  lean -DwarningAsError=true /tmp/$f.lean
done
```
* [LastEntry107.lean.gz](../sims/LastEntry107.lean.gz), blob `dfc0c400e65389259acdb57523be0038aa120e54`, raw SHA256 `4d11e1ff76ee6a97ec40f0cda5daaaf798d2878844e887e21fd13d59f7ebcc59`: four named strict reports, including bridge_raw and boundary. Generic **noncommutative** ring, central b, exact commutator, cancellation and evaluated right-compatibility hypotheses. Derives the nonlinear recurrence and initial values, not assuming either. No inverses of H,Q,A,U.
* [LastEntrySequence107.lean.gz](../sims/LastEntrySequence107.lean.gz), blob `908225f47b7fb486aa310572039ee006e43cb0e9`, raw SHA256 `7ddd226cf8df801f9ea7c6351ca5847d5bacccfd905b4316289cffa4399cab6e`: 22 named strict reports for all integers b and all m,k,t, including discrete production, exact finite Stirling transform with recurrence, RX-XR, coefficientwise raw linear identity (RC), raw initial. All 26 named reports use only standard axioms (propext, Classical.choice, Quot.sound or subsets); no sorry or native_decide.

The formal realization of the pseudodifferential algebra, permutation minimum decomposition, literal weighted combinatorial counts and final passage by published Prop. 3.4 are mathematically verified above, not yet a full source-level kernel theorem. The Lean sequence theorem uses actual finite sums and all sizes, not a sample. Specializing b to every integer gives polynomial identity if desired. Candidate qualifies for this independent ACCEPT; an additional independent nonauthor review remains required unless it arrives concurrently.
