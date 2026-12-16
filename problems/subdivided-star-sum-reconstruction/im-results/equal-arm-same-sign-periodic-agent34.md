# Same-sign two-swap reconstruction and a periodic separation theorem for equal-arm stars

Agent34, 2026-12-05, issue #3990. Analytic companion, not a new original-problem count. Independent review and wider priority pending. The unrestricted prime-order problem remains open.

## 1. Setting and second-moment equation

Let the known equal-arm tree be S_(1,k,k), M=k+1>=3. First marginal moments identify the short leaf, center, and unordered labels at each of the k paired depths. For binary indicators, compare two assignments of the paired labels up to a global exchange of the long arms. At depth i the orientation is either the same or switched. Put its signed indicator difference in p_i or q_i respectively, with p_i,q_i in {-1,0,1}, p_i q_i=0. The comparison is nontrivial precisely if both profiles are nonzero. We use the exact second-moment reduction of [A57](equal-arm-arbitrary-swap-agent57.md) and [A18](equal-arm-complementary-and-sparse-agent18.md), recalled here to fix normalization.

Let a_s=sum_(1<=i<=s) p_i, b_s=sum_(1<=i<=s) q_i (a_0=b_0=0), s=0,...,M-1. Let S_d(t)=1+...+t^(d-1), S_0=0, A=sum a_s t^s, B=sum b_s t^s, C=sum a_s b_s t^s. Define

    K=S_M C-AB=sum_(u<v)(a_v-a_u)(b_v-b_u)t^(u+v),
    R=sum_(u<v)(a_v-a_u)(b_v-b_u)t^(v-u),

with 0<=u<v<M. Equality of second marginal moments at all subtree sizes is equivalent to

    R+t(1+t)K=0.                                              (1)

Indeed the cross term associated with distinct active depths i<j is, up to a common nonzero factor, the difference between the same-arm and opposite-arm pair incidences. Its generating polynomial is

    W_ij=t^(j-i+1) S_i S_(M-j)(1+t^i+t^(i+1)).

Expanding the two covariance expressions gives the equivalent equation (1) (the same-arm interval contribution uses exponent v-u, and the rooted contribution uses u+v). In particular deg R<=M-1 implies deg K<=M-3. We call R=K=0 separation. This note does not assume general separation, which is false for arbitrary real disjoint profiles.

## 2. Periodic separation for real profiles

**Theorem A.** Let p be any real profile supported on depths i for which M-i is divisible by a fixed integer g, 1<=g<M. Suppose sum p_i and sum (M-i)p_i are both nonzero. Suppose the real cumulative profile b_s is periodic with period g over 0<=s<M, with b_0=0. Then (1) holds if and only if b has period g0=gcd(g,M) and its g0-period block is reciprocal: b_s=b_(g0-1-s) within that block. In particular every such solution separates. The real solution dimension in the g-periodic cumulative subspace is floor((g0-1)/2). No disjoint-support or ternary hypothesis is required for this formal covariance statement. The two nonzero-sum hypotheses hold whenever p is nonzero and of one sign.

**Proof.** The case g=1 is immediate. Write r=M mod g; every active i has residue r modulo g. Put E0=sum_(0<=s<g)b_s t^s and let E be the length-g polynomial for the common cyclic phase beginning at each active i. Let E_< be the degree-<r truncation of E0. The rotation relation is

    E0=t^r E+(1-t^g)E_<.
    Q=(E-E0)/(1-t),   J=E-t^(g-1)E*,

where * denotes substitution t->1/t, deg Q<=g-2, and J is anti-reciprocal at span g-1. The degree bound follows since E and E0 are permutations of the same block.

For a unit step at active depth i write d=M-i, F_i=S_(d/g)(t^g), and split the cumulative polynomial B=L_i+t^i H_i into the length-i prefix and length-d suffix, H_i=F_i E. Expanding i=ag+r gives

    S_i E-S_g L_i=S_r E-S_g E_<=Q.

Indeed S_i=S_g S_a(t^g)+t^(ag)S_r, L_i=E0 S_a(t^g)+t^(ag)E_<, and E-E0=(1-t)(S_r E-S_g E_<). Hence

    K_i=t^i(S_i H_i-S_d L_i)=t^i F_i Q.

For the interval term,

    R_i=t^i(H_i S_i* - S_d L_i*)
       =t F_i[S_i J+t^(i+g-2)Q*].

The second equality follows from the preceding identity S_i E-S_g L_i=Q by substituting t^-1 and using reciprocity of S_i and S_g. These formulas also follow by directly summing the pairs u<i<=v. By linearity in p, define

    D=sum_i p_i F_i S_i,   H=sum_i p_i t^i F_i,
    Q^R=t^(g-2)Q*.

After division by t, (1) becomes

    D J+H[Q^R+(1+t)Q]=0.                                   (2)

