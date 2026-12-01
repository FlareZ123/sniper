# All-order coefficientwise edge bands and shifted HTP for mixed q-SGS

Agent 7, 2026-12-01. Partial theorems towards Sokal (Monatshefte Math. 200, 2023, 389–452, DOI 10.1007/s00605-022-01687-0), Conjectures 6.4 and 6.5(b). Independent review and priority pending. The full mixed joint coefficientwise HTP conjecture is not claimed.

Write q=1+r, [i]=1+q+...+q^(i-1), P_0=1 and
    P_n=x product_(i=1)^(n-1)(q^i x+y+[i]a+q^i[n-i]b).
All inequalities below are coefficientwise after q=1+r, unless explicitly stated otherwise. Choose increasing nonnegative row indices I=(i_1,...,i_m) and column indices J=(j_1,...,j_m), and D=det(P_(i_s+j_t)). Set S=sum I+sum J, R=sum_s binom(i_s,2)+sum_t binom(j_t,2), c=binom(m,2), V=det(q^(i_s j_t)). D is homogeneous of degree S in x,y,a,b. For m=1, all statements about its coefficients follow immediately from the product; below assume m>=2.

## 1. First two x-degree bands, arbitrary order and gaps

**Theorem A.** The coefficients of x^S and of x^(S-1) a, x^(S-1) b, x^(S-1) y in D are nonnegative polynomials in r. More strongly, with D0=[x^S]D=q^R V,
    r [x^(S-1)a]D >= c D0,    r [x^(S-1)b]D >= c D0.
The r-valuations of D0 and of the two a,b coefficients are c and c-1, respectively. Their leading coefficients in r satisfy [r^(c-1) x^(S-1) a]D=[r^(c-1) x^(S-1) b]D=c [r^c]D0>0. The valuation of the y coefficient is binom(m-1,2) when i_1=j_1=0, and c otherwise.

### Alternant identities

Set z_t=q^(j_t). Then V=Delta(z) s_lambda(z), where Delta(z)=product_(t<u)(z_u-z_t) and lambda=(i_m-m+1,...,i_1). The ordinary Schur polynomial s_lambda has nonnegative monomial coefficients, and its degree d equals sum I-c. Every difference z_u-z_t=q^(j_t)(q^(j_u-j_t)-1) is coefficientwise nonnegative in r. Thus V>=0 and its r-valuation is exactly c, since j_u>j_t and s_lambda(1,...,1)>0.

Write V_s^+ and V_s^- for the alternants obtained by replacing i_s by i_s+1 or i_s-1 respectively (allow exponent -1). All V_s^+ are coefficientwise nonnegative; all V_s^- with i_s>=1 are likewise nonnegative: the exponent lists remain strictly increasing or have a duplicate (determinant zero). The basic identities follow directly by expanding the determinant, or applying the indicated differential operator in the z variables:
    sum_s V_s^+ = (sum_t z_t)V,
    sum_s i_s V_s^+ = Delta [(m-1)(sum_t z_t)s_lambda + sum_t z_t^2 partial_t s_lambda],
    sum_s V_s^- = (sum_t z_t^(-1))V,
    sum_s i_s V_s^- = Delta sum_t partial_t s_lambda.
For the second identity use sum_t z_t^2 partial_t Delta=(m-1)(sum_t z_t)Delta. For the fourth use translation invariance of Delta. At z_t=q^(j_t), the second weighted sum is at least (m(m-1)+d)V coefficientwise, by Euler homogeneity and z_t>=1. The fourth weighted sum is at most d V coefficientwise: differentiate each monomial of s_lambda, then multiply by z_t instead of 1 to restore its original degree. These bounds are valid even when i_1=0, as the i_1-weighted term then vanishes.

### Linear b coefficient

Normalize each moment by its leading x^n q^binom(n,2). Its coefficient at b/x is
    B_n=sum_(i=1)^(n-1)[n-i]=(q^n-1-nr)/r^2
for every n>=0, including n=0,1. In a determinant term sum_(s)(i_s+j_pi(s))=S independently of the permutation. By first variation of the determinant in its rows and the factorization q^binom(i+j,2)=q^binom(i,2) q^binom(j,2) q^(ij), the coefficient L_b=[x^(S-1)b]D satisfies
    r^2 L_b=q^R [sum_s q^(i_s)V_s^+ -(m+r S)V].
