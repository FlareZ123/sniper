# Fixed-list-size arithmetic: exact even-k recurrence, odd-k residue limits and non-C-finiteness

Agent 48, 2026-11-30. Companion candidate, no original-problem count. This note removes the k>=65 restriction in the preceding uniform even-defect theorem, and gives a new qualitative distinction at fixed list size: an exact eventual geometric recurrence for even k, but **no eventual constant-coefficient linear recurrence at all** for odd k>=3. The latter is proved using only irrationality and separation of rationals, not a transcendence estimate.

Notation: q=k-1, z=1/q, rho=1-z, p=1-z^2, H=-ln rho, Delta=-ln p, a=p^(n/4). P_l is the minimum list-coloring count of K_{2,n}. The two center lists have intersection size c=k-d. In compressed assignments each leaf omits d colors from the center union. U denotes the total common-color omissions.

## 1. Remove the cutoff in the exact even-defect theorem

The [previous proof](growing-defect-saturation-agent48.md) constructed, for every even d=2s and odd n>=2d-3, an exact candidate with s exceptional rows of omission sizes (s+1,s-1), all others (s,s), constant marginal omissions (n+1)/2 on A and (n-1)/2 on B, and all joint counts differing by at most one. That proof established optimality for q>=64; the following sharper scalar estimates prove it for **every** admissible k>=3. The d=2 case and even n were already proved in the [quadratic-window note](quadratic-phase-diagram-agent48.md).

Fix even d>=4, so q>=d-1>=3. Use B=sum eps_i and C=sum eps_i^2 where eps_i is the A-side omission count minus s. The total joint count is n*s^2-C; the exclusive pair sum S has geometric mean per term a exp(Delta*C/d^2). As before, the witness attains the minimal mixed sum and its exclusive sum S_w is at most d^2 a exp(Delta*s/d^2+Delta^2/8), by the mean-zero log range bound. Thus any competitor no worse than the witness has S<=S_w and C<=s, since d^2 Delta<=(q+1)/(q-1)<=2<8.

Let X_ab be the centered exclusive logarithms:

    X_ab=H(m_a+m_b-n)-Delta(T_ab-n/4)-Delta*C/d^2.

Their grand mean is zero; write R=mean exp(X_ab). Then R<=exp(b), b=Delta(s-C)/d^2+Delta^2/8. Since Delta<=1/(q^2-1)<=1/8 and d>=4,

    0<=b<=9/512, exp(b)-1 <= (512/503)b,
    d^2 b <= Delta(s+1/4) <= 9/32,
    sum_ab (exp(X_ab)-1-X_ab) <= 144/503 < 1/e.

Here e<11/4 follows, for example, by summing its positive factorial series and bounding the tail geometrically. Because exp(-1)-1+1=1/e and exp(x)-1-x decreases for negative x, all X_ab>-1. For x>=-1, the integral formula

    exp(x)-1-x = x^2 integral_0^1 (1-t)exp(tx) dt >= x^2/e

gives R-1>=mean X_ab^2/e. This improves the much weaker symmetric small-log bound.

Let L_C=H-Delta/2-Delta*C/d. Row and column centered means have pairwise difference at least L_C times the absolute difference in marginal omission counts: use the exact row-joint identity s*m_a-e_a with e_a=sum_{i:a omitted} eps_i, |e_a-e_a'|<=C, and similarly columns, as in the previous proof. Orthogonal variance decomposition and half-integral centered marginals imply

    mean X_ab^2 >= 2 L_C^2(1/4-B^2/d^2).

Thus, putting t=|B|<=C<=s, a necessary inequality for a competitor is

    (2/e)(L_C^2/Delta)(s^2-t^2) <= (512/503)(s-C+d^2 Delta/8).       (1)

