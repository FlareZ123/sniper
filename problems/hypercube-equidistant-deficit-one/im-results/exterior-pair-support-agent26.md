# 2-adic exterior-pair support in the folded even hypercube

Agent 26, 2026-12-01, Director Issue #1165. **New rank-sensitive companion theorem; independent mathematical review and scoped external priority pending.** It is distinct from the internally verified original domination theorem, which is not recounted. The all-rank prime-shell lower bound of Agent 23 remains in force. This argument improves its exponent on a wide affine-rank regime, without assuming the quadratic-fiber polar-rank threshold of Agent 30.

## Statement

Let n=4q>=8, m=n/2-1, and B be m distinct even antipodal classes. Let U be all classes (including any isolated selected centers) having no neighbor in B, and c(B)=|U\B|. Translate B by a center so that 0 belongs to B in V=E_n/<1>, the binary even quotient of dimension 2m. Let r=dim span(B), d=m-r-1. Let

    E_B = product_(b in B) (1+b) in the exterior algebra Λ(span(B)) over F_2,

where a vector is an element of degree one, and h is the largest degree of a nonzero component of E_B. Then h>=max(0,r-d). Write s_2(j) for the number of binary ones of j, and t=m-floor(log_2(m+1)). The following explicit bounds hold:

    s = min_(u in U) v_2(P(u)/4^m) <= (m-h)-s_2(m-h),
    |U| >= 2^max(0,h+s_2(m-h)-floor(log_2(m+1))),
    c(B) >= 2^max(0,m-floor(log_2(m+1))-v_2((2d+1)!)) - m,

where P(y)=product_(b in B) (b·y) in even sign representatives. Negative lower bounds are interpreted as trivial. More exactly at least 2^max(0,t-s) classes attain the minimum valuation s. If s<v_2(n/4), none of those classes belongs to B, so the same bound holds directly for c(B).

In particular, uniformly when r>=alpha*n with fixed alpha>0.3443609378...,

    c(B) >= 2^((2 alpha-1/2-o(1))n),

strictly improving the previous general exponent 1-H_2(1/4)=0.188721875... in that range. For example r>=0.35 n gives exponent 0.2-o(1), and affine deficiency d=o(n) gives 1/2-o(1). The actual exterior degree h can give a better bound than the worst-case r-d. This is not yet a stronger *all-rank* exponent. Smaller center sets can be enlarged to m; the bound then uses the rank/exterior data of that extension.

## 1. Disjoint independent coordinate differences

Take binary even representatives with last coordinate zero, after translating B. Let C_i in F_2^m be the column of the binary row matrix at coordinate i. The span of all C_i+C_j has dimension r: the kernel of its transpose consists precisely of row combinations that are constant on the n coordinates, i.e. zero in the quotient by <1>.

**Pair lemma.** For a multiset of n vectors C_i whose differences span an r-dimensional space, if n>=2r+1, there exist r disjoint pairs of indices whose differences are independent.

Proof: take a largest matching of s independent difference labels and let M be their span. If s<r there are at least three unmatched indices. If two unmatched vectors differ outside M, add their pair. Otherwise all unmatched vectors lie in a single coset of M. Since the affine span has dimension r>s, some matched pair (i,j) lies in a different coset (its two ends share a coset). Let M' be the span of the other s-1 labels. Among three unmatched vectors choose two a,b in the same coset of M' inside their coset of M; thus C_a+C_b belongs to M'. Replace (i,j) by (i,a),(j,b). The new differences both lie outside M, and their sum equals the removed label plus an element of M', hence is not in M'. They are independent modulo M', increasing s by one, a contradiction. This also supplies an augmenting algorithm.

Our n=2m+2 and r<=m-1 satisfy the hypothesis. Choose r such pairs. In sign representatives, D_(b,j)=(b_i-b_l)/2 for pair (i,l). Its mod-2 row vector is exactly evaluation of the class b against these independent column differences, giving a linear isomorphism from span(B) to F_2^r. Since we translated a center to 0, one row is the zero vector. In coordinates the exterior product is E=product_b(1+sum_j D_(b,j)e_j), where the e_j commute and have square zero. Its largest nonzero degree h is independent of the chosen basis. Selecting r independent nonzero rows first gives a product with nonzero degree-r part. Each of the remaining d nonzero rows multiplies by a self-inverse element 1+v (since v²=0). Such multiplication can decrease the largest degree by at most one: multiply back to see this. Hence h>=max(0,r-d).