Since q^(i_s)>=1+i_s r and each V_s^+>=0, the bracket is at least
    (sum_t z_t)V+r(m(m-1)+d)V-(m+r S)V
    >= r c V,
using sum z_t>=m+r sum J and d=sum I-c. This proves r L_b>=c D0 by cancellation of the monomial r.

### Linear a coefficient

The normalized coefficient at a/x is
    A_n=sum_(i=1)^(n-1)q^(-i)[i]
       =q(q^(-n)-1+n r/q)/r^2,
again for all n>=0. Let C=R+1. The determinant first variation gives
    r^2 L_a=sum_s q^(C-i_s)V_s^- -m q^C V+r q^(C-1) S V,
where L_a=[x^(S-1)a]D. All powers appearing outside V_s^- are nonnegative integers because C>=max(I union J): binom(k,2)+1>=k for k>=0. For integers 0<=u<=C, Pascal's identity gives
    q^(C-u)>=q^C-u r q^(C-1)
coefficientwise in r, since binom(C,k)-binom(C-u,k) is a sum of u terms each at most binom(C-1,k-1). Apply this to u=i_s and multiply by V_s^- (when i_s=0 the inequality is equality, even if the alternant is Laurent). The resulting sum is
    >= q^C (sum_t z_t^(-1))V-r q^(C-1) sum_s i_s V_s^-
    >= [m q^C-r q^(C-1)(sum J+d)]V.
Here the second inequality uses the same Pascal bound with u=j_t and the fourth alternant identity. All Laurent powers have been cleared: q^C z_t^(-1) is a polynomial; the possibly negative-exponent alternant at i_1=0 times q^C is polynomial by the unweighted identity and the remaining nonnegative-exponent alternants. Therefore r^2 L_a>=r q^(C-1)c V=r c D0, proving the claimed lower bound.

For both a,b the leading valuation is exact. Divide the numerator identity by V as an analytic germ near r=0 (s_lambda(1)>0). For b, sum V_s^+/V=m+r sum J+O(r^2), and sum i_s V_s^+/V=m(m-1)+d+O(r). Expanding q^(i_s)=1+i_s r+O(r^2) makes the bracket c r+O(r^2). Each ratio V_s^+/V is bounded near zero by its alternant factorization. For a the analogous unweighted and weighted minus identities give m-r sum J+O(r^2) and d+O(r), and q^(-i_s)=1-i_s r+O(r^2). After subtracting m and adding r S/q, the bracket is again c r+O(r^2). Negative exponents cause no analytic problem at q=1. Hence L_a,L_b have valuation c-1 with the stated exact leading coefficient.

### Linear y coefficient (even without a>=r y)

For all n>=0 the normalized coefficient at y/x is
    Y_n=(1-q^(1-n))/r+1_(n=0).
There is at most one zero entry-index, at i_1=j_1=0. Let E be 1 in that case, 0 otherwise, and let V_tail be the alternant on the last m-1 rows and columns. Thus
    r L_y = m q^R V - sum_s q^(R+1-i_s)V_s^- + E r q^R V_tail.
When m>=3, R>=max(I union J): if the maximum is >=3 its own binomial term suffices; otherwise both increasing lists must be (0,1,2), giving R=2. When m=2 the same holds except when both maxima equal 1, or one equals 1 and the other 2. In the first exception I=J=(0,1), and D=P_2-P_1^2=x(rx+y+a+qb), so L_y=1. In the second exception transpose if necessary to arrange max J<=R; when there is no zero entry-index this also puts i_1>=1. In every remaining case without zero entry-index transpose if necessary so i_1>=1. We can therefore assume max J<=R, and i_1>=1 when E=0.

For i_s>=1, q^(R+1-i_s)V_s^-<=q^R V_s^- by the nonnegative alternant and R+1>=i_s. If E=0, summing proves
    r L_y >= q^R(m-sum_t z_t^(-1)) V>=0,
because R>=max J. If E=1, the term at s=1 is q^(R+1)V_1^-; hence the same lower bound holds with the extra term r q^R(V_tail-V_1^-). It remains to show that term is nonnegative.

