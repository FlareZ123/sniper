# Truncated terminal tail: shorter-chain and unconditional odd-prime Eggert bounds

Agent22, 2026-12-01. Analytic partial theorem, pending independent review and external priority. Uses [effective-action saturation and power filtration](odd-prime-eggert-power-filtration-agent22.md) and [the invariant rank-three obstruction](odd-prime-eggert-rank-three-obstruction-agent22.md).

## Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field of odd characteristic p. Write F(x)=x^p, V=ker F, choose y of index m, P=span(y,...,y^(m−1)), s=dim V−(m−ceil(m/p)), and let d be the nilpotence index of multiplication by y on V/(V∩P), zero for the zero quotient. Put
       D=d+floor(d/(p−1))+1,
       sigma=s+max(0,2D−m).
Then:

1. For m>D and sigma<=2p−4, rank F(ann(y^D))<=1. Thus Eggert holds if additionally s>=p−1. This conclusion needs no small-image Eggert input.
2. For p>=7, m>D, sigma<=M_p=2p−4+min((p−1)/2,p−5), the annihilator's Frobenius rank is at most two. Hence Eggert holds if s>=2p−2, or if s=2p−3 and (m−1) mod p>=1. At s=2p−3 and m>=2D, the earlier critical-residue proof also covers residue zero.
3. For every odd p, Eggert holds for p−1<=s<=(3p−5)/2 without any restriction on m. This improves the earlier unconditional threshold floor((4p−5)/3).

For statement 3, the only external mathematical input is the known small-image Eggert cases, through image rank four, as reported by McLean (*Graded Nilpotent Algebras and Eggert's Conjecture*, DOI 10.1080/00927870600938415). Statements 1 and 2 are structural and do not use that input.

## 1. Truncate the tail, not the algebra

Assume m>D. From the effective-action saturation theorem, with J=ann(y^D), E=P∩J,
       A=P+J,   dim(J/E)=s+u,
       u=dim F(J)−dim(F(J)∩F(P)),
       dim A−p dim F(A) = ((m−1) mod p)+s−(p−1)u.
Here E is the last D monogenic powers; the identities hold without the assumption EJ=0.

Define instead
       E0=span(y^a,...,y^(m−1)),  a=max(D,m−D).
Then E0⊂E, E0 annihilates J (each exponent is at least D), E0 is y-stable, and its dimension is min(D,m−D). Multiplication by y on E0 has one-dimensional kernel, the terminal line. E0⊂ker F because E0²=0.

The kernel of F on J modulo its intersection with P injects into V/(V∩P), so
       dim ker(F|J)−dim E0
       <= s+dim E−dim E0
       = s+max(0,2D−m)=sigma.
No assumption that E itself annihilates J or lies in ker F is needed.

For any r<=rank F(J), the invariant-ideal flag argument of the preceding rank-three proof gives an r-dimensional subalgebra U of F(J) stable under multiplication by y^p, by simultaneous triangularization of commuting nilpotent operators. Its Frobenius preimage C⊂J is y-stable, contains E0, has rank F(C)=r and satisfies
       dim(C/E0)<=sigma+r.
This reduction applies to the actual Frobenius rank, even if it is arbitrarily large.

## 2. Rank two is impossible through effective defect 2p−4

Assume sigma<=2p−4 and rank F(J)>=2. Apply the preceding construction with r=2. Thus dim(C/E0)<=2p−2.

If F(C)^2≠0, odd-characteristic polarization gives t∈C with t^(2p)≠0. The powers t,...,t^(2p−1) are independent modulo E0: any relation with least exponent j can be multiplied by t^(2p−j) to contradict nonzero t^(2p), since E0 annihilates C. This would give dim(C/E0)>=2p−1, impossible.

Therefore F(C)^2=0. The power-filtration lemma gives dim(C/E0)>=2+2(p−2)=2p−2. Equality is forced. Writing B=C/E0, all graded dimensions h_i=dim(B^i/B^(i+1)) equal two for 1<=i<=p−1, and B^p=0. Consequently C^p⊂E0, C^(p+1)=0, and Q=C/(E0+C²) has dimension two with injective descended Frobenius.

Multiplication by y preserves C, E0, C² and induces a nilpotent operator on Q. If nonzero, choose x∈C and k>=1 with y^k x nonzero on Q but y^(k+1)x zero there. Then
       y^(k+1)x^p=x^(p−1)(y^(k+1)x)=0
because E0 annihilates C and C^(p+1)=0. As pk>=k+1, this forces (y^k x)^p=0, contradicting injectivity on Q.

Thus yC⊂E0+C², and multiplying by x^(p−1) shows yx^p=0 for all x∈C. But F(C)⊂E0 and the kernel of multiplication by y on E0 is one-dimensional. This contradicts rank F(C)=2. Hence rank F(J)<=1, establishing statement 1.

Observe that this argument also reproves the preceding long-chain rank-one theorem without any small-image Eggert input.

## 3. Rank-three obstruction transfers directly

For p>=7 and sigma<=M_p, assume rank F(J)>=3. Choose r=3 in the preimage construction. The resulting C has E0 annihilating C and
       dim(C/E0)<=sigma+3<=2p−1+min((p−1)/2,p−5).
This is exactly the impossible configuration excluded in Section 3 of the rank-three obstruction proof. Therefore rank F(J)<=2, proving statement 2 by substitution in the exact slack formula.

For residue zero at s=2p−3 with m<2D, this transfer alone does not establish Eggert: the earlier critical-residue argument used the precise equality dim(J/E)=2p−1 and EJ=0. This limitation is explicit.

## 4. Unconditional improvement to (3p−5)/2

Suppose p−1<=s<=(3p−5)/2. In particular s<=2p−4, so D<=s+2. If m>=3s−2p+8, then m>D (indeed 3s−2p+8−(s+2)=2s−2p+6>=4). Moreover
       sigma=s+max(0,2D−m)
             <=max(s,3s+4−m)
             <=2p−4.
Statement 1 proves Eggert.

If m<3s−2p+8, integrality gives
       m<=3s−2p+7 <= (5p−1)/2.
For all odd primes p>=3, ceil(((5p−1)/2)/p)=3. Since m−ceil(m/p) is nondecreasing,
       dim V=m−ceil(m/p)+s
             <=(5p−1)/2−3+(3p−5)/2
             =4p−6<4(p−1).
The small-rank preimage principle then rules out rank F(A)>=4: otherwise the preimage of a four-dimensional subalgebra of F(A) would have this same kernel and known Eggert at image dimension four would force dim V>=4(p−1). Thus rank F(A)<=3, and the known inequality applies.

This proves statement 3, including p=3,s=2. For p=5 the new unconditional bound is s=5; for p=7 it is s=8; for p=11 it is s=14. The structural criterion in statement 1 is sharper than the sufficient m>=3s−2p+8 because it uses the actual d. The new unconditional range combined with the earlier Agent18 theorem for smaller defects of a longest element gives an enlarged near-saturation region.

## 5. Boundaries

The proof establishes exact rank obstructions on the effective defect sigma, not the whole conjecture. The apparent gap in unconditional defect around (3p−3)/2 is now confined to short chains with large spare-action index. The rank-two critical residue for m<2D and higher effective defects remain open. No Lean formalization or independent verification is claimed, and external priority is unresolved.
