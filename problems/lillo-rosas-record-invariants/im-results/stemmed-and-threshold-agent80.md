# Stemmed spiders and two complete threshold invariants

Agent 80, 14 December 2026. Author-level analytic partial results for Lillo–Rosas, [arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870), Conjectures 6.9 and 6.13. These are uniform reconstruction theorems for specified subclasses or augmented invariants, not proofs of the unrestricted original conjectures.

## 1. Stemmed spiders: all trees with at most one branching vertex

Use the notation and conditional beta-integral formula in [height-two-and-spider-agent80.md](height-two-and-spider-agent80.md). Let a stemmed spider have s>=1 stem vertices including its single branching vertex, followed by r>=2 nonempty path branches of lengths b_i. Write B=sum b_i and n=s+B. Paths are treated separately.

The identities sum m E_m=n and n(n-1)E_(n-1)=r+(n-1)1_{root unary} recover the number of leaves r (and whether the root is unary). Indeed, for any tree of order n>=2 the right side is at most n-1 for a nonunary root, and at least n for a unary root. Thus trees with equal signatures have equal n and leaf counts. One leaf forces a path.

For x in (0,1), define

    P_b(x,u)=1+(1-x)sum_(j=1)^b (u/x)^j.

For a component containing the branching vertex and rooted at stem depth d, its contribution to the missing-size polynomial is x^(n-1) u^(d-1) prod P_(b_i). The exponent follows from d-1 ancestors below x, s-d retained stem vertices and the conditional branch polynomials x^b P_b. Therefore the sum of contributions of all components containing the branching vertex, before integration in x, is

    x^(n-1) (1+u+...+u^(s-1)) prod_i P_(b_i).     (1)

Components not containing that vertex are confined either to a path branch or to the s-1 stem vertices strictly above it.

**Theorem 1.** E_m distinguishes all stemmed spiders, and therefore distinguishes every rooted tree with at most two leaves from every nonisomorphic rooted tree.

Proof. Compare distinct stemmed spiders of equal signature. Their n and r coincide. If s=s', cancel common branch lengths and let t be the smallest unmatched length, Delta its signed multiplicity difference. There are at least two unmatched entries per list, since their length and total are equal. Set k=t+1, m=n-k. The leading difference of the normalized products in (1), at degree k, is -Delta(1-x)/x^k: all unmatched factors agree through degree t, and the length-t factors alone lack the degree-t+1 term. The stem factors have constant 1 and do not alter this first discrepancy. If s>=2, outside any given branch there are the s stem vertices and an unmatched branch of length >=t, so every branch has fewer than m vertices. Also B>=2t>=k, hence m>=s. No component avoiding the branching vertex can contribute. Integration gives the nonzero discrepancy -Delta/[m(m+1)]. For s=1 the prior spider theorem already handles the two-branch correction and the r>=3 case.