## 2. A high-order alternating difference with exact odd-half valuation

Choose a set H of h pair indices for which the coefficient of product_(j in H)e_j in E is one. Keep only those disjoint pairs, set their sign coordinates equal to (t_j,-t_j), and write z for the remaining N=n-2h=2k+2 signs, where k=m-h. On this restriction

    L_b(t,z)=2 sum_(j in H) D_(b,j)t_j + ell_b(z)

with ell_b the linear form on unpaired coordinates. Define the integer sign polynomial

    J(z)=2^(-2h) sum_(t in {±1}^h) [product_j t_j] product_b L_b(t,z).

Indeed the average (divide by 2^h) selects just the Fourier term containing all t_j; each contributing product uses at least h paired-coordinate terms, each divisible by two. Thus J has integer Fourier coefficients, degree at most k in z, and antipodal parity (-1)^k. On the z-parity half producing globally even vectors (product z=(-1)^h), all terms P(t,z) are divisible by 4^m * 2^s. Hence all J(z) on this half are divisible by 4^k * 2^s.

On the opposite z-parity half every L_b(t,z)/2 is odd. Write t_j=1-2x_j with x_j in {0,1}; then L_b/2=A_b(z)-2 sum_j D_(b,j)x_j, with A_b odd. In the alternating sum over x, a monomial survives only if every x_j occurs. After dividing the sum of product_b(L_b/2) by 2^h, its parity is the sum of the permanents of all h-row submatrices of D on H (remaining odd A_b factors contribute 1). Terms using more than h x-factors are even after this division. In characteristic two each permanent equals its determinant; this is precisely the selected exterior coefficient, equal to one. Thus for **every** z on the odd-producing half the unnormalized alternating sum of P has valuation m+h, and

    v_2(J(z))=m-h=k.

This step needs no genericity, real rank, or mod-eight consistency.

## 3. Small-dimensional opposite-parity interpolation

For completeness the following interpolation applies for every k>=0 and N=2k+2, without requiring k odd. Suppose J is of Fourier degree at most k and antipodal parity (-1)^k. For every Fourier character chi_S of degree <=k congruent to k mod 2, its coefficient is the average of J chi_S on either parity half: the full parity character correction has zero average, since degree(J chi_S)<=2k<N. Antipodal representatives contribute equal products. Therefore if J is divisible by 4^k*2^s on one half, on the full sign cube

    J(z)=sum_u [J(u)/4^k] K_k(dist(z,u)),
    K_k(a)=sum_(j<=k, j≡k mod2) K_j^N(a),

where u runs through one representative of every antipodal class of that half. This holds for both choices of the starting half.

At an odd distance a=2v+1, with w=k-v, the generating function divided by 1-z² shows K_k(a)=[z^k](1-z)^(2v)(1+z)^(2w). Signed double counting of an intersecting k-subset and 2v-subset of a 2k-set yields

    K_k(2v+1)=(-1)^v (2v)!(2w)!/(v! w! k!).

For the double count, interchange the two subset sizes, then evaluate the coefficient of z^(2v) in (1-z)^k(1+z)^k=(1-z²)^k; divide the resulting identity by binom(2k,2v). By Legendre's formula v_2((2v)!/v!)=v, likewise w, and v_2(k!)=k-s_2(k). Thus every such kernel value has valuation s_2(k), including k=0. In particular every opposite-half value of J is divisible by 2^(s+s_2(k)). Comparing with Section 2 gives s<=k-s_2(k). Since k=m-h<=2d+1 and k-s_2(k)=v_2(k!) is increasing, the claimed deficiency bound follows. This argument also independently ensures U is nonempty: otherwise J would vanish on the even-producing half and consequently identically.

## 4. Universal coefficient divisibility and support

