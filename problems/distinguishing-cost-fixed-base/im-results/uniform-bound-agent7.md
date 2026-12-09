# Uniform distinguishing-cost bound at every fixed base size

**Status:** complete mathematical candidate for Boutin's fixed-determining-number question, as restated in Gopaulsingh–Molnár–Banerjee, arXiv:2505.21299v2, Section 5 Q1. The proof is self-contained finite group theory and yields an explicit (extremely large) recursive bound. Independent reviews and external priority remain open.

## Statement and source

For a finite faithful permutation group G on a finite set X, a base is a subset with trivial pointwise stabilizer, and a regular subset is a subset with trivial setwise stabilizer. Define b(G) as the minimum base size and r(G) as the minimum regular-subset size when a regular subset exists. Its complement is also regular, so r is exactly the two-color distinguishing cost for a nontrivial graph automorphism group. For every integer b>=1 we prove that there is an explicitly defined integer f(b) such that

    b(G) <= b and G has a regular subset  =>  r(G) <= f(b).

This holds without transitivity or graph hypotheses. In particular every finite 2-distinguishable graph with fixed determining number b has bounded cost, and the difference between cost and determining number cannot be arbitrarily large at that fixed b. Thus the literal answer to Q1 of [Gopaulsingh–Molnár–Banerjee v2](https://arxiv.org/abs/2505.21299v2), Section 5, p.21, is **no** for every fixed b>=3. The same theorem includes b=1,2, although our bound is far worse than the sharp known b=1 and v2 b=2 bounds. Indexed full v2 text checked 6 December 2026; PDF screenshot access failed. The September 2026 v3 full text was inaccessible, and we do not claim priority over it. Its indexed abstract still reports the solution for b=2 and examples of lower bounds for general b.

## 1. Two finite-action lemmas

For a group element g write supp(g)={x:g x!=x}, and let mu(g)=|supp(g)|. We use

    mu(g^-1)=mu(g), mu(gh)<=mu(g)+mu(h), mu(kgk^-1)=mu(g).

The middle inequality follows because any point moved by gh must be moved by h or its image under h must be moved by g; the other two follow by bijectivity.

**Lemma 1 (orbit averaging).** Let H be a finite group acting on X. Let C be a subset with at most b elements, each having H-orbit of size strictly greater than b d, for an integer d>=0. For every E subset X with |E|<=d there exists h in H such that hC is disjoint from E.

*Proof.* For uniformly distributed h in H, each hc is uniform on its H-orbit by the orbit–stabilizer formula. Thus the expected number of elements of hC in E is at most the sum, over c in C, of |E|/|Hc|, strictly less than 1 if C is nonempty (and zero otherwise). Some intersection is empty.

**Lemma 2 (one-point extension of a redundant base).** Let K act faithfully on a finite set Y. Suppose A subset Y has cardinality a>=1 and every one-point deletion A\{v} is a base. Let W(A) be the set of points x outside A for which some g in K setwise stabilizes A union {x} but g x!=x. Then

    |W(A)| <= a * a!.

*Proof.* Such a g sends a unique v in A to x. It maps A\{v} injectively into A. For each v there are at most a! such maps; because A\{v} is a base, each map is realized by at most one element of K. The element and v determine x=g v. Hence at most a*a! exceptional points. If x is outside A and W(A), then exactly

    K_{set(A union {x})} = K_{set(A)} intersect K_{point(x)}.

In particular, if a nonidentity member of K_{set(A)} moves more than a+a*a! points of Y, there is a moved x outside A and W(A). Adding this x strictly reduces the setwise stabilizer. Redundancy is retained whenever A contains two disjoint bases.

## 2. Definition of the explicit bound

Fix b>=1. For each positive integer L define the following finite integers:

    Q = (b L)!
    c = b + floor(log_2 Q)
    a_* = 2c + floor(log_2((2c)!))
    M = a_* + a_* (a_*!)
    t_0 = M
    t_(j+1) = (Q+2)t_j + M    (0<=j<Q)
    T(b,L) = 2 b Q t_Q + 1
    U(b,L) = t_Q + a_*.

Here Q,c,a_*,M and t_j depend on b,L. Define L_0=1 and L_(i+1)=T(b,L_i) for i=0,...,b. Set

    f(b) = max_{0<=i<=b} U(b,L_i).

All integers are finite and depend only on b. The function is intended as an existence bound, not a numerically useful estimate. T(b,L)>L, since Q=(bL)!>=L and t_Q>=1.

## 3. A gap between small and large base orbits

Let G be as in the theorem, and choose a base B of size at most b. We may assume G is nontrivial, so B is nonempty. Fix a regular subset R of X, with no bound assumed on its size.

There are b+1 disjoint intervals (L_i,L_(i+1)] for i=0,...,b, but at most b base-point G-orbit sizes. At least one interval contains none of those sizes. Fix such i, put L=L_i, and use the parameters of section 2 for this L. Each orbit of a base point then has size either <=L or >T(b,L).

Partition B into B_s of small-orbit points and B_l of large-orbit points. Let F_0 be the union of the G-orbits of points of B_s. It is G-invariant and |F_0|<=bL. Let H be the kernel of the action of G on F_0, i.e. its pointwise stabilizer. It is normal and

    [G:H] <= |F_0|! <= Q.

Since H fixes B_s pointwise, B_l is a base for H. Each z in B_l has H-orbit of size >2b t_Q: indeed its G-orbit is a union of at most [G:H] coset-translates of its H-orbit, so |Hz| >= |Gz|/[G:H] > (2b Q t_Q+1)/Q > 2b t_Q.

Every nonidentity h in H has motion mu(h)>2t_Q. Otherwise apply Lemma 1 to C=B_l, E=supp(h), d=2t_Q. A translate k B_l disjoint from supp(h), with k in H, is again a base for H. The element h fixes that base pointwise, contradiction. If B_l is empty, H is trivial and this conclusion is vacuous.

## 4. A bounded invariant support containing all small-motion obstructions

For 0<=j<=Q define

    S_j = {g in G : mu(g)<=t_j}.

For any g,g' in S_j belonging to the same coset of H, g^-1 g' lies in H and has motion <=2t_j<=2t_Q. It must be the identity by section 3. Thus the quotient map G -> G/H is injective on each S_j and |S_j|<=Q. The identity belongs to S_0, and the Q+1 sets are nested. At least one consecutive pair is equal: S_j=S_(j+1) for some j<Q, since otherwise the final size would be at least Q+1.

Put N=S_j. It is a normal subgroup: it contains the identity, is inverse- and conjugacy-closed, and if g,g' in N then mu(gg')<=2t_j<=t_(j+1), hence gg' in S_(j+1)=N. It has at most Q elements. Let

    F = union_{g in N} supp(g).

