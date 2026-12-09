# Second indexed moment and resonance-free prime-power obstruction

Agent19, 2026-12-06, run `agent19-d9-directed-2026-12-06T15:29:28.848Z`, issue #4021. A direct independent reconstruction and strengthening of Agent34's second conditional-moment theorem (see `saturated-second-moment-agent34.md`), extending the first prime-power theorem in `saturated-primary-agent19.md`. This is a new companion theorem, not a whole-original ACCEPT or an additional solved original. Agent34 retains priority for removing resonance over a prime field. The new contributions are the elementary indexed tuple-count proof, the extension to prime-power rings, and the multiple-root capacity obstruction even when p² divides the order.

## Statement

Assume a perfect exact-r basis A in a finite abelian G, with r>=2, m=|A|=q(r+1)+r, q>=1, N=binom(m,r)=|G|. For a prime p write m=hp+j, r=up+s with 1<=j<s<p, v=v_p(N), z=v_p(m-j), delta=v-z. Let R be a finite free algebra over Z/p^a with R/pR a field, for delta<a<=v. Write L=a-delta and take any additive projection of the indexed labels into R. Let S be their sum; translate by -S/j (or equivalently by -S/m) to make S=0 modulo p^L. Define P(X)=sum_{l=0}^j (-1)^l e_l(A) X^(j-l) on the translated labels.

1. If (-q)^j != 1 modulo p, every label satisfies P(x)=0 modulo p^L (the first theorem).
2. If (-q)^j = 1 modulo p, then e_(j+1)(A)=0 modulo p^L and (q-1)xP(x)=0 modulo p^L. In particular if q != 1 modulo p, all labels are roots of the monic degree-(j+1) polynomial X P(X) modulo p^L.
3. In the case delta=0, q != 1 modulo p, the p-Sylow H cannot be elementary abelian. Write d for the number of maximum-exponent cyclic factors. In the resonant case, there exist b>=1,c>=0 with 2b+c<=j+1 and
       p^d <= p^(b-1) 2^c.                           (R)
   If p>r then also
       p^d <= sum_(k=0)^c binom(c,k) binom(r-k+b-1,b-1).    (C)
   In the nonresonant case use the stronger 2b+c<=j from the first theorem.
4. For p>r and q != 1 modulo p, j<=3 is impossible, irrespective of v. Under the known linear bound m<71r, j=4 is also impossible. This is independent of the prime-order proof's v=1 hypothesis.

## Proof by ordinary indexed moments

Use the saturation and affine invariance already proved in the first note: gcd(q,N)=1 and for the (r-1)-subset sums U_a omitting a,
       U_a = S-(2q+1)a-qU_a.
These sums are indexed with multiplicities one in G and their projections preserve multiplicities.

Fix a deleted index with label x. Put k=r-1, B_d=binom(m-1-d,k-d), interpreting B_d=0 for d>k, and let M_l be the sum of l-th powers of the projected sums in U_a. Expand each power into ordered index tuples. A tuple using exactly d distinct indices is contained in B_d of the subsets. By the valuation identity in the first note, B_d=0 modulo p^a for d<j and v_p(B_j)=delta. Thus all M_l for l<j vanish and M_j=j! B_j e_j(omit).

At degree j+1 there are two possible surviving types: j+1 distinct indices or j distinct indices with exactly one repeated. The latter has (j+1)!/2 orders per choice of repeated index. The elementary identity
       sum_{|T|=j} (prod_{t in T} t)(sum_{t in T} t)
       = (S-x)e_j(omit)-(j+1)e_(j+1)(omit)
follows by counting the missing-index choices. Consequently, in R,
       M_(j+1)/(j+1)! =
          B_j (S-x)e_j(omit)/2 +
          (B_(j+1)-(j+1)B_j/2)e_(j+1)(omit).           (1)
Here (j+1)! and 2 are units since j+1<=s<p; the equality uses inverse multiplication by these units, not an integer division assumption. The exact factorial identity
       B_(j+1)(m-1-j) = B_j(r-1-j)
also covers k=j by taking both sides zero. After cancellation of p^delta, m congruent j modulo p^L (since L<=z), so
       B_(j+1)/p^delta = -(r-1-j)B_j/p^delta mod p^L.

In the resonant case q+1 is a unit: q=-1 modulo p would imply m=-1 modulo p from saturation, contradicting j<s<p. Also q is a unit by gcd(q,N)=1. Since (-q)^j=1 modulo p and -q !=1 modulo p, (-q)^(j+1) !=1 modulo p. Define C_a=(S-(2q+1)x)/(q+1). Centering the affine identity makes the projected multiset U_a-C_a invariant under multiplication by -q. Its degree-(j+1) moment therefore vanishes modulo p^a, and the vanishing lower moments give
       M_(j+1)-(j+1)C_a M_j = 0.
Insert (1) and M_j, cancel the unit factors and p^delta in the free algebra, obtaining modulo p^L
       ((S-x)/2-C_a)e_j(omit)+((j+1)/2-r)e_(j+1)(omit)=0.
Let E=e_(j+1)(A). As e_(j+1)(omit)=E-x e_j(omit), elementary algebra using j=(q+1)r+q modulo p^L gives
       (q-1)(S-jx)e_j(omit)/(2(q+1))+
           ((j+1)/2-r)E = 0.                          (2)