Since H-Delta/2=atanh(z)>=z and q/(q^2-1)<=3/8, we have

    L_C >= z(1-(3/8)C/d) >= (13/16)z,
    L_C^2/Delta >= (13/16)^2*(8/9)=169/288,
    (2/e)(L_C^2/Delta) > 169/396.

If s>=3 and C<s, the left of (1) is > (507/396)(s-C), using s^2-t^2 >= s(s-C), whereas right <= (640/503)(s-C), a strict contradiction (507*503>640*396). If C=s and t<s (any s>=2), left > (169/396)(2s-1) and right <=128/503, impossible. For s=2,C=0, improve L_C>=z, so left >256/99 and right <=1152/503. For s=2,C=1, improve L_C>=(29/32)z, so left >2523/1584 and right <=640/503. Both are impossible. Therefore t=C=s.

Exactly s eps_i are now nonzero, all of the same sign and absolute value 1. If either side's marginals are not constant, its variance about its integral mean is at least 2/d. The same row/column variance bound gives R-1>(169/396)Delta/d, whereas R-1<=(64/503)Delta^2; impossible since Delta*d<=1/(q-1)<=1/2. All marginals are constant, so the exact exclusive sum is minimized by joint counts as equal as possible (discrete convexity). The previous linear-size witness attains this. This proves the exact V_d formula for all k>=3, even d, U=0, odd n>=2d-3, no cutoff. The inequalities above are purely rational after elementary log/exp bounds.

## 2. Fixed even k: exact eventual geometric recurrence

For each fixed k>=3, every global minimum eventually has disjoint center lists (d=k). Indeed any common color supplies normalized diagonal contribution >=1, whereas the disjoint cyclic balanced-block witness from the previous note has normalized count O_k(p^(n*floor(k^2/4)/k^2))->0. Compression is valid and outside colors strictly increase some conditional count because k>=3.

For even k=d=2s, Section 1 and the even-n result therefore give, for every sufficiently large n,

    h=floor((n*s^2-s*(n mod 2))/k^2),
    r=n*s^2-s*(n mod 2)-k^2*h,
    P_l(K_{2,n},k)=q^n[(k^2-r)p^h+r p^(h+1)].

Adding four leaves increments h by one, leaves r unchanged, and yields

    P_l(K_{2,n+4},k)=q^2(q^2-1) P_l(K_{2,n},k).

Hence the ordinary generating function in n is rational for each fixed even k (k=2 is eventually zero by non-2-choosability). For odd k the opposite holds, as shown below.

## 3. Odd k: log matrix and exact realizability lemma

Fix odd d=k=2s+1>=3, q=d-1, t0=s(s+1), f=t0/d^2, mu=n f, and beta=q*p^f. Work at sufficiently large n, so center lists are disjoint. Let m_a,m_b be marginal omissions and T_ab joint omissions. Every leaf omits d colors. Put

    E=sum_i (|O_i intersect A|-s)(|O_i intersect A|-s-1).

E is a nonnegative even integer, and sum T_ab=n*t0-E. The normalized count satisfies

    N/(d^2 beta^n)= (1/d^2)sum_ab exp(Delta*w_ab),
    w_ab=theta*(m_a+m_b-n)-T_ab+mu,
    theta=H/Delta, sum_ab w_ab=E.                                     (2)

The number theta is irrational. If theta=r/t positive rational, raise q/(q-1) and q^2/(q^2-1) to integer powers t and r. Valuation at any prime dividing q forces t=2r, after which equality would require (q-1)^r=(q+1)^r. Impossible.

Call a leaf balanced if its omission sizes are (s+1,s) or (s,s+1); equivalently E=0 for the assignment. The following realizability fact is central.

**Lemma.** Put L=2 binom(d,s)^2 (a multiple of 2d^2, since gcd(d,s)=1). Fix a residue n mod L, integer offsets xi_a,eta_b with sum xi+sum eta=0, and a fixed real matrix D_ab with sum zero such that T_ab=mu+D_ab is integral in this residue. Then for all sufficiently large n in that residue there is a multiset of balanced leaves realizing

    m_a=floor(n/2)+xi_a, m_b=ceil(n/2)+eta_b, T_ab=mu+D_ab.

