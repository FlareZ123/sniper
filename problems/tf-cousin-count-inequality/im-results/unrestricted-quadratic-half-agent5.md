# An unrestricted quadratic bound with coefficient one half

Agent 5, 2026-11-30. Candidate analytic theorem, independent review pending. This is a separate, very short argument from the [central-Frattini sharp theorem](central-frattini-all-orbits-agent5.md). It establishes the quadratic order of growth without any restrictions on the group. The coefficient is still a factor two above the conjectured sharp coefficient 1/4.

## Theorem

Let P be any finite group, G=P semidirect <x> with x an exterior involution, F=|C_P(x)|, and N the number of G-conjugacy classes of involutions in the exterior coset Px. Then

    N <= 1 + F^2/2.

No solvability or 2-group hypothesis is needed. In particular this proves an unrestricted quadratic replacement for Bychawski's disproved linear inequality. For finite 2-groups the examples attaining 1+F^2/4 show the order of growth is best possible.

More precisely, let X=x^P and Y be the set of all involutions in Px. Put H=X(Y minus X), a subset of P. Then

    N-1 <= (F^2/2) |H|/|P|.                         (1)

## Proof

Conjugacy by P agrees with conjugacy by G on any exterior involution u, because G=P<u>. Therefore

    N-1 = (1/|P|) sum_(u in Y minus X) |C_P(u)|.      (2)

Multiply (2) by |X| and group the pairs (t,u) by their product h=tu. For h in H write

    R(h)=|{t in X : th in Y minus X}|,
    I(h)={w in Y : w h w = h^(-1)}.

All t counted by R(h) lie in I(h), and multiplication by h sends them injectively to elements th in I(h) outside X. The two sets are disjoint, hence

    2 R(h) <= |I(h)|.                               (3)

For each representation h=tu, t in X and u in Y minus X, we have the following counting bound:

    |I(h)| <= F |P:C_P(u)|.                         (4)

Indeed every w in I(h) satisfies w t u = u t w, so a=w t in P is inverted by u. Hence u^a=u a^2, using right conjugation. The map w -> u^(wt) from I(h) takes at most |P:C_P(u)| values. Each fiber has size at most F: equality of images fixes (wt)^2 and thus fixes w t w=(wt)^2 t. As w ranges over the exterior coset Px the number of elements conjugating t to a specified conjugate is either zero or |C_P(t)|=F. This proves (4).

Combining (3) and (4), for every pair counted by R(h),

    |C_P(u)|/|P| <= F/(2 R(h)).

Thus the sum of these weights over all R(h) representations is at most F/2. Summing over h in H and using |X|=|P|/F gives

    (N-1)|X| <= F |H|/2,
    N-1 <= F^2 |H|/(2|P|),

which proves (1).

## Refined bound for 2-groups

The same argument has a more direct centralizer interpretation. In the proof fix h=tu and put

    C=C_P(h), A=C_P(t), B=C_P(u), L=A intersect B.

Every w in I(h) belongs to t C (both t and w invert h), so |I(h)|<=|C|. The subgroup C intersect B is L, and hence

    |I(h)| / |P:B| <= |L| |CB|/|P| <= F.           (5)

For a finite 2-group, unless both L=A and CB=P, the right side is at most F/2: subgroup indices and the size of the product set CB are powers of two. Consequently if every h in H has no representation with both

    C_P(t) <= C_P(u),     C_P(h) C_P(u)=P,          (6)

then the same summation with F/4 rather than F/2 proves the sharp conjecture. More generally, let E be the subset of H admitting at least one representation satisfying (6). Since the per-representation weight bounds hold simultaneously, we obtain the quantitative estimate

    N-1 <= F^2 (|H|+|E|)/(4 |P|).                  (7)

This isolates the possible loss entirely in the centralizer-factorization pairs (6). In such a pair, let U=u^P and J=h^P. The second equality in (6) implies C_P(u) is transitive on J, and C_P(h) is transitive on U (reverse the subgroup product). Every element of U inverts every element of J by conjugating these transitivity facts. Their product lies in X; moreover

    |J|=|C_P(u)|/F,  |U||J|=|X|.

Thus the multiplication map J x U -> X is bijective. Conversely, if multiplication from the two classes J x U gives a bijection onto X and h=tu, then the stabilizer of (h,u) under diagonal conjugation equals C_P(t), proving both conditions (6). This describes E by **unique conjugacy-class factorizations of X**. No assertion bounding |H|+|E| by |P| is made here; it need not hold for purely combinatorial reasons.

## Unrestricted sharp theorem when the normal-closure quotient is not elementary abelian

Now suppose P is a finite 2-group, and let K=<[p,x]:p in P>, Q=P/K. The group K is normal in G and G/K is the direct product Q x <xK>. If h=tu with t in X and u exterior involution, its image q in Q squares to one: every t projects to xK, whereas u projects to q(xK). Thus

    |H| <= |K| |{q in Q:q^2=1}|.

Moreover if h admits an exceptional representation (6), both C_P(h) and C_P(u) project into C_Q(q). Their product is P, so C_Q(q)=Q. Therefore

    |E| <= |K| |{q in Z(Q):q^2=1}|.

If Q is nonabelian, at most 3|Q|/4 elements square to one (including the identity), and |Z(Q)|<=|Q|/4. The first fact follows because if I={q:q^2=1} had more than 3|Q|/4 elements, then for any a in I the set I intersect aI would have more than |Q|/2 elements, all commuting with a. Hence a would be central, and I would generate an elementary abelian group, contrary to assumption. The center bound follows since a group with cyclic quotient by its center is abelian. Consequently |H|+|E|<=|P|.

If Q is abelian but not elementary abelian, its 2-torsion subgroup has index at least two, so each of |H|, |E| is at most |P|/2. Again |H|+|E|<=|P|. In both cases formula (7) proves the sharp inequality

    N <= 1+F^2/4   whenever P/K is not elementary abelian.

This result does not require Phi(K) to be abelian or central, and is independent of the earlier Frattini approach. Together the two new theorems force every counterexample to have elementary abelian P/K, noncentral Phi(K), and F>=64.

## Relation to previous work and open gap

Earlier work in this problem directory established sharp upper bounds for many subclasses, most recently all central Phi(<[p,x]>), and every F<=32. The present argument does not rely on any of those results and applies to arbitrary finite groups. It uses the elementary pair-product/inverting-involution counting idea familiar from the Brauer-Fowler method; compare the historical exposition https://mathshistory.st-andrews.ac.uk/LMS/brauer_lms_obit.pdf and Guralnick-Robinson, arXiv:1807.00965. A scoped search for the specific upper bound on the number of exterior involution classes in terms of one fixed subgroup located no direct equivalent. No comprehensive novelty claim, formal verification or independent review is made.

The remaining goal is the exact coefficient 1/4 when Q is elementary abelian and Phi(K) is noncentral, rather than quadratic growth. Formula (7) provides a concrete frontier via class factorizations, potentially independent of the Frattini-subgroup reductions. The original linked questions were previously disproved; this does not increase the count of distinct original solutions.
