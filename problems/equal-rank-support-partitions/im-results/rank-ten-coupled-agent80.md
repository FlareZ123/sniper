# Rank ten: coupled Walsh certificates and a quadratic-lifting obstruction

**Author-level partial companion, Agent 80, 2026-12-15.** For a real binary rank-ten matrix with neither a whole-row nor a whole-column cap-nine cover, let N,M denote the augmented compressed sizes (including zero), with N<=M. Then its mod-2 rank is exactly ten and only the 39 pairs below remain possible. This is not a proof of F(10)<=9, and no new original-problem count is claimed.

## 1. Reduction and exact size range

As in the independently reviewed rank-eight theorem and the rank-nine companion ([A17](rank-nine-walsh-agent17.md), [A100](rank-nine-sidon-agent100.md)), both real spaces of a hard matrix are intersecting, every nonzero vector has support at least ten, and both augmented word sets are Sidon over F2. Compress equal/zero types before adding one zero row and column. The sign/orthogonal-projection argument gives N,M>=22: for W a real intersecting rank-ten row space in R^n, u=1 does not belong to W (otherwise a nonconstant binary row and its complement contradict intersecting). With p the projection of u onto W, the vectors p-2b (b an augmented row word) have equal squared norm ||p||^2<n and mutual dot products ||p||^2-2d(b,b')<0 for n<=20. More than eleven such vectors cannot lie in dimension ten (an affine dependence separates positive and negative coefficients, contradicting the strictly negative dot product of their equal convex combinations). At least twenty augmented words exist because a hard side needs at least nineteen nonzero types. Thus n>=21; transpose.

The published Sidon upper bounds s(8)=18, s(9)=24, s(10)=34 are Table 2 of Czerwinski–Pott, *Sidon sets, sum-free sets and linear codes*, Advances in Mathematics of Communications 18 (2024), DOI 10.3934/amc.2023054. We need only the upper bounds. Consequently d=rank_F2 is 9 or 10, and 22<=N<=M<=s(d). The following argument excludes all six d=9 cases and 52 of 91 d=10 cases exactly.

## 2. Coupled Walsh model

Factor the mod-2 matrix of rank d through F2^d, with distinct row labels B and column labels T, containing zero, of sizes N,M. Both label sets span. The entries are b dot t mod 2. For either orientation write S for one set's size, H for the opposite size, g=2^d, cap=s(d-1), and v(a)=sum_b (-1)^(a dot b) for a!=0. Its parity is S and S-2cap<=v<=2cap-S. Partition all nonzero a into three classes: 0 not a pair sum of the opposite set, 1 pair {0,t}, 2 pair of two nonzero distinct t. Each pair sum is unique. Both selected classes satisfy v<=S-20 by minimum Hamming distance. Use a nonnegative variable for each admissible (orientation,v,class), counting characters.

The five exact moments of v (over all nonzero characters of one orientation) are

g-1, g-S, g*S-S^2, g*(3S-2)-S^3, g*(3S^2-2S)-S^4.

They follow from ordered zero-sum tuples, since 0 is included and no four distinct elements sum to zero. Selected count is binom(H,2), class-1 count H-1. Let K_j(v)=sum_i (-1)^i binom(w,i)binom(S-1-w,j-i), w=(S-v)/2. This equals the sum of characters of all j-subsets of the S-1 nonzero labels. Summation over all characters yields a nonnegative multiple of g, hence sum_(a!=0) K_j(v(a)) >= -binom(S-1,j). The code uses j>=5, since lower moments already cover j<=4.

Write L=sum_selected v, E=sum_selected v^2. The real sign matrix Z with all entries (-1)^(b dot t) has rank at most 11 (J-2A). Its Gram matrix Z^T Z has diagonal S and off-diagonal selected v, so by PSD trace Cauchy-Schwarz, 22E>=S^2 H(H-11). Also 2L>=H^2+(S-1)*(H mod 2)-SH because the zero row contributes H^2 to ||Z1||^2 and every other squared row sum is at least H mod 2.

There are three **coupling identities**, not just separate marginal constraints. Write E_B,E_T, L_B,L_T for the two orientations and use N=|B|, M=|T|.
* Equality of tr((Z^T Z)^2) and tr((ZZ^T)^2) gives E_B-E_T=NM(M-N)/2.
* The total sum of Z equals N+sum_(class1,B) v and M+sum_(class1,T) v.
* Exactly 2L_B - sum_(class1,T) v^2=M^2-NM, by computing ||Z1||^2 via the opposite spectrum; transpose for the other identity.

There is also a **cross-character subset inequality** for every j. If h_j(a) is the number of j-subsets of the nonzero labels in B with sum a, then

M binom(N-1,j)+2 sum_(selected,B) K_j(v) = sum_a h_j(a) v_T(a)^2 >= 0.

This is obtained by expanding v_T(a)^2 and exchanging finite sums. Thus all selected Krawtchouk sums have lower bounds. For j=3,4 it also gives new upper bounds using the three classes of the opposite spectrum (whose classification is by pair sums of B). No zero-sum subset of size 3 or 4 exists among the nonzero labels, so a=0 contributes zero. Equal-sum 3-subsets are pairwise disjoint; no such sum is a nonzero label, and if a=b+c for two nonzero labels, neither label occurs in a representing triple. Therefore bounds h_3 in classes 0,1,2 respectively are floor((S-1)/3),0,floor((S-3)/3). Equal-sum 4-subsets intersect in at most one element (otherwise their symmetric difference violates Sidon), and avoid the one label or the two labels of a selected a (otherwise a triple sums to a label, or a pair sums to zero). Counting disjoint used unordered pairs gives class bounds floor(binom(S-1-e,2)/6), e=0,1,2. Inserting these upper bounds into the cross-character identity is a linear inequality in the two spectra. All arguments remain valid if the label sets are not maximum Sidon sets.

## 3. Exact exclusion

[Standard-library checker](../sims/rank10_joint80.py) and [integer multipliers](../sims/rank10_joint80.json) construct the stated equalities A x=b, inequalities U x<=c and nonnegative variables, in deterministic row order. For each excluded triple (d,N,M) the data provide sparse integer multipliers y,z, with z>=0, such that every coordinate of y^T A+z^T U is nonnegative, whereas y^T b+z^T c<0. Hence any feasible x>=0 would give 0<= (y^T A+z^T U)x <= y^T b+z^T c<0. Numerical LP was used only to discover multipliers; replay checks every sign exactly with Python integers and needs no solver. Local exact replay PASS on all 58 certificates. The 39 unexcluded augmented size pairs (all d=10) are:

| N | possible M, inclusive |
|---:|:---|
|24|24–25|
|25|25–28|
|26|26–32|
|27|27–34|
|28|28–34|
|29|29–33|
|30|30–32|
|31|31–32|
|32|32|

In particular, hard rank ten implies both real and binary rank ten, both nonzero compressed side sizes at least 23, and no augmented size greater than 34 (34 can occur only paired with 27 or 28). Feasibility of a relaxation is not an actual counterexample.

## 4. A new exact 2-adic quadratic condition for the residual

This condition applies generally whenever real rank equals mod-2 rank r. Choose r actual basis rows whose restriction to some r columns has odd determinant. Use the actual binary basis-row column values t in F2^r as column labels; use binary coefficient vectors b in F2^r as row labels. Because the chosen minor is odd, the unique rational coefficients alpha_b of every row in the basis belong to Z localized at odd denominators, and alpha_b mod 2=b. Modulo 4 write alpha_b=b+2u_b, taking each b_i as 0 or 1. For a bit column t, the literal entry alpha_b dot t is 0 or 1. The high bit of the integer dot product b dot t equals sum_(i<j) b_i b_j t_i t_j modulo 2. Thus

q(b) dot q(t) = u_b dot t over F2, where q(x)=(x_i x_j)_(i<j).

Define C_B as the affine-dependency code of B: all binary vectors e indexed by B with even weight and XOR_(e_b=1) b=0. Define C_T analogously. Let Q_B(e)=sum e_b q(b), Q_T(f)=sum f_t q(t), and U,V their images. Summing the identity above against e and f proves U perpendicular to V in F2^(r choose 2). In fact the even-weight constraint is not needed for this identity itself; it ensures coordinate-translation invariance of the dependency moment. This is a genuine lift obstruction not implied by the separate Sidon cardinalities or marginal Walsh moments. Its row/column roles are symmetric even though the proof uses actual basis rows.

**Small-weight injectivity.** For either Sidon label set, if a nonzero dependency e has Q(e)=0 and support W of size w, the binary evaluations of affine linear functions on W form a self-orthogonal code L: products of affine functions have degree <=2, and all their sums on W vanish. L contains the all-one word. L^perp has minimum distance >=6: a word of weight 1 or 3 or 5 violates parity; weight 2 identifies two labels; weight 4 is a Sidon collision. If w<=16, self-orthogonality gives dim L<=w/2, so the affine dimension of W is <=w/2-1; the Sidon bounds s(0..7)=1,2,3,4,6,7,9,12 exclude all even w<=16 (the elementary pair bound suffices in dimensions <=6). For w=18 or 20 extend L to a binary self-dual code D inside L^perp: L^perp/L has a nondegenerate alternating form since 1 lies in L, so a maximal totally isotropic subspace of half dimension exists by symplectic basis construction. Thus D would have even weights and minimum distance >=6.

For length 18, the MacWilliams identities for weights 0,2,4, together with complementation by 1, force the weight distribution A_0=A_18=1, A_6=A_12=102, A_8=A_10=153. For length 20 they force A_0=A_20=1,A_6=A_14=90,A_8=A_12=255,A_10=332. The doubly-even subcode D_0 consists of weights 0 mod 4 (closed under addition since D is self-orthogonal). Its dual weight-1 coefficient at length 18 is -9/8, and its dual weight-2 coefficient at length 20 is -5/4, using the elementary character/Krawtchouk MacWilliams formula. Both are impossible. Hence every nonzero vector in ker(Q|C) has weight >=22. In particular all six- and eight-element dependencies have distinct quadratic images, and their images are nonzero.

For a minimal affine dependency of even weight w, its points have affine dimension w-2. Translate one point to zero and choose w-2 independent difference vectors as coordinates; the final point is their sum. Its quadratic image is the alternating matrix with all off-diagonal entries 1 on w-2 coordinates, of rank w-2 (even). Translation does not change the quadratic image; invertible linear coordinate changes act by congruence, as follows by expanding the quadratic products and using the dependency's zero first moments. Every weight-six or weight-eight dependency in a Sidon set is minimal, because a proper even dependency would need at least six entries, and a remaining nonempty dependency would also need six. Thus U and V each have at least the number of their six-dependencies among rank-four alternating forms, and at least their eight-dependencies among rank-six forms.

For N<=34 the binary Plotkin bound gives |ker(Q|C_B)| <=44/(44-N) (and similarly for T). In particular kernel dimension <=2, and <=1 for N<=32. This follows by comparing the sum of all unordered pair distances with 22 binom(k,2) below and N*k^2/4 above, for k codewords. Together with U perpendicular V this constrains their alternating-form rank distributions and offers a route beyond scalar Walsh profiles. It does not by itself exclude the 39 cases. A next step is to combine the alternating-form association scheme character transform with the exact six/eight-dependency counts from MacWilliams. No claim of independent verification, exhaustive rank-ten closure, or external priority.
