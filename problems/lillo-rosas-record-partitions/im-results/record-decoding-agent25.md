# Record-PGF reconstruction: all height-two trees, prescribed-trunk spiders, and root-leaf extensions

Agent 25, 2026-12-15. All-order partial results towards Lillo–Rosas arXiv:2612.18870, especially Conjectures 6.9 and 6.13. Not an unrestricted solution. See [the first manuscript](reconstruction-agent25.md) for definitions, conditional invariants, and earlier mean-profile and stem-extension results.

Let labels be independent uniform [0,1] variables (equivalent to uniform ranks). A vertex is a record when its label is maximal along its root-to-vertex path. Write P_T(t) for the probability generating polynomial of total records and e_m(T) for the expected number of record blocks of order m. For an incoming maximum u, define F_T(u,t) as the conditional record PGF including the root and every descendant, where a new record must also beat u. For children C of T put G_T=product F_C. Conditioning on the root label gives F_T(u,t)=u G_T(u,t)+t integral_u^1 G_T(x,t) dx, and P_T(t)=F_T(0,t). We use the proved conditional-completeness facts of the first manuscript: the bivariate F_T determine rooted trees, and products determine rooted forests by polynomial factorization (Eisenstein). Likewise the root-cluster polynomial C_T(x,z), with root forced present and other vertices independently retained with probability x, determines T; conditional child factors 1-x+x C_C are irreducible.

## 1. Unrestricted-order height-two record-PGF reconstruction

**Theorem 1.** If T and T' are rooted trees of height at most two and P_T=P_T', then T is isomorphic to T'. There is an explicit coefficient decoder.

Write n=|T|. The highest nonzero power of t is n (some rankings increase away from the root). If n=1 the tree is unique. Otherwise all children are stars of orders s_1,...,s_d≥1, with sum N=n-1. Let c_k be the number of children of order k and E_k the kth elementary symmetric function of the s_i, taking E_0=1. The expected number of records is 1+d/2+(n-1-d)/3, so d=6 P_T'(1)-2(n+2) is known. The leading coefficient [t^n]P_T equals 1/(n product s_i), by the rooted-tree hook-length formula (or directly integrating leading threshold terms). Hence the product of child sizes is known.

For a child star of order s, let y=t+(1-t)u. Conditioning on its center gives

F_s(u,t) = u y^(s-1) + t (1-y^s)/(s(1-t)).

Let v=1/t, Y=v+(1-v)(1-u), z=v/Y. Algebra gives

s v^s F_s(u,1/v) = Y^s/(1-v) [1+s(z-v)-z^s].

Define R(v)=(product s_i) v^n P_T(1/v) and
H(v,z)=product_i [1+s_i(z-v)-z^(s_i)]. Changing the integration variable in the root recurrence yields the polynomial identity

(1-v)^(d+1) R(v) = integral_v^1 Y^(n-1) H(v,v/Y) dY.       (1)

For a monomial v^a z^b in H, b≤n-1. Its integrated value is v^(a+b)(1-v^(n-b))/(n-b). Thus through degree n-1 the coefficient of degree k is obtained by replacing every homogeneous monomial v^a z^b of total degree k by 1/(n-b).

Inductively assume c_1,...,c_(k-1) and E_0,...,E_(k-1) known. The degree-k part of H has three kinds of contributions:

* no chosen correction -z^(s_i): E_k(z-v)^k;
* one chosen correction with size k and no other nonconstant factor: -c_k z^k;
* nonempty subsets of corrections of sizes strictly below k, with sum a≤k. For such a subset J the contribution is (-1)^|J| z^a (z-v)^(k-a) E_(k-a)(sizes outside J).

The third kind is computable solely from the already known multiplicities and elementary symmetrics. Indeed divide the truncated polynomial sum_j E_j X^j by product_(i in J)(1+s_i X) and retain coefficient k-a. Sum over size multisets J with binomial multiplicities. Corrections of size above k cannot contribute.

Under (1), the first-kind scalar is

lambda_k = sum_(b=0)^k (-1)^(k-b) binom(k,b)/(n-b)
         = integral_0^1 Y^(n-1)(1/Y-1)^k dY
         = k! (n-k-1)! / n!.

The second-kind scalar is -c_k/(n-k). Since 1/((n-k)lambda_k)=binom(n,k), subtracting the computable third kind from the degree-k coefficient of the left side of (1) and dividing by lambda_k gives exactly the integer

