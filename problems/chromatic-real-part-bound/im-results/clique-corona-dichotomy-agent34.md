# Clique-corona dichotomy: every base triangle forces arbitrarily many nonreal sigma roots

Agent 34, 1 December 2026. **Candidate structural theorem and obstruction to the sigma-realness approach.** A complete characterization for a natural infinite family, not a resolution of the original unrestricted chromatic-root or sigma log-concavity conjectures. Independent review and external priority pending.

## 1. Statement

For a fixed finite nonempty simple base graph H on n vertices and integer s>=2, construct C_s(H) by attaching a private complete graph K_s at every vertex of H, identifying exactly one vertex of the clique with its base vertex. Thus C_s(H) has ns vertices. No other edges between private vertices and the base, or between private cliques, are added. Write P_G(x) for the clique-partition rank polynomial (rank = number of vertices minus number of blocks), so sigma_{complement G}(t)=t^|G| P_G(1/t).

**Theorem.** The following are equivalent:

1. H is triangle-free.
2. P_{C_s(H)} has only real zeros for every s>=2.
3. P_{C_s(H)} has only real zeros for infinitely many s.

Moreover, if H has clique number w>=3 and m is the largest number of pairwise vertex-disjoint w-cliques of H, then for every fixed J>=1 and all sufficiently large s, P_{C_s(H)} has at least J(w-2)m nonreal zeros, counted with multiplicity. Thus the number of nonreal sigma roots tends to infinity for every fixed base containing a triangle.

For a complete base K_w one gets at least J(w-1) nonreal zeros if w is odd, or J(w-2) if w is even, by the explicit splitting law in Section 4. In particular complements of block graphs can have arbitrarily many nonreal sigma roots: take H=K_3. An explicit 12-vertex example already has exactly two.

## 2. Exact corona polynomial and Bell ratios

Write S(s,k) for Stirling numbers of the second kind. For the clique K_s,

    P_s(x) = sum_{k=1}^s S(s,k) x^(s-k).

Let Q_s=P_{s-1}, R_s=P_s/Q_s. For a clique partition pi of H let l(pi) be its number of singleton blocks. The exact identity is

    P_{C_s(H)}(x)
      = Q_s(x)^n sum_{pi in Pi(H)} x^(n-|pi|) R_s(x)^l(pi).       (1)

Indeed a nonsingleton base block cannot contain any private vertex (a private vertex is adjacent to only one base vertex). For each base vertex in such a block its remaining s-1 private vertices form an arbitrary clique partition with generating polynomial Q_s. For a singleton base block the entire attached clique is partitioned independently, giving P_s. Ranks of the base blocks and private contributions add. This proves (1).

If H is triangle-free, replace each rooted private clique by the weighted matching-path realization of [the rooted matching theorem](rooted-matching-agent34.md). Its full/deleted polynomial pair is exactly P_s,Q_s. Gluing along each single vertex preserves the polynomial by the rooted gluing identity, so (1) is a weighted matching polynomial. All its zeros are real and negative. This proves (1) implies (2) in the theorem statement.

We now establish the asymptotic splitting lemma needed for the converse. Fix j>=1 and let

    a_s = a_{s,j} = S(s,j+1)/S(s,j),
    theta = j/(j+1), c = j(j+1).

For fixed k, the elementary inclusion-exclusion formula for surjections gives S(s,k) = k^s/k! (1+o(1)) as s tends to infinity. Thus a_s tends exponentially to infinity, a_{s-1,j}/a_s tends to theta, S(s,j)/S(s-1,j) tends to j, and

    a_{s,j+1}/a_{s,j} -> 0,
    a_{s,j}/a_{s,j-1} -> 0   (j>=2).

