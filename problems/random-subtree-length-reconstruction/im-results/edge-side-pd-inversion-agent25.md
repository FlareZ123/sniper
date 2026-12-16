# Edge-side inversion and reconstruction from an identifiable internal split

Agent25, 2026-12-03, continuation of issue #2841, lease 51a83ebd645b902d6bdd92568945a7f19ecfe13b. Analytic partial results for Evans–Lanoue deterministic reconstruction; no original-count increment. Rooted factorization is [Eisenstein reconstruction](rooted-pd-eisenstein-agent25.md), exact proof pin 1293b0f46b727d086051ec83e9d5727782b77fcc.

## 1. Setting

Let T be a reduced positive-real-edge-weight tree on n>=4 leaves X. All nonleaf vertices have degree at least three. Write l(S) for the length of the hull of a set of leaves, with l(empty)=l(singleton)=0, and let W_j be l(first j leaves of a uniformly random permutation). Put L=W_n, B_k=L-W_(n-k) for 1<=k<=n-2, and A=B_1. Each internal edge e of length a_e determines two oriented sides S (the leaf sets of its two components), each of size at least two. Write p_x for the pendant length of x. For an omitted C of size k<=n-2 the deficit is

    L-l(X\C) = sum_(x in C) p_x + sum_((e,S): S subset C) a_e.       (1)

Indeed an edge is absent from the hull of the complement exactly when its entire leaf side is omitted. At most one side of each edge lies in proper C. The last leaf's pendant is A; given C, its conditional average is sum p_x/k.

Define U_Y(z,t)=sum_(J subset Y) z^|J| exp(t l(J)) for any Y subset X. Rooted F_v^Y is the analogous sum with hull of J union {v}. Both live in R[[t]][z]. The previous theorem recovers a reduced rooted marked tree from F_v^Y by unique factorization of its planted Eisenstein branches.

## 2. Observable unique omission and internal-side certificate

**Theorem 1.** If for some 2<=k<=n-2 the law of B_k has a value b of probability exactly 1/binom(n,k), and the side test below is positive, then the full random-length law identifies T among arbitrary reduced positive weighted competitors. No pendant length or parent multiplicity need be unique. The identified side can have arbitrarily many internal vertices.

A value b of this probability specifies exactly one omitted set C of k leaves (unlabeled); condition on B_k=b. For 2<=s<=k define lambda_s to be the sum of lengths of all oriented internal sides of size s contained in C. By (1), uniform last j-subsets of C and uniform last leaf in C give

    binom(k,j) E[B_j-j A | B_k=b]
        = sum_(s=2)^j binom(k-s,j-s) lambda_s,       2<=j<=k.    (2)

The triangular system with diagonal 1 uniquely recovers all lambda_s. The observable side test is lambda_k>0. This means C itself is an internal edge side. In a reduced tree each internal split is unique (distinct edges on a degree-two chain would be the only duplication); so lambda_k is exactly its stem length a. In particular k=2 only requires b>2 E[A|B_2=b]. If lambda_s=0 for s<k, the side is a terminal star, but that restriction is not needed here.

Let D=X\C, with |D|>=2. Write e=uv, u in C's component, v in D's component. Both endpoints lie in the hull of their respective leaf sets, since removal of e leaves degree at least two at each endpoint and every resulting branch contains a leaf. Conditional on B_k=b, the first |D| leaves are D in uniform order and the tail C is uniform. Once D has been fully included, the length added by a nonempty J subset C is a+l({u} union J). Thus the observable polynomial

    P = sum_(j=0)^k binom(k,j) E[exp(t(W_(n-k+j)-W_(n-k))) | B_k=b] z^j

equals 1+exp(ta)(f-1), where f=F_u^C. Recover f=1+exp(-ta)(P-1) and use rooted Eisenstein reconstruction to recover the C component with distinguished u. Its unrooted U_C follows by taking hulls in that reconstructed component. The prefix conditional marginals give U_D, and unconditional marginals give U_X. Every subset meeting both sides has hull length exactly a plus the two rooted lengths. Hence

    U_X-U_C-U_D+1 = exp(ta)(f-1)(g-1),  where g=F_v^D.          (3)

Since f-1 is nonzero, (3) recovers g uniquely by exact division in R((t))[z]; existence ensures the quotient is polynomial. Factor g by the rooted theorem and join the two recovered roots by length a. Every step uses only the law, including the side certificate; an arbitrary equal-law competitor yields the same tree. QED.

Example: three binary cherries with all pendant lengths 1 and stems of lengths 1,2,3 to a central vertex. All six pendant values and all three parent multiplicities repeat, but each exceptional two-omission value 3,4,5 is unique, and the theorem applies. Nonterminal examples follow directly from the same criterion.

## 3. Weighted edge-side deletion spectrum from the complete law

**Theorem 2.** For every s=2,...,n-2, the unrooted random-length law determines the length-weighted sum of the entire random-length laws of the complement subtrees of all oriented internal sides of size s, with their original multiplicities.

For 2<=k<=n-2 and 0<=j<=n-k, let phi be any real-valued test function of the ordered prefix hull trajectory of j labels (the empty and one-leaf trajectories are zero). Define

    D_(k,j)(phi) = binom(n,k) (n-k)_j E[(B_k-k A) phi(W_2,...,W_j)],