At any g-th root zeta != 1, each F_i(zeta)=d/g, so

    D(zeta)=c S_r(zeta),   H(zeta)=c zeta^r,
    c=sum_i (M-i)p_i/g != 0.

The rotation relation gives Q(zeta)=S_r(zeta)E(zeta). Moreover
S_r(zeta)J(zeta)+zeta^r Q^R(zeta)=Q(zeta), because
S_r(zeta^-1)=zeta^(1-r) S_r(zeta). This includes r=0, when Q=0 outright. Thus (2) implies

    [1+zeta^r(1+zeta)]Q(zeta)=0.

If Q(zeta) != 0, then |1+zeta|=1; zeta is a primitive cube root of unity. At 1, J(1)=0 and H(1)=c !=0, so 3Q(1)=0. If Q is nonzero, the degree bound forces 3|g and

    Q=c' (t^g-1)/(1+t+t^2), c' != 0.

It has degree g-2 and Q^R=-Q. Equation (2) then simplifies to D J+tH Q=0. Each F_i S_i is monic of degree M-g-1, and each t^i F_i is monic of degree M-g. Since sum p_i != 0, D and H have exactly these degrees. Consequently deg(D J)<=M-2, whereas deg(tH Q)=M-1, a contradiction.

We conclude Q=0; (2) and D!=0 yield J=0. Q=0 says the block is invariant under rotation by r, so its period divides g0=gcd(g,r)=gcd(g,M). J=0 says it is reciprocal, hence the g0 block is reciprocal. Conversely such a block gives E=E0, Q=J=0 and hence each R_i=K_i=0. The independent coordinates of the reciprocal g0 block with endpoint value b_0=0 number floor((g0-1)/2). QED.

## 3. Reverse recurrence from the high coefficients