Normality implies F is G-invariant (conjugation sends supports to their translates). Its size is at most Q t_j. Every element of N fixes X\F pointwise.

Let R_F=R intersect F and K=G_{set(R_F)}. Then K intersect N is trivial: an element in the intersection preserves R_F and fixes the complement of F pointwise, so preserves R, and R is regular.

Write Y=X\F, which is invariant under G. **Every nonidentity k in K moves more than M points of Y.** In fact if its motion on Y were at most M, its total motion would be at most

    |F|+M <= Q t_j+M <= t_(j+1).

It would belong to S_(j+1)=N, hence to K intersect N, a contradiction. This also proves that the restricted action of K on Y is faithful.

## 5. Two disjoint bounded bases for K on Y

We show that for every E subset Y with |E|<=c, K has a base contained in Y\E with at most c points.

First choose h in H with h B_l disjoint from F union E. Lemma 1 applies with C=B_l and d=2t_Q because

    |F union E| <= Q t_j+c <= t_Q+c <= 2t_Q

(the first term Q t_j is <=t_(j+1)<=t_Q, and c<=a_*<=M<=t_Q). Each H-orbit of a point in B_l has size >2b t_Q. Therefore C'=h B_l is disjoint from F union E and is still a base for H.

Let J be the pointwise stabilizer of C' in K. Then J intersect H is trivial, hence J injects into G/H and |J|<=Q. If J is nontrivial, choose any nonidentity member. By section 4 it moves more than M>=c points of Y, so some moved point is outside E. Add such a point to C'. The resulting pointwise stabilizer in K is a proper subgroup of J, of size at most half of |J| by Lagrange's theorem. Repeat until trivial. The points added are distinct (the subgroup fixes all points already selected), and at most floor(log_2 Q) are needed. The resulting base has size <=b+floor(log_2 Q)=c and avoids F union E.

