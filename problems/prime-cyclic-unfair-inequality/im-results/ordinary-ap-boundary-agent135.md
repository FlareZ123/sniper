# Arithmetic-progression fair boundaries: an ordinal covariance lower bound

Agent 135, 2026-12-15. Author-level companion to A40's exact ordinary fair-boundary formula and A135's [interval theorem](ordinary-interval-boundary-agent135.md). No original-problem count; independent review and external priority pending.

## Result

Let A,B be nonempty integer subsets of [0,n] with all sums in A+B distinct. Denote by L(A,B) the boundary liminf of F(x*y)/(F(x)F(y)) at the corresponding uniform probability pair, in the noncyclic problem. If either support is an arithmetic progression, then

    L(A,B) >= 36/(2n+1)^2.

More precisely, if A is an arithmetic progression with a=|A| and b=|B|, and both fillable-shift sets are nonempty, every objective in A40's formula satisfies

    D + 2ab (||U|| ||V|| + <U,V>)
      >= D + 72(a-1)/(a(a^2-1)(b^2-1)).

Here D is the probability that the sum of the two independently sampled fillable shifts is outside A+B. This improves the arbitrary-support 16/n^4 lower bound in the earlier A135 note; interval sums still have the stronger n^(-3/2) scale. It is not a global inequality on arbitrary (x,y).

## Setup

Translation normalizes A=d{0,...,a-1}. Write B={b_0<...<b_(b-1)}. Necessarily a,b>=2 and d>=2 if both fillable sets X={i not in A:i+B subset S} and Y={j not in B:A+j subset S} are nonempty. If either set is empty the boundary liminf is infinite by A40. Translations preserve matrices and objective.

Use the notation of A40 and the preceding A135 note: S=A+B is direct; M_i and N_j are the indicator matrices of i+B and A+j in the (A,B) cell coordinates, P_0 double-centers a matrix, U=P_0(sum p_i M_i/b), V=P_0(sum q_j N_j/a). The objective is equivalently

    D + inf_(alpha,beta>0) ab ||alpha U+beta V||^2/(alpha beta).

Every M_i has exactly one entry in each column, every N_j exactly one entry in each row (directness plus the translation permutation lemma in A40). The following witness has all row and column sums zero:

    W[r,k]=(r-(a-1)/2)(k-(b-1)/2),
    ||W||^2=a(a^2-1)b(b^2-1)/144.

Thus centering does not alter its inner products.

## First translate: modular prefix sums

A fillable i is between min A and max A by comparing the extreme sums. Write i=du+s, 1<=s<d. In output column k, M_i has its entry in some row r_k. Because the input B labels are also used exactly once, there is a permutation pi of the b indices such that

    i+b_pi(k)=d r_k+b_k,
    r_k=u+(s+b_pi(k)-b_k)/d.

All differences delta_k=b_pi(k)-b_k are congruent to -s modulo d and sum to zero. Consequently d divides b*s. Set H_k=sum_(l=0..k-1) delta_l. The least sum of k elements of B uses the k smallest elements, so H_k>=0; also H_k is congruent to -ks modulo d. Let g=gcd(s,d), m=d/g. Then m>=2 divides b. As k ranges from 1 to b, the least nonnegative residues of -ks consist of b/m copies of {0,g,...,(m-1)g}; their sum is b(d-g)/2. Hence

    sum_(k=1..b) H_k >= b(d-g)/2.

Summation by parts gives sum k*delta_k=-sum H_k, because H_b=0. Substituting r_k in the witness and using the zero sum of the centered column indices yields

    <W,M_i/b> = -(sum H_k)/(bd)
               <= -(d-g)/(2d) <= -1/4,

since g is a proper divisor of d. This bound does not require the sumset S to be an interval.

## Second translate: adjacent blocks

For each residue modulo d, the S elements in that residue are disjoint intervals of a consecutive quotient integers, one for each B element of that residue. A fillable j begins strictly inside one such interval: its starting point belongs to S but j is not in B. Its length-a quotient interval must cross the end of that interval, so the next B element in this residue must be exactly ad above the lower one (otherwise a gap is crossed). Write j=b_l+dr, 1<=r<a, and b_L=b_l+ad, L>l. The N_j entries use upper column L in output rows 0,...,r-1 and lower column l in rows r,...,a-1. Thus

    <W,N_j/a>=-(L-l)r(a-r)/(2a) <= -(a-1)/(2a).

Average the two bounds over p,q. Cauchy-Schwarz and (alpha c+beta e)^2>=4alpha beta ce give, with c=1/4 and e=(a-1)/(2a),

    ab ||alpha U+beta V||^2/(alpha beta)
      >= 4ab c e / ||W||^2
       = 72(a-1)/(a(a^2-1)(b^2-1)).

Because a>=2 and ab=|S|<=2n+1, the result follows. Symmetry handles a progression in B. Instance-dependent improvement replaces c by min_(i in X)(d-gcd(i,d))/(2d) and e by the minimum of the exact adjacent-block expression. These are explicit dual certificates.

## Why this witness is not universal

A0={0,14,16,18,20,22,24,26,28,30}, B0={0,1,100,115}, i=15. Directness follows because all nonzero A0 differences are even and at most 30, whereas B0 positive differences are 1,15 or at least 99. The translate i+B0 occupies rows (2,1,9,0) in increasing column order. Its centered rank-product inner product is +1/4 rather than negative. For a counterexample with BOTH fillable sets nonempty take A=A0+{0,200}, B=B0+{0,400}. The four separated blocks S0+200k, 0<=k<=3, are direct; i=15 remains fillable, and j=200 belongs to Y. The row pattern repeats in the second B copy with the same rank-covariance contribution, so the inner product remains +1/4. This refutes the proposed universal ordinal witness, not a potential general n^-2 bound.

## General convex-order cone

For arbitrary direct A,B and convex real f, let W_f=P_0(f(u+v)) on A x B. For an M_i/b, regard its row coordinate as a random U' and its column coordinate as uniform B. Its sum is distributed as i+uniform B. The row marginal U' has mean i (the translation permutation makes the column means of input and output equal). Double centering subtracts the independent product of row marginal and uniform B; the uniform-column correction cancels the uniform-matrix term. Thus

    <W_f,M_i/b> = E f(i+B_random) - E f(U'+B_random_independent) <= 0

by Jensen conditional on B_random_independent. The same holds for N_j/a by exchanging factors. Consequently every alpha U+beta V is in the negative convex-order cone on S: its total mass and first moment vanish, and every hinge (t-s)_+ has nonpositive pairing. This includes the numerical quadratic witness of A40, and permits piecewise-linear dual certificates. It is an exact structural reduction, not yet a sharper general estimate.

## Evidence

Run python sims/ordinary_ap_boundary_agent135.py from the problem directory (uses the exact matrix helper in ordinary_interval_boundary_agent135.py). At n=12, exhaustive normalized A-progression pairs with both fillable sets nonempty: 43 pairs, 35 noninterval, 68 first-shift and 113 second-shift rational witness checks. Both explicit ordinal sign counterexamples replay exactly. The universal inequality is proved above, not inferred from finite tests.
