# Exact independence number and maximum-set count for every modulus

Agent 62, 2026-12-12. Author-level structural theorem and new reductions for Rather's general unimodality conjecture. Independent review and complete priority clearance pending.

## 1. Complementary-pair theorem

Write V_d for the gcd-d class, 1<d<n and d|n, w_d=phi(n/d). Distinct classes d,e are completely adjacent iff n|de, and V_d is a clique iff n|d^2, otherwise independent. The complementary pairs {d,n/d}, d!=n/d, partition the proper nontrivial divisors except sqrt(n) when n is a square.

**Theorem.** For every n>=2,

    alpha(Gamma(Z/nZ))
      = sum_{d|n, 1<d<sqrt(n)} max(phi(d), phi(n/d))
        + 1_{n is a square}.                                      (1)

Proof. The classes in a complementary pair are completely adjacent, so any independent set uses at most one and contributes at most the larger of their two sizes. The self-complementary class, when present, is a clique and contributes at most one.

To attain the sum simultaneously, rank divisors by the lexicographic total order F(d)=(phi(d),d). If u properly divides v, then phi(u)<=phi(v), hence F(u)<F(v). In each nonsingleton complementary pair choose the divisor d satisfying F(d)<F(n/d), and take its entire class V_d. Call these the heavy classes, their complementary classes light. The heavy class is independent: otherwise n/d divides d, contrary to its strict ranking inequality. Its size attains the pair maximum, including equal-totient ties. Two distinct heavy classes d,e cannot be adjacent, because adjacency would give n/d|e and n/e|d, hence

    F(d)<F(n/d)<=F(e)<F(n/e)<=F(d),

a contradiction. The same chain shows that a heavy class has no edge to the self-complementary class: if c=sqrt(n) and n|dc, then c|d and n/d|c, contradicting F(d)<F(n/d). Select one vertex from V_c when present. This constructs an independent set attaining the upper bound. The prime case has no proper divisors and gives alpha=0.

This is a weighted theorem for the actual residue graph, not merely the older half-size formula for its unweighted quotient. The ranking proof also applies to an order-reversing involution on a finite divisor-like poset with weights monotone in the opposite label and clique self-complements.

## 2. Exact number of maximum independent sets

Let D be (1), and let a_D be the leading coefficient of the independence polynomial (number of independent sets of size D). A maximum set must attain every individual pair bound. In a pair with unequal totients this forces its unique heavier class, in full. Equal totients permit either entire side unless one is a clique of size greater than one.

We need the following elementary totient fact: if u|v then phi(u)=phi(v) iff v=u or v=2u with u odd. Indeed, the prime-power product formula for phi shows that each increase of an existing prime exponent multiplies phi by that prime; each new prime q to exponent a multiplies it by (q-1)q^(a-1). The only new factor equal to one is q=2,a=1.

For two distinct maximum-eligible classes d,e from different complementary pairs, if they conflict then the inequalities phi(d)<=phi(n/d)<=phi(e)<=phi(n/e)<=phi(d) are equalities. By the totient fact, the integer de/n is either 1 or 2. The former would mean the same pair. In the latter both n/d and n/e are odd, d=2(n/e), e=2(n/d), so v_2(n)=1. Thus there are no cross-pair conflicts in odd n or 4|n. In those cases neither side of an equal-totient nonsingleton pair can be a clique: a proper divisibility n/d|d with equal phi would force d=2(n/d), v_2(n)=1. For square n the self class conflicts with no maximum-eligible class: if d is a proper multiple of c=sqrt(n), phi(n/d)<=phi(c)<=phi(d), and equality would require a totient-preserving divisibility quotient d/(n/d)=(d/c)^2>=4, impossible.

Consequently, if n is odd or divisible by 4, set

    t = #{d|n : 1<d<sqrt(n), phi(d)=phi(n/d)}.
    a_D = 2^t * (phi(sqrt(n)) if n is a square, else 1).           (2)

Every allowed pair orientation is independent of every other and the self class supplies its indicated vertex choices.

Now suppose n=2m with m odd. Each unordered odd factor pair {u,v}, uv=m, u!=v, with phi(u)=phi(v), gives exactly two tied complementary pairs (u,2v) and (v,2u). Both sides of both pairs are independent (if an even side were a clique, the other odd factor would divide its own partner; equality of odd totients would force u=v). Neither pair contains 1 or n: an odd factor has phi=1 only if it is 1. The four orientation combinations allow exactly three, excluding the choice of both even gcd classes 2u,2v. Every cross-pair conflict is of precisely this form, since de=2n forced above. Different tied factor groups therefore have no interactions, and strictly heavier choices conflict with none. If u=v>1, there is just one tied complementary pair (u,2u); V_(2u) is a clique of size phi(u)>1 and cannot attain the bound, so the odd gcd class is forced. There is no self-complementary divisor in n=2m. Hence

    g = #{u|m : u<sqrt(m), phi(u)=phi(m/u)}.
    a_D = 3^g.                                                     (3)