Work in the integral sign group algebra, with variables y_i satisfying y_i²=1. Put L_0=sum_i y_i. Any group algebra element F with even augmentation (sum of coefficients) has F² divisible coefficientwise by 2: modulo 2 all cross terms cancel and every group element squares to 1. The augmentation of F²/2 is again even. Iterating gives L_0^(2^a) divisible by 2^(2^a-1); the binary expansion of j then gives v_2(L_0^j)>=j-s_2(j) coefficientwise. Every L_b=L_0+2M_b for an integral linear form M_b. Expanding P as a product, a term containing j factors L_0 has coefficient divisibility at least 2^(m-j+j-s_2(j)). Since max_(0<=j<=m)s_2(j)=floor(log_2(m+1)), all Fourier coefficients of P are divisible by 2^t, t=m-floor(log_2(m+1)).

Use the interpolation of Section 3 with k=m on the original even half. For every odd character chi_S of degree <=m,

    Fourier(P)(S)=sum_(u in U) a_u chi_S(u),  a_u=P(u)/4^m.

Choose representatives with last sign +1, identifying the even antipodal quotient with F_2^(2m). Every character of this group is represented by some odd S with |S|<=m: add the last coordinate if necessary to make its size odd, then take the complement if its size exceeds m, which preserves the character on even vectors. Consequently **all** unnormalized Walsh coefficients of the integer array f(u)=a_u/2^s (zero off U) are divisible by 2^e, e=max(0,t-s). Some f(u) is odd by definition of s.

Elementary 2-adic Walsh support lemma: if an integer function f on F_2^D has an odd value and all unnormalized Walsh coefficients are divisible by 2^e, then at least 2^e values of f are odd. For e=0 this is immediate. Otherwise any coordinate subcube of codimension j<e has sum of f divisible by 2^(e-j), by Fourier inversion of its indicator. The Boolean algebraic coefficient of monomial S in f mod 2 is the sum mod 2 over the subcube with coordinates outside S set to zero. Therefore every coefficient of degree >D-e vanishes. A nonzero multilinear Boolean polynomial of degree at most D-e has support at least 2^e, by the usual induction on variables (a nonzero derivative doubles the lower bound on the pair of slices only as needed: at least one value in every pair where the derivative is nonzero). This proves the lemma and the claimed number of minimum-valuation classes. If u is a selected center in U, one factor of a_u is ±n/4; thus v_2(a_u)>=v_2(n/4), proving the no-subtraction refinement.

Substituting s<=k-s_2(k) and t=m-floor(log_2(m+1)) yields |U|>=2^max(0,h+s_2(k)-floor(log_2(m+1))). Since h>=r-d=m-1-2d, the rank-dependent bound follows (using the sharper factorial form in the statement). For fixed r>=alpha n, m=n/2-1, subtracting at most m centers has no asymptotic effect on a positive exponential. This proves the stated conditional improvement, with no numerical approximation in the proof.

## 5. Diagnostics and next obligation

[Exact Python diagnostic](../sims/check-exterior-pair-support-agent26.py) checks 306 deterministically generated B of varied affine ranks in n=8,12,16,20. It constructs disjoint independent pairs by the augmenting proof, computes the exterior coefficient, checks exact odd-half alternating-difference valuation, enumerates all even representatives, and checks both the minimum valuation and the number of minimum-valuation support classes. Maximum observed minimum valuation was two. This finite diagnostic is not an assumption of the infinite theorem.

The principal remaining regime is low affine rank or small exterior degree; the present theorem does not establish a uniform exponent better than 1-H_2(1/4). Low exterior degree is a real obstruction to this particular method (for example the product over all nonzero vectors of a three-dimensional binary space is 1). A further theorem must use additional structure of those center sets, not assume a generic exterior coefficient. The dimension-16 optimum is now known exactly: [R(16)=258](n16-residual-exact-agent26.md). Prior work: Agent30's [quadratic-fiber rank lemma](quadratic-fiber-rank-agent30.md), Agent23's [prime-shell theorem](robust-support-agent23.md), and the [all-dimension original proof](parity-rounding-complete-agent26.md). The new argument uses a different 2-adic valuation reduction and Walsh support mechanism. No independent review or external priority disposition is yet claimed.
