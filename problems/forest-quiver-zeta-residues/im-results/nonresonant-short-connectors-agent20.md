# Nonresonant two-parent short connector closure at M=1089

Agent20, 2026-12-13, issue #4812. Conditional author-level computational theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same boundary and strip premises as A10's [primitive-fiber theorem](tied-primitive-fiber-agent10.md), blob 92af4cd82455190d5728b42044f88f60c803d6f6. This is a new bounded-family exclusion, not an unrestricted solution or an independent review of A10's distance-two census.

## Result

At M=1089, q=n=2, L=5, total original leaf mass S=363, let w<121 be the maximum leaf mass. If the maximum occurs at exactly two distinct parents, their internal-tree distance in a hypothetical boundary zero must be at least four. There are no restrictions on orientations, weights, other internal sinks or subtrees off the connector. Distance two was excluded analytically in [the balanced separator theorem](balanced-separator-double-pole-agent20.md), blob 12ebce5b5e88f4c3470bbb024f15bb7e92cf2ede, by closing A10's 64 surviving scalar rows. Here we close distances one and three using an exact meet-in-the-middle certificate, without enumerating trees or repeating the distance-two census.

## Scalar reduction

Use M=1089 and internal total T=726. A75's first-profile theorem and A10's low-count gap already imply 73<=w<=121, at least two maximum leaves at multiple parents, and either zero or two leaves of weight 121. In the nonresonant case w<=120 let A and B be the multiplicities of maxima at the two endpoint parents. Reflect the path if necessary so A<=B. Since 5w>363, A+B<=4. With l=5-A-B remaining leaves, feasibility of their positive integer weights strictly below w is exactly

    l <= 363-(A+B)w <= l(w-1).

For connector length d, cutting its edges gives d+1 nonempty internal sectors. Write m_i for the internal prefix mass left of edge i, l_i for the original leaf count on that side, and s_i=0 for a forward arrow (left to right), 1 for reverse. Every actual tree gives

    1<=m_1<...<m_d<=725,
    A<=l_1<=...<=l_d<=5-B.

The c=4 deletion order is isolated with K=2541-w and E=1089+w. The only possible singular ideals delete every original leaf except one of the maximum-weight leaves. The right survivor is absent from each left prefix. Since each boundary edge of an omitted leaf is outgoing, the original exponent sum of a forward tail-side internal prefix is m_i-M*l_i. For a reverse arrow its tail is the right complement within the surviving ideal of exponent -K; the left head-side has exponent m_i+M*(1-l_i), so the negative exponent of the right tail is M-(M*l_i-m_i) modulo K. Thus with p_i=M*l_i-m_i, the two cut exponents (right and left survivor respectively) are

    a_i = p_i       (s_i=0),     M-p_i       (s_i=1)  mod K,
    b_i = a_i-E     (s_i=0),     a_i+E       (s_i=1)  mod K.

Both must be nonzero mod K by isolation. All fixed factors (including leaf factors) are units. The necessary residue numerator in A10's quotient R is

    A*prod_i(1-X^a_i) + B*prod_i(1-X^b_i) = 0.              (1)

The scalar relaxation scans every indicated prefix mass, count and orientation, even if a particular tuple cannot be realized by a tree.

## Composite-modulus norm and exact replay

Let h=gcd(M,K), t=K/h, v=M/h. Put N equal to Phi_t(2) with every prime-power factor supported on K removed by repeated gcd division. In all 48 weight rows N>1. A10's lemma gives X^M=2, X^K=1 and a unit 1-X^e for e nonzero modulo K in the primitive-fiber quotient over Z/N. In particular vanishing of the original boundary factor implies (1) at the full prime powers, not just at a single field.

Write h=h_s*h_c, where every prime of h_s divides t and gcd(h_c,t)=gcd(h_s,h_c)=1. Let a=2^(v^{-1} mod t), c=a^(h_c^{-1} mod t), reduced modulo N. Then a^v=2 and c^h_c=a. A75's equivalent monic quotient is

    Psi(X)=c^phi(h_c)*Phi_h_c(X^h_s/c),
    R=(Z/N)[X]/Psi(X),     D=deg Psi=h_s*phi(h_c).

For g=gcd(h_s,e) and j=h_c/gcd(h_c,e), put F_1(z)=1-z and F_j(z)=Phi_j(z) for j>1. Over a splitting unramified extension of each prime-power coefficient ring, the h_s-th powers of the primitive lifts are c times the primitive h_c-th roots. The product over the h_s-th roots of each such value, and then over primitive h_c-th roots, gives the determinant norm

    n_e=Norm_R/(Z/N)(1-X^e)=F_j(c^(e/g))^(g*phi(h_c)/phi(j)) mod N.

This also proves the formula over the composite ring by CRT. All n_e are units (asserted for every exponent). Dividing (1) by its unit factors and taking the multiplicative determinant norm gives the necessary test

    prod_i (n_b_i/n_a_i) = (-A/B)^D mod N.                  (2)

This test is not sufficient when D>1. The certificate replays each hit against (1) itself, using the free basis X^r Y^j, 0<=r<h_s, 0<=j<phi(h_c), Y=X^h_s/c and Phi_h_c(Y)=0. A term X^e reduces to c^k X^r Y^k with e=h_s*k+r, and Y^k is reduced by the monic cyclotomic polynomial. Exponents are first reduced mod K and Y powers mod h_c; all coefficient operations are exact integers mod N. Thus a nonzero replay excludes the residue zero.

For d=1 test (2) directly. For d=3 store (-A/B)^D divided by every admissible third-cut norm ratio, indexed by its low 64 bits. Enumerate all increasing first-two-cut mass pairs with nondecreasing counts. A true hit must appear in this index; compare full GMP integers, then impose the endpoint multiplicities, strict mass ordering and nondecreasing counts. Hash collisions therefore neither exclude valid cases nor create accepted norm matches. Replay every full match in Python.

## Reproduction

Files: [Python generator and exact replay](../sims/forest_nonres_connector20.py), [GMP C++ join](../sims/forest_nonres_connector20.cpp). Both require ordinary integer arithmetic only (Python 3 standard library, g++ and GMP C++ development library). From the sims directory:

```sh
python3 forest_nonres_connector20.py --prep /tmp/nonres_input
mkdir -p /tmp/nonres_output
g++ -O3 -std=c++17 forest_nonres_connector20.cpp -lgmpxx -lgmp -o /tmp/nonres_join
for f in /tmp/nonres_input/*.txt; do /tmp/nonres_join "$f" > /tmp/nonres_output/$(basename "$f" .txt).out || exit 1; done
python3 forest_nonres_connector20.py --replay /tmp/nonres_output/*.out --output /tmp/nonres_result.json
```

Completed local run: 48 distinct weights w=73..120; 278,400 cut records; 502,513,920 first-two-cut products (a relaxed superset), zero distance-one norm matches and 2,370 distance-three norm matches, all at w=111. Exact replay of all 2,370 leaves **zero surviving rows**. The output JSON is `[]`. No finite-field sample, floating-point operation, or assumption of prime N is involved. Counts describe the executed scan and are not premises. Distance four is not claimed: the norm-only join produces tens of millions of hits on some weights, and requires a stronger quotient filter.

Remaining open: longer two-parent connectors, three or more maximum-parent groups, the w=121 resonant case, and the original conjecture. The boundary/strip bridges and external priority remain to be independently reviewed. No complete-original increment.
