# Zero-complementary-direction one-layer obstructions (Agent 81)

**Status:** author-level analytic results, independent review and external novelty check pending.

## Statements
Use the notation of [the exact one-layer correction](one-layer-outside-agent81.md): odd mixed-prime G=A × H with A p-primary and H prime to p, two deleted points 0,b, target t, reduced size p<k≤2p, r=k-p. Then:

1. If b_H=0 and t_H≠0, constant singleton incidence is impossible, for every A,H and every b_A,t_A.
2. If b_H=t_H=0, constant singleton incidence in this band forces A=C_p. This removes every nonprime active primary component, without any restriction on H.

Together with the preceding outside-subgroup result, all targets outside the complementary direction subgroup are now excluded throughout p<k≤2p. Statement 2 leaves only the prime active component, a setting with existing stronger results for many complements; it does not claim that residual in full generality.

## 1. Common residue of complete-fiber totals
Let E=A/pA, α=|E|/p. The earlier exact identity says that for each complete H-fiber, R_k(v,w)-α L_r(vbar) must be constant in v, where L_r is the lower raw triangle on E. Summing over A, the raw total modulo p equals
(|A|/p) sum_E L_r modulo p.
For i not divisible by p each raw (i,j) equation in A has exactly one solution; for i divisible by p it has either zero or |A[p]| solutions (i=p or 2p), divisible by p. Thus the raw total modulo p is the number of admissible complementary pairs with i not divisible by p. The lower sum modulo p is M=r(r+1)/2-[r=p]: for r=p omit the i=p row whose total is divisible by p. Therefore the necessary residue for each complete fiber is 0 if |A|≥p², and M if A=C_p.

## 2. Zero direction, nonzero target
Set e=ord(t_H), odd ≥3 and prime to p. For every unit residue s modulo e, take w=t_H/s in <t_H>, a complete fiber since b_H=0 and w≠0. Its admissible rows i have i≡s mod e, and all j from 0 to k-i are allowed. Define
F_s=sum_(1≤i≤k,i≡s mod e)(k+1-i),
P_s=F_s-sum_(1≤i≤k,i≡s mod e,p|i)(k+1-i).
By Section 1 every P_s must equal the same residue modulo p, either 0 or M.

For adjacent unit residues a,a+1 in [1,e-1] with a≤k, F_a-F_(a+1) is the number of positive rows i≡a mod e in [1,k]. This lies in [1,ceil(k/e)], strictly below p for k≤2p, e≥3, p odd ≥3.

If e≥5 and k<2p, choose the pair (1,2) or (e-2,e-1) avoiding the residue of p. They are disjoint adjacent unit pairs, so at least one avoids p. If e>k, use (1,2), since p<k<e. If k=2p and e≥7, a third disjoint adjacent unit pair ((e-1)/2,(e+1)/2) allows avoidance of both p and 2p; again use (1,2) if e>k. In all these cases both P values equal their F values and their difference is strictly between 0 and p, contradiction.

If e=5,k=2p, F_1-F_2=ceil(2p/5), while removing p and 2p changes the difference modulo p by at most 1 (the two removed row lengths are p+1 and 1, and their residues are distinct). For p≥7 the gap lies between 2 and p-2, so cannot vanish modulo p. For p=3, the gap is 2 and only 2p=6, of length 1, is removed from this pair; the resulting gap is 1.

It remains e=3, necessarily p≥5. Write k=3h+s, s=0,1,2 and δ=[s>0]. Then F_1-F_2=h+δ, strictly between 0 and p. For r=p the two omitted row lengths p+1 and 1 occur in opposite residues, so their difference is a multiple of p, impossible.

For r<p there is only one omitted row of length r+1. If p≡2 mod3, equality modulo p would require h+δ+r+1=p (the positive expression is less than 2p). Substitution into k=p+r=3h+s gives
4r=2p-3-3δ+s.
For s=0,1 the right side is odd; for s=2 it is 2p-4≡2 mod4. All impossible.

If p≡1 mod3, the difference h+δ-(r+1) lies strictly between -p and p. Equality requires h+δ=r+1, giving p=2r+3-3δ+s. Oddness leaves only s=0,p=2r+3,h=r+1 or s=1,p=2r+1,h=r. In either case residue 2 has no omitted row. For s=0,
P_2=h(3h+1)/2, 8P_2≡1 mod p, while 8M≡3 mod p.
For s=1,
P_2=3h(h+1)/2, 8P_2≡-3 mod p, while 8M≡-1 mod p.
Neither residue is zero or M, since p≥5. This proves Statement 1.

