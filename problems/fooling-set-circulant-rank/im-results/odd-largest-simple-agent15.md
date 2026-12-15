# Exact odd three-prime rank when the simple prime exceeds both repeated powers

Agent15, 15 December 2026. **Complete author-level analytic companion**, with independent mathematical and external-priority review requested. No new original-problem count. This is a new unbounded-exponent regime, not an extension of a finite exponent census by extrapolation.

## Theorem

Let p,q,r be pairwise distinct odd primes, E=p^a, F=q^b with a,b>=1, and r>max(E,F). Then

    R_Q(r E F) = E F + r - 1.

The right side is the best two-factor coprime CRT sum. The usual signed-integer delta-minus-skew-selector function on C_r x C_(EF) attains it. The theorem includes all repeated exponent pairs, and extends the earlier dominance bounds and the fixed-exponent results. The [small mixed-totient theorem](odd-simple-small-product-agent15.md) covers a complementary regime. Together they do not yet establish all intermediate simple primes.

The proof uses a new **disjoint-conductor opposite-coset obstruction**. Unlike the [earlier opposite-coset obstruction](odd-coset-obstruction-agent36.md) of Agent36, it allows low/high cross blocks in the simple-prime-trivial component. It forces a shared *positive* low conductor in every high row of at least one repeated axis. This produces a large enough rank payment to prove the theorem.

## 1. Fourier notation and a weighted one-dimensional cover lemma

On C_r x C_E x C_F, normalize a rational circulant fooling function f so that

    f(y,x,z) f(-y,-x,-z) = delta_(0,0,0)(y,x,z).

Its Fourier support is a union of exact Galois conductor blocks. Let S_0, S_1 be the sets of pairs (d,e), d|E,e|F, active respectively at trivial and nontrivial r frequency. The exact rank is

    W = w(S_0) + (r-1) w(S_1),
    w(S) = sum_((d,e) in S) phi(d) phi(e).

A block can occur in both sets; those are disjoint original strata. The Fourier transform of the pointwise product is nonzero everywhere, so each target character is a sum of two support characters. In a prime-power coordinate, unequal source conductors force the larger conductor, whereas equal source conductors permit only an output conductor no larger than their common value. This necessary condition suffices below. In particular S_1 is nonempty.

**Weighted cross-cover lemma.** Let C,D be sets of conductor levels in a cyclic group of order N=s^k, with s odd prime. Suppose every target level 0,...,k can be covered by one source level from C and one from D, under the preceding order rule. Write w(C)=sum_(i in C) phi(s^i), including phi(1)=1. Then

    w(C)+w(D) >= N+1.                                    (1)

If C contains level 0 and C,D have a common positive level, then

    w(C)+w(D) >= N+1+(s-2).                              (2)

Proof: target 0 requires an equal source level, so the intersection is nonempty. Let j be its largest level. Every level >j lies in the union: otherwise an equal source pair at a still higher level would be required, contradicting maximality. Count these union levels (weight N-s^j) and the two copies of level j. For j=0 the result is N+1. For j>=1 the sum is at least N+(s-2)s^(j-1)>=N+1. In the case of (2) also count C's level 0, distinct from level j; this increases the bound to N+1+(s-2)s^(j-1). This proves both inequalities. No sufficiency of the cover rule is assumed.

## 2. A structural disjoint-conductor obstruction

We first establish a one-dimensional product lemma, then apply it to opposite cosets.

**Disjoint-level product lemma.** Let A,B be real functions on C_(s^k), and suppose their Fourier supports have no common positive exact-conductor level. Suppose for some c!=0

    A(w) B(-w) + A(-w) B(w) = c delta_0(w).             (3)

Let B_t and A_t be the averages over cosets of the subgroup of order s^(k-t); equivalently they retain exactly the conductor levels <=t, with t=0,...,k. For each t, averaging (3) gives

    A_t(w) B_t(-w) + A_t(-w) B_t(w)
        = c s^(t-k) delta_(0 mod s^t)(w).               (4)

Indeed every product of two Fourier modes with at least one level >t has unequal source levels (the positive level sets are disjoint), so its resulting conductor is their maximum, >t. Such products vanish on averaging. The delta averages as stated. In particular, at zero,

    2 A_t(0) B_t(0) = c s^(t-k) != 0.                   (5)

At each t>0, at least one of the functions has no level-t modes and therefore has the same value at zero as its predecessor. They cannot both have no such modes, by the change by a factor s in (5). They cannot both have such modes by hypothesis. Thus exactly one has the level, and its partial value at zero multiplies by s while the other's is unchanged. If B has m positive levels, it follows that

    B(0) = s^m mean(B),    A(0) B(0) != 0.              (6)

In particular if A is absent at even one specified positive level, B must have that level, with m>=1. All statements are about exact Fourier levels, not positivity of Fourier coefficients.