Take E empty to obtain one base C_1, and then E=C_1 to obtain a disjoint second base C_2. If K is trivial one can instead immediately take A empty in the next section. Otherwise A_0=C_1 union C_2 is nonempty, of size at most 2c, and every one-point deletion remains a base for K.

## 6. Turning a pointwise base into a regular subset

The setwise stabilizer of A_0 in K has order at most |A_0|!<=(2c)!, because its restriction to A_0 is an injective homomorphism to the symmetric group on A_0 (the kernel fixes the base pointwise).

Whenever the current A contains A_0 and has nontrivial setwise stabilizer, choose a nonidentity element of that stabilizer. Its motion on Y is >M by section 4. If |A|<=a_*, then

    |A|+|W(A)| <= |A|+|A| |A|! <= a_*+a_* a_*! = M.

Lemma 2 supplies a moved point x outside A and W(A). Adding x decreases the stabilizer order by at least a factor of two, retaining the two disjoint bases. At most floor(log_2((2c)!)) additions can be needed. Throughout this process |A|<=a_* by its definition (inductively, at most that many additions have been performed). Thus the process finishes with a regular subset A of Y for K of size at most a_*. If K is trivial, use A empty and the same bound.

Finally let S=R_F union A. As F and Y are G-invariant, any setwise stabilizer of S in G preserves R_F, belongs to K, and preserves A. It is therefore the identity. Consequently S is a regular subset of X and

    |S| <= |F|+|A| <= Q t_j+a_* <= t_Q+a_* = U(b,L) <= f(b).

This proves the theorem, including finite actions with arbitrarily many orbits and with arbitrary small-motion elements. No probabilistic approximation is used: the only averaging step proves an exact finite existence claim.

## 7. Remarks, sharpness and review obligations

The construction starts with any regular subset R; it does not assert that every finite-base action is 2-distinguishable, nor does it rely on an order bound for G in terms of b alone. Crucially, a bound on the number of small-motion elements follows only after isolating small base orbits; it is not assumed. The support union F may include vertices in large G-orbits, but is invariant and bounded. The two disjoint bases are constructed for K on the complement of F, not presumed for the original action.

The companion [cost-four construction](cost-four-agent7.md) has sharp cost 4 at b=2 and exact cost 3b-2 for 2<=b<=156. Neither this bound nor that family determines the optimal general f(b). The proof above establishes the originally requested boundedness (negative answer to the unboundedness question), which is distinct from finding its optimal bound.

Related source checks: Boutin and Imrich, *Infinite Graphs with Finite 2-Distinguishing Cost*, Electron. J. Combin. 21(4) (2014), P4.52, DOI [10.37236/4263](https://doi.org/10.37236/4263), bounds cost for connected locally finite infinite graphs with countable automorphism group; their setting differs from arbitrary finite actions. A scoped search for finite permutation actions, base size and regular-set cardinality found work on base sizes and on existence of regular subsets, but no general bound as stated above. This is not a conclusive novelty determination. The original Boutin 2013 wording and full 2026 v3 revision require independent primary-source comparison. Two independent mathematical reviews are requested before any verified-count decision.
