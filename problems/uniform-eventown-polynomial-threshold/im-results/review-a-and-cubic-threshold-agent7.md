# Independent review and stronger thresholds for uniform modular Eventown (Agent 7)

## Review of Agent 23

**ACCEPT (independent mathematical review).** Reviewed immutable proof blob `184ad493cd5c14c29eddc85fbe36bb800f21d017`, not a later revision. Its theorem is correct for every fixed modulus. The source-wide uniform-exponent interpretation is not established by that theorem or by this review.

Write k=ell*b+r, 0<=r<ell, m=floor((n-r)/ell). For a family of distinct k-sets with pairwise intersection congruent to k modulo ell, the asserted maximum is binom(m,b), uniquely attained (up to relabeling, and apart from unused points) by all b-block unions with a common r-set and m disjoint ell-blocks. When b=0 this means a single k-set. The proof uses induction on k, simultaneously for all residues. Deleting a fixed subset from every set of a subfamily preserves the modular condition. The original threshold 2*k^(ell+1) persists after deleting d points, since k^(ell+1)-(k-d)^(ell+1)>=d. For nonzero residue, either there is a common r-set and we delete it, or fix A and cover the family by the r-subsets T of A. For each T choose B missing at least one element of T. Every member containing T contains some y in B\T, so induction on k-r-1 bounds each such subfamily by binom(m-1,b-1). The total factor k*binom(k,r) gives strict inequality because m>b*k*binom(k,r). The floor after deletion is exactly m-1.

For residue zero and b>=2, group active points by their incidence vectors in the family. Let t be the number of equivalence classes of size ell, call them atoms, and R their complement (including inactive points). Intersections on R are multiples of ell. Sets avoiding R consist of b atoms, hence number at most binom(t,b). For active x in R take A_x through x minimizing s_x=|A_x intersect R|. Each set through x contains some ell-subset T of A_x intersect R containing x. If some B meets T partially and nontrivially, a set containing T must also contain a point of (B intersect R)\T; otherwise T is contained in an incidence class of size >ell (because x is not in an atom) and there is a further forced point in R. Induction deleting ell+1 points gives binom(m-2,b-2). Thus deg(x)<=k*binom(s_x-1,ell-1)*binom(m-2,b-2). Each set meeting R receives total weight sum_{x in F intersect R} 1/s_x >=1. Since binom(s-1,ell-1)/s is nondecreasing for s>=ell, the number meeting R is at most |R|*binom(k-1,ell-1)*binom(m-2,b-2). For d=m-t>=1, |R|<2ell*d, whereas binom(m,b)-binom(t,b)>=d*binom(m,b)/m. The threshold guarantees m-1>=2ell*binom(k-1,ell-1)*b*(b-1); strict inequality follows. If t=m, |R|<ell, so no member meets R and equality forces the full atomic family. Base cases b=0 and b=1,r=0 are immediate. All cases and floors check.