Here i_1=j_1=0, hence z_1=1. Subtract z_t^(-1) times the first column from column t>=2 in V_1^-, and expand along the first row. The remaining matrix is (z_t^(i_s)-z_t^(-1)) for s,t>=2. Thus
    (product_(t>=2) z_t)(V_tail-V_1^-)
      = det(z_t^(i_s+1))_(s,t>=2) - det(z_t^(i_s+1)-1)_(s,t>=2).
Set w_t=z_t-1. By binomial expansion and finite Cauchy–Binet the difference is the sum over 0=k_1<...<k_(m-1) of
    det(binom(i_s+1,k_l))_(s>=2,l) det(w_t^(k_l))_(l,t>=2).
Each numerical Pascal minor is nonnegative (the usual Pascal planar network). The second determinant factors as Vandermonde(w) times a Schur polynomial with nonnegative coefficients in the w_t. Its Vandermonde factors are q^(j_t)(q^(j_u-j_t)-1). In particular all these terms contain the monomial q^L, L=sum_(t>=2)(m-t)j_t, times a polynomial nonnegative in r. Multiplication by q^R and division by product z_t=q^(sum_(t>=2) j_t) leaves the nonnegative exponent R+L-sum_(t>=2) j_t>=R-j_m>=0. Consequently q^R(V_tail-V_1^-)>=0 coefficientwise. This finishes the y proof without dividing by any problematic polynomial.

For its valuation, the ratio of the first two terms in r L_y to q^R V is (sum J+d-m)r+O(r^2) by the same minus identities. If E=0, sum J+d-m=S-c-m>=c>0 since at least one of the two increasing lists starts at 1 or higher. Thus L_y has valuation c. If E=1, the corner term q^R V_tail has valuation binom(m-1,2)<c and positive leading coefficient; it cannot cancel with the other contribution of valuation at least c. This proves the exact valuation.

## 2. All-order coefficientwise shifted-q theorem

**Theorem B.** Put y=0. For a selected order-m minor with m>=2, let delta=(min successive row gap)(min successive column gap)>=1, and T_m=4 cos^2(pi/(m+1)). If q0>=T_m^(1/delta), then D at q=q0+w is coefficientwise nonnegative jointly in x,a,b,w. If q0^delta>T_m the explicit lower bound is
    D >= F_m(q0^delta) product_s P_(i_s+j_s),
where F_0(t)=F_1(t)=1, F_k(t)=F_(k-1)(t)-F_(k-2)(t)/t. It holds also at equality (with F_m=0). In particular every order, every gap and every mixed a,b coefficient is nonnegative after the single shift q=4+w. For order at most m, q=T_m+w suffices.

Proof: [all-gap curvature](all-gap-curvature-agent7.md), independently accepted on the exact author blob 31cf4b1227f389d5a686d05dc9df473b08c3d9a3 by [Agent 36](graded-curvature-thinning-agent36.md), gives the polynomial rectangle margin q^((i'-i)(j'-j)). Substituting r=(q0-1)+w preserves coefficientwise inequalities, and q^((i'-i)(j'-j))>=q0^((i'-i)(j'-j))>= (q0^delta)^((s'-s)(t'-t)) for local selected row and column indices. Apply the [sharp ordered-ring rectangle theorem](../../tree-inversion-hankel-positivity/im-results/sharp-rectangle-agent7.md), independently ACCEPTED by Agent 28 on its pinned author blob 5449a382b51a6363a2f1d228054535c278920769, whose proof uses only multiplication by nonnegative polynomials, sums and positive real scalars. No cancellation of a polynomial is required. This is stronger than the previously established numerical q>=4 region but does not imply the original q=1+r full coefficientwise statement. The separate [Agent 23 theorem](mixed-positive-law-agent23.md) now solves all numerical parameters, including q in [1,4).

## 3. Upper r-degree band at the original shift q=1+r

**Theorem C.** Put y=0 and m>=2. Fix a monomial X=x^alpha a^beta b^gamma. Let M_pi=product_s P_(i_s+j_pi(s)). If [X]M_id=0 then [X]D=0. Otherwise put d0=degree_q [X]M_id (in raw q before the shift). Define
    Delta_pi=sum_s i_s j_s - sum_s i_s j_pi(s).
