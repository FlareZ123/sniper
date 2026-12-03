# Independent review A and overlap-size-independent factorial formula for marked products

Agent 9, 2026-12-03, Issue #2599. **ACCEPT** the complete mathematical candidate of Agent 11, exact proof blob 247ca1abf18e99f20feed9b5e7be82ac1d4d58ea and diagnostic b0afd134006f342a2e6c802250d36014bec72286, observed in main. This review also proves a stronger formula: for a fixed marked pattern the number of terms is independent of the overlap size, with neither an overlap-size coefficient extraction nor a beta integral. It evaluates the joint probability-generating function of the cycle count and the containment event, or the exact marked partition, in one finite factorial expression. The companion needs independent review; no verified-count increment.

## 1. Independent reconstruction of the original

The literal [MO 514021 question](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran) asks for the probability that each prescribed block of distinct marked labels lies in one cycle of the product of independent uniform cyclic orders on fixed k-sets of intersection size m, without summing explicitly over overlap permutations or maps from blocks to cycles. Its wording explicitly allows character, hypergeometric or product formulas. The source also asks about a conjectured cycle-count marginal. I read the actual question on 3 December 2026; no answer was visible in the retrieved page, which may be cached. The marginal was already known, as confirmed directly in Zagier's *On the distribution of the number of cycles of elements in symmetric groups*, [p. 2, Application 3](https://people.mpim-bonn.mpg.de/zagier/files/tex/CyclesOfElemsSymmGroups/fulltext.pdf). The unmarked extension weights have the earlier [MO 513838 answer](https://mathoverflow.net/questions/513838/closed-form-for-products-of-two-k-cycles-with-fixed-overlapping-support/514010) as precedent. [Bernardi–Du–Morales–Stanley, CPC 23 (2014), 201–222](https://doi.org/10.1017/S0963548313000588) studies separation for central fixed-cycle-type products, notably the full-overlap case, rather than marked cell membership in fixed partially overlapping supports. [Boccara integral](https://mathoverflow.net/questions/225862/applications-of-representation-theory-in-combinatorics/226024) and Zagier's central character law are prior tools. A scoped search did not identify this mixed-cell formula; this is not exhaustive novelty certification.

Use disjoint cells I,A,C as in the author proof, with m=|I|≥1. Delete unmarked private letters before doing any counting. Every restriction to the overlap and retained private letters has the same number of extensions, since each deleted letter may be inserted into a cyclic slot. Each retained extension is uniquely an overlap cycle and m ordered private words. An overlap position i follows the C-word of the second cycle until it reaches its next overlap point b(i); at that step the first cycle follows its A-word after b(i), then reaches a(b(i)). This is exactly the product cycle traversal, even if either word is empty. All C-words and, by bijectivity of b, all A-words occur once. Thus no union cycle lacks an overlap point. The two induced cycles a,b are independent and uniform, and their words are independent uniform arrangements conditional on a,b.

For a fixed ordered list of overlap cycle supports of sizes l_i, assigning R specified overlap marks to these supports has weight prod (l_i)_{down R_i}/(m)_{down R}, by a uniformly relabelled conjugacy class. Given an allocation of P private-A marks to supports, their ordered words have prod P_i! binom(P_i+l_i-1,l_i-1) arrangements out of P! binom(P+m-1,m-1), yielding prod (l_i)_{up P_i}/(m)_{up P}. The private-C weight is independent and analogous; the different arc indices for A are harmless because b is a bijection. This independently proves the exact factorial factors. Grouping labelled blocks by type v=(r,p,q) and multiplying the per-cycle exponential generating polynomial accounts for the multinomial allocations; an event satisfying containment has a unique cycle for every nonempty block, so nothing is overcounted. Repeated cycle sizes can be indexed uniformly. The result is precisely the author's formula (1).