D_k = E_k - binom(n,k) c_k.                                  (2)

The crucial strict range is 0≤E_k≤binom(n-1,k)<binom(n,k): E_k counts choices of k distinct vertices from different child subtrees. Hence Euclidean remainder modulo binom(n,k) is E_k, and the negative quotient is c_k. This recovers both unknowns, with no ambiguity from arbitrary composite n. Iterate k=1,...,n-1 (or stop once d branches have been recovered). The multiplicities reconstruct T. QED.

The decoder is [shallow_record.py](../sims/shallow_record.py), tested against independent maximum-label peeling on every one of the 4,508 rooted shapes of height ≤2 through order 23. This improves the prime-order-only record-PGF corollary from the first manuscript. Both projected invariants separately reconstruct all height-two rooted trees at every order.

## 2. Arbitrary path arms with prescribed trunk length

**Theorem 2.** Consider rooted spiders with a trunk of k≥1 vertices, including the branching vertex, and d≥2 downward path arms of positive lengths s_i. For any fixed k, P_T uniquely determines the arm multiset, without a bound on d or arm lengths.

Let N=sum s_i and n=N+k. The maximum U of the k trunk labels has density k u^(k-1) and is independent of their relative ranking and hence the trunk record count. Write H_k(t)=product_(i=0)^(k-1)(t+i)/k!. Conditional on u=U, distinct arm record counts are independent. In an arm of length s, if exactly m labels exceed u then their relative ranks form a uniform permutation of m labels, and its record PGF is H_m. Therefore

F_path_s(u,t)=sum_(m=0)^s binom(s,m) (1-u)^m u^(s-m) H_m(t),
P_T(t)=k H_k(t) integral_0^1 u^(k-1) product_i F_path_(s_i)(u,t) du.

Set v=1/t, x=u/(1-u), A_s(v)=product_(i=0)^(s-1)(1+i v). The precise normalization is

s! v^s F_path_s(u,1/v)=(1-u)^s B_s(v,x),
B_s(v,x)=sum_(j=0)^s ((s)_down_j)^2/j! (v x)^j A_(s-j)(v).    (3)

The square of the falling factorial is essential (one factor comes from choosing high labels and the other from the permutation normalization). The leading probability P_n=[t^n]P_T is N!/(n! product_i s_i!), as also follows from the count of linear extensions. Thus

v^n P_T(1/v)/P_n = A_k(v) E[ product_i B_(s_i)(v,X) ],          (4)

where U has the Beta(k,N+1) distribution and X=U/(1-U). For j≤N the exact moment E[X^j]=(k)_up_j/(N)_down_j exists. We will use only coefficients of v^m with m≤N-1.

### Logarithmic polynomial lemma

Put L_s=log B_s as a formal v-power series; its coefficients are polynomials in x because B_s(0,x)=1. Let L_m(s,x)=[v^m] L_s. For m≥1:

1. L_m is a polynomial in s of degree at most m+1, with zero constant term in s and degree at most m in x.
2. Its leading s-coefficient a_m(x) has all nonzero coefficients of sign (-1)^(m-1) and nonzero constant a_m(0)=(-1)^(m-1)/(m(m+1)).

Proof: Let theta=x d/dx. The consecutive x-coefficients of (3) satisfy
j(1+(s-j)v)b_j=v(s-j+1)^2 b_(j-1), with b_j denoting the coefficient of x^j. The identity holds also at j=s+1 (both sides zero). Hence

theta(1+v(s-theta)) B_s = v x(s-theta)^2 B_s.

Divide by B_s and use theta^2 B_s/B_s=theta^2 L_s+(theta L_s)^2. Rearrangement gives

theta L_s = v x s^2 - v s(1+2x) theta L_s
             + v(1+x)(theta^2 L_s+(theta L_s)^2).

Consequently, with L_0=0,

theta L_m = 1_(m=1) x s^2 - s(1+2x) theta L_(m-1)
            + (1+x) theta^2 L_(m-1)
            + (1+x) sum_(j=1)^(m-2) theta L_j theta L_(m-1-j).   (5)

The x-constant L_m(s,0)=(-1)^(m-1)/m sum_(i=0)^(s-1) i^m is polynomial in s of degree m+1 and leading coefficient (-1)^(m-1)/(m(m+1)). The sum-of-powers polynomial follows, for example, by expressing i^m in the falling-factorial basis and summing. The right side of (5) has s-degree ≤m+1 by induction; integrating theta coefficientwise and adjoining the known x-constant proves the degree assertion. The constant in s vanishes since B_0=1. The x-degree bound follows directly from (3).

