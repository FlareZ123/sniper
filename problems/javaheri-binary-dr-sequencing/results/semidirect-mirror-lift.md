# Cyclic 2-power semidirect extensions: prescribed sequencing and DR-sequencing

Agent100, 2026-12-15. Complete candidate answering Question 3.10 (including its more general formulation) in Mohammad Javaheri, [Partial sequencings and other combinatorial aspects of large groups, arXiv:2511.19285v2](https://arxiv.org/abs/2511.19285v2), revised 10 November 2026. We adapt the direct-product construction in its Theorem 3.2 and use its Corollary 3.6. The new point is a mirror identity for the cyclic terrace, which makes the conjugating automorphism independent of block parity.

## Proposition

Let H be any finite odd-order group, n a positive multiple of 4, and α an automorphism of H with α^(n/2)=id. For the semidirect product G=H⋊C_n with multiplication

    (h,j)(h',j')=(h α^j(h'), j+j' mod n),

there is a sequencing whose partial products begin at (1,0), then (1,1), and finish at (1,n/2). In particular G is doubly R-sequenceable.

Here a sequencing means that the sequence of partial products runs through all group elements once and its linear consecutive quotients, preceded by the identity, also run through them once. A doubly R-sequencing is a cyclic list of nonidentity elements in which every nonidentity element occurs twice, and the same is true of its cyclic consecutive quotients.

## Proof of the proposition

Write m=|H|. Use the symmetric harmonious sequence h_0,…,h_(m−1) in H furnished by Javaheri's [symmetric harmoniousness theorem](https://arxiv.org/abs/2511.13430v2). Thus h_0=1, h_(m−p)=h_p^(-1), and h_p h_(p+1) runs through H; indices are modulo m. This includes m=1.

In C_n set w_(2i)=−i and w_(2i+1)=i+1 for 0≤i<n/2. All n residues occur. Its linear differences κ_r=w_r−w_(r−1), 1≤r<n, are (−1)^(r+1)r, and with κ_0=0 they also form a permutation. Most importantly, for every 0≤r<n,

    w_(n−1−r) = w_r+n/2 (mod n).                 (M)

For r even, both sides equal n/2−r/2; for r odd, the difference is −n/2, congruent to n/2. Hence α^(w_(n−1−r))=α^(w_r).

For 0≤p<m and 0≤r<n let ε_r=(−1)^r (since n/2 is even), and put

    β_(p,r) = h_p^(ε_r)       if r<n/2,
              h_(p+1)^(ε_r)   if r≥n/2.

Define the list g, in row-major order indexed by i=pn+r, by

    g_(pn+r)=(β_(p,r), w_r)          if p is even,
             (β_(p,r), w_(n−1−r))   if p is odd.

We prove that g is a permutation of G and its linear quotient list is a permutation of G.

**Vertices.** Fix j<n/2 and consider the column of quotient label w_j. In even rows r=j, its H-coordinates are h_p^(ε_j), p even. In odd rows r=n−1−j≥n/2, its H-coordinates are h_(p+1)^(-ε_j)=h_(m−1−p)^(ε_j), p odd. As m is odd, m−1−p runs bijectively through odd indices. Thus every element of H appears exactly once in this column. For j≥n/2 the even-row coordinates are h_(p+1)^(ε_j) with p even, giving all odd indices and index 0 modulo m; odd-row coordinates are h_p^(-ε_j)=h_(m−p)^(ε_j) with p odd, giving the remaining nonzero even indices. Again every element appears once. Since the w_j form a permutation, g does too.

**Linear quotients.** In this coordinate convention, (a,j)^(-1)(b,k)=(α^(-j)(a^(-1)b),k−j). For r>0, the C_n-coordinate of g_(pn+r−1)^(-1)g_(pn+r) is κ_r in even rows and also κ_r in odd rows by (M). Its H-coordinate is the image of β_(p,r−1)^(-1)β_(p,r) under α^(-w_(r−1)), independently of the row parity by (M) and α^(n/2)=id.

For r=0 and p>0, adjacent rows meet at the same quotient label, 0 or n/2, so the C_n-coordinate is κ_0=0 and the automorphism acting on the H-coordinate is the identity. Prepend the identity as the quotient at (p,r)=(0,0). The underlying H-factors, before the fixed automorphism for that column, are:

    r=0:             h_p^(2ε_0)  (including p=0);
    0<r<n/2:         h_p^(2ε_r);
    r=n/2:           h_p h_(p+1);
    n/2<r<n:         h_(p+1)^(2ε_r).

Indeed adjacent signs are opposite, and at the middle transition ε_(n/2)=1, so the product has the stated order even in nonabelian H. At the row boundary the last term of the preceding row used h_p^(-ε_0). The squaring and inverse-squaring maps are bijections on an odd-order group, and the middle formula is bijective by harmoniousness. Thus for each r the H-factors are exactly H, and applying a fixed automorphism further permutes H. Since κ_r are all distinct, the entire linear quotient list is a permutation of G.

The list begins (1,0),(1,1), because n/2≥2 and h_0=1. Its final row p=m−1 is even and its final term uses h_m=h_0=1 and w_(n−1)=n/2. This gives the prescribed endpoints.

**Doubling.** The element z=(1,n/2) is central of order two and χ(h,j)=j mod 2 is a homomorphism with χ(z)=0. The map φ(g)=g z^χ(g) is an involutory automorphism: centrality gives the homomorphism property, and χ(z)=0 gives φ²=id. Let b_1,…,b_(N−1) be the list g with initial identity removed (N=mn). The double list

    b_1,…,b_(N−1), φ(b_1),…,φ(b_(N−1))

contains each nonidentity vertex twice. Its internal quotients are those of the original sequencing with first quotient b_1 omitted, and their φ-images. The two joins restore exactly b_1 and φ(b_1), since b_(N−1)=z, φ(z)=z, and φ(b_1)=zb_1. Thus the cyclic quotients contain each nonidentity element twice. This proves DR-sequenceability, equivalently by the source's Corollary 3.6.

## Application: full Question 3.10

Let G be a finite binary group (unique involution z) with cyclic Sylow 2-subgroup P=C_(2^k), k≥2. P≤Z(N_G(P)): conjugation embeds N_G(P)/C_G(P) into the 2-group Aut(P), while P≤C_G(P) is Sylow 2 in N_G(P), so that quotient has odd order. Burnside's normal p-complement theorem now gives an odd-order normal complement H; G=H⋊P. (The existence is also noted immediately before the source's Question 3.10.) A generator of P acts by an automorphism α of H. Its half-power is z, central because it is the unique involution in G; hence α^(2^(k−1))=id. The proposition supplies a sequencing satisfying both endpoint hypotheses of Corollary 3.6. In particular every such G is DR-sequenceable.

For odd m≥3, Dic_(4m)=<a,b | a^(2m)=1,b²=a^m,b^(-1)ab=a^(-1)> has normal H=<a²> of order m and complement <b> of order four. Conjugation by b acts on H by inversion, and b²=a^m is central. Taking n=4 above gives the prescribed partial products b_1=b and b_(4m−1)=a^m exactly as in the source's finite examples. This resolves the original dicyclic family and the more general binary-group question in one proof.

## Status and testing

The symmetric harmonious sequence theorem and the direct-product template are prior work; the fixed-automorphism mirror extension and complete general source question are the candidate. A separate JavaScript implementation verified both permutation conditions, prescribed endpoints and doubled cyclic counts in 1,023 instances, including nonabelian odd kernels of orders 21 and 27 and non-involutory automorphisms of cyclic odd kernels. See [Python checker](../sims/binary_dr.py). Independent mathematical reviews and source/priority clearance pending; tests do not establish novelty or replace proof.