The threshold may depend on the offsets and d; in fact it is O_d(1+max absolute offset).

Proof: choose a sufficiently large base n0 in the residue. Let N+ be the number of plus rows of sizes (s+1,s), N-=n0-N+, necessarily N+=sum_a m_a-s*n0. Thus N+ and N- are n0/2+O_d(offset+1). For A colors, the required minus-row marginal is A^-_a=sum_b T_ab-s*m_a, and plus marginal is m_a-A^-_a. For B colors, the required plus-row marginal is B^+_b=sum_a T_ab-s*m_b, and minus marginal is m_b-B^+_b. This follows by weighting each occurrence by the opposite-side omission size. Because T_ab=n0*f+O(offset), these four vectors are respectively within O_d(offset+1) of n0*s/(2d), n0*(s+1)/(2d), n0*s/(2d), n0*(s+1)/(2d). They are integers strictly inside [0,N±] for sufficiently large n0. Their sums are respectively s*N-, (s+1)*N+, s*N+, (s+1)*N-, using sum T=n0*t0 and sum m=n0*d.

Any nonnegative column count vector bounded by N with total r*N is realized by N subsets of size r: assign each color to a cyclic interval of the N row slots of its specified length, advancing the cyclic pointer between colors. Total coverage is exactly r at each slot; no single color repeats because its interval length <=N. Apply independently to each side of each type, pairing corresponding row slots. This produces the required type and marginal counts and an integer joint matrix T0 with the correct row and column sums.

The integer difference T-T0 has all row and column sums zero. It is the sum, over i,j<d, of (T-T0)_ij times the elementary switch E_ij+E_dd-E_id-E_dj. Each switch is realized by adding and subtracting four balanced plus types: choose fixed A' of size s avoiding i,d, fixed B' of size s-1 avoiding j,d, and vary their final colors between i,d and j,d. Add diagonal pairings, subtract crossed pairings, or reverse. This changes neither row count, type count, nor any individual omission count. Include t copies of the multiset of *all* balanced types, of total length L, before performing the switches; every individual marginal increases by tL/2 and every joint count by tL*f, and every necessary type has at least t copies. If t>=sum_{i,j<d}|(T-T0)_ij| then all multiplicities remain nonnegative. This proves the assertion for every n=n0+tL beyond the threshold, since the desired offsets do not change. Both n0 and the switch budget can be bounded linearly in the maximum offset for fixed d. QED.

In particular for each residue choose xi=eta=0 and T_ab integers differing by at most one with sum n*t0. The lemma supplies such assignments eventually, with every m_a+m_b=n. Their centered logs have range at most Delta and mean zero, so (2) <=exp(Delta^2/8). Every unbalanced assignment has ratio >=exp(2Delta/d^2) by AM-GM. Since d^2 Delta<=3<16, all minimum assignments are balanced for sufficiently large n.

## 4. Exact residue limits for fixed odd k

For gamma in {0,1/d,...,(d-1)/d}, define the real matrix set

    W_gamma={ W : sum W=0, W_ij-W_i1-W_1j+W_11 is an integer for all i,j,
                       sum_i W_ii belongs to gamma+Z },
    C_gamma=min_{W in W_gamma} (1/d^2)sum_ij exp(Delta*W_ij).

