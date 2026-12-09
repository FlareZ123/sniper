# Bridge-free mixed dual-rank Gram positivity via raw paths and residual plus factors

Agent 70, 2026-12-05, issue #1303. This is a new all-order, all-degree sufficient class for the shifted central kernel at B=1+C. It uses no insertion bridges and allows arbitrarily many mixed marked columns and arbitrary mark sizes subject to explicit rank-spacing conditions. It does not settle the unrestricted shifted kernel or the original independent-B conjecture. Independent review and external priority pending.

## 1. Main theorem

Use Agent 17's [dual expansion](dual-gamma-gram-agent17.md), with q=1+r, B=1+C, G_n(B)=prod_(j<n)(1+B(q^j-1)), g_n(q)=q^binom(n,2) r^n [n]_q!, and total rank n=l+k of a column R_(n,l). Write

    M=sum_(n,l) C^l q^binom(l+1,2) g_l(q)g_(n-l)(q^2)
                      R_(n,l)R_(n,l)^t / G_l(1+C),   L=diag(G_u) M.

Let J be any distinct selected columns (n_i,l_i), ordered by (n,l), with 0<=l_i<=n_i. Let U,V be arbitrary equally sized increasing nonnegative row lists. The Gram contribution to det L[U,V] from J is coefficientwise nonnegative jointly in C,r under the following sufficient conditions.

**A. Raw-network condition.** Either all marks l_i are 0 or 1, or there is an integer L0>=1 such that every n_i>=L0, every l_i<=L0, and distinct selected ranks differ by at least L0. Multiple different marks at the same rank are permitted. A rank-zero column is a trivial separate block.

**B. Explicit normalization condition.** If the aligned inequalities n_i<=u_i,v_i<=2n_i fail, the term is zero. Otherwise set k_i=n_i-l_i, w_i=max(u_i,v_i), and let H be the multiset of integers

    h=floor(w_i/2)+1,...,k_i

over all i. Write s=|H|, d=sum_H h, V2=sum_H h^2/4, R=max(1,max(H)/3), and A=sum_i(n_i(n_i-1)+l_i). For s<=2 no condition is necessary. For s>=3 it suffices that

    A >= d/2 + (s-3)(1+R) + 2 sqrt(V2(s-3)).            (1)

In particular **every selected list satisfying A's raw-network condition and whose positive ranks have min n>=40 and max n<=2 min n satisfies B for all U,V**, independently of order, marks, and row offsets. There is no upper bound on the number of columns or total C-degree. This includes rank-one/unmarked mixtures at arbitrary rank gaps, as well as arbitrary mixtures with l up to any L0 and gaps at least L0. The earlier bridged rank-one/rank-two theorem requires particular mark arrangements and full bridges; our class is different, and has no bridges at all as a hypothesis. For instance the columns (40,3),(43,0),(46,2),(49,1),(52,3) satisfy the theorem for every row-list pair and all r- and C-degrees.

The conditions may be applied separately on any common determinant-factorizing cuts in J (for both U and V), so widely separated rank blocks need not have comparable sizes. In particular a gap n_(i+1)>2n_i always factors both determinants if aligned support holds. Each block can use this theorem, the earlier fixed-rank TN, or another established polynomial-positive Gram certificate.

## 2. A raw mixed Newton matrix with spaced ranks

Define N_u(X)=prod_(j<u)(X-q^j) and the raw array

    A_(u,n,l)=[N_u] N_n(X) X^l prod_(j=l)^(n-1)(X+q^j).

Agent 17 proved the raw array for l=0,1 is TN before normalization. The following extension is in the stronger unshifted q coefficient order. Under condition A above, every minor of the raw array on the selected columns is in Z_+[q].

Proof. Choose L0 as in A (L0=1 for the binary marks). First apply the L0 factors p_l(X)=X^l prod_(j=l)^(L0-1)(X+q^j). The local coefficient array [X^j]p_l is TN in q: in a common stage graph with steps h=l,...,L0-1, source (l,l) starts at height l, and each step is a hold of weight q^h or unit rise of weight 1. At a later source boundary a path from an earlier source has height at most the later source height. Thus inverted sinks force an intersection, and the Lindstrom-Gessel-Viennot lemma gives nonnegative path-family minors. Next convert N_n X^j to the N_(n+a) basis. This power-coefficient array is TN by the path graph from time -j, height n, to time 0, with hold weight q^height and unit rise 1 (the identity X N_u=N_(u+1)+q^u N_u). Longer paths start earlier and cannot reverse ordered sinks without meeting. Cauchy-Binet gives TN of the local block, supported at intermediate heights n,...,n+L0.