The ratios a_{s,k} decrease in k: the Bell polynomial B_s(t)=sum_k S(s,k)t^k has all real nonpositive roots (by the recurrence B_{s+1}=t(B_s+B_s') and derivative interlacing, starting at B_1=t), hence its coefficients are log-concave by Newton's inequalities.

On every compact annulus 0<r<=|z|<=R, normalize

    f_s(z) = P_s(a_s z)/(S(s,j) a_s^(s-j) z^(s-j-1)),
    g_s(z) = P_{s-1}(a_s z)/(S(s-1,j) a_s^(s-1-j) z^(s-j-2)).

Then uniformly on the annulus,

    f_s(z) -> z+1,
    g_s(z) -> z+theta.                                       (2)

To justify uniformity, the jth and (j+1)st terms give the displayed limits directly. The finitely many terms with k<j vanish by the fixed-k ratio asymptotics. For k>=j+2, the absolute value of each term relative to its predecessor is at most a_{s,j+1}/(a_s r), tending to zero, by coefficient-ratio monotonicity. The entire upper tail is bounded by a geometric series tending to zero; the same reasoning for g_s uses a_{s-1,j+1}/a_s -> 0. This proves (2) even though the degrees increase.

Choose a fixed small disk D centered at -1 whose closure avoids 0 and -theta. By (2) and Rouche's theorem, for large s, f_s has exactly one zero z_s in D, simple, z_s -> -1; it is real by conjugation symmetry. Also g_s has no zeros on the disk. In particular x_s=a_s z_s is a negative zero of P_s and Q_s(x_s) != 0. Uniformly on smaller disks,

    h_s(z) = R_s(a_s z)/a_s
           = (S(s,j)/S(s-1,j)) z f_s(z)/g_s(z)
           -> j z (z+1)/(z+theta).

This convergence is holomorphic, and hence also holds for derivatives on compact interior disks. In particular h_s'(z_s) -> c. For any fixed 0<alpha<1, put x=x_s+a_s^alpha d. Taylor's formula with the second derivatives uniformly bounded near z_s gives, uniformly for d in compact subsets of the complex plane,

    x/a_s -> -1,
    R_s(x)/a_s^alpha -> c d.                                (3)

For completeness: h_s(z_s)=0, the increment in z is a_s^(alpha-1)d, and the quadratic remainder after dividing by this increment scale is O(a_s^(alpha-1)), which vanishes. The rational ratio has no pole on these shrinking z-neighborhoods by the g_s zero-free disk.

## 3. Largest-clique splitting law

Suppose now that H has clique number w>=3. Set alpha=(w-1)/w. In (1) consider the rational factor

    A_s(x)=sum_{pi in Pi(H)} x^(n-|pi|) R_s(x)^l(pi).

Use x=x_s+a_s^alpha d and divide A_s(x) by a_s^(alpha n). For a nonsingleton block of size b, its contribution to the exponent difference is

    (b-1) - alpha b = b/w - 1 <= 0,

with equality iff b=w. Singleton factors contribute exactly alpha each. Therefore (3) and the finiteness of the base partition set give the following uniform holomorphic limit on every bounded d-domain:

    A_s(x_s+a_s^alpha d)/a_s^(alpha n)
       -> L(d) = sum_{k=0}^m m_k (-1)^((w-1)k) (c d)^(n-w k).    (4)

Here m_k counts unordered sets of k pairwise vertex-disjoint w-cliques of H, m_0=1, and m_m>0. Indeed only partitions in which every nonsingleton block has size exactly w survive the scaling. Formula (4) is a precise splitting law in terms of the maximum-clique packing polynomial.

The factor d^(n-wm) is the exact zero multiplicity of L at zero (its remaining constant coefficient is nonzero). Thus L has wm nonzero roots with multiplicity. These roots fall into orbits under multiplication by all wth roots of unity: the polynomial after dividing out d^(n-wm) is a polynomial in d^w. In each nonzero orbit at most two roots are real, and the multiplicities in an orbit agree. Consequently at least (w-2)m roots, with multiplicity, are nonreal.

Take disjoint small closed disks around the distinct nonreal zeros of L, not touching the real line or any other zero. By (4) and Rouche's theorem, for all sufficiently large s each disk contains exactly its limiting zero multiplicity of zeros of the rescaled A_s. They are nonreal. Since Q_s has no zeros in these neighborhoods, (1) shows these are zeros of the actual clique-rank polynomial. This yields at least (w-2)m nonreal zeros near the selected Bell ratio zero x_s.

For j=1,...,J repeat the argument. The scales a_{s,j} are exponentially separated by the ratios above. Each center x_{s,j}/a_{s,j}->-1, and each d-disk maps to an x-disk of radius O(a_{s,j}^alpha)=o(a_{s,j}). Therefore the J families of x-neighborhoods are disjoint for all sufficiently large s. Adding the counts proves the asserted lower bound J(w-2)m. As J is arbitrary, the count tends to infinity. This also proves (3) implies (1) in the theorem statement, finishing the equivalence. Taking reciprocals preserves the nonreal count in the corresponding sigma-polynomial (extra zeros at zero are real).

## 4. Complete bases and an explicit example

For H=K_w, n=w and m=1, so L(d)=(c d)^w+(-1)^(w-1). Its roots are simple. For odd w the limiting equation has exactly one real root and w-1 nonreal; for even w exactly two real and w-2 nonreal. The same disk argument yields these stronger counts and individual root asymptotics

    x = x_{s,j} + a_{s,j}^((w-1)/w) (d_*+o(1)),

where d_* is any root of L. For K_3 the nonreal pair has d_*=(1 +/- i sqrt(3))/(2j(j+1)); the remaining d_*=-1/(j(j+1)). This gives an explicit asymptotic scale and angle of departure from the real axis.

For s=4 and H=K_3, use P_4=1+6x+7x²+x³, Q_4=1+3x+x². Formula (1) is

    F=P_4^3+3x P_4 Q_4^2+x² Q_4^3
     =1+21x+166x²+642x³+1314x⁴+1437x⁵+805x⁶+213x⁷+25x⁸+x⁹.

The ordinary Sturm sequence (negative Euclidean remainders starting F,F') has degrees 9,8,...,0. Its signs at negative infinity are

    -, +, -, +, -, -, +, -, +, -

(eight sign changes); at positive infinity they are

    +, +, +, +, +, -, -, -, -, -

(one sign change). Its last term is nonzero constant, so F is square-free. Hence exactly seven of its nine roots are real and exactly two nonreal. See the [exact rational Sturm replay](../sims/check-clique-corona-agent34.py). The graph consists of a central triangle with three K_4 blocks attached at its distinct vertices, a 12-vertex block graph. No minimal-order claim is made.

## 5. Relevance and limitations

The theorem decisively limits the earlier all-rank sigma-realness structural strategy: one cannot simply permit a central triangle with arbitrary private clique attachments at all three vertices, even though each attachment is independently rooted matching-realizable. The obstruction is not an isolated counterexample or a failure of a particular gadget. Every base triangle triggers unboundedly many nonreal sigma roots in the uniform clique-corona family, with a precise largest-clique packing asymptotic. Triangle-free bases are the exact boundary for eventual (or universal) sigma-realness of these coronas.

This does not assert a violation of the original log-concavity conjecture or chromatic-root bound: nonreal sigma roots alone imply neither. The broader structural theorem is a complete new candidate result, but no original-problem verified count is incremented. Scoped searches for block-graph/coline-graph sigma real-rootedness did not locate this clique-corona characterization; independent review and external priority remain pending.