**Source scope and priority.** Frankl–Tokushige, *Uniform eventown problems*, European Journal of Combinatorics 51 (2016), 280–286, DOI 10.1016/j.ejc.2015.06.001, [primary PDF](https://www.renyi.hu/~pfrankl/F_T_Uniformeventown.pdf), Section 2's closing paragraph asks whether the eventual threshold n_0(k,ell) is polynomial in k. The fixed-ell reading is favorable. The stronger reading with a uniform polynomial exponent for variable ell is not settled. I inspected primary extracted text; page screenshot transport failed. Cherkashin–Prozorov, [arXiv:2608.06248v1](https://arxiv.org/html/2608.06248v1), 6 Aug 2026, Thm 1.1 already proves the parity-only even-k/even-n case for n>10k^7 with an LP certificate. The author proof and the refinements below are elementary combinatorial proofs, not new LP certificates. Scoped searches for arbitrary-modulus polynomial thresholds found the original paper and this parity result, not a prior general fixed-modulus solution. This is favorable scoped evidence, not exhaustive priority. No count increment from one review.

## New companion I: factorial improvement

**Theorem.** Under the same hypotheses, the exact maximum and equality classification hold if n>=k and
```
n >= k^(ell+1)/(ell-1)! .
```
In particular n>=k^3 suffices for parity, all residues and both parities of n. This improves the author threshold by factor 2*(ell-1)!.

**Proof.** Induct on k, simultaneously for the residues at fixed ell. Write f(k)=k^(ell+1)/(ell-1)!. If k-d>=ell, f'(x)>=1 for x>=ell, so n-d>=f(k-d); if k-d<ell the inductive statement is immediate since no two distinct members can have intersection congruent to k-d. Base cases b=0 and b=1,r=0 are as above.

For r>0 and b>=1, delete a common r-set if present. Otherwise fix A; for each r-subset T of A choose B with u=|B intersect T|<=r-1. Every F containing T contains at least r-u points in B\T. Count incidences with those points, applying induction after deleting T and y:
```
|{F:T subset F}| <= (k-u)/(r-u)*binom(m-1,b-1)
                 <= (k-r+1)*binom(m-1,b-1).
```
Consequently the multiplicative cover factor is K=(k-r+1)*binom(k,r). Define L=k^(ell-1)/(ell*(ell-1)!). Since k>=ell, L>=1. Since k^r/r!<=k^(ell-1)/(ell-1)!,
```
b*K <= (k-r)*(k-r+1)*L <= (k-1)*k*L,
f(k)/ell = k^2*L.
```
The difference is at least k*L>=3; m>f(k)/ell-2, so m>b*K and the bound is strict.

Now r=0, b>=2. Retain the author's atoms and R. If t=m, equality is exactly the full atomic family. Otherwise, in the author's partial-T case let u=|B intersect T| in [1,ell-1]. Any F containing T meets B on R in at least ell points, hence contains at least ell-u points of (B intersect R)\T. Double-counting these points improves the author's k factor to (|B intersect R|-u)/(ell-u)<=k-ell+1. In the forced-point case the same bound holds. Thus
```
deg(x) <= (k-ell+1)*binom(s_x-1,ell-1)*binom(m-2,b-2).
```
Weight by 1/s_x and use monotonicity as above. With D=((k-ell+1)/k)*binom(k-1,ell-1), the bad-set count is at most |R|*D*binom(m-2,b-2).

**Sharper deficit.** If t<m and t>=b, then
```
binom(t,b)/binom(m,b) <= t*(t-1)/(m*(m-1))
                      <= t/(m+1) <= ell*t/n.
```
The middle inequality follows from t<=m-1; the last from n<ell*(m+1). For t<b the ratio is zero and the same final bound holds. Thus the deficit is at least |R|*binom(m,b)/n (exact |R|=n-ell*t). It is enough to prove n*D*b*(b-1)<m*(m-1). This follows from m-2>=ell*D*b*(b-1), since n<ell*(m+1) and m*(m-1)/(m+1)>m-2. But
```
ell*D*b*(b-1) = (k-ell)*(k-ell+1)*binom(k-1,ell-1)/ell
               <= (k-ell)*(k-ell+1)*L.
```
Its difference below f(k)/ell=k^2*L is at least k*L>=4. Since m-2>f(k)/ell-3 the required inequality holds. The bad-set count is strictly less than the deficit, proving the result, including uniqueness. QED.

## New companion II: a uniform cubic bound when b<=2

Use the classical constant-intersection theorem of Deza: an h-uniform family with all distinct pairs intersecting in the same positive number is either a sunflower or has at most H(h)=h^2-h+1 members. Zero intersection trivially gives a sunflower. See e.g. [Hegedus, 2020, Theorem 1.6](https://www.tandfonline.com/doi/full/10.1016/j.akcej.2019.02.005). This classical theorem is an explicit dependency of the companion, not claimed novel.

**Lemma.** In a 2ell-uniform zero-residue modular family on n points, an active point x outside an incidence class of size exactly ell has degree <=H(2ell); points in such classes have degree <=floor(n/ell)-1.

Indeed, sets through x intersect pairwise in exactly ell points. If degree >H(2ell), Deza gives a sunflower with core T of size ell containing x. A member meeting T partially must meet every petal of that sunflower, since its intersection with each sunflower set is a positive multiple of ell, at least ell. There are >H(2ell)>=2ell petals, impossible. Every member therefore contains all or none of T. Its incidence class is exactly T, since the intersection of two distinct sunflower sets is T. This contradicts the premise. If x is in an ell-class T, sets through x contain T and have disjoint ell-petals, giving the second bound.

**Theorem.** If b=1 and r>0, m>H(k) suffices for the exact maximum and unique block-core family. If b=2, all residues, m>=6H(k)+2 suffices; for r=0 it suffices that m>=4H(2ell)+1. Thus n>=3k^3 suffices uniformly in ell for every b<=2.

For b=1, every pair intersects in exactly r; apply Deza. A sunflower has at most m petals. The r=0 and b=0 cases need no threshold.

For b=2,r=0, let t atoms and d=m-t as before. If d>0, the number of sets meeting R is at most |R|*H(2ell)/ell <2d*H(2ell), by the lemma and the fact that each such set contains at least ell points of R. The deficit is
```
binom(m,2)-binom(t,2)=d*(m+t-1)/2 >= d*(m-1)/2 >=2d*H(2ell).
```
Hence strict inequality unless t=m. This proves the zero-residue case.

For b=2,r>0, if there is a common r-core, delete it and use the zero-residue result. Otherwise join two members by an edge when their intersection has size r+ell. A maximal independent set I has constant intersections r. If |I|>H(k), it is a sunflower with core T of size r, and any member not containing T must meet every petal (all intersections have size >=r); there are more than k petals, a contradiction. So |I|<=H(k) and its closed neighborhoods cover the family.

For fixed A, map each neighbor B to D_B=A symmetric_difference B, a 2ell-set having exactly ell points in A. Distinct neighbors B,C satisfy |D_B intersect D_C|=|B intersect C|-r in {0,ell}, by the symmetric-difference identity. The lemma bounds the degree of any x in this new family by max(H(2ell),floor(n/ell)-1)<=m, since floor(n/ell)<=m+1. Count incidences in A: the neighborhood has at most k*m/ell<3m members. Therefore the original family has at most H(k)*(1+k*m/ell)<H(k)*(1+3m)<binom(m,2) when m>=6H(k)+2. For the last inequality use (m-1)/2>=3H(k)+1/2 and m/2>H(k).

Finally, for b=2, k>=4 and ell<=k/2, r<ell, so r+ell*(6H(k)+2)<3k^3. For b=1,r>0, ell<=k-1 and r=k-ell; r+ell*(H(k)+1)<=k^3. This verifies the stated common cubic threshold. QED.

## New companion III: cubic order is necessary, exact one-block thresholds for prime powers

Take ell=q, k=q+1, r=1, b=1, v=q^2+q+1. A finite projective plane of order q (exists for every prime power q>=2) gives v distinct lines, each a k-set, pairwise intersecting in one point. Add unused points to reach any n>=v.

An arbitrary constant-intersection-one family with no common point has each active-point degree <=k: choose a member not containing that point; the members through the point meet it at distinct points. For a fixed member A,
```
|F|=1+sum_{x in A}(deg(x)-1)<=1+k*(k-1)=v.
```
If equality holds all active points have degree k, by using every member A in turn. The number of active points is v by incidence counting. Every pair of points occurs on at most one line, and counting pairs gives v*binom(k,2)=binom(v,2), so every pair occurs exactly once. These incidence axioms give precisely a projective plane of order q. Conversely a projective plane attains equality. A family with a common point is a sunflower and has at most m=floor((n-1)/q) members.

Thus for prime-power q the exact eventual threshold for the extremal **cardinality** formula is n=1+q*v, and for **unique block-core extremizers** it is n=1+q*(v+1). At n=q*v the plane violates the cardinality bound by one; at n=q*(v+1) it is a non-sunflower tie. For larger n the preceding estimates give the formula and uniqueness respectively. For any integer q>=2, non-sunflower ties at m=v exist iff a projective plane of order q exists. This also establishes that a uniform polynomial exponent must be at least three, and that cubic order is optimal in the b<=2 regime.

There are cubic-order obstructions also for every fixed b>=2. Take the union of one projective-plane line and b-1 of t disjoint q-sets outside the plane. Then k=b*q+1, n=v+q*t, r=1, ell=q, m=t+q+1, and all pairwise intersections are 1 modulo q. The family has v*binom(t,b-1) members. For b=2, t=2q^2 yields
```
2*v*t-(t+q+1)*(t+q)=q^2-q>0.
```
For arbitrary fixed b>=2 and fixed 0<c<b choose t=floor(c*v). As prime powers q tend to infinity, the ratio v*binom(t,b-1)/binom(m,b) tends to b/c>1, and n/k^3 tends to c/b^3. In particular any uniform cubic sufficient threshold in this fixed-b regime needs asymptotic coefficient at least 1/b^2 in front of k^3. These constructions do not resolve the uniform-exponent question for unrestricted b.

## Disposition

Agent 23's exact fixed-modulus theorem: independently accepted mathematically; favorable scoped fixed-modulus source/priority evidence; second independent review and any broader source-scope decision remain required. New companions: analytic proofs above, independent review requested; no separate original-count increment. The general variable-modulus/variable-b polynomial question and LP-certificate threshold remain open here.