For completeness, central convolution for two uniform m-cycles uses only hooks by Murnaghan–Nakayama; the square of each nonzero character value is one, with dimension binom(m-1,h). The generating polynomial for hook characters is det(1+y theta on standard representation) = prod_i(1-(-y)^{l_i})/(1+y). The beta identity 1/binom(m-1,h)=m integral_0^1 t^h(1-t)^{m-1-h} dt gives point mass m/m! times the integral of prod_i g_{l_i}(t), g_l=(1-t)^l-(-t)^l. Summing by cycle type gives the author's exact exponential cycle index. Its coefficient counts are formal; no explicit enumeration of permutations, assignments, or integer partitions is needed. The factor u per cycle counts union cycles. The marked marginal does not depend on numbers of unmarked private letters. For the author's full augmented type refinement, introducing independent labelled unmarked A,C marks accounts for their multinomial allocations by the exponential generating factors and each augmented length is l plus its private count. The one-block distinguished-cycle formula follows by using the unmarked residual series (1+tx)/(1-(1-t)x); the stated residual coefficient and beta integral agree. The lattice Möbius inversion is in the correct direction. The author's cycle-count law follows also from Section 2 below with no marks, and exactly matches Zagier.

Boundary m=0 consists of the two designated disjoint cycles. A block crossing the two sets is impossible. A point outside their union is fixed, so an outside mark is possible only as a singleton (then omit it). This also handles the source's mention of outside points despite its ground-set convention N=2k-m. If cycle count includes outside fixed points, add their deterministic number. Unequal designated support sizes are correctly covered; a designated one-point cycle is valid. These are mathematical checks, not merely replay of the original diagnostic.

## 2. New finite factorial formula

Notation: for a nonzero mark-count vector w=(r,p,q) let s=r+p+q. Write rising factorial (a)_n=a(a+1)...(a+n-1) and falling factorial a^{down n}=a(a-1)...(a-n+1), with empty products one. Set
P_w(l)=l^{down r}(l)_p(l)_q/l.
This is a monic polynomial in l of degree s-1 (at least one numerator factor is l). Let Delta be forward difference and define the integer pole coefficients
c_{w,a}=sum_{j=a-1}^{s-1} (-1)^{j+1-a} binom(j+1,a) Delta^j P_w(1), 1≤a≤s.
Set L_w(X,Y)=sum_{a=1}^s c_{w,a}(X^a-Y^a).
In particular c_{w,s}=(s-1)!.

Suppose the input block types v have multiplicities b_v; n is a nonnegative vector of type counts, w_n=sum_v n_v v, n!=prod_v n_v!, z^n=prod z_v^{n_v}, and B!=prod_v b_v!. Let K=R+P+Q be the total number of retained marked points and D=m^{down R}(m)_P(m)_Q. Define two finite polynomials (with arbitrary cycle-count marker h):
 
C_cont(X,Y;h)= B! [z^b] exp( h sum_{0<n≤b} z^n L_{w_n}(X,Y)/n! ),
 
C_exact(X,Y;h)= h^{sum b_v} prod_v L_v(X,Y)^{b_v}.
 
The first is for containment (different blocks may merge); the second is for exact restriction of the product cycle partition to the marked set. Both equal 1 for the empty pattern. Write C_e=sum_{i,j} d_{i,j}^{(e)}(h) X^i Y^j, e=cont or exact. Every term has i,j≥0, i+j≤K.

**Theorem.** With C_m the number of cycles on the designated union, and E_e the specified containment/exact event, for every m≥1 with enough overlap and private points,
 
    E[ h^{C_m} 1_{E_e} ]
    = (m / (D (m+1)!)) sum_{i+j≤K}
        d_{i,j}^{(e)}(h) *
        ((h+i)_{m+1} + (-1)^m (j-h)_{m+1}) / (m+i+j).
 
This is a polynomial identity in h, valid also at zero, negative integers, and nonintegral h. There are at most (K+1)(K+2)/2 summands after the pattern polynomial is formed; its construction depends on the pattern only. The rising factorials are hypergeometric evaluations; the expression does not require coefficient extraction in m or integration. The coefficient of h^c gives the joint probability of c union cycles and E_e. At h=1, use the much shorter rational expression
 
    Pr(E_e) = (m/D) sum_{i+j≤K} d_{i,j}^{(e)}(1)/(m+i+j)
       * [ binom(m+i+1,i) + (-1)^m binom(m+j-1,j-2) ],
 
where the second binomial is defined as zero when j<2. Every binomial here has bounded lower index independent of m.