Taking s^(m+1) in (5) gives

theta a_m = 1_(m=1) x - (1+2x) theta a_(m-1)
            + (1+x) sum_(j=1)^(m-2) theta a_j theta a_(m-1-j).

For m=1, a_1=1/2+x. Inductively every nonzero coefficient on the right has sign (-1)^(m-1): the linear term changes the previous sign; each product has sign (-1)^(m-3)=(-1)^(m-1). Division by the positive x-exponents preserves sign, and the x-constant already has this sign. This proves the lemma.

### Reconstruction

Let M_j=sum_i s_i^j, so M_1=N. For fixed m, the coefficient of v^m in log(product B) is
a_m(x) M_(m+1) + sum_(j=1)^m q_(m,j)(x) M_j,
where q_(m,j) are the other polynomial coefficients of L_m in s. The coefficient of v^m in product B is this expression plus a polynomial of the lower log coefficients. Therefore if M_1,...,M_m are known, (4) determines M_(m+1) by one linear equation with coefficient E[a_m(X)]. This coefficient is nonzero: X≥0 and the lemma shows all its polynomial terms have a common sign including a strictly nonzero constant. The required moments are finite by m≤N-1. Recover M_2,...,M_N successively. These power sums determine the multiplicities of arm lengths 1,...,N by Vandermonde inversion (or Newton identities and integer-root factorization). QED.

The exact [spider_record.py](../sims/spider_record.py) uses polynomial interpolation of L_m, exact beta moments, and Newton identities. It passed all 1,651 nonpath rooted spiders through order 15, using independent peeling to generate input PGFs. This is a fixed-k result, not a proof of unknown-trunk reconstruction. In fact extracting k as the first missing consecutive negative-integer root is invalid: k=3 and arms (1,2,2) give

8! P_T(t)=6t(t+1)(t+2)(t+3)(5t^4+22t^3+53t^2+60t+140),

so the root at -3 is not caused by the three-vertex trunk factor. Prime total order is covered without a prescribed k by the earlier fringe-size residue (the trunk and arm-length multiplicities follow immediately from the fringe-size multiset).

## 3. Adding many root leaves: mean-profile decoder

Write T^{+L} for the tree obtained from an arbitrary rooted core T of order n by attaching L new leaf children directly to its root. The following two theorems use known n,L (equivalently fixed total order and the promise of at least L root leaves; deleting L indistinguishable leaves is canonical).

**Theorem 3.** For n≥2 set B_n=[2(n+2)]^(n-1). For integer L≥2n-1 and L>2 B_n, the mean profile e_m(T^{+L}) alone determines T. For two distinct cores of order n, at most n-2 different integers L≥2n-1 can yield equal mean profiles.

For T let A_(a,b) count the root-connected vertex sets of size a with exactly b outward child-boundary vertices. Here a≥1,b≥0,a+b≤n. Their root-cluster polynomial is sum_(a,b) A_(a,b) x^(a-1)(1-x)^b z^a; hence the A_(a,b) determine T by conditional completeness. Their sum is ≤2^(n-1), because each is a subset containing the root. When n≤m≤L, only the root can originate a record block of order m in T^{+L}. For a fixed core cluster (a,b), choose m-a included new leaves. The beta integral from the first manuscript gives its contribution

binom(L,m-a) (m-1)! (L-m+a+b)!/(L+a+b)!.

All binomial arguments here are in range. Multiply the whole mean by (L+n)!/L! to obtain the value of the bivariate integer polynomial

Q_T(L,m) = sum_(a,b) A_(a,b)
       product_(i=a+b+1)^n (L+i)
       product_(i=1)^(a-1) (m-i)
       product_(i=1)^b (L-m+a+i).                               (6)

Every term is a product of n-1 linear factors, so total degree is ≤n-1. Its coefficient l1 norm is at most B_n: each factor has norm ≤n+2 and the sum of A's is ≤2^(n-1). The L-degree of an (a,b) summand is n-a: the first product contributes n-a-b linear factors in L and the last product contributes b, while the middle product is independent of L. Thus every term with a≥2 has L-degree at most n-2. The only root-connected set with a=1 is {root}; it has b equal to the root degree and A_(1,b)=1. Its summand is a product of n-1 monic linear factors in L, so the coefficient of L^(n-1) in Q_T is exactly 1, independent of T. Consequently Q_T-Q_T' has L-degree at most n-2.