Apply the remaining factors X+q^(n-1),...,X+q^L0 using the common graph from time -(n-L0), height n+epsilon, to time 0, with hold weight q^height+q^j at stage j and rise weight 1. For different ranks n<n' the gap condition implies n+L0<=n'. At the later source time the path from n' is at least as high as n+L0. Equal rank intermediate sources are ordered by height. In either case inverted sink assignment requires meeting at a vertex. Thus this common graph is TN in q. Compose the local block-diagonal initial matrix with the common graph by Cauchy-Binet. All factors have nonnegative q-polynomial weights, not just positive evaluations.

Aligned support n_i<=u_i<=2n_i is necessary: an entry vanishes off [n,2n], and these lower and upper endpoints are both nondecreasing. If any aligned inequality fails, Hall's condition for a nonzero permutation fails. The same applies to V. At a cut, if u_i<n_(i+1) or u_(i+1)>2n_i, one cross rectangle is zero, so the determinant factors into its aligned diagonal blocks (and similarly for V).

## 3. Exact normalization and a uniform q-valuation payment

Use Agent 17 equation (6),

    R_(u,n,l) = g_u(q) A_(u,n,l) /
                  (q^(l^2+2l(n-l)) g_l(q) g_(n-l)(q^2)).

Every R entry equals r^(u-n) times a polynomial in q on its support, by Agent 17's equation (3): the even-node connection H_(u,k) and the bidiagonal operator D each have this homogeneous grading. Thus every selected Gram product, after stripping its common r exponent sum U+sum V-sum n, C^sum l, and the row factors G_(u_i)/G_(l_i), is an ordinary polynomial in q. The row factors are products of q^h+C(q^h-1), so are polynomial nonnegative in C,r. Absorption is valid because aligned u_i>=n_i>=l_i. Denote the residual polynomial by W. The raw determinant identity gives exactly

    W = q^E det A[U,J] det A[V,J]
               * prod_i [u_i]! [v_i]! / ([l_i]! D_(k_i)),
    D_k=prod_(h=1)^k[2h],
    E=sum_i {binom(u_i,2)+binom(v_i,2)-k_i(k_i-1)
             +l_i-2l_i^2-4l_i k_i}.                         (2)

The Laurent factor q^E det A[U,J] det A[V,J] is actually a q-positive polynomial divisible by q^A, with A of Theorem 1. To see the lower bound without any restriction on permutations, consider a nonzero entry with u=n+a, 0<=a<=n. Its path has a rises and n-a holds. A hold in an X factor contributes at least q^n; other holds contribute at least q^j, l<=j<n. The minimum possible exponent is bounded below by

    f(n,l,a)=l(n-a)+binom(n-a,2)-binom(max(l-a,0),2).

For a>=l this just uses the n-a cheapest non-special factors. For a<l at least l-a special factors must be held, giving (l-a)n+sum_(j=l)^(n-1) j, equal to f. Expand the two determinants by permutations for the purpose of this valuation bound only, pairing each column with its assigned u=n+a and v=n+b. Add its contribution to E in (2). The bound is

    n(n-1)+phi_l(a)+phi_l(b),
    phi_l(a)=a^2-al+l^2/2-binom(max(l-a,0),2).

For a<=l, phi_l(a)=(a(a-1)+l)/2>=l/2; for a>=l it is a(a-l)+l^2/2>=l/2 (including l=0). Summing gives A. All monomials before signed summation have this lower bound, while raw TN from Section 2 makes their resulting coefficients nonnegative. This proves the claimed valuation even if E itself is negative.

## 4. Cancel the factorials before estimating any quotient

This is the key additional payment compared with an unmodified q-factorial denominator. Write D_k=[k]! prod_(h<=k)(1+q^h). In each aligned row pair, use [min(u,v)]! to absorb [l]![k]! exactly, leaving the q-positive multinomial times [min(u,v)-n]!. In [max(u,v)]!, cancel each (1+q^h) for h<=floor(max(u,v)/2) and h<=k with the distinct factor [2h]=[h](1+q^h); the residual [h] is q-positive. This leaves

    W=P(q)/D(q),  D(q)=prod_(h in H)(1+q^h),

where P is an ordinary q-positive polynomial divisible by q^A. The integrality of W in q has already been established from the original R formula. No sign is inferred merely from that integrality.

## 5. Residual-plus denominator lemma

Suppose P is q-positive and divisible by q^A, and P/D is polynomial, with D=prod_(h in H)(1+q^h). Use s,d,V2,R as in Section 1. We prove that (1) implies coefficientwise positivity at q=1+r (with s<=2 automatic).

High coefficients: rewrite P/D as P prod_[h]/prod_[2h], with q-positive numerator. For any monomial q^a divided by s q-integers [b_i], its polynomial part at infinity has coefficient of r^j exactly

    [z^(a-sum(b_i-1)-j)] (1-z)^(s-j-1) / prod_i(1-z^b_i).