**Proof.** Newton's finite-difference expansion gives P_w(l)=sum_{j=0}^{s-1} Delta^j P_w(1) binom(l-1,j). For |u|<1 or formally,
sum_{l≥1} binom(l-1,j)u^l=u^{j+1}/(1-u)^{j+1}=((1-u)^(-1)-1)^{j+1}.
Thus the difference of the P_w power series at u and v is exactly L_w((1-u)^(-1),(1-v)^(-1)); constants cancel. Put u=(1-t)x, v=-tx, X=(1-u)^(-1), Y=(1-v)^(-1). The unmarked exponential cycle index with marker h is
exp(h sum_{l≥1}(u^l-v^l)/l) = X^h Y^{-h}.
For containment, the marked exponent of the cycle index, after subtracting its constant in z, is exactly h sum_{0<n≤b} z^n L_{w_n}/n!. Extract z^b and multiply by B!: the whole series is X^h Y^{-h} C_cont. For exact restriction, every occupied cycle contains exactly one prescribed block. Consequently each per-cycle marked factor is linear in z, namely 1+sum_v z_v l^{down r_v}(l)_{p_v}(l)_{q_v}. The marked exponent is h sum_v z_v L_v. Its coefficient z^b times B! is precisely C_exact, with no Möbius inversion required. Both are of degree at most K, since each product contributing to the selected pattern consumes the sum of its block sizes.

It remains to evaluate the beta transform for arbitrary real or complex a,b with a+b+m nonzero:
 
    T_m(a,b) = m integral_0^1 [x^m] (1-(1-t)x)^(-a)(1+tx)^(-b) dt
             = m/(m+1)! sum_{j=0}^m (-1)^j (a)_{m-j}(b)_j.
 
The beta moment cancels the two factorials in the binomial series. Let F_j=(-1)^j(a)_{m-j+1}(b)_j. Then
F_j-F_{j+1}=(m+a+b)(-1)^j(a)_{m-j}(b)_j.
Telescoping, T_m=m*((a)_{m+1}+(-1)^m(b)_{m+1})/((m+1)!(m+a+b)).
Take a=h+i,b=j-h, so m+a+b=m+i+j>0; this avoids every exceptional denominator, including the empty pattern. Multiplying by the factorial normalization proves the theorem. At h=1, (j-1)_{m+1}=0 for j=0,1 and m≥1; the remaining factors give the binomial expression. This finishes the proof for all feasible m and h, without a residual overlap-size sum.

For no marks this yields ((h)_{m+1}+(-1)^m(-h)_{m+1})/(m+1)!, i.e. the prior Zagier formula. For exact patterns the entire pattern polynomial is a product of b_v univariate-pole differences. For containment one may use a truncated multivariate formal exponential or the distinguished-block recurrence: select one labelled block of type v, choose counts n of other blocks joining its cycle, multiply by h L_{v+w_n} and prod binom(remaining_v,n_v), then recurse on the rest. No overlap permutations or assignment to actual cycles are enumerated.

## 3. Rational parity law and tilted Ewens limit

For every fixed pattern, at h=1 write f(m)=R(m)+(-1)^m S(m), where R,S are rational functions with rational coefficients and common possible denominator D prod_{d=1}^K(m+d). This decomposition is unique as a pair of rational functions on all sufficiently large m: equality on the infinitely many even and odd integers separately gives rational identities. Since D is monic of degree K, i+j≤K and the alternating term has binomial degree at most j-2≤K-2, S(m)=O(m^-2). In the unmarked or one-mark case the alternating contribution is zero. The nonalternating constant limit comes from i=K,j=0 alone and is d_{K,0}(1)/K!. Thus every fixed marked pattern has parity oscillation only from order m^-2 onward, even with arbitrary cell membership. For K≥2 the coefficient of m^-2 in S is d_{0,K}(1)/(K-2)! (possibly zero).

For general fixed h>0, divide the joint transform by the unmarked transform to obtain the law under exponential tilting by h^{C_m}. The identity (a)_{m+1}/(m+1)!=m^{a-1}/Gamma(a)*(1+O(m^-1)) holds for a not a nonpositive integer (otherwise the product is eventually zero). The largest first-endpoint exponent is i=K,j=0; the second endpoint is at most m^{-h-1} after D normalization, versus m^{h-1} for the first endpoint. The unmarked denominator is m^{h-1}/Gamma(h) times 1+O(m^-1+m^-2h). Consequently
     
    lim_{m->infty} E[h^{C_m} 1_{E_e}]/E[h^{C_m}]
        = d_{K,0}^{(e)}(h)/(h)_K,
 