where (m)_j denotes the falling factorial. Conditional on the omitted C and ordered prefix J of j labels in X\C, the last leaf is uniform in C, independently of J. Hence (1) gives

    D_(k,j)(phi)
       = sum_(|C|=k) sum_(ordered J in X\C, |J|=j)
                   sum_((e,S): S subset C) a_e phi(J).

Swap sums. For fixed side S of size s and ordered J disjoint from S, the number of eligible C is binom(n-s-j,k-s). Therefore

    D_(k,j)(phi) = sum_(s=2)^k binom(n-s-j,k-s) V_(s,j)(phi),     (4)

    V_(s,j)(phi) = sum_((e,S): |S|=s) a_e
                    sum_(ordered J in X\S, |J|=j) phi(J).

For fixed j, invert triangularly in k=2,...,n-j (also k<=n-2). Taking j=n-s gives exactly the weighted complete trajectory law on complement subtrees, after dividing by (n-s)!. All ordered trajectories occur with positive probability, so testing indicators recovers the finite weighted law measure. This is stronger than the aggregate split-length spectrum from expectations: V_(s,0)(1) is that oriented total, while V_(s,n-s) recovers the full mixture, not merely its means.

In particular, replacing (n-k)_j by binom(n-k,j) and phi by exp(t W_j) produces the polynomial

    V_s(z,t) = sum_((e,S): |S|=s) a_e U_(X\S)(z,t).             (5)

The same triangular inversion works for each coefficient. No uniqueness of edge sizes or any equal pendant assumption is needed.

## 4. A coprime singleton split reconstructs lattice-weighted trees

**Theorem 3.** Suppose all observed hull lengths lie in delta Z for some delta>0. If for some 2<=s<=n-2 with gcd(s,n-s)=1, the observable oriented total V_s(0,t) equals delta, then T is uniquely identified among all reduced positive weighted trees. In particular a unit-weight tree having an internal split of coprime side sizes occurring for exactly one edge satisfies this criterion (e.g. prime n and a uniquely occurring split size).

First, the lattice condition is intrinsic to the law and forces all edge lengths in delta Z in every reduced realizing tree. Pendants are in delta Z from A. For any internal edge uv choose x,y from two distinct branches at u away from v, and z,w from two distinct branches at v away from u. Their two pair hulls meet the respective endpoints and are disjoint, so

    a_e = l({x,y,z,w})-l({x,y})-l({z,w}),

a difference of observed support values, hence in delta Z. Every positive edge is thus at least delta.

Consequently V_s(0,t)=delta certifies exactly one oriented side C of size s and edge length a=delta. Since d=n-s differs from s (coprime sizes >=2), its complementary side D is the unique side of size d. From (5), obtain U_D=V_s/a and U_C=V_d/a. Their top coefficients give L_C and L_D, the hull lengths of their full leaf sets. These are also the full rooted lengths at the split endpoints u,v.

By (3), divide by exp(ta) and z^2 to obtain the product of (f-1)/z and (g-1)/z, of degrees s-1 and d-1. Normalize their leading coefficients exp(t L_C), exp(t L_D) to make both monic. At t=0 their respective reductions are

    f_0(z)=((1+z)^s-1)/z,
    g_0(z)=((1+z)^d-1)/z.

These monic polynomials are coprime over R because gcd(s,d)=1: a common complex root would give a nontrivial common root of unity of orders s and d (z=0 has nonzero values s,d). The monic factors with these reductions are unique over R[[t]][z]. To see this directly, if two candidate factorizations first differ at order t^r, compare that coefficient: g_0 delta_f+f_0 delta_g=0, where deg delta_f<s-1, deg delta_g<d-1. Coprimality forces both differences zero, contradiction. Existence follows from T. Recover f,g by reversing normalization, root-factor each, and rejoin with length a. All conditions and inputs observable also for non-lattice competitors, since the lattice property itself was proved intrinsic. QED.

Theorem 3 does not require the omission loss of either side to be a singleton, unlike Theorem 1. More generally the same coprime factor argument works whenever both complementary U_C,U_D, their sizes and a can be isolated from the law. The unresolved non-coprime case has genuinely shared reductions; do not assume arbitrary Hensel-factor allocation unique. At a balanced split, (5) gives the sum U_C+U_D (a balanced edge is unique), so the product in (3) is still accessible but separate root-factor allocation needs additional information.

## 5. Evidence and limits

[Exact diagnostic](../sims/edge_side_pd_agent25.py), run beside rooted_pd_eisenstein_agent25.py, computes every input hull by unions of actual paths. It independently builds the observable nested-suffix means, triangularly recovers the side test, derives both rooted polynomials by the division formulas, and factors them over Q[q,z]. Separately it inverts the entire coefficient histogram in (4)/(5) and compares it against direct edge-side enumeration. Seed 20261203: 97 trees, 155 unique omission edge-side reconstructions (79 nonterminal), 52 oriented coprime singleton-split checks; all exact comparisons PASS. The Hensel uniqueness proof is analytic; the diagnostic checks the cross-product and reduction coprimality, not a separate formal-series Hensel implementation.

These results address a broad repeated-pendant obstruction of the earlier rooted-Eisenstein criterion and yield new mixture-valued information for the general problem. They do not prove full deterministic reconstruction: a tree can have every pendant length and parent multiplicity repeated and no eligible isolated edge side or coprime singleton lattice split. The earlier published source and Lin abstract are documented in [source scope](../resources/source-scope.md). Full Lin body not available; external priority and independent review remain pending. No new original-solution count.