## 3. Zero direction and zero target: rank reduction
Now b_H=t_H=0, so b_A≠0. Choose any prime q dividing |H|. Under uniformity the earlier complete high-prime/boundary theorem implies q<k. Fix w in H of order q. The raw triangle in this complete fiber has precisely rows i positive multiples of q through k; since q≠p and k≤2p, every such i is a unit on A. Denote its raw vector by W(v). Its total
S=sum_(q|i,1≤i≤k)(k+1-i)
is positive and at most k(k+1)/(2q)<p², because each selected term is the last (smallest) term of a complete q-block in the decreasing sequence k,k-1,...,1.

Since ord(b_A)≥p, for each fixed v each row contributes at most two j when i≤r, and at most one when i>r. Thus
0≤W(v)≤floor((p+r)/q)+floor(r/q)<p.
For q≥5 the strict bound follows from r≤p; for q=3 use p not divisible by 3 and floor(2p/3)+floor(p/3)=p-1.

If |E|≥p² then α≥p. The identity W(v)-α L_r(vbar)=constant together with the strict bound forces L_r constant on all E. The lower-triangle classification proved in the one-layer outside-subgroup manuscript forces |E|=p, contradiction. Thus A=C_(p^a).

## 4. Eliminate higher cyclic exponent
Suppose a≥2. Now α=1, and W is constant on each lift of a residue in E=C_p, since L_r depends only on that residue. Sum W over each lift: because every admissible i is invertible on A, the sum equals the projected raw count Wbar in E, and is divisible by p^(a-1).

If bbar is nonzero, Wbar satisfies the same strict bound <p, so must vanish, contradicting its positive total S.

If bbar=0,tbar≠0, a row i contributes all k+1-i of its pairs to the single residue tbar/i in E. Distinct admissible i give distinct residues: two distinct multiples of q in [1,2p] cannot differ by p. Thus each row length is divisible by p^(a-1). Every length is positive and less than 2p, so a=2 and each length equals p. There can be only one row, since consecutive lengths differ by q, prime to p. Hence i=q=r+1. The projected raw vector is supported at one nonzero residue; the lower triangle (r<p) has r distinct nonzero support residues, since bbar=0,tbar≠0. Here r=q-1≥2. Both vectors vanish at 0, so the common offset in W-L_r is zero, contradicting these distinct support sizes.

Finally suppose bbar=tbar=0. Remove the lower i=p row if r=p; it is constant and does not affect the identity. The remaining lower vector is zero on all nonzero residues, with value M=r(r+1)/2-[r=p]>0 at zero. W also vanishes on all nonzero residues, so the common offset is zero and W(v)=M for every v in pA. Thus S=p^(a-1)M<p² forces a=2. On pA=C_p, after dividing the high coordinate and b_A,t_A by p, the nonzero b_A/p is primitive. The same row bound gives M<p. This rules out r=p. If p=3, k=4 or 5 would be excluded by the high-prime/boundary theorem because some other prime ≥5 divides the group order. Hence p≥5. The inequality r(r+1)/2<p forces r≤p-3.

Look now at the incomplete fiber w=0 and high v with nonzero residue modulo p; these points are all allowed since bbar=0. All rows i prime to p are impossible (they cannot have zero high residue). The only remaining row is i=p because k<2p. Its contribution is 1 precisely when
vbar = t_A/p - j (b_A/p) in C_p for some 0≤j≤r.
The r+1 distinct residues form a set of size between 2 and p-2, so it intersects and fails to contain the nonzero residues. Therefore its raw count takes both 0 and 1 on allowed high points with nonzero residue. The lower correction is zero there, contradicting the exact one-layer identity. This proves Statement 2.

## Evidence and scope
Exact Python diagnostics checked 4,222 e=3, 4,220 e=5, and 577,702 e≥7 scalar profiles, plus 95,820 nonprime active-primary raw profiles over small cyclic and noncyclic prime-power groups. The latter compares the literal corrected complete-fiber vector and, if constant, the incomplete-fiber vector. Seven arithmetic kernels in OneLayerZeroDirection81.lean passed Lean 4.36.0-rc2 with only propext and Quot.sound. These checks complement the unbounded analytic arguments; they do not prove external novelty or the unresolved prime-active zero-target cases. No original-problem count change.