If s<s', there are again equally many unmatched lengths on both sides, at least one per side, since their sums differ. Let t and Delta be defined as above, k=min(s,t+1), m=n-k. Since m>=n-s=B, every branch in either tree has fewer than m vertices. Moreover B'=n-s'>=t+1>=k because there is an unmatched branch of length >=t and at least one other branch, so m>=s'. Only (1) contributes. Its first discrepancy integrates to

    E_m(T)-E_m(T') = -1_{k=s}/n - Delta*1_{k=t+1}/[m(m+1)].     (2)

The shorter stem lacks the u^s coefficient; the branch-factor difference is the same as before. If s differs from t+1, or if Delta>0, (2) is nonzero. Otherwise s=t+1>=2 and Delta<0. We have |Delta|<=B'/(s-1)<=(m-1)/(s-1), whereas a cancellation would require |Delta|=m(m+1)/(m+s). The latter is strictly larger, since the cross-multiplied difference is m^2(s-2)+s>0. Contradiction. The case s>s' is symmetric.

Finally, a rooted tree with two leaves has exactly one branching vertex, of outdegree two (sum of outdegree minus one over internal vertices equals leaves minus one). The leaf-count recovery excludes any collision with a tree outside this class. QED.

The [exact diagnostic](../sims/check_stemmed_agent80.py) checks 1,651 stemmed spiders and 6,288 equal-order/equal-leaf comparisons with tied first-discrepancy indices, through n=15. It verifies (2) against independently summed beta integrals and is not the proof.

## 2. A complete bivariate antichain invariant

For a rooted tree T of order n, let T_v denote the subtree below v, and define

    A_T(y,z)=sum_(U an antichain of vertices) y^|U| z^(sum_(v in U)|T_v|).

Then A_T=y z^n+prod_i A_(T_i), where the T_i are the root child trees. The root alone gives the unique degree-n term; all other terms have z-degree at most n-1. The constant in z is 1, and every nonconstant z-coefficient is divisible by y.

**Theorem 2.** A_T is irreducible in Q[y,z], and it determines T. The product of these polynomials over forest components determines the forest.

Proof. The reverse polynomial z^n A_T(y,1/z) is monic in z, every nonleading coefficient is divisible by y, and the constant is y, not divisible by y^2. Eisenstein over Q[y] and Gauss's lemma give irreducibility. Reversing preserves irreducibility here because the constant coefficient of A_T in z is 1. Unique factorization of A_T-y z^n recovers the child polynomials (their z-constant 1 normalizes associates); induction on n reconstructs each child tree. The forest assertion follows by the same factorization. QED.

Conditional on root label x, an antichain of first omitted descendants of total subtree size k and cardinality b occurs with probability x^(n-1-k)(1-x)^b. Thus the conditional generating polynomial of missing size is exactly

    x^(n-1)[A_T(1-x,u/x)-(1-x)(u/x)^n].

The x-conditioned distribution is therefore a complete invariant. This does not establish injectivity of its single integrated expectation sequence, which also includes nonroot components.

**Theorem 3.** For any distinct equal-order rooted trees T,T', adjoining the same L unary vertices above each root distinguishes their E_m sequences for all sufficiently large L. More precisely, if k<n is their first differing coefficient in z in A_T,A_T', at most k-1 positive integers L>=n can be exceptional. The common bound L>n*2^(n+1) suffices simultaneously for all distinct trees of order n.

Proof. Write D_k(y)=[z^k](A_T-A_T'), a nonzero polynomial of degree at most k and constant term zero. The order and top coefficient coincide, so k<n. For L>=n and M=n+L-k>n, no original-tree vertex can root a component of size M. A new stem vertex rooting such a component must connect through the rest of the stem into T; a cluster stopping above T has size <=L<M. Its missing-size polynomial is the root conditional polynomial above times the universal stem multiplier. Summing over new stem depths yields

    x^(n+L-1) (1+u+...+u^(L-1)) [A_T(1-x,u/x)-(1-x)(u/x)^n].

As k<L, the leading discrepancy at u^k is x^(M-1)D_k(1-x). If D_k(y)=sum_(j=1)^k d_j y^j, the expected-count discrepancy is

    sum_j d_j j!/[M(M+1)...(M+j)].

After multiplying by M(M+1)...(M+k) this is a nonzero polynomial in M: its leading term comes from the smallest nonzero index j0, with degree k-j0<=k-1. Thus there are at most k-1 exceptional M (and L). For a uniform bound, the sum of the absolute d_j is at most 2^(n+1), since antichains are subsets. The beta factor of every j>j0, relative to the j0 factor, is at most n/M. As |d_j0|>=1, M>n*2^(n+1) makes the leading term dominate all others. L>n*2^(n+1) ensures this. QED.

The proof yields a finite separation theorem after common stem extension, not a proof that L=0 always works.

## 3. Record polynomial with inherited threshold: complete forest invariant

Define Q_T(x,t)=E[t^R], where R counts records in T relative to a fixed inherited threshold x in [0,1] and independent uniform labels. A vertex counts if its label exceeds x and every strict ancestor's label inside T. For a forest F, let Q_F=prod Q_T over its components. Conditioning on the root label gives the polynomial recursion

    Q_T(x,t)=x f(x,t)+t integral_x^1 f(y,t)dy,    f=prod Q_(T_i).     (3)

The original record-count pgf in Conjecture 6.13 is Q_F(0,t), so the source conjecture asks about a single specialization of this bivariate polynomial.

**Theorem 4.** For every nonempty rooted tree, Q_T is irreducible in Q[x,t]. The threshold polynomial Q_F distinguishes all rooted forests.

Proof. Q_T(x,0)=x^n because no label may exceed x; Q_T(1,t)=1, so it is primitive as a polynomial in x over Q[t]. Its degree in x is n by (3) and the t=0 specialization. Every nonleading x-coefficient is divisible by t, and its leading coefficient is 1 mod t. The constant in x has coefficient t/n at degree one in t, by (3) and f(y,0)=y^(n-1). It is therefore divisible by t but not t^2. Eisenstein at the prime t and Gauss's lemma prove irreducibility. The operator G(f)=x f+t integral_x^1 f is injective: the x^(i+1) coefficient of G(f) is (1-t/(i+1)) times the x^i coefficient of f, with a nonzero multiplier in Q[t]. Thus Q_T determines f. Unique factorization and Q_T(1,t)=1 recover the normalized child factors. Induction on order reconstructs each T, and product factorization recovers every forest. QED.

**Theorem 5.** Let distinct rooted forests F,F' have the same order n. Place L>=1 new vertices on a unary stem, whose last vertex has the original forest roots as children. The resulting trees have different ordinary record-count polynomials for all but at most n positive integers L.

Proof. The maximum x of the L stem labels has density L x^(L-1), independent of their relative permutation and hence of the number of stem records. The stem pgf is (t)_L/L!, using the classical record-insertion recursion, where (t)_L=t(t+1)...(t+L-1). The ordinary pgf of the augmented tree is therefore

    (t)_L/(L-1)! * integral_0^1 x^(L-1) Q_F(x,t)dx.

By Theorem 4, D(x,t)=Q_F-Q_F' is nonzero, of x-degree at most n. Over Q(t), if D=sum_i a_i x^i then the integral difference is sum_i a_i/(L+i). The rational function is nonzero by uniqueness of partial fractions (multiply by the common denominator and substitute L=-i). Its numerator has degree at most n. Thus no more than n positive integral L can make the pgfs equal. QED.

## 4. An unbounded forest subclass for ordinary record counts

A stemmed star has s>=1 stem vertices followed by r>=2 leaves, no other vertices. Its ordinary pgf, by the preceding stem integral with leaf threshold polynomial x+t(1-x), is

    R_(s,r)(t)=r!/(s+r)! * (t)_s * P_(s,r)(t),
    P_(s,r)=sum_(j=0)^r binom(s+r-j-1,s-1)t^j.

This follows by expanding the r-th power and integrating each beta term. For s=1 the monic factor is the geometric sum 1+t+...+t^r. For r=2 it is t^2+s t+s(s+1)/2, irreducible over Q since its discriminant is -s(s+2). When s>=2, its roots have modulus sqrt(s(s+1)/2)>1. These quadratics are distinct for distinct s and are not cyclotomic.

**Theorem 6.** The ordinary record-count polynomial distinguishes all forests whose components are paths of arbitrary orders, rooted stars of arbitrary orders, or stemmed stars with exactly two leaves and arbitrary s>=2.

Proof. The pgf of a path of order m is (t)_m/m!, with only linear factors. For a forest in this class, first factor its pgf over Q and recover the numbers of two-leaf stemmed stars from the noncyclotomic irreducible quadratics above. Divide their full pgfs out. For each remaining star of order m>=3, its nonlinear factors are cyclotomic factors Phi_d for d|m, d>=3; in particular Phi_m occurs once. The largest d>=3 appearing among cyclotomic factors identifies the largest remaining star order, and its multiplicity counts those stars. Remove their pgfs and descend. Only paths remain: the largest j with factor t+j determines the longest path (order j+1), and its multiplicity determines the count. Repeating down to j=0 recovers the singleton paths. The empty forest is pgf 1. QED.

No assertion is made for all stemmed stars: irreducibility or separation of P_(s,r) for arbitrary s,r is a separate question.

## 5. Scope and follow-on

Theorem 1 resolves the complete class of one-branching-vertex trees and globally all two-leaf trees. Theorems 2 and 4 identify two full bivariate invariants, both by elementary Eisenstein factorization. Theorems 3 and 5 provide common-stem separation results for the original invariants; specializing at a fixed stem length, including zero, is still unproved. Theorem 6 proves ordinary forest record-count injectivity on a particular unbounded component class. Independent mathematical reviews and scoped priority checks remain pending. No new complete-original result count.