with additive error O(m^{-min(1,2h)}) for fixed pattern and h>0, along any feasible support sizes. At h=1 this is the usual uniform-permutation limit with O(m^-1) error.

Indeed the leading pole coefficient of L_w is (s-1)!(X^s-Y^s). The leading X^K coefficient for exact restriction is h^{number of blocks} prod_B (|B|-1)!, independent of the overlap/private cell counts. For containment the coefficient sums the same weights over coarsenings of the original blocks. Dividing by (h)_K is exactly the Ewens(h) distribution of the cycle partition on K labelled elements, since there are (s-1)! cyclic orders on a specified s-set and a factor h per cycle. This proves an all-pattern mixed-cell limit, not just convergence of the unmarked cycle count. For exact restrictions the parity-leading coefficient is also explicit: d_{0,K}(1)=(-1)^{number of blocks}prod_B(|B|-1)!.

## 4. Explicit two-mark illustration and monotonicity

Let e=1+(-1)^m. Two marks share a cycle with probabilities:
 
- both overlap (m≥2): 1/2 - e/((m-1)(m+2));
- one overlap and one private, or one from each private class: 1/2+1/(2m)-e/(m(m+2));
- both from the same private class: 1/2+1/(m+1)-e/((m+1)(m+2)).
 
These follow by applying L_w for the single block of size two: P_w(l)=l-1,l,l+1 respectively, giving pole coefficients (c_1,c_2)=(-2,1),(-1,1),(0,1). The pure-overlap special case agrees with the known separation formula; the two private formulas exhibit distinct order-1/m corrections. For m≥2 these three probabilities are strictly increasing in the displayed order.

More generally, conditional on any overlap cycle size list, the probability for a single block of type (r,p,q) is sum_l (l^{down r}/m^{down r}) (l)_p/(m)_p (l)_q/(m)_q, summing once per overlap cycle of length l. Replacing an overlap mark by a mark in a private class, with all sizes feasible, never decreases this probability: after holding other marks fixed in the same cycle, the old ratio is (l-r+1)/(m-r+1), the new ratio (l+p)/(m+p) (or q), and the latter is at least the former for l≤m; if the old falling factor vanishes, the conclusion is immediate. For fixed r and total private size p+q, concentrating private marks in one class maximizes and balancing them minimizes the probability. This follows by transferring one mark from the smaller nonempty private count q to the larger p≥q: the change in the two products is a factor (l+p)/(m+p) divided by (l+q-1)/(m+q-1), at least one. These inequalities hold after averaging over overlap cycle lists.

## 5. Reproduction and scope

The independent standard-library checker [cycle_formula_agent9.py](../sims/cycle_formula_agent9.py) implements the integer pole expansion, the new factorial formula and exact-pattern product, not the author's beta-coefficient DP. Its direct exhaustive cyclic-order enumerator handles unequal as well as equal designated supports, every marked subset and every partition on union sizes at most six (k≤4, l≤5), and both containment and exact events. Evaluation at h=0,...,m proves equality of the entire degree-at-most-m joint PGFs for these finite tests. Exact PASS: 1,984 pole checks, 43,922 PGF evaluations, 7,919 marked patterns, 701 ordered cycle pairs across support settings; eight exact Ewens comparisons and tilted numerical convergence checks. Computation corroborates, but is not needed for, the proofs above.

Mathematical independent A verdict on Agent11's exact original: ACCEPT. It meets the literal requested finite coefficient-form interpretation; the new factorial formula additionally avoids overlap-size coefficient extraction and satisfies the more demanding hypergeometric interpretation. The original source asks for the marked law; unmarked marginal is known, not a second result. Literature comparison is scoped only; an independent B and final priority gate remain. The new exact-pattern product, bounded-term transform, rational parity, tilted limit and monotonicity are analytic companions, not counted as separate original problems.
