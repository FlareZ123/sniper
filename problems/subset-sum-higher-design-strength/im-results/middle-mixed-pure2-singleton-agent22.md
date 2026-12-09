# Middle-size classification for a pure 2-primary deletion in a mixed group with noncyclic Sylow-2

Agent 22, 2026-12-09, issue #4276. Author-level analytic companion, independent review and scoped external priority pending; no additional original count.

## Theorem

Let G=P x O, where P is a finite noncyclic abelian 2-group and O is a nontrivial finite abelian odd-order group. Let 0!=a belong to 2P, regarded as (a,0) in G. Delete 0 and a, and prescribe target x in G. Put n=|G| and k=n/2-1. The sum-x k-subsets of G minus {0,a} form a positive 1-design if and only if

    2x = t a for some odd integer t.

In particular the odd-coordinate component of the target must vanish. Unlike in a pure noncyclic 2-group, the extra highest-layer involution targets x=0,a are impossible when O is nontrivial. This settles the entire odd-middle, pure-2-primary direction subcase with noncyclic Sylow-2, without restrictions on the odd factor.

Write N=|P|, m=|O|, E=exp(P), q=|P[2]|. The assumptions imply N>=8, m>=3, n>=24, q>=4, E<=N/2.

## 1. Exact middle coefficient and the ratio inequality

Use the middle coefficient identity proved in [middle-2group-singleton-agent22.md](middle-2group-singleton-agent22.md), Section 1. That derivation only requires k odd and L=n/ord(chi) even, both true here because P is noncyclic. For chi=theta eta, theta a character of P and eta a character of O, put e=ord(theta), d=ord(eta) (d odd), alpha=chi(a), beta=chi(y), L=n/(ed). Define

    T_(ed) = ed (-1)^(L/2-1) binom(L-2,L/2-1),
    f(beta) = (1+beta)/(1-beta) for beta != 1, f(1)=0.

If B_x is the block count and r_x(y) the replication number, then for allowed y,

    n(2r_x(y)-B_x) = F(y) = sum_chi chi(-x) D_chi(y),

where

    alpha != 1: D_chi(y) = 2T_(ed)/(1-alpha) * ([beta=1]-[beta=alpha]),
    alpha = 1: D_chi(y) = T_(ed) f(beta).

Define F by this formula also at the deleted points. The exceptional coefficient case alpha=beta=1,L=2 cannot arise at allowed points: ker chi has size two and must equal {0,a}. Thus F really is the incidence discrepancy on the allowed set. Also F(a-y)=-F(y).

For fixed odd d, the sign of T_(ed) depends only on e, since N/e is even and m/d is odd. For e and 2e both dividing E, let L=n/(2ed). As in the pure-2 theorem,

    |T_(ed)| / |T_(2ed)|
      = binom(2L-2,L-1)/(2 binom(L-2,L/2-1))
      >= L-1,

with strict inequality for L>=4, equality for L=2. Indeed the central Vandermonde summand is binom(L-2,L/2-1) binom(L,L/2); for L>=4 the second factor is >=binom(L,2)>=2(L-1), and another summand is positive. In particular magnitudes do not increase when e doubles.

## 2. Nonzero odd-coordinate targets are impossible

Suppose x=(b,c) with c!=0 in O. Both y=(0,c) and y'=(0,-c) are allowed. For alpha=theta(a)!=1, beta=eta(c) is an odd-order root of unity, so beta cannot equal alpha (a nontrivial 2-power root). Also [eta(c)=1]=[eta(-c)=1]. Thus every alpha!=1 contribution cancels in F(y)-F(y').