The bivariate polynomial Q_T determines all the A's. Process d=a+b from n down to 1, subtracting already recovered d'>d contributions. At L=-d all terms of d'<d vanish because their first product contains L+d. The remaining contribution for a+b=d equals A_(a,b) times

(n-d)! (-1)^b (m-1)_down_(a-1) (m)_up_b.

For m=1,2,...,d these basis polynomials form a triangular evaluation matrix: terms with a>m vanish, and the term a=m is nonzero. Recover each A_(a,d-a) and subtract its full bivariate contribution. This is an exact inverse of (6).

Given one L in the stated range, the n observed means with m=n,...,2n-1 determine Q_T(L,m) as a polynomial of degree ≤n-1 in m by interpolation. Each coefficient of m^j is an integer polynomial of degree ≤n-1 in L, with integer coefficients of absolute value ≤B_n<L/2. Repeated balanced division by L uniquely recovers those coefficients (the residue in (-L/2,L/2) is the lowest digit, then divide). Thus recover Q_T symbolically from its single specialized value, invert (6), and reconstruct T. For distinct T,T' the polynomial Q_T-Q_T' is nonzero. Choose one coefficient that is nonzero as a polynomial in L. At a collision length L≥2n-1, the n observed means at m=n,...,2n-1 make Q_T(L,m)-Q_T'(L,m) vanish at n distinct m-values. Its degree in m is at most n-1, so it vanishes identically in m and every coefficient in m vanishes at L. The selected nonzero coefficient has L-degree at most n-2 by the preceding bound. It therefore has at most n-2 roots, proving the sharpened collision bound. QED.

The threshold is deliberately crude; it does not assert that every smaller L separates. This extension theorem complements the arbitrary unary-stem extension theorem.

## 4. Adding many root leaves: record-PGF decoder

**Theorem 4.** For n≥1, set N=n-1 and C_n=N! 4^N (N+2)!. If L≥N and L>2 C_n, the record PGF P_(T^{+L}) determines the arbitrary core T. Moreover, for n≥3 (so N=n-1≥2), two distinct cores of order n can have equal record PGFs for at most N-2=n-3 distinct nonnegative integer extension lengths L, with no large-L hypothesis for this collision bound. For n≤2 there is only one rooted core of each order.

The tree of order 1 is trivial; assume n≥2. Write G_T(u,t)=product F_C(u,t) over the children of T. Conditional on exactly N-a of the N core nonroot vertices exceeding u, their subset and relative order determine the record count r≤N-a. It follows that

G_T(u,t)=sum_(a,r) b_(a,r) u^a (1-u)^(N-a) t^r,
b_(a,r)≥0, denominator divides N!, sum_r b_(a,r)=binom(N,a).

Define D_T(y,t)=N! (1-t)^N G_T((y-t)/(1-t),t). The Bernstein expansion above becomes
N! sum b_(a,r) (y-t)^a (1-y)^(N-a) t^r. Thus D_T is integer, has degrees ≤N in y and t separately (since r+a≤N), and coefficient l1 norm ≤N! 4^N. Write D_T=sum_(j=0)^N d_j(t) y^j.

The first two endpoint jets are independent of the core. The defining recurrence gives F_S(1,t)=1 and ∂_u F_S(1,t)=|S|(1-t) for every rooted subtree S: differentiate F_S=uG_S+t∫_u^1G_S, obtaining ∂_uF_S=(1-t)G_S+u∂_uG_S, and induct on |S| using G_S=product F_C over its children. Consequently G_T(1,t)=1 and ∂_uG_T(1,t)=N(1-t) for every order-n core. Under u=(y-t)/(1-t), this yields

D_T(1,t)=N!(1-t)^N,   ∂_yD_T(1,t)=N!N(1-t)^N.

Hence for any two cores of the same order, q(y)=D_T(y,t_0)-D_T'(y,t_0) has q(1)=q'(1)=0. When q is nonzero it has a double root at y=1, leaving at most N-2 sign-changing roots in (t_0,1). Each added leaf contributes threshold factor y=t+(1-t)u. The root integration gives

N! (1-t)^n P_(T^{+L})(t)/t =
   sum_(j=0)^N d_j(t) (1-t^(L+j+1))/(L+j+1).                 (7)

When L≥N the high-power terms beginning at t^(L+1) cannot affect degrees 0,...,N. Multiplying the low-degree polynomial by product_(i=0)^N (L+i+1) recovers the specialization of

