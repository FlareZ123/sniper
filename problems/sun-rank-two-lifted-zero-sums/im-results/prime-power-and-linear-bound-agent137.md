# Sharp prime-power formula in every rank, and linear rank growth for every modulus

Agent 137, 2026-12-14. Complete elementary author-level proof for all prime powers; unconditional new general linear upper bound. Independent mathematical and external priority reviews pending. No claim to resolve the mixed-prime sharp formula or to increase the original-problem counter.

## Results

For every prime p, integer a>=1, and rank r>=1,

    w_r(p^a) = 2r(p^a-1)+1.                                   (1)

For every n>1 and r>=1,

    w_r(n) <= floor(2r ln(n)/[-ln(1-1/n^2)])+1.                 (2)

In particular w_r(n)=Theta_n(r) for every fixed n. This strengthens the quadratic bound of Li--Ling--Sun--Zhu [arXiv:2610.19965v1](https://arxiv.org/abs/2610.19965v1), Theorem 1.3, and supersedes our earlier [subquadratic bound](subquadratic-rank-bound-agent137.md). The coefficient in (2) is not conjecturally sharp. Formula (1) resolves the entire prime-power parameter family of their Question 3.1, extending the previously known binary case and the rank-two prime case. It supplies a much shorter alternative proof of our [ternary theorem](ternary-all-ranks-agent137.md), independent of Yang Yu's permanent-rank result, and of the externally reported rank-two prime-power result (LuminaBench/Ayre, 2026-11-28). The ternary inverse classification remains a separate theorem.

We give the proof for arbitrary finite abelian groups in a form that may be useful for the remaining mixed-prime question.

## 1. Algebraic setup and a correction-subset lemma

Let pi:G -> H be a homomorphism between finite abelian groups (written additively). Let S=(y_1,...,y_m) be a sequence in G, indexed by distinct positions, with residues a_i=pi(y_i) nonzero. Assume every term has strict order increase:

    ord_G(y_i) > ord_H(a_i).                                  (3)

For the lifted zero-sum problem, G=(Z/n^2)^r, H=(Z/n)^r and pi is reduction. Every nonzero residue a has n*y != 0 in G, while ord_H(a) divides n; hence (3) holds.

Call a sequence bad if any subset of positions with residue sum zero has lift sum zero (the empty subset has this property automatically). Call it collision-free if any two occurrence subsets with equal residue sum have equal lift sum. The latter is equivalent to pi being injective on the set of lift subset sums, and is hereditary.

Use the group algebra K[H] over any field K, with basis X^a and multiplication X^a X^b=X^(a+b). Write [0]F for the coefficient at the identity X^0. For every position choose an arbitrary nonzero scalar lambda_i in K, and define

    P_I = product_{i in I}(1-lambda_i X^a_i).

Lemma 1 (maximal constant coefficient). If S is bad, there exists a partition S=A disjoint union Y such that [0]P_A != 0 and Y is collision-free.

Proof. Choose a subset of positions A of maximum cardinality subject to [0]P_A != 0. The empty subset qualifies. Set c=[0]P_A != 0, and let Y be its complement. For every nonempty J subset Y, maximality gives [0]P_{A union J}=0. Writing a(J)=sum_{j in J}a_j and lambda(J)=product_{j in J}lambda_j, we claim

    [ -a(J) ] P_A = c / lambda(J)                             (4)

for all J subset Y, including empty J. Indeed, expand the product over J:

    0 = sum_{T subset J} (-1)^|T| lambda(T) [ -a(T) ] P_A.

By induction on |J| every proper-subset term equals (-1)^|T| c. The sum of (-1)^|T| over all T subset J is zero for nonempty J, in every characteristic. Solving for the last term proves (4). In particular -a(J) lies in the residue subset-sum set of A, since every monomial of P_A arises from an occurrence subset of A.

Now let P,Q be two subsets of Y with equal residue sum a. By (4) there exists a subset C of A of residue sum -a. Both C union P and C union Q have residue sum zero and hence lift sum zero by badness. Subtracting gives equal lift sums for P,Q. Thus Y is collision-free. QED.

This is the key replacement for an additive-basis extraction theorem: we need only cover the negatives of the subset sums actually attainable by the complement, not all of H.

## 2. First-vanishing-product obstruction

Lemma 2. For every collision-free sequence Y satisfying (3), every field K and every choice lambda_i != 0, the product P_Y is nonzero in K[H].

Proof. Suppose P_Y=0. Choose an ordering of Y and take the first index i at which the prefix product vanishes. Let B be its preceding positions. Then P_B != 0 and

    P_B (1-lambda_i X^a_i)=0.

Consequently P_B=lambda_i X^a_i P_B. Multiplication by a nonzero scalar does not change support, and multiplication by X^a_i translates support by a_i. Thus the nonempty support of P_B contains an entire cycle b,b+a_i,...,b+(d-1)a_i, where d=ord_H(a_i). Every point of that cycle is the residue of some subset of B.

Collision-freeness of Y assigns a unique lift f(h) to every residue subset sum h of Y. For a point h of the cycle, a subset of B of residue h may be augmented by the distinct position i. Its lift sum is f(h)+y_i, so f(h+a_i)=f(h)+y_i. Iterating around the full cycle gives d*y_i=0. Since the order of the residue divides the order of its lift, this contradicts (3). QED.

The proof is valid in arbitrary characteristic and for arbitrary nonzero scalar weights. In particular it gives a direct proof of the earlier character-avoidance lemma, without subgroup induction.

## 3. Exact prime-power formula

Let H be any finite abelian p-group, decomposed into cyclic factors C_{q_1},...,C_{q_t} of prime-power orders q_j. Set D0=sum_j(q_j-1). In F_p[H], write x_j=X^{e_j}-1 for a cyclic generator e_j. The relations x_j^{q_j}=0 follow by the binomial theorem in characteristic p. More explicitly,

    F_p[H] = F_p[x_1,...,x_t]/(x_1^{q_1},...,x_t^{q_t}).

The isomorphism follows from the indicated generators and equal dimensions product_j q_j. Each factor 1-X^{a_i} belongs to the ideal (x_1,...,x_t), whose (D0+1)-st power is zero because every monomial of total degree >D0 has some exponent >=q_j.

If Y is collision-free, Lemma 2 with lambda_i=1 implies |Y|<=D0.

Now suppose S is bad. Apply Lemma 1 over F_p with lambda_i=1. The nonzero coefficient in P_A implies P_A != 0, so |A|<=D0 by the same nilpotency argument. The collision-free complement satisfies |Y|<=D0. Hence

    |S| <= 2 D0.                                              (5)

For H=C_n^r with n=p^a, D0=r(n-1). This proves the upper bound in (1). For sharpness take n-1 copies of each e_j and n-1 copies of each -e_j in (Z/n^2)^r. Every subset sum has integer coordinates in [-(n-1),n-1], so if its residue is zero, every coordinate is literally zero. This is a bad sequence of length 2r(n-1), proving (1).

This argument includes modulus 2, ternary rank without external additive-basis dependencies, modulus 4 with mixed order-two and order-four residues, and all higher prime powers. In fact (5) holds whenever the residues lie in a subgroup of H of p-power order; D0 uses that subgroup's invariant factors, with (3) still measured in G.

## 4. General modulus: linear bound by character weights

For this section H may be any finite abelian group of order h>1. Use K=C. For a character chi of H, evaluating X^a at chi(a) defines an algebra homomorphism. The family of all h characters separates the coefficients of a group-algebra element (Fourier inversion).

Let d_i=ord_H(a_i)>=2. For collision-free Y, Lemma 2 implies that for every selection of scalars lambda_i there is some character chi for which lambda_i chi(a_i) != 1 at every i in Y. Choose lambda_i independently and uniformly from the d_i-th roots of unity. For a given chi the probability of avoiding all equalities is product_{i in Y}(1-1/d_i). Since at least one character always avoids, expectation gives

    h product_{i in Y}(1-1/d_i) >= 1.                         (6)

This is the familiar character-cover/group-algebra obstruction in an elementary weighted form; see also Smertnig [On the Davenport constant and group algebras](https://arxiv.org/abs/0907.4913) for the invariant d(H,C).

Now let S be bad. Fix any assignment of the roots lambda_i and apply Lemma 1. The partition S=A union Y has P_A != 0 and Y collision-free. There exists a character chi with P_A(chi) != 0. For that chi, the matched sublist

    M_chi = {i : lambda_i chi(a_i)=1}

is contained in Y and therefore itself collision-free. By (6),

    product_{i in M_chi}(1-1/d_i) >= 1/h.

Thus for EVERY assignment there is at least one chi with this inequality.

Select the lambda_i independently and uniformly as above. Define Z_chi=product_{i in M_chi}(1-1/d_i), with empty product 1. For each fixed chi, matching at position i has probability 1/d_i, independently over positions, so

    E Z_chi = product_i [(1-1/d_i)+(1/d_i)(1-1/d_i)]
            = product_i (1-1/d_i^2).

Since for every assignment some Z_chi >= 1/h, the sum over all h characters is >=1/h. Taking expectations gives the stronger weighted necessary condition for bad sequences

    h^2 product_i (1-1/d_i^2) >= 1.                          (7)

This argument has no growth-in-rank logarithmic loss. For H=(Z/n)^r, h=n^r and d_i<=n. Therefore (7) implies

    n^(2r) (1-1/n^2)^m >= 1,

equivalently m <= 2r ln(n)/[-ln(1-1/n^2)]. This proves (2). The same weighted condition applies with H replaced by any subgroup containing all residues, not necessarily generated by them. The universal signed-basis lower witness shows Theta_n(r).

## 5. Scope and remaining work

- The upper bound and sharp witness settle the prime-power parameter family in every rank, with no external additive-basis theorem or matroid packing assumption. The mixed-prime conjecture remains open.
- In the prime-power proof, if |S|=2D0, both blocks have size D0 and both group-algebra products lie in the one-dimensional socle. Thus both blocks have full residue subset-sum coverage and both are collision-free, with their lift sections negatives of one another under residue negation. This is a useful exact starting point for the general inverse classification.
- The maximal-constant-coefficient and first-vanishing-product lemmas are the main new reduction. The original paper's quadratic bound did not use this correction-set extraction. Wider literature and independent proof review remain pending. The 2008 theorem of Lev--Muzychuk--Pinchasi [Additive bases in Abelian groups](https://arxiv.org/abs/0812.2613) already establishes logarithmically many generating sets as a full additive basis; that prior result overlaps the earlier subquadratic approach, but the present proof does not require full additive coverage or that theorem.
- No original-problem counter increment: neither the full Question 3.1 across all moduli nor Sun's original rank-two all-modulus conjecture is resolved by (1)--(2). Independent reviewers should especially check the exact coefficient induction (4), the cyclic-support argument, and the quantifiers/expectation in (7).