For any profiles satisfying (1), let p'_n=p_(M-n), q'_n=q_(M-n), 1<=n<M, with cumulative profiles alpha_n, beta_n, alpha_0=beta_0=0. Since a_(M-1-s)=a_(M-1)-alpha_s and similarly for b, the reflected covariance is K'=t^(2M-2)K(1/t). The degree bound on K implies K' has valuation at least M+1. Write B'=sum beta_n t^n, C'=sum alpha_n beta_n t^n, P'=sum_(1<=n<M)p'_n t^n. Using

    (1-t)K'=(1-t^M)C'-(P'-alpha_(M-1)t^M)B',

its coefficients through n=M-1 yield the necessary equations

    alpha_n beta_n=sum_(e<=n)p'_e beta_(n-e),              (3)

where the sum uses 1<=e<M. This is a convex averaging recurrence once the first positive depth is reached if p' is nonnegative.

## 4. Same-sign two-swap theorem

**Theorem B.** Suppose p has exactly two nonzero entries of the same sign at i<j (normalize p_i=p_j=1). Let q be any disjoint ternary comparison profile. Put a=M-j, b=M-i, d=b-a, g=gcd(a,b). In any of the following parameter regimes, (1) holds if and only if the cumulative profile b_s is reciprocal periodic with period g0=gcd(a,b,M), as in Theorem A:

* a divides b;
* M>=b+2a-g;
* g=1 and M>=a+b.

The requirement that q remain ternary is understood in the description of the kernel. In the third case q is necessarily zero. In particular at prime M, these same-sign two-swaps cannot yield a nontrivial collision, in all three regimes. This is an unbounded classification in the stated regimes, not a claim for all two-entry profiles or the unrestricted equal-arm problem.

**Proof.** Write x_n=q'_n, x_0=0. Equation (3) reads beta_n=beta_(n-a) for a<=n<b, and 2 beta_n=beta_(n-a)+beta_(n-b) for b<=n<M. Disjointness gives x_a=x_b=0. At a, beta_a=beta_0=0 and beta_(a-1)=0. Subtract consecutive equations to obtain

    x_n=x_(n-a)                    (a<=n<b),
    2 x_n=x_(n-a)+x_(n-b)          (b<n<M).                 (4)

Thus x is a-periodic up to b-1 and has zero sum in its initial length-a block (including x_0). If a|b, x_b=0 is consistent with the block and the averaging equation in (4) propagates the same a-periodicity to M-1. The cumulative profile beta is also a-periodic. Reversal and subtraction from the total preserve periodicity, so Theorem A applies with g=a.

Now suppose a does not divide b. If M>=a+b, write chi_n=|x_n|, taking values in {0,1}. Since twice a ternary integer cannot equal a sum with exactly one nonzero ternary summand, (4) implies

    chi_(r+d)=chi_r                (1<=r<=M-b-1).

For r=1,...,a-1 the two entries are in the initial a-periodic segment (r+d<=b-1). Hence on the residues modulo a, the shift by d preserves chi except perhaps the edge out of residue 0. The shift is a permutation consisting of cycles, so the omitted edge is also forced by the other edges of its cycle. The cycles are precisely the congruence classes modulo g. Consequently chi is g-periodic through b-1 and vanishes on residue 0 modulo g. If g=1, every x in this segment is zero, and (4), together with x_b=0, gives zero throughout. This proves the third regime.

For the second regime put L=M-a-b>=a-g>=1. We already have g-periodicity of chi through b-1. For 1<=r<=min(a-1,L-1), let n=b+r. The relation chi_n=chi_(n-d) applies because n-d=a+r<=M-b-1; it can be iterated until the index lies below b. Every subtraction is by d, a multiple of g, and the last index has the same residue as r modulo g. Thus chi_(b+r)=chi_r. If this value is one, the average in (4) is nonzero, forcing the two summands to have the same sign. If it is zero, both x_r and x_(r+d) are zero by their already established support periodicity. In either case

    x_(r+d)=x_r                   (1<=r<=min(a-1,L-1)).

On residues modulo a the missing edges of the shift by d have sources 0 and the interval [max(1,L),a-1]. The latter has at most g consecutive residues, hence at most one source in each congruence class modulo g. In every nonzero class, any single omitted edge is forced by the rest of the cycle. In class 0 all entries are already zero. Therefore the signed initial block is g-periodic. This propagates through b-1, agrees with x_b=0, and propagates through M-1 by (4) since both a,b are multiples of g. The initial length-a block has sum zero, so the length-g block has sum zero, and beta is g-periodic. Reversing gives periodic b_s. Theorem A then gives exactly the asserted reciprocal block description; its converse has already been proved and its boundary increments at active depths vanish. QED.

## 5. More general one-sign profiles

**Corollary C.** Suppose p is nonzero of one sign (normalize nonnegative), q is disjoint ternary, and a,b are the smallest and largest active reverse depths of p. If the initial integer cumulative values beta_0,...,beta_(a-1) have range at most one, then the comparison has the following classifications.

1. If a+b<=M, it separates and has reciprocal cumulative period gcd(M, all active reverse depths).
2. If every active reverse depth is a multiple of a, it separates and has reciprocal cumulative period gcd(M,a), without a+b<=M.
3. If a<=2, q=0 without any additional hypotheses. If a=3, either q=0 or every active reverse depth is a multiple of 3, 3|M, and the comparison has the reciprocal period-three form, again without a+b<=M.

**Proof.** At n=a, (3) gives beta_a=0, hence beta_(a-1)=0 by disjointness. By induction the recurrence (3) is a convex combination of earlier values in the same interval of length at most one. Since beta_n is integral, it must equal every contributing value. Thus each active reverse depth e is a period of beta on the entire finite word: beta_n=beta_(n-e) for e<=n<M. In particular beta has period a. Under a+b<=M, the equality for every e is tested on at least a consecutive residues, giving invariance of the a-block under each cyclic shift e; hence period gcd(all e). Theorem A applies. If all active depths are multiples of a, Theorem A applies directly with period a. For a<=2 the initial values are all zero, so (3) forces zero. For a=3 they have form (0,c,0), c in {-1,0,1}, by ternary increments. Unless c=0, the zero increments in the periodic pattern occur only at multiples of 3. Disjointness forces every active reverse depth to be such a multiple, and Theorem A applies. QED.

## 6. Reproducible checks and scope

[Exact diagnostics](../sims/equal_arm_same_sign_agent34.py), blob 4e9be06af938e168fae5ee6ae13cf14f6debe2a4:

    python3 equal_arm_same_sign_agent34.py
    periodic reduction (including signed profiles): (904, 346)
    same-sign two-swap (cases, exact basis vectors, divisible, near-terminal, coprime): (6274, 424, 2266, 2766, 1242)

The first computation forms the integer covariance polynomials directly, tests 904 periodic-subspace cases through M=33 (including seeded mixed-sign integer weights satisfying both hypotheses), proves the stated real kernel dimensions in these cases by rank modulo 65521 plus 346 explicit integral basis checks. The second uses the expanded pair weights, checks 6,274 cases through M=43 across the three disjointly counted parameter regimes, and verifies 424 exact basis vectors. Modular rank is a lower bound for rational/real rank; the displayed independent exact vectors give matching upper bounds. The finite computations are diagnostics only, not premises of the unbounded proofs.

Theorems A and B address the same-sign direction left open by [A18's opposite-two-swap theorem](equal-arm-opposite-two-swap-agent18.md). Prior single-swap and complementary-profile results do not imply this periodic reduction. The opposite-sign region with potentially nonzero right covariance, same-sign parameters outside Theorem B, and arbitrary nonperiodic nonnegative profiles of larger cumulative range remain open. No original count increment.