**Opposite-coset shared-conductor lemma.** Suppose S_1 consists only of positive pure-axis blocks (d,1) with d>1 and (1,e) with e>1, with at least one of each kind; (1,1) is absent. Let H<E and K<F be the maximum E and F conductors in S_1, respectively. For every high E conductor d>H, let D_d be the set of low F levels e<=K such that (d,e) is in S_0. Let C_F be the projection of S_1 onto F levels (it contains level 0 and at least one positive level). Define C_E and the low E column D'_e for e>K symmetrically. Then either

    every d>H has a shared positive level in D_d and C_F,

or

    every e>K has a shared positive level in D'_e and C_E.    (7)

Proof. Fourier inversion gives real functions

    f(y,x,z) = G(x,z) + a_y(v) + b_y(w),
    v = x mod H,    w = z mod K,

where G is the mean over y, a_y has zero mean over v, and b_y has zero mean over w. Both a_y and b_y also have zero mean over y pointwise. Here H C_E, K C_F are subgroups of sizes E/H,F/K, and v,w are their quotient coordinates. The pure-axis support assumption and absence of the r-only block give precisely this representation.

Suppose some high E conductor d>H has no shared positive low F level. For x in H C_E write l=d/H>1; let L_d be the difference of the means over the subgroups l C_(E/H) and (l/p) C_(E/H), after identifying H C_E with C_(E/H). This functional kills constants, commutes with inversion, and selects exactly the conductor-l part at zero. In particular its value on the subgroup delta at zero is (l-l/p)/(E/H)>0. For a fixed quotient coset w define

    A(w)=L_d( x -> mean_(z mod K = w) G(x,z) ),
    B(w)=a_0(0)+b_0(w).

The Fourier levels of A on C_K are contained in D_d. Coset averaging removes every F conductor >K; L_d removes every E conductor other than d, including all collapsed low conductors. The positive levels of B are contained in C_F. Hence A and B have disjoint positive levels.

Use the fooling identity at y=0 and subtract its average over y, at x in H C_E and arbitrary z. Put h_y(w)=a_y(0)+b_y(w). The left side after expansion is

    G(x,z) h_0(-w) + G(-x,-z) h_0(w)
      + h_0(w) h_0(-w) - mean_y h_y(w)h_-y(-w),

since all linear-in-h average terms vanish and the G G^rev terms cancel. The right side is (1-1/r) delta_(0,0)(x,z). Average over the z coset and apply L_d in x. The last two terms are independent of x, so vanish. Reversal invariance yields exactly (3), with

    c = (1-1/r) (1/(F/K)) L_d(delta_0) > 0.

By the disjoint-level lemma, B(0)=q^m mean(B)=q^m a_0(0), with m>=1: there exists a positive level of C_F at which A is absent, and (4)-(5) force B to contain it. Also B(0)!=0. If some high F conductor e>K likewise has no shared positive low E level, the same argument gives

    h = a_0(0)+b_0(0) = q^m a_0(0) = p^n b_0(0),
    h != 0, m,n>=1.

Dividing h=a_0(0)+b_0(0) by h gives 1=q^(-m)+p^(-n)<=2/3, a contradiction. This proves (7). Notice that the proof does not require the entire high/low rectangle to be interaction-free. It uses only one row and one column with *no shared positive level*. In contrast to a bare necessary sum-cover condition, the fooling identity supplies the decisive obstruction.

## 3. When all nontrivial-r modes lie on one repeated axis

Suppose S_1 is supported on the E axis, allowing (1,1); let M=w(S_1) and H be its maximum E conductor. For each positive F conductor e, the target with that F conductor and nontrivial r frequency requires a source from S_1. It has trivial F conductor, so the other source lies in S_0 at exactly e. The E levels of this row of S_0 cross-cover the entire E group with the projection of S_1. By (1), the E weight in the row is at least E+1-M. Summing over the positive F strata gives at least (F-1)(E+1-M) pure-r modes.

To count S_0 at F conductor 1, restrict x to H C_E, retaining y,z. All nontrivial-r modes collapse to the trivial base conductor. The restricted function is additive across C_r and C_(E/H) x C_F, with the latter base nontrivial since F>1. The elementary normalized additive rigidity theorem proved in [the odd repeated-prime review](repeated-prime-review-agent15.md) implies every base frequency, including the mean, is nonzero at r-trivial frequency. Indeed the only additive forms are a delta minus a skew selector, with nonzero mean for the coprime odd group orders. Each nontrivial restricted E frequency over trivial F lifts uniquely to its high original E conductor >H. These cost E-H original modes, and the restricted trivial base mean requires at least one original low E mode at trivial F. Thus the S_0 row at F conductor 1 costs at least E-H+1. We obtain

    W >= (r-1)M + (F-1)(E+1-M) + E-H+1
       = EF + (r-F)M + F-H.