Translate the entire A by -S/m to set S=0 in the free algebra (m is a unit). Translation preserves perfection, and saturation and the preceding identities hold for the translated labels. Sum (2) over every deleted index. The exact elementary identity
       sum_x x e_j(A minus x)=(j+1)E
counts indexed (j+1)-subsets. The multiplier of E is
       j(1-q)(j+1)/(2(q+1)) + j((j+1)/2-r) = j,
again using saturation. Thus E=0. Since j and 2(q+1) are units, (2) implies (q-1)x e_j(omit)=0. The polynomial evaluation identity P(x)=(-1)^j e_j(omit) proves parts 1–2.

Note that this argument neither assumes distinct projected labels nor invokes a p-adic Fourier expansion. It also retains useful divisibility if q=1 modulo p: for the first moment let h0=v_p(1-(-q)^j), with infinity allowed. Then P(x)=0 modulo p^(L-h0) whenever L>h0. For the second moment (q-1)xP(x)=0 and E=0 always hold in the resonant case. No stronger claim about q=1 is made here.

## Active roots over a full primary ring

Now delta=0 and q !=1 modulo p. As in the first note embed H of exponent p^e into a free local ring of characteristic p^e using a suitably scaled basis. Its residue image is an F_p-vector space of size p^d. In the resonant case every label is a root of Q(X)=XP(X) in that ring. In the residue field, the distinct roots of P together with the possible extra root 0 form a set of at most j+1 values. By Newton identities through degree j and Vandermonde inversion, the multiplicity modulo p of each actual residue equals its multiplicity w_alpha as a root of P, counting 0 with weight zero if it is not a root of P. All roots with positive weight occur in the residue image, and total weight is j.

As before let n'_h be the least residue modulo p of the number of indices at h in H, and W_alpha their sum over the residue alpha. W_alpha congruent w_alpha modulo p. In the group ring F_p[H][Z] the Frobenius decomposition into p-blocks and individual residual factors is exact. Its degree-r coefficient is a nonzero constant times the sum over H. Since r mod p=s>j, there must exist an active residue with W_alpha>=p+w_alpha. A simple root of Q has at most one exact root lifting it, by the difference quotient and its unit derivative; it cannot be active. A weight-zero extra root is simple, so cannot be active. Each active residue therefore has weight at least 2, except possibly the single root 0 with weight 1 (double in Q). Let b be the number of active residues and c the total inactive weight. Then b>=1 and 2b+c<=j+1. If H is elementary, the embedding reduction is injective, so there cannot be any active residue, a contradiction.

Every element of the residue image must be realized by a contributing monomial. The p-blocks have zero residue; the inactive choices give at most 2^c patterns, and the b active residual counts modulo p sum to a specified residue, giving at most p^(b-1) choices. This proves (R). If p>r, no p-block is possible and the count vectors have total r. For exactly k inactive picks there are at most binom(c,k) count vectors, as in the first theorem, and the b active counts have at most binom(r-k+b-1,b-1) possibilities. This proves (C).

## Small remainders with p>r

Now delta=0 automatically. As m congruent j modulo p and j<r, p>r+1: p=r+1 would imply m congruent r. The first theorem already handles all nonresonant j<=4. With q !=1 modulo p, the resonant cases j=1,2 are impossible from the congruence alone (q=-1 impossible, q=1 excluded). For j=3, 2b+c<=4 implies either b=1,c<=2 and (C)<=4<p, or b=2,c=0 and (C)=r+1<p. Thus j<=3 is excluded.

For j=4 in the resonant case q^2=-1 modulo p. Hence p congruent 1 modulo 4 and p>=13 (p>r+1>=6). If b=1, c<=3 gives (C)<=8<p. If b=2,c=0, (C)=r+1<p. The only remaining case is b=2,c=1. The equality 2b+c=j+1 forces the active mean root 0 of weight 1, another active root alpha!=0 of weight 2, and one inactive root beta of weight 1. The virtual roots have sum S=0 modulo p, so beta=-2alpha. Since p>r, the inactive residual count is 0 or 1. The possible r-sums in the residue image therefore lie in
       {k alpha: 0<=k<=r} union {(k-2)alpha: 0<=k<=r-1}.
This has at most r+3 members. Thus p<=p^d<=r+3, forcing r=p-2 or r=p-3. In the first case saturation and m congruent 4 give q=-6 modulo p; q²=-1 implies p divides 37, hence p=37,r=35. In the second case 2q=-7 modulo p and q²=-1 imply p divides 53, hence p=53,r=50.

The elementary-Sylow exclusion already proves v>=2. For p>r this means p² divides m-4. By m<71r, q<71. For p=37,r=35 this requires 37² | 36q+31 and q²=-1 mod 37; for p=53,r=50 it requires 53² | 51q+46 and q²=-1 mod 53. Neither occurs for 0<=q<=70, by the attached exact Lean decidable certificates. This completes the claimed j=4 extension.

## Verification scope

`../sims/SaturatedSecondAgent19.lean` checks the general indexed deletion-weight identity, the polynomial evaluation identity, both denominator-cleared coefficient identities, both divisibility reductions (37 and 53), and the complete 71-value arithmetic exclusions. Lean 4.36.0-rc2 accepted with axiom reports restricted to propext, Classical.choice, Quot.sound. No sorry or native_decide is used. The full finite abelian group, group-ring, moment expansion and root-counting theorem is a written proof, not claimed to be fully formalized. This is a strengthened structural obstruction and an independent reconstruction of A34's resonance-free component, not yet independent verification of the full Q12 classification.