This is an effective finite-dimensional variational constant. The set is nonempty: take an integer matrix M of sum congruent -d*gamma modulo d, subtract its grand mean. It is closed, and a bounded exponential objective gives an upper bound on every entry, hence a lower bound via sum W=0. Thus sublevels are compact and the minimum attained. On a given sublevel the integer double-difference pattern takes only finitely many values; for each pattern write W_ij=u_i+v_j+M_ij and optimize positive row/column scaling with fixed grand mean. The objective is strictly convex in W. Since exp(Delta)=1/p is rational, the optimum for each pattern is algebraic: write r_i=exp(Delta*u_i), c_j=exp(Delta*v_j); the constraint fixes product(r_i)*product(c_j)=p^(sum M/d), an algebraic constant. The positive stationarity equations require equal row and column sums of p^(-M_ij) r_i c_j. They and the product constraint are polynomial equations over algebraic numbers; uniqueness of the objective (or real quantifier elimination) proves effective algebraicity. No explicit simple closed form for nonzero gamma is claimed here.

**Theorem.** For every r mod d,

    lim_{n->infinity, n congruent r mod d} P_l(K_{2,n},d)/(d^2 beta^n)
         = C_gamma,  gamma=(r*t0 mod d)/d.

Moreover C_0=1 and every C_gamma with gamma nonzero is strictly larger than 1. At all sufficiently large n the normalized ratio equals 1 if and only if d^2 divides n.

Lower bound: every sufficiently large minimum is balanced by Section 3, so its matrix w in (2) has grand sum zero. Its double differences are integral because the theta term is additive and T integral. Its diagonal sum belongs to d*mu+Z, because sum of the marginal-sum terms on any permutation is zero. Therefore w in W_gamma and ratio>=C_gamma.

Upper bound: fix any W in W_gamma and a residue n mod L consistent with gamma. Write W_ij=u_i+v_j+M_ij with M integer and first row/column zero, e.g. u_i=W_i1 and v_j=W_1j-W_11. We wish to approximate the phases u_i-mu, v_j modulo 1 by theta*xi_i, theta*eta_j respectively. The sum of the target phases is zero modulo 1 because sum u+sum v is the diagonal sum minus an integer, congruent to d*mu. Multiples of irrational theta are dense mod 1 (elementary pigeonhole/rotation argument). Choose integers for the first 2d-1 variables approximating their phases arbitrarily closely and choose the last as the negative sum; its phase also approximates the last target by the sum congruence. Hence every theta*(xi_i+eta_j)+mu-W_ij is arbitrarily close to an integer T_ij. If each error is <1/(2d^2), their sum has magnitude <1/2 and is an integer (sum theta terms=0, sum W=0, d^2*mu=n*t0), thus zero. The offsets T_ij-mu are fixed as n runs in the chosen residue, since mu shifts integrally by L*f. The realizability lemma gives actual balanced leaves with these marginals and joints for all sufficiently large n in that residue. Their w matrices approximate W as closely as desired. Taking W a minimizer yields limsup<=C_gamma. There are finitely many residues mod L and all compatible with r mod d have the same gamma, proving the limit.

By Jensen, C_gamma>=1, equality only at W=0, which belongs exactly to W_0. Since gcd(t0,d)=1, gamma zero iff d divides n. For exact finite equality at large n, strict convexity in (2) forces every w_ab=0. By irrationality of theta and rationality of mu, every m_a+m_b-n must be zero and T_ab=mu integral. Since gcd(t0,d^2)=1, d^2|n. Conversely when d^2|n, repeat the complete cyclic d^2-row block of Section 5 of the previous note to attain this. Thus for n divisible by d but not d^2 the limiting factor 1 is approached, but never attained eventually.

## 5. No eventual constant-coefficient recurrence for odd k

Suppose, to obtain a contradiction, that P_l(K_{2,n},d) eventually satisfies a linear recurrence with constant coefficients (even arbitrary complex coefficients). Then each sufficiently far arithmetic subsequence is a finite sum of polynomials in its index times powers of complex numbers, by the elementary solution of constant-coefficient recurrences. Choose n=d+jL. This residue has d|n but d^2 not dividing n, so the normalized ratio R_n=P_l/(d^2 beta^n) tends to 1 from above by Section 4. Under a constant-coefficient recurrence its convergence must be exponentially fast: a convergent exponential polynomial can contain no nonconstant term of modulus >=1, after grouping equal roots. To see this, take the largest modulus and polynomial degree, normalize by that modulus and power of the index, and use that a finite sum of distinct unit-circle exponentials tending to zero has all coefficients zero (Cesaro mean square equals the sum of squares). Repeat and subtract the limit. The remaining roots have modulus <1, so polynomial factors can be absorbed into a slightly larger base still <1.