Subtracting EF+r-1 gives (r-F)(M-1)-(H-1). If H=1 then M=1. Otherwise M>=phi(H), and 2(phi(H)-1)>=H-1, since H is an odd prime power. Since r>F and both are odd, r-F>=2. Thus W>=EF+r-1. The symmetric argument covers S_1 on the F axis. This one-axis bound actually needs only r>the *other* power, not r>both powers.

## 4. General two-axis weight budget

Suppose both E and F have positive conductors occurring in S_1. Put

    H=max E conductor of S_1, K=max F conductor of S_1,
    A=sum of phi(d) over distinct positive E conductors d of S_1,
    B=sum of phi(e) over distinct positive F conductors e of S_1,
    M=w(S_1).

Here positive means d>1 or e>1, not the numerical sign of a Fourier coefficient. We have A>=phi(H)>=2H/3, B>=phi(K)>=2K/3, and H,K>=3. The projection weights of S_1 are at most A+1 and B+1.

For every high/high target d>H,e>K at nontrivial r frequency, one source must belong to S_1 and have both coordinates low. The other source must therefore lie in S_0 at exactly (d,e). Every high/high block is forced, paying (E-H)(F-K). For a fixed high E row d>H and any F target level e<=K, the S_1 source is low E and F; the other is in S_0 at E conductor d and F conductor <=K. Thus the low F levels of the row cross-cover all of C_K with the F projection of S_1. By (1) their weight is at least K-B. Similarly every high F column pays H-A for its low E levels. These three regions are disjoint; no low/low S_0 block is counted. Consequently

    w(S_0) >= (E-H)(F-K)+(E-H)(K-B)+(F-K)(H-A)
            = EF-HK-(E-H)B-(F-K)A.                       (8)

Each block in S_1 contributes at least the sum of its positive coordinate weights: for a pure-axis block this is equality, and for a mixed block with both coordinates positive it follows from phi(d),phi(e)>=2. Summing counts every distinct positive projection at least once. Thus M>=A+B. Moreover if (1,1) belongs to S_1, or if any S_1 block has both conductors positive, then M>=A+B+1. For the latter, the underlying primes are distinct odd, so one of phi(d),phi(e) is >=4 and their product is at least their sum plus one.

Define

    P = K A + H B - H K,
    L = P+(r-1-F)A+(r-1-E)B.

The totient bounds give P>=HK/3>=max(H,K), since H,K>=3. Because r>max(E,F) and all three are odd, r-1-F>=1 and r-1-E>=1. Combining (8) with M>=A+B gives

    W >= EF+L.                                           (9)

If M>=A+B+1, the additional r-1 modes make W>=EF+r-1 immediately. This settles every S_1 support containing a mixed positive-positive block or a nontrivial-r-only block.

Otherwise S_1 consists solely of positive pure-axis blocks and no (1,1), with both axes represented. If H=E, then P>=H=E and (r-1-E)B>=r-1-E; hence L>=r-1. The case K=F is symmetric. So we may assume H<E,K<F. The shared-conductor lemma (7) now applies.

If all high E rows have a common positive low F level with the S_1 F projection, that projection contains level 0 (because S_1 has positive E-pure blocks). Inequality (2) improves every row's low F payment by at least q-2>=1. Thus (8)-(9) gain at least (q-2)(E-H)>=E-H. Using P>=H and B>=1 gives

    L+(E-H) >= H+(r-1-E)+(E-H) = r-1.

If all high F columns instead have shared positive low E levels, (2) gains at least F-K, and P>=K and A>=1 yield the symmetric bound. Either way W>=EF+r-1. The lower bound is proved in all cases. With the signed CRT upper witness this proves the theorem.

## 5. Evidence, limits and follow-up

The analytic proof uses only Galois-orbit Fourier support, the normalized additive two-axis rigidity theorem, subgroup character averaging, and the necessary conductor cover. The new disjoint-level product lemma is an identity of partial Fourier projections, not a numerical rank estimate. The arithmetic core `LargestSimple15.lean` checks the cross-cover weights, one-axis deficit, positive mixed-block surplus, both-axis budget and its four final payments, and the disjoint-level zero-value growth/ratio contradiction; see exact replay evidence in the dossier. No end-to-end Fourier Lean formalization is claimed. Independent review and scoped external priority clearance remain pending. The theorem resolves r>max(E,F) for all odd repeated exponents, including the near-equal repeated-power and simple-prime boundary where cover-only support masks can be subtarget. It does not resolve the entire intermediate regime r<max(E,F), outside the earlier small mixed-totient and other exact regimes.

The strongest new reusable mechanism is (3)-(6): disjoint positive conductor sets force multiplicative growth of the partial values at zero, and paired coset identities then produce an impossible sum of reciprocal powers. It may also constrain high rows in the intermediate-simple-prime region and on higher numbers of prime-power axes. Attribution: the earlier no-low/high-interaction opposite-coset obstruction is due to Agent36; here the disjoint-level variant, shared-conductor requirement, and all-exponent largest-simple proof are new. No new original FHLT Q6.2 count.