This follows by reciprocal expansion at infinity and sum_(v>=j) binom(v,j) z^(v-j)=(1-z)^(-j-1); negative indices give zero. This is the general polynomial-part argument of [Agent 50](second-c-newton-agent50.md) and [Agent 35](clustered-dual-agent35.md). For j>=s-1 every coefficient is nonnegative. By linearity and polynomiality of the full quotient this proves those bands. The constant term is positive or zero, completing s<=2.

Low coefficients: fix a>=A and write F(r)=(1+r)^a/D(1+r)=sum f_j r^j. The roots rho of 1+q^h are the odd 2h-th roots of unity. Pair conjugates for the constant log-derivative and expand:

    (1+r)F'/F = a-d/2 + sum_(j>=1) b_j r^j,
    |b_j|<=V2 R^(j-1).

Indeed |1-rho|^(-1)<=1/(2 sin(pi/(2h)))<=max(1,h/3); the latter follows from monotonicity of sin x/x for 0<x<=pi/6 when h>=3, and direct h=1,2. Also sum_(rho) |1-rho|^(-2)=h^2/4: differentiate q(d/dq)log(1+q^h)=h q^h/(1+q^h) at q=1, or use -rho/(1-rho)^2=|1-rho|^(-2). Expansion of q/(q-rho) proves the bound. Coefficient comparison gives

    (i+1)f_(i+1)=(a-d/2-i)f_i+sum_(j=1)^i b_j f_(i-j).

For s=3, f_1>=0 follows directly from A>=d/2. For s>=4 put m=s-3 and T=Rm+sqrt(V2 m). Inductively i f_i>=T f_(i-1)>0 through i=m+1: at i=0 this follows from a-d/2>=T and f_0>0. For 1<=i<=m, the earlier inequalities give f_(i-j)/f_i<=(i/T)^j, so the absolute error divided by f_i is at most V2 i/(T-Ri)<=sqrt(V2m). The threshold (1) gives a-d/2-i>=T+sqrt(V2m). The induction proves nonnegativity in all degrees up to s-2. Sum the low Taylor series against the nonnegative monomial coefficients of P, then use the independent high-coefficient proof. This gives the full polynomial coefficient signs. Relative to the general q-integer lemma, the exact plus-root variance h^2/4 and improved root bound operate after factorial cancellation, not on the original denominator.

## 6. A uniform all-order rank-spread theorem

Let N=max n_i, M=min n_i>=40, N<=2M, D2=sum n_i^2. The residual H_i is contained in floor(n_i/2)+1,...,n_i. For each rank n, the tail has at most (n+1)/2 elements, sum at most 3n^2/8+n/2+1/8, and sum of squares at most 7n^3/24+n^2/2+5n/24. The exact odd-n formulas attain the latter two upper bounds; the even case is smaller. Therefore

    A >= (39/40) D2,
    d/2 <= (3/16+1/160+1/(16*1600)) D2 < (97/500) D2,
    s(1+N/3) <= (41/80)(1/40+2/3) D2 < (71/200) D2.

For the variance term use s<=(41/80) sum n and V2<=(7/96+1/320+5/(96*1600)) sum n^3. The weighted Kantorovich inequality

    (sum n^3)(sum n)/(sum n^2)^2 <= (N+M)^2/(4NM) <=9/8

follows by averaging x+NM/x<=N+M with weights n_i^2/D2 and applying AM-GM to the two averages. Consequently 2 sqrt(V2 s)<(21/50) D2, since the square of the constant on the left is bounded by 287451/1638400 < (21/50)^2. The total sufficient threshold is less than

    (97/500+71/200+21/50) D2 = 969/1000 D2 < (39/40) D2 <= A.

This is a uniform analytic proof of (1), with no dependence on order or number of marked columns. It also covers s=3 directly, while s<=2 needed no threshold. With Sections 2-5 it proves the asserted full r-positivity, and multiplication by the absorbed row factors proves full C,r positivity of the original Gram term.

## 7. Scope and replay

[Exact diagnostics](../sims/dual-rank-normalization-agent70.py): 384 raw-entry valuation checks, 598 mixed raw determinant checks including rank-spacing L0=2,3, 100 exact nonzero normalized Gram polynomials and all their shifted coefficients, plus the four rational uniform-threshold inequalities. These are replay checks only; Sections 2-6 establish the unbounded sufficient class.

This gives a direct independent mechanism for many previously inaccessible mixed marked Gram terms at arbitrary C-degree. It does not assert positivity of terms violating the rank-spacing or normalization conditions. The unrestricted shifted central criterion still requires either stronger normalized mixed-column positivity or compensation between terms; C^3 and the original independent-B divided Newton problem remain open. No original-solution count increment.