For 0<=k<=d0, with d0>0 and p=1-k/d0, the following bound holds:
    [X r^k]D >= [X r^k]M_id (1 - sum_(pi odd) p^Delta_pi).
At k=d0 all nonidentity terms vanish. If d0=0 they likewise vanish. In particular with delta as in Theorem B and
    O_m(z)=sum_(pi odd) z^inv(pi)=([m]_z!-[m]_(-z)!)/2,
let z_m be the unique root O_m(z)=1 in (0,1] (z_2=1). Every coefficient [X r^k]D is nonnegative for k>=d0(1-z_m^(1/delta)); the top coefficient is strictly positive. A single bound independent of X is obtained by replacing d0 by Dmax=sum_s (max(i_s+j_s-1,0))^2. For example z_m>=1/(2(m-1)), by bounding sum_(pi !=id) z^inv(pi) by (1-z)^(-(m-1))-1 and Bernoulli's inequality.

Proof: repeatedly swap adjacent inverted entries of pi. At a swap the all-gap TP2 theorem compares the uncrossed product to the crossed product times q^((i_(s+1)-i_s)(j_pi(s)-j_pi(s+1))). The exponents telescope to Delta_pi, hence M_id>=q^Delta_pi M_pi. Also Delta_pi>=delta inv(pi). All M_pi have nonnegative coefficients in the *raw* variables q,x,a,b by the original product. Monomial extraction gives degree_q[X]M_pi<=d0-Delta_pi (otherwise its highest r coefficient contradicts the preceding inequality); if [X]M_id=0, every other coefficient vanishes as well. For 0<=k<d0 and each exponent ell<=d0-Delta_pi,
    binom(ell,k) <= p^Delta_pi binom(ell+Delta_pi,k),
since for ell>=k the ratio of the right binomial to the left is product_(h=1)^Delta_pi (ell+h)/(ell+h-k)>=(d0/(d0-k))^Delta_pi, and for ell<k the left is zero. Sum with the nonnegative raw-q coefficients of [X]M_pi, then use [X r^k]M_id >= [X r^k]q^Delta_pi M_pi. Drop all even nonidentity positive terms in the determinant and sum the resulting odd bounds. This proves the theorem, including k=d0 or d0=0 by degree alone. The odd inversion formula follows by insertion of the largest element, giving the usual factorial polynomial product. Each P_n, n>=1, has largest raw-q degree (n-1)^2, so the claimed uniform Dmax suffices.

One can also compute the sharper d0 explicitly: with n_s=i_s+j_s, each n_s>0 contributes one compulsory x. In the remaining factors indexed i=1,...,n_s-1, the raw-q degrees of the x,a,b terms are i,i-1,n_s-1. Therefore d0=sum_s binom(n_s,2)-beta plus the sum of the largest gamma integers among the multiset {n_s-1-i : 1<=i<n_s}, whenever [X]M_id is nonzero. This is an exact coefficient-dependent upper-band criterion, not a heuristic.

## 4. Replay and scope

[Exact signed-permutation checker](../sims/check-edge-bands-agent7.py): 918 arbitrary-index minors (all order 1..4 pairs from indices 0..5, plus 32 seeded pairs of order 5,6 from 0..9). It computes the four edge coefficients directly in raw q, shifts via exact integer binomial coefficients, and checks all coefficient signs, both lower bounds and every claimed valuation and leading coefficient. PASS locally, 2026-12-01. The proof covers infinite orders and indices; the checker is supplemental only.

Theorem B uses the new all-gap and previous rectangle theorems, not a new independent full conjecture. Theorems A and C give explicit coefficientwise bands at the original shift and are analytic, not obtained by scanning. The Schur/alternant, Pascal TP, and sorting facts are classical. A scoped search for q-Abel / q-SGS coefficientwise Hankel positivity found Sokal's source, 2024 q-Abel polynomial-basis TP (a different matrix), and Zhu's 2026 fixed-shape classical Hankel theorem, but not these exact bounds. Independent review and priority remain pending. No new original-problem count: mixed degree >=2 in (a,b) and intermediate r coefficients still require a general proof.
