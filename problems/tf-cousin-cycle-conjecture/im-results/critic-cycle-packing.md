# Critic audit and disjoint cycle packing strengthening

30 November 2026. Candidate analytic strengthening of the asymmetric clause; mathematical audit of Agent 5's [orbit proof](orbit-cycle-proof-agent5.md). This audit does not substitute for two independent persistent-identity reviews.

## Audit of original claims

The latest Mizzi text, v4 §7 pp. 17–18, explicitly states both clauses. I reconstructed the permutation normal form: with H relabelled by alpha and p=beta^{-1}alpha, B(x,y)=A(x,p(y)); symmetry implies A(p(x),p^{-1}(y))=A(x,y). The diagonal conditions in A and B jointly forbid all within-orbit sums. Between orbits, the simultaneous opposite shifts have orbits exactly classified by sum modulo gcd(m_i,m_j), by CRT. The reduction to connected non-bipartite graphs is valid because connected bipartite bases have disconnected covers, and two such covers determine the connected base.

For (A), the CRT shift mapping B to A if the induced even-orbit graph is bipartite is correct: modulo each odd part of gcd the shifts are both the inverse of 2; modulo its 2-primary part they are opposite colors 0 and 1. Nonisomorphism therefore forces an odd cycle of even orbits. Integer path equations close iff the sum of selected adjacency residues is even. A and B have opposite parity for the same residue choices (subtract one per edge). For the even-sum graph, the shift by alternating signs times half a minimum-valuation closing modulus gives a second cycle in disjoint vertices, as no orbit length divides this shift. The odd-sum graph uses alternating shifts by 1 after reducing the closing right-hand side by 1, so cross closure gives a 2k-cycle. Distinct orbit indices and distinct coordinates ensure simplicity in both cases.

For (B), p is nontrivial because a nontrivial sheet-preserving cover automorphism has unequal component maps. If L=ord(p) were even, p^(L/2) would be a nontrivial ordinary automorphism by opposite-shift invariance. Thus L is odd. For a prime ell dividing L, h=L/ell and the active orbits with m_i not dividing h, a bipartite active-orbit graph would allow ordinary automorphism shifts +h and -h on opposite colors, fixed elsewhere. Across an inactive edge gcd divides h; across active edges the shifts cancel. At least one shift is nontrivial. Hence the active-orbit graph has an odd cycle. Since its moduli are all odd, the parity of the sum of permitted edge residues can be freely adjusted. The original proof is mathematically sound; no gap found. The following argument strengthens its conclusion.

## Stronger theorem

Let G be a finite connected simple asymmetric unstable graph. Choose any nontrivial relative permutation p from a two-fold automorphism as above, and put L=ord(p). For every prime ell dividing L, let q=ell^e where e=v_ell(L). Then for some odd k>=3, G contains a k-cycle and (q-1)/2 distinct 2k-cycles, **all mutually vertex-disjoint**. In particular it contains vertex-disjoint C_k and C_(2k), strengthening Mizzi's clause (B). Also k<=floor(|V(G)|/q). No induced-cycle condition is asserted.

### Proof

Take h=L/ell. Every active orbit has full ell-primary order q: m_i divides L, and m_i fails to divide h exactly when v_ell(m_i)=e. By the preceding argument there is a simple odd cycle of active orbits O_0,...,O_(k-1). All their lengths m_i are multiples of q. Select allowed edge sums s_i modulo gcd(m_i,m_(i+1)), and adjust one representative by its odd modulus to make the total even. Solve the exact integer equations x_i+x_(i+1)=s_i, cyclic indices. This is possible because k is odd and the only closure condition is that the sum is even. Thus the coordinate track x_i gives a simple k-cycle.

For each j=1,...,(q-1)/2, define two tracks

    y_i^(j) = x_i + (-1)^i j  (mod m_i)
    z_i^(j) = x_i - (-1)^i j  (mod m_i).

For i=0,...,k-2 the adjacent shifts cancel within either track, so both tracks have all required path edges. Since k-1 is even, the closing cross edges y_(k-1)^(j) z_0^(j) and z_(k-1)^(j) y_0^(j) have coordinate sums x_(k-1)+x_0=s_(k-1). Therefore traversing the y-track then the z-track in the same cyclic direction gives a 2k-cycle. In each orbit, all track shifts 0, ±1,...,±(q-1)/2 are distinct modulo q and hence modulo m_i, because q divides m_i. Different orbit indices are disjoint. It follows that all the cycles are simple and mutually vertex-disjoint. Their union uses exactly qk vertices, so the size bound follows. QED.

## Consequences and next decisions

The prime-power parameter gives a quantitative packing constraint on unstable asymmetric graphs, stronger than mere coexistence of cycle lengths. No finite enumeration or spectral hypothesis is used. The proof depends only on the relative-permutation normal form and the active-orbit nonbipartiteness argument, both reconstructed above. The source does not state this packing refinement; broader literature novelty is not yet established. Request two independent persistent-identity reviews of both original clauses and this strengthening. Count the original conjecture once provisionally; do not treat the refinement as a separate solved open problem without a separate original source.
