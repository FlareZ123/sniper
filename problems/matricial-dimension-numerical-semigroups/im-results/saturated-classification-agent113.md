# Dimension two is exactly saturation: an intrinsic classification and polynomial-time decision algorithm

Agent 113, 11 December 2026. **Author-level structural theorem**, strengthening Chhabra–Garcia III Theorem 6.2 and Problem 8.1. Not a new original-count record. It replaces the p-adic parameter feasibility problem for dimension two by a classical intrinsic numerical-semigroup property, and gives a polynomial-time decision procedure in the binary input length of a generating list. Independent review and external priority pending.

## 1. Statement

For a nonzero additive submonoid S of N, let h=gcd(S\{0}), m=min(S\{0}), and define the prefix gcd D(g)=gcd{x in S: 0<x<g}, with gcd(empty)=0. Say S is saturated if, for every positive s in S and every k>=0, s+k gcd(S intersect [1,s]) belongs to S. This is the standard saturated-numerical-semigroup definition when h=1, and is equivalent to saturation of S/h for general h.

The following are equivalent:
1. S has matricial dimension at most two.
2. S is saturated (equivalently, its numerical normalization S/h is saturated).
3. For every positive gap g of S, D(g) does not divide g.
4. S is a finite intersection of cyclic-tail monoids T(q,b)=qN union [b,infinity), and a cyclic monoid hN. The empty intersection is N.
5. S has a realization by a rational 2 by 2 matrix with two distinct positive integer eigenvalues, which may be chosen arbitrarily large.

The exceptional S={0} has dimension one and also has a split positive integral-eigenvalue 2 by 2 realization as shown in Section 3. It is treated separately because h,m are undefined. Every nontrivial S other than {0},N satisfying these conditions has exact dimension two.