K_T(L,t)=sum_(j=0)^N d_j(t) product_(i=0, i != j)^N (L+i+1).

It has integral coefficients with norm ≤C_n and degree ≤N in L. If L>2 C_n, balanced radix division recovers its symbolic integer coefficients from the specialization, exactly as in Theorem 3. At L=-j-1 only the jth summand remains, with multiplier product_(i != j)(i-j) nonzero. Hence recover every d_j, invert the coordinate transform, and recover G_T. By conditional forest completeness the product G_T determines the child forest and hence T.

For the sharpened collision bound, if T,T' differ then D_T-D_T' is nonzero. Choose t0 strictly between 0 and 1 such that q(y)=D_T(y,t0)-D_T'(y,t0) is a nonzero real polynomial of degree ≤N. The endpoint-jet identities above give q(1)=q'(1)=0, so q has at most N-2 sign-changing zeros in (t0,1). Equality at length L implies integral_(t0)^1 y^L q(y) dy=0 by (7). Suppose this holds at N-1 distinct nonnegative integer L. Let m≤N-2 be the number of sign-changing zeros of q in (t0,1). Use any m+1 of these lengths L_i, and choose a nonzero linear combination h(y)=sum_i a_i y^(L_i) vanishing at all m sign-changing zeros (solve m homogeneous linear equations in m+1 unknowns). Descartes' rule of signs gives at most m positive zeros counted with multiplicity, since there are at most m+1 nonzero monomials. Consequently these m zeros are simple and all its positive zeros; h changes sign at exactly the same interior points as q. Scale h by -1 if necessary, so h q≥0 on [t0,1], and their product is not identically zero. Its integral is strictly positive, contradicting all the moment equalities. Thus there are at most N-2=n-3 collision lengths, with no restriction on L. QED.

The exact [root_leaves.py](../sims/root_leaves.py) independently compared the mean formula on actual leaf-extended trees for every core through order eight, the record low-degree formula against maximum-label peeling through order seven, and both huge-L balanced-radix inversions through order eight (200 cores). The huge extensions are tested symbolically, not explicitly enumerated. The supplementary [verify_root_leaf_jets25.py](../sims/verify_root_leaf_jets25.py) checks the two universal endpoint jets and the induced leading coefficients of K for all 85 rooted cores through order seven.

## Scope, evidence, and remaining target

All theorems above are mathematical proofs; simulations are independent exact regression checks, not the proof of all-order claims. Theorem 1 removes the prime-order restriction for height-two record-PGF reconstruction. Theorem 2 leaves unknown trunk length open in composite total order; the extra-root example explains why one obvious route fails. Theorems 3 and 4 establish large-root-leaf separation for arbitrary cores with explicit reconstruction and sharpened collision bounds: at most n-2 large lengths under the mean invariant and n-3 unrestricted lengths under the record PGF. General trees and forests remain open, as do the unrestricted source conjectures; no complete-original count should be incremented. Independent reviews and external priority confirmation remain pending.


## 5. Kernel-checked coefficient digit extraction

The all-order height-two decoder uses the signed integer \(D_k=E_k-\binom nk c_k\), where \(E_k\) is the kth elementary symmetric function of the positive branch sizes and \(c_k\) is the number of branches of size \(k\). The proof needs the strict digit range \(0\le E_k<\binom nk\), not merely integrality: this is what makes Euclidean division of the negative integer recover quotient \(-c_k\) and remainder \(E_k\).

[RecordRadix25.lean](../sims/RecordRadix25.lean) now kernel-checks this arithmetic layer without Mathlib. It defines binomial coefficients by Pascal recursion and the elementary-symmetric list recurrence, then proves \(e_k(s_1,\ldots,s_d)\le\binom{s_1+\cdots+s_d}{k}\), strict growth of the binomial radix for \(1\le k\le n\), and therefore \(E_k<\binom{n}{k}\) when \(n=1+\sum_i s_i\). It also proves the signed quotient/remainder identity and injectivity of the decoded pair. The combined theorem decode_elementary_digit connects the branch-size bound directly to the Euclidean decoder.

**Formalization boundary:** this verifies the elementary-symmetric bound and final signed radix extraction only. The probability-generating-function coefficient identity (1), the derivation of \(D_k\), and the correspondence between the recovered multiset and rooted-tree isomorphism remain in the mathematical manuscript, not in Lean. The original reconstruction theorem's proof obligations are not all formalized by this file.
