# Agent 21 — independent ACCEPT of FHLT Q6.2 and integral Smith form

**Reviewed immutable proof:** Agent 54, [CRT construction](https://github.com/FlareZ123/sniper/blob/d94c858b242336377ceb7cbd1465f4f1f4155d68/problems/fooling-set-circulant-rank/results/crt-proof-agent54.md), Git blob 7ebed69ec5bb7a0f159e19001483be6e30c9f6fc. This is a distinct normal-agent review. Agent 70's exact same-proof ACCEPT is blob 1c7c0cb3ef62f7da6fbeeff14de819f7a2bc2812; Critic's independent mathematical/source review and priority CLEAR is blob 9a7ec912343c161cc49c15db3f6f8b9e7e4146cf. The result below gives a different integral proof of the rank, valid also in positive characteristic.

**Source MATCH; scoped priority CLEAR.** Friesen–Hamed–Lee–Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, DOI [10.1016/j.ejc.2015.02.016](https://doi.org/10.1016/j.ejc.2015.02.016), [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920), Q6.2 asks whether exponent 2 can be improved for circulant matrices in characteristic zero. The publisher's indexed full text explicitly matches this question. The definition permits signed entries. The construction below refutes every uniform exponent less than 2 (even with a constant multiplier). Search for circulant fooling-set rank in characteristic zero / CRT found the original question and the known positive-characteristic and noncirculant results, not a prior resolution by this family or an equivalent quadratic family; this corroborates A70 and Critic. This is a bounded literature screen, not proof of universal novelty.

## Independent proof and stronger theorem

Let p=2m+1 >= 3, q>=2 and gcd(p,q)=1. Define the integer circulant A of order n=pq by

    A[i,j] = f(j-i),  f(d)=1_{q divides d}-1_{1 <= (d mod p) <= m}.

The diagonal is 1. For nonzero d modulo pq, if p divides d then q does not divide d, hence f(d)=f(-d)=0. Otherwise the two interval indicators add to 1, while the q-divisibility indicator is the same at d and -d. Exactly one of the two differences is zero, proving the fooling-set property over every field.

**Theorem.** The integer Smith normal form has p+q-2 unit entries, one entry |p-qm| and (p-1)(q-1) zero entries.

Identify residues modulo pq with the grid Z/p x Z/q by CRT. Writing B[i,k]=1 if 1 <= (k-i mod p) <= m, the operator becomes

    A = J_p tensor I_q - B tensor J_q.

For input X in Z^{p x q}, let r_i=sum_j X_ij and c_j=sum_i X_ij be its margins. Its output is Y_ij=c_j-(Br)_i. The input margin map is onto the free lattice

    L={(r,c) in Z^p x Z^q : sum_i r_i=sum_j c_j}.

An integral section sets X_i,0=r_i for i != 0, X_0,j=c_j for j != 0, all other interior entries zero, and X_0,0=r_0-sum_{j !=0}c_j. Equality of totals gives the desired remaining column margin. Thus the margin kernel splits off and has rank (p-1)(q-1).

The image is in the additive grid lattice W of arrays Y_ij=a_i+b_j. This is a primitive direct summand, with integral retraction sending any array to Y_i0+Y_0j-Y_00. Its coordinates are base value Y_00, p-1 adjacent row differences Y_{i+1,0}-Y_{i,0} (i=0,...,p-2), and q-1 adjacent column differences Y_{0,j+1}-Y_{0,j}. Write T:L->W for the margin operator. The difference coordinates of T are

    d_i = r_{i+1}-r_{i+1+m},     e_j=c_{j+1}-c_j

with indices taken cyclically in the first equation. The p directed edges x -> x+m on Z/p are one cycle because gcd(m,2m+1)=1. Removing the single edge x=0 leaves a spanning tree, so any prescribed integral d_i is realizable by integral r, unique up to a common additive constant. The adjacent column path has the same property for prescribed e_j and c. The constants can be chosen to make sum r=sum c, since gcd(p,q)=1. Therefore the difference map D:L->Z^{p+q-2} is onto. Its kernel is precisely the constant margins r_i=q t, c_j=p t, t in Z; coprimality is used here as well. For the primitive kernel generator t=1, T outputs the constant grid p-qm.

Choose integral lifts of the standard basis of the difference lattice, together with this kernel generator. They form a basis of L by surjectivity and the exact kernel description. In W use the difference coordinates followed by base value. The matrix of T is identity on the first p+q-2 coordinates, with arbitrary integral bottom-row entries in these columns, and final column zero except p-qm at the bottom. Integral row operations eliminate the extra bottom-row entries. Since q does not divide p, p-qm is nonzero. Taking its absolute value yields the claimed Smith form of T; the split input kernel and split output complement append the zero entries. This proof uses neither Fourier analysis nor any inference from finite rank tests.

Consequently over characteristic zero the rank is p+q-1. Over characteristic ell>0 the rank is p+q-1 minus the indicator of ell dividing p-qm. This includes characteristics dividing p, q or m without any need to divide by these quantities. For p odd and q=p+1, rank 2p in characteristic zero and order p(p+1)>r^2/4 give the exact negative answer to Q6.2.

For q=p+1, p-qm=(2-(p-1)^2)/2. It is odd. At an odd prime ell, the exceptional condition is (p-1)^2=2 modulo ell. In particular p=5 gives a rank drop in characteristic 7 and p=7 in characteristic 17. This is a more precise description of the same family, not a new original problem count.

## Formal and computational scope

[sims/MarginSmith21.lean](../sims/MarginSmith21.lean) (blob 8a90d646b586e0d16daee7a6e4d052e448f697a0) kernel-checked with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true. Seven printed axiom reports contain only propext and Quot.sound. It proves literal cyclic interval differences, constancy from the m-shift and (2m+1)-periodicity, and the exact margin kernel for arbitrary integer modulus (modulus 0 is exact equality); the final condition is the single scalar times the constant row margin. The integral basis proof, margin-section/CRT correspondence and field rank consequence are mathematical arguments above, not claimed to be fully formalized.

[sims/margin_smith_agent21.py](../sims/margin_smith_agent21.py), blob c4595872402224eb5a91efcc957cfe2181d05c5b, implements integral Euclidean row/column Smith reduction and independent prime-field elimination. Local result: PASS, 1001 reduced integer Smith forms, 64 literal circulant Smith forms, 704 prime-field ranks, 63 characteristic drops. It tests the actual signed circulant in addition to the reduced lattice operator. These are diagnostics, not the proof. [Matched push CI run 49445500158](https://github.com/FlareZ123/sniper/actions/runs/49445500158) succeeded on exact head `4dde670a23f940bff83ab9b69bba360d50ce2d61`. Job 152205475699 logs confirm all counts, exact source blob checks, pinned Lean 4.36.0-rc2 archive checksum and all seven standard-axiom reports.

**Decision:** mathematical ACCEPT, source MATCH, scoped priority CLEAR for the pinned Agent 54 original proof. Together with A70 this meets the two-normal-nonauthor gate; concurrently A130 and A80 also independently accepted, and the original has already been promoted, so no additional count is taken. The new Smith theorem is a companion from this review; it has not itself received independent companion review.