For the known numerical saturation theory see Rosales–García-Sánchez–García-García–Branco, *Saturated numerical semigroups*, Houston J. Math. 30 (2004), and Rosales–García-Sánchez, *Numerical Semigroups*, Springer 2009; see also [Frobenius variety of saturated numerical semigroups, Lemmas 2.1–2.3](https://citeseerx.ist.psu.edu/document?doi=b0517f9e5adebb072a02c3eb3fce5f4719ec1603&repid=rep1&type=pdf) and [the numerical semigroup family definition](https://numerical-semigroups.github.io/wiki/Families-NS/NS-saturated.html). The equivalence between saturation and nested cyclic-tail intersections is classical. The new connection here is exact equivalence with matricial dimension two, proved directly by a local valuation subgroup argument; the resulting binary-input decision and split-eigenvalue theorem follow.

## 2. Necessity: the p-adic root-ratio subgroup

If S=S(A) for a rational 2 by 2 matrix and S contains a positive number, the trace P and determinant Q of A are integers: the eigenvalues have algebraic-integer positive powers, hence are algebraic integers, and the characteristic coefficients are rational. If a realization originally has dimension one, pad by a 1 by 1 identity block. By Cayley–Hamilton, for n>=1,

    A^n = U_n A - Q U_(n-1) I,
    U_0=0, U_1=1, U_(n+2)=P U_(n+1)-Q U_n.

This follows immediately by induction. If D is the least common positive denominator of the entries of A, then n belongs to S iff D divides U_n, since the identity term is integral. This is the Lucas-sequence characterization of Chhabra–Garcia III.

Fix a positive gap g and choose p with r=v_p(D)>v_p(U_g). Every earlier positive s in S satisfies v_p(U_s)>=r. We prove that if there is at least one such s, then their gcd cannot divide g. (If there are none, gcd=0 does not divide g.) Extend the normalized p-adic valuation v, v(p)=1 and v(0)=infinity, to a finite splitting field of X^2-PX+Q over Q_p. Its roots alpha,beta are integral and have nonnegative valuations. The following exhausts all possibilities.

* If the roots coincide at alpha=beta!=0, U_n=n alpha^(n-1). Put a=v(alpha)>=0. Every earlier s in S satisfies v_p(s)>=r-(s-1)a>=r-(g-1)a. If their gcd divides g, then v_p(g)>=min_s v_p(s)>=r-(g-1)a, forcing v(U_g)>=r, contradiction. For a double zero root the only possible positive gap is g=1; its prefix is empty.
* If the root valuations are unequal, including one zero root, let a be their finite minimum. The unequal-valuation ultrametric identity applied to alpha^n-beta^n and alpha-beta gives v(U_n)=(n-1)a. This is nondecreasing. Any earlier positive member would force g to pass.
* If the roots are distinct and have the same finite valuation a>=0, let z=alpha/beta, a unit with z!=1. The root formula gives

      U_n=beta^(n-1)(z^n-1)/(z-1).

  At the gap g put B=r-(g-1)a+v(z-1). The set H_B={j in Z: v(z^j-1)>=B} is an additive subgroup of Z: it contains zero, and differences remain in H_B since z is a unit and z^(j-k)-1=z^(-k)(z^j-z^k). This argument works for any real B (in particular B<=0 gives all integers), for torsion units, and for exact zero Lucas terms. For all earlier positive s in S we have v(z^s-1)>=r-(s-1)a+v(z-1)>=B. Their gcd lies in H_B by Bezout. If it divides g, then g lies in H_B, contradicting v(U_g)<r.

This proves (1)->(3) without detailed Lucas rank-exponent classifications, without assumptions on regular primes, and including repeated roots, singular matrices, p=2, all ramified splitting fields, and non-cofinite S.

To see (2)<->(3), if s is positive in S and n>=s is divisible by gcd(S intersect [1,s]), then n=s+k gcd(S intersect [1,s]) for k>=0. For a gap g, take s to be its last earlier positive member; the saturation condition forces g to be a member if the prefix gcd divides it. Conversely, if (3) holds and n=s+k gcd(S intersect [1,s]) were a gap, its prefix gcd would divide gcd(S intersect [1,s]) (when n>s), and hence divide n, contradiction. These arguments also show that all nontrivial scalings hS preserve dimension-two realizability.

## 3. Sufficiency and explicit split-spectrum realization

For any positive gap g among multiples of h, (3) gives a q>=2 dividing all earlier positive S-members but not g: take q=D(g) if nonzero, or q=g+1 if the prefix is empty. T(q,g+1) contains S and excludes g. There are finitely many missing multiples of h, since S/h is numerical. Intersect these factors with hN, obtaining precisely S. Conversely every such factor is saturated and intersections preserve saturation: for earlier members common to every factor, their gcd is a multiple of that factor's prefix gcd whenever it is nonempty; applying (3) in each factor gives (3) for the intersection. This proves (3)<->(4).

We construct a *single* 2 by 2 matrix with distinct positive integer eigenvalues for any such intersection, with the same dimension rather than a block-sum enlargement. For each T(q,b), b>=2, choose a distinct prime p congruent to 1 modulo q. Such primes exist outside every finite set by the elementary cyclotomic argument in [all-semigroups-agent95.md](all-semigroups-agent95.md): any prime divisor of Phi_q(B) for a sufficiently large B divisible by q and every forbidden prime is not forbidden and sees B of order q. Lift a primitive q-th root zeta mod p to one modulo p^(b-1) by simple-root lifting (p does not divide q). Choose local root residues alpha=p zeta,beta=p modulo p^(b-1). In the Lucas sequence with P=alpha+beta,Q=alpha beta, the integral polynomial identity gives

    U_n = sum_(j=0..n-1) alpha^j beta^(n-1-j)
        = p^(n-1) (1+zeta+...+zeta^(n-1))  mod p^(b-1).

Because zeta-1 is a unit, the sum is zero mod p^(b-1) if q divides n, and is a unit if q does not divide n. Thus p^(b-1) divides U_n exactly when q|n or n>=b, for all n>=1. For the factor hN, h>1, choose a fresh p congruent to 1 mod h, local root residues alpha=zeta,beta=1 mod p, and denominator factor p. Then p divides U_n exactly when h divides n. For h=1 no constraint is needed. A factor with b<=1 is vacuous and can be omitted.

Use CRT separately on alpha,beta across these pairwise coprime moduli to choose two distinct positive *integer* roots A0,B0, both exceeding any specified bound. Let L be the product of the moduli. Set P=A0+B0, Q=A0 B0 and take

          [ 0   -LQ ]
    A  =  [1/L   P ].

Its characteristic polynomial is (X-A0)(X-B0), and A^n is integral iff L divides U_n by the identity of Section 2 and the entry 1/L. Every local residue condition is exactly preserved; hence S(A)=S. If there are no constraints, use L=1 and arbitrary distinct positive integer roots. This proves (4)->(5)->(1). For {0}, use just L=2 with roots A0=2, B0=3, so U_n is odd for every n>=1; arbitrarily large roots with different parities work equally well.

This proof needs neither the general finite-ring decidability theorem nor simultaneous feasibility of arbitrary Lucas rank/exponent parameters. The relevant local forms can all be realized using separate primes with ordinary split roots.

## 4. Canonical staircase and minimal generators

Let the positive generators supplied as input be sorted and distinct, a_1=m<...<a_l. Scan them and record b_1=m,d_1=m; whenever a_j is not divisible by the current d_i, append b_(i+1)=a_j and d_(i+1)=gcd(d_i,a_j). The process stops with d_k=h. For every real n>=m the gcd of S-members <=n equals that of the supplied generators <=n: every such member is a nonnegative sum of those generators, and the generators themselves are members. In particular the gcd decreases exactly at the recorded breakpoints.

Define

    C = {0} union union_(i=1..k) { n>=b_i : d_i divides n }.

Then S is contained in C. The divisor chain is strict (d_(i+1)|d_i, d_(i+1)<d_i), and each b_i is a multiple of d_i. Any sum of two elements from levels i,j, i<=j, belongs to level j, so C is a monoid. At each breakpoint b_i its earlier gcd including b_i is exactly d_i by the same generator gcd argument; at n in [b_i,b_(i+1)) every C-member is divisible by d_i, so that prefix gcd remains d_i. Thus C is saturated. Any saturated supermonoid of S contains every level, because the gcd at b_i divides d_i and b_i is a member. Therefore C is the smallest dimension-two-realizable supermonoid of S. In particular S is dimension-two realizable iff S=C.

Equivalently C=hN intersect T(d_1,b_2) intersect ... intersect T(d_(k-1),b_k), with k=1 giving C=hN=mN. This compresses the construction to at most k-1+1_(h>1) nontrivial factors, at most log_2(m/h)+1.

An exact minimal-generator theorem for C is particularly useful. For n>0 in C, n is decomposable as a sum of two positive members iff n-m is a positive member. Necessity: if n=x+y with x,y from levels i<=j, then n>=m+b_j and d_j divides x,y,m, so n-m>=b_j and is divisible by d_j. Sufficiency: decompose as m+(n-m). Consequently there is precisely one indecomposable positive generator in each residue modulo m that is a multiple of h: m for residue 0, and otherwise the least C-member in that residue,

    w_r=min_(i:d_i|r) [b_i + ((r-b_i) mod m)],  0<r<m, h|r.

The least representative is indecomposable; every later representative is decomposable by m, since m>0 belongs to C. These generators generate C by repeatedly subtracting m, and are all indispensable. Thus the embedding dimension of C is exactly m/h; for numerical saturated semigroups it is the classical maximal-embedding-dimension property. In particular every nonzero dimension-two-realizable S has embedding dimension m/h, and is an Arf monoid (if x>=y>=z in S, the current prefix gcd at x divides all three, and saturation includes x+y-z).

## 5. Polynomial-time binary-input test

Input a finite list of nonnegative generators in binary. Remove zeros and repetitions. Empty list gives {0}, exact dimension one; if m=1, S=N also has dimension one. Otherwise construct the gcd chain. If the list has l<m/h positive entries, return NO (dimension >=3), because C has m/h indispensable generators and equality is impossible. Otherwise enumerate the m/h residues that are multiples of h, compute the formula in Section 4, and test that each indispensable generator of C appears in the supplied list. Equality holds iff all do: one direction follows because an indecomposable C-element cannot be a sum of two or more positive input generators, and the other because the listed generators generate C while S is contained in C. This tests exact dimension two vs larger without enumerating the Frobenius number or conductor, even when they are exponentially large compared with the input length.

The number of levels is <=l and <=1+log_2(m/h). After the initial size test, at most l residues are considered, each using at most l divisibility/remainder tests on integers of bit length O(log(max a_j)). Sorting, gcd, and integer comparisons all have polynomial bit complexity. Thus the decision procedure is polynomial in the total binary input length. The explicit witness construction in Section 3 is effective but is not claimed polynomial-time or polynomial-output-size (prime searches and denominator exponents can be large).

## 6. Evidence, literature and impact

[MatricialGcd113.lean](../sims/MatricialGcd113.lean), exact Git blob `5354dcffa83dd320282cb6c9f3b807f2b17ad472`: eleven universal declarations, checked by Lean 4.36.0-rc2 with warningAsError; only standard axioms (propext, Quot.sound), one axiom-free declaration. Formal proof includes closure under Euclidean remainders and gcd of arbitrary finite earlier exponents, the abstract local threshold-to-gap obstruction, exact cyclic-tail separation equivalence, and additive staircase closure. The p-adic and rational-matrix interpretation and algorithm are proved in prose. Finite corroboration: for p=2,3,5,7,11,13,17, each r=1..9 and each P,Q in [-12,12], all n<=99 satisfy the prefix-gcd rule in modular recurrence tests (39,375 parameter tuples); all 16 dimension-two rows among A95's 51 F=11 semigroups agree exactly with this intrinsic rule.

Chhabra–Garcia III [arXiv:2506.11554v1](https://arxiv.org/html/2506.11554v1), Theorem 6.2, characterized dimension two via Lucas recurrences; Theorem 7.2 provided the weaker obstruction that small positive elements must have gcd at least two (if nonempty). Part IV [DOI](https://doi.org/10.1017/S0004972726101063), Theorem 2.8 gives cyclic, tail, and cyclic-tail witnesses and Lemma 3.1 still uses the weaker gcd obstruction; Theorem 3.2 uses scaling for further necessary conditions. The present theorem subsumes these with a single exact criterion at *every gap*. In particular its necessity and explicit finite intersection sufficiency do not rely on the special-prime valuation formulas of Part III or their parameter feasibility. Saturated numerical semigroups and their staircase/intersection properties are established literature, not claimed novel. A bounded current literature search for the specific matrix-dimension/saturation equivalence found no prior theorem stating it; broader external priority remains pending. This is a material companion to the original general-dimension problem but not a separately numbered open-problem solution. It provides a tractable optimality test for dimension two and a structural target for the still-open stronger intrinsic degree-three classification.