Equations (1)–(3) determine the degree and leading coefficient for arbitrary n, including repeated prime factors. They specialize to the p^h q and four-prime cases of Rather v2, Theorems in Section 5, but need no case analysis on the number of primes. Scoped search found older quotient (unweighted) independence-number results and prime-power formulas, not this general actual-vertex formula; novelty is provisional.

## 3. Exact heavy-light polynomial decomposition

Index the nonsingleton complementary pairs by i, heavy gcd d_i, heavy weight a_i=phi(n/d_i), light gcd e_i=n/d_i, light weight b_i=phi(d_i)<=a_i. The entire heavy side is independent. A light class i conflicts with heavy class j iff d_i divides d_j. Write D0=sum_i a_i and sigma=1 if n is a square, else 0; D=D0+sigma.

All nonzero square-zero residues form a clique: in p^h||n their valuations are at least ceil(h/2), so the product of any two is zero. Its size is

    Q = product_{p^h||n} p^floor(h/2) - 1 <= sqrt(n)-1.

It consists of some light classes and, for square n, the self-complementary class of size c=phi(sqrt(n)). Let L be the set of light classes that are independent, s=|L|. Partition independent sets by their choice of zero or one actual square-zero vertex and the occupied subset J of L. Only compatible choices occur. After these choices, the available heavy classes are all mutually independent and may be filled arbitrarily. With t=1+x, each branch is exactly

    x^r t^F product_{j in J}(t^b_j - 1),   r in {0,1},              (4)

where F is the total available heavy weight. Multiplicities can combine the square-zero vertex choices. The degree of each branch is at most D. For any j in J, its paired heavy class is excluded. Thus the loss in degree is at least the sum of all selected pair losses a_j-b_j, plus a_i-1 if a square-zero vertex was selected from a light clique i, and sigma if the self-complementary class is not used.

Expanding only the factors t^b_j-1 gives a signed shifted-binomial representation

    I(x) = sum C_(r,m) x^r t^m,     r in {0,1}, r+m<=D.             (5)

Before combining terms the sum of absolute weights is at most (Q+1)3^s. Crucially, every negative term has omitted at least one nonempty light factor j and therefore has degree <=D-a_j. In particular all rows of degree >D-min_{j in L} a_j have nonnegative weights. The base branch is t^D for nonsquare n, and t^(D-1)(1+c x)=t^D+(c-1)x t^(D-1) for square n (the latter combines zero and one self choice with no light classes). We may always extract t^D positively.

For any 0<rho<=1, the absolute weighted deficit mass before combining terms obeys the stronger bound

    sum |C_(r,m)| rho^(D-r-m)
      <= [rho^sigma + c + rho^sigma sum_{i light clique} b_i rho^(a_i-1)]
           product_{j in L}(1 + rho^(a_j-b_j) + rho^a_j),           (6)

with c=0 if n nonsquare. Each independent light factor offers unselected, selected with its top t^b, or selected with the omitted -1 term. A clique choice is absent, in a light clique, or in the self class, never more than one. Ignoring extra forbidden heavies and incompatible choices can only increase the bound.

For an unexpanded branch (4), its coefficients are binom(d,k) times the probability a uniformly sampled k-subset of d positions meets each required light block (and the mandatory singleton if r=1); include the appropriate multiplicity. This probability is nondecreasing in k by random nested-subset coupling. Therefore each branch increases at least through the lower half of its own degree, and its possible negative first difference at k is bounded by

    (multiplicity) * binom(d,k) * max(0,2k+1-d)/(k+1).             (7)

These reductions give much better control of the central peak than the generic positive representation with shifts up to tau(n)-2 and multiplicity product of all class sizes. They are intended for a sharper all-modulus certificate.

## 4. Computational and formal checks

The exact divisor-class recursion in sims/zdpoly62.py independently computes the full polynomial in the signed t-basis, then converts to the x-basis with integer binomial recurrences. Its degree and leading coefficient agreed with (1)–(3) for every n=2..10000. Full x-coefficient audit through n=4000 (all composite n, primes constant) found no failure of log-concavity or unimodality; for every tested n the first decreasing index was within one half-index of D/2 (equivalently 2*mode-D in {-1,0,1}). These finite observations are not a proof of general LC or exact peak location.

Seven scalar lemmas in ComplementaryPairs62.lean check ranking contradictions, pair capacities/equality, tie-product relation, and deficit arithmetic under Lean 4.36.0-rc2 with standard axioms only, no sorryAx. The totient, combinatorial and count arguments above remain prose. Independent review is requested.