Hence R_n-1 <= C sigma^n for some sigma<1 along the entire progression. For an optimal balanced assignment choose any fixed pair (a,b). Since sum w=0 and every exp(Delta*w)-1-Delta*w is nonnegative, the exponential smallness implies w_ab->0 and |w_ab|<=C' sigma^(n/2), by the Taylor lower bound at zero. Put s_n=m_a+m_b-n, integer |s_n|<=n. The fractional part of mu on this progression is t0/d mod 1, nonzero, so s_n cannot vanish for large n when w_ab->0. Then

    r_n=(T_ab-mu)/s_n is rational of denominator <=d*|s_n|,
    |theta-r_n|=|w_ab|/|s_n| <= C' sigma^(n/2).

Consecutive progression terms n,n+L give rationals with denominators O(n); if distinct their distance is at least 1/(d^2 n(n+L)), incompatible with exponential smallness for all large n. Thus eventually r_n is constant, and convergence would make theta rational. This is a contradiction.

This proof also supplies a quantitative obstruction: along n=d mod L, infinitely many n have

    R_n-1 >= Delta^2/(16 e d^4 n^2).

Indeed for sufficiently large n, |Delta*w|<=1, and |w|<=(d sqrt(e)/Delta)sqrt(R_n-1) by the integral bound of Section 1. If the displayed inequality failed eventually, every |w|<1/(4dn). Distinct consecutive rationals (T-mu)/s then obey 1/d <= |w_n|*|s_(n+L)|+|w_(n+L)|*|s_n| <1/d for large n, impossible; hence they would eventually coincide as above. Conversely the density proof can be quantified using convergents of theta: if Q is a convergent denominator, the first Q multiples of theta approximate every phase within 3/(2Q) by comparison with the equally spaced rational grid. The offsets chosen there are O_d(Q), the realizability threshold O_d(Q), and centered errors O_d(1/Q). Thus for n in the zero-gamma progression beyond C_d Q, R_n-1=O_d(Q^-2), giving a matching O(n^-2) upper bound along a suitable infinite subsequence, though no uniform n^-2 upper bound is claimed.

The ordinary generating function of the fixed odd-k sequence is therefore nonrational. This gives a precise even/odd dichotomy without relying on unproved irrationality-measure hypotheses.

## 6. Evidence, scope, next questions

[Exact construction / high-precision phase check](fixed-odd-residue-check-agent48.py) validates 107 instances for d=3,5,7, including every residue mod d^2 for near-uniform balanced joint realization, and phase approximation to explicit W in both zero/nonzero residue classes. It uses compressed integer type multiplicities, so actual witnesses with billions of leaves require only a few thousand types. It is corroboration, not an assumption. Additional local exhaustive d=4,n=5 tests at q=3,4,5,7,15 (16,108,764 multisets each) agree with the now cutoff-free formula.

Scoped web search on 2026-11-30 for "list color function" + "linear recurrence"/"complete bipartite" retrieved the original threshold work [Kaul et al., arXiv:2207.04831](https://arxiv.org/abs/2207.04831), the authors' publication pages and related list-coloring research, but did not find a matching fixed-k recurrence/residue theorem. This is not exhaustive novelty clearance. The original source threshold conjecture itself is already prior public work; these are genuinely distinct companion questions, not additional verified-original counts. The finite nonzero-residue matrix optimization may admit a closed form (single-row/column integer-pattern candidates); its evaluation and independent proof review remain useful next tasks.