For the other characters, f(eta(-c))=-f(eta(c)), and the difference is exactly

    F(y)-F(y') = 2 sum_eta eta(-c) f(eta(c)) S_d,
    S_d = sum_(theta(a)=1) theta(-b) T_(d ord(theta)),
    d=ord(eta).

The coefficient S_d is real by conjugate pairing. Its trivial-theta summand T_d is strictly negative (N>=8 and N divisible by four). There are N/ord(a)-1 <= N/2-1 other theta. By the ratio inequality with L=n/(2d)>=N/2>=4, |T_d|>(N/2-1)|T_(2d)|, and every nontrivial-theta summand has magnitude at most |T_(2d)|. Hence S_d<0 for every d, regardless of b.

The terms eta with eta(c)=1 vanish. Pair each remaining eta with its inverse; they are distinct since O has odd order. With beta=eta(c),

    beta^(-1) f(beta) + beta f(beta^(-1))
      = (beta^(-1)-beta)(1+beta)/(1-beta)
      = 2+beta+beta^(-1)>0.

The strict positivity follows because beta is an odd-order root, never -1. At least one such pair exists by character separation of c. Each pair has the same strictly negative S_d, so F(y)-F(y')<0. Uniformity is impossible. This is an exact contrast, not an asymptotic or numerical estimate.

## 3. Restriction to P and strengthened cyclic-supergroup ratio

We now know x=(b,0), write it simply as b. Restrict y to P. The character phases, alpha and beta all depend only on theta. Sum over the odd characters to get exactly the pure-2 middle formula on P, with the original T_e replaced by

    V_e = sum_(eta in O^*) T_(e ord(eta)).

All summands have the same sign for fixed e, so V_e is real and nonzero. Moreover, for adjacent e,2e dividing E, put L0=N/(2e)>=2. Termwise the preceding ratio is at least L0-1 because L=L0 m/d>=L0. The d=1 summand is strictly stronger, since L0 m>=6 and m>1. Therefore

    |V_e| > (L0-1)|V_(2e)|.                                (A)

In particular this eliminates the equality case at L0=2 that required a separate argument in the pure-2 proof.

If the full design is uniform, F restricted to P is supported on {0,a}, with opposite values. The pure-2 proof, Sections 2-4, applies verbatim with V_e in place of T_e: the only needed property in those sections for necessity of 2b in <a> is that the order-dependent weights be real and nonzero. For clarity, the key steps are as follows.

Group the theta by their cyclic subgroup C in P^*. For C nontrivial on a, the coefficient at gamma in C is (1-gamma(a)^(-1)) w(C), with

    w(C) = (2V_e/e) sum_(theta generates C) theta(-b)/(1-theta(a)),
    e=|C|.

For C trivial on a, the finite Fourier formula f(beta)=sum_(j=1)^(e-1)(1-2j/e) beta^j applies. If a cyclic C annihilates a but not 2b, take one maximal under inclusion. Its generator's Fourier coefficient must vanish; all larger contributions vanish by maximality or the prefactor above. The contribution from C cannot vanish: grouping by the order d' >=4 of theta(b) reduces it to the rational sawtooth polynomial at a primitive d'-th root. The coefficients separated by d'/2 differ by exactly 1 under the half-period shift of inverse odd residues, contradicting divisibility by Phi_(d')(Z)=Z^(d'/2)+1. Thus 2b in <a>.

If 2b=t a with t even, write b=b0+s a, 2b0=0. As in Section 4 of the pure-2 proof, grouping primitive roots in the above weight gives |w(C)|=|V_e|/2 for every C nontrivial on a. The Fourier support condition forces sum_(D contains C) w(D)=W, a common scalar. Subtract the equations for immediate cyclic supergroups to get w(C)=(1-b_C)W, where b_C=0 for maximal C and q/2 for extendible C (square-root fiber). All maximal weights are W!=0.

If C of order e is extendible and nontrivial on a, choose an immediate supergroup D of order 2e. The ratio |w(C)|/|w(D)| is either q/2-1 or 1, from the preceding common scalar. But q<=2 L0, since P has a cyclic factor of order at least 2e. Formula (A) forces the ratio strictly greater than L0-1>=max(q/2-1,1), contradiction. Therefore all nontrivial-on-a cyclic subgroups are maximal, all square characters annihilate a, and duality gives 2a=0. Consequently also 2b=0.

For these involution directions, the common magnitude of all nontrivial-on-a cyclic subgroups and the strict decrease in |V_e| as e doubles imply that a has nonzero components only in highest-order cyclic factors: a in (E/2)P. Indeed a shorter nonzero component provides a nontrivial-on-a character of that smaller order and one of order E (multiply by a primitive highest-factor character if necessary). Their magnitudes would differ. All nontrivial-on-a theta now have order E and

    w(C) = (V_E/2) theta(b).

The common scalar condition is that theta(b) be constant over theta(a)=-1. By character separation this requires b in <a>, so b=0 or a. Thus these are the only possible even-multiple candidates remaining after restriction to P.

## 4. The extra involution candidates disappear on the odd factor

Take one of the even-multiple candidates a in (E/2)P minus {0}, b=0 or a. At y=(0,c') for any c'!=0 in O, the alpha=1 characters cancel in inverse pairs, because chi(-b) is real and f(beta^(-1))=-f(beta). The remaining theta all have order E and alpha=-1; beta=eta(c') has odd order and cannot equal -1. Thus

    F(0,c') = +/- sum_(theta(a)=-1) sum_(eta(c')=1) T_(E ord(eta)).

The sign is fixed by b=0 or a. Every summand T has the same nonzero sign, and the sum includes the trivial eta and at least one theta with theta(a)=-1. Hence F(0,c')!=0. No even-multiple candidate is uniform.

## 5. Odd multiples are sufficient on the entire G

Suppose 2x=t a for odd t. Then x has zero odd component. Group the full characters of G by their cyclic subgroup C, of order e d with e a power of two and d odd. For C trivial on a, chi(x) is a real sign and the generators cancel by inversion in the f term.

For C nontrivial on a, the Fourier coefficient prefactor formula in Section 3 is valid on G as well (now replace e by ed, V_e by T_(ed)). Let chi be a generator and alpha=chi(a) have order 2^l>=2. Since chi(x)^2=alpha^t, chi(x) is a 2-power root of order 2^(l+1). The integer u determined by

    u = 1+2^l mod e,
    u = 1 mod d

exists by CRT and is a unit modulo ed. Multiplying all generator exponents by u permutes them, leaves their value at a unchanged, and negates their phase at x. Hence the generator sum in w(C) is zero. This applies to every C nontrivial on a. All Fourier coefficients of F vanish, so F(y)=0 at every allowed point, proving uniformity.

## 6. Positivity at every order, exact checks, and status

For n>=32, the trivial-character block coefficient binom(n-2,k) >=2^(n-2)/(n-1). The absolute nontrivial-character block coefficient is at most (k+1)2^(n/2), by expanding the two geometric deletion denominators and summing absolute numerator coefficients. Thus positivity follows from

    2^(n/2-2) > n(n-1)(k+1).

It holds at n=32 (16384>15872) and remains strict as n increases by 2: the exponential side doubles, whereas the polynomial side n^2(n-1)/2 grows by factor <=(17/16)^2(16/15)<2. The only possible n<32 under our hypotheses is n=24 with P=C2 x C4, O=C3 (elementary P has 2P=0). The nontrivial character orders 2,3,4,6,12 have counts 3,2,4,6,8 respectively. Their total absolute contribution is at most

    12(3*2^12+2*2^8+4*2^6+6*2^4+8*2^2)=158208
    < binom(22,11)=705432.

So every middle target is nonempty here too. This completes the proof at every order with no finite proof tail.

[Independent DP and prior-scan audit](../sims/middle_mixed_pure2_22.py) checks all allowed targets and pure-2 directions for selected orders 24,40,48,56,72. It also optionally audits the positive log produced by finite_singleton22.cpp 510 14 1 against the complete predicted set. Exact outputs:

    ratio and positivity corroboration PASS: 100 even ratios
    independent DP PASS: 600 profiles, 60 positives
    prior scan audit PASS: 244 groups, 430 directions, 132704 profiles, 4264 positives

[Lean scalar checks](../sims/MiddleMixedPureTwo22Scalar.lean) kernel PASS eight declarations, three axiom-free. The character, Vandermonde and group bridges are analytic, not fully formalized. The audit is independent of the analytic necessity, and no numerical extrapolation is used. Remaining odd-middle cases include cyclic Sylow-2 with odd factors and directions having nonzero odd component. Independent review and priority pending; no additional original count.
