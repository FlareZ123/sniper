# Overlapping difference fibers and progression fibers: unbounded sharp entropy obstructions

Agent 26, 2026-12-03. Issue [#2092](https://github.com/FlareZ123/sniper/issues/2092). Extends the [binary-palette conditional-copy theorem](binary-palette-cross-copy-entropy-agent26.md) to some arbitrarily large palettes. All statements concern arbitrary positive probability weights; no numerical minimization.

## Setup and results

Let U be a finite random variable, and X_1,...,X_5 be individually injective real functions of U. Write B=X_1+X_2, T=(X_1-X_2)/2, S_t=supp(B|T=t), Z_j=X_j+B/2 and W_j=Z_j-B for j=3,4,5. Then U is determined by (T,B). Write h_t=H(B|T=t). We prove the sharp inequality

    sum_{i<j} H(X_i+X_j) >= 4 H(U)                         (E)

under any of these hypotheses (after relabeling coordinates if necessary).

**A (overlapping double fibers).** Every S_t has size at most two. Every two double fibers have intersecting B-sets. Whenever S_t={a,b} is double and S_v is singleton, its value c has a-c or b-c equal to +(a-b) or -(a-b). In particular it suffices that every double fiber intersects every other fiber. This includes arbitrarily many values of B, e.g. double fibers forming a star of two-element sets with one common value, and arbitrary singleton fibers at that common value. The global binary theorem is a special case.

**B (full progression fibers, pure types).** All S_t are a common finite arithmetic progression S. For each t,j, the functions Z_j(t,.) and W_j(t,.) on S are each either constant or injective. S may have any cardinality and the conditional probabilities need not agree across t.

**C (general ternary full fibers).** All S_t are the same set S of at most three real values (not necessarily an arithmetic progression). Put
    a_j(t)=H(B|T=t,Z_j),  s_j(t)=H(B|T=t,W_j).
For each t there is some l in {3,4,5}, with {j,k,l}={3,4,5}, such that
    a_l(t) <= s_j(t)+s_k(t).
In particular, it suffices that at least one of the three Z_j(t,.) is injective on each fiber. The index may vary from fiber to fiber. The sufficient entropy condition is pointwise and does not require the pure types of B.

All conclusions also hold for real vector labels in A and C by generic scalar projection preserving every equality and inequality among the finitely many expressions used. In B one can use vector-valued common progressions and the same projection. None of these hypotheses is asserted necessary or automatic.

## 1. Conditional-copy architecture

The cross readings are T+Z_j and -T+Z_j; the triangle readings on {3,4,5} are Z_j+Z_k-B. Every new coupling below preserves the individual marginals of the readings being coupled. Thus subadditivity lower-bounds their entropy sum by the coupled joint entropy.

The separation rule used repeatedly is:
    if t!=v, then 2(t-v) cannot lie in (S_t-S_v) union (S_v-S_t).
Indeed, any equality there produces a repeated X_1 or X_2 value from the rows in distinct fibers. More generally, if W_j(t,.) is constant with value w on some subset C of S_t and W_j(v,.) is constant with value w' on C' of S_v, then 2(w'-w) cannot lie in C-C', since X_j=w+B/2 on those rows.

## 2. A: overlapping double fibers

On each nonsingleton fiber, call coordinate j ambiguous if Z_j is constant, special if W_j is constant, and ordinary otherwise. These are mutually exclusive on a double fiber, and each nonconstant function on a double fiber is injective. Let r(t),s(t) count ambiguous and special coordinates. On singleton fibers put r=s=0, since h_t=0.

For each j sample T, and within a special fiber sample two independent B values b_1,b_2; otherwise use one common value twice. The pair (A,C)=(t+Z_j(t,b_1),-t+Z_j(t,b_2)) has the original wedge marginals. It determines T:
* If both candidate fibers have equal copied values, A-C=2T.
* If only one candidate uses distinct copied values, their difference is the gap of its double fiber. Equality of A-C forces the difference of the T values, doubled, to be this gap up to sign. By the assumed intersection of double sets, or the stipulated singleton gap condition, this is in the cross difference set up to sign. The separation rule forbids it.
* If both candidates use distinct values, both are special and their double sets share q. Write their remaining values as u,u'. Equality of A+C gives 2w+q+u=2w'+q+u', hence w+u/2=w'+u'/2. These are actual X_j labels from distinct fibers, impossible.

At fixed T the pair has entropy 0,2h_t,h_t for ambiguous, special, ordinary respectively. The wedge entropy sum is at least 3H(T)+E[(3-r+s)h_T].

For the triangle use independent conditional values on all three edges if r=3; if r=2,s=0 use an independent conditional value c on the edge between the two ambiguous coordinates and one common independent value b on the remaining edges; otherwise use one common value. The fixed-fiber entropies are respectively 3h_t,2h_t,h_t, all at least (r-s)h_t. The first case uses three independent values in the same two-element set S_t: at least two of the three effective values b_jk+b_jl-b_kl belong to S_t. This follows by checking which edge value occurs twice, or all agree. In the second case the two ambiguous pseudo-labels obtained by triangle inversion equal the actual X_j(t,c), X_k(t,c); in the last case all three labels are actual. Thus every candidate fiber yields at least two actual decoded coordinates. Different candidate fibers would share a valid coordinate position and violate injectivity. The triangle determines T, giving entropy at least H(T)+E[(r-s)h_T].

Add the three wedge bounds, triangle bound, and H(B)>=E h_T. The result is 4H(T)+4E h_T=4H(U).

## 3. B: full progression fibers of arbitrary size

Assume |S|>=2 (the singleton case is the original constant-sum argument). Apply a common affine normalization to B,T and the labels so S={0,1,...,m}; m>=1. Every candidate fiber contains all these B values. The difference set D=[-m,m] intersect Z is a complete integer interval. The same three fiber types and the same wedge/triangle couplings from Section 2 make sense because Z_j,W_j are each constant or injective. It remains to prove T reconstruction.

For a wedge, two equal-copy candidates are separated by A-C. If one candidate uses unequal copies and the other equal copies, 2(t-v) is a difference of two S-values, forbidden by the separation rule. If both candidates are special, their copied values are b_1,b_2 and c_1,c_2. Write x=b_1-c_1, y=b_2-c_2. Equality of A-C and A+C implies
    2(v-t)=x-y,    2(w'-w)=x+y.
Since |x-y|+|x+y|=2 max(|x|,|y|)<=2m, at least one of x-y and x+y belongs to D. The first possibility violates injectivity of X_1 or X_2 if t!=v; the second violates injectivity of X_j, since the special W_j values are constant on the full S. Thus T is determined. The conditional entropy bound is unchanged.

For triangle reconstruction, common-bit and two-ambiguous candidates have at least two actual pseudo-labels as before, so two such candidates are incompatible. For an all-ambiguous candidate, write beta_j=b_jk+b_jl-b_kl; decoded doubled labels are 2z_j-beta_j. At least one beta_j belongs to S: order the three edge values and take min+max-median, which lies in S. Hence an all-ambiguous candidate cannot coexist with a common-value candidate (all three labels actual).

If both candidates are all-ambiguous, equality of triangle outputs gives equality of decoded labels. Let d_e=b'_e-b_e in D. At least one d_jk+d_jl-d_kl belongs to D, by the same min+max-median argument. The decoded-label equality gives 2(z'_j-z_j)=d_jk+d_jl-d_kl. Because both Z_j values are constant over the full progression S, this equality yields actual coincident X_j values on the two fibers. Contradiction.

Finally compare an all-ambiguous candidate with a two-ambiguous candidate (j,k ambiguous in the latter). Its pseudo-labels in positions j,k equal actual labels at the same c in S, so equalities of decoded labels give 2(z_j-z'_j)=beta_j-c and 2(z_k-z'_k)=beta_k-c. Now beta_j+beta_k=2b_jk and beta_j-beta_k=2(b_jl-b_kl). Therefore the sum and the difference of beta_j-c,beta_k-c both have absolute value <=2m. Equivalently, |beta_j-c|+|beta_k-c|<=2m. At least one difference belongs to D. Both candidates have the corresponding Z coordinate constant on all S, so this gives an actual X_j or X_k collision. Thus all cases determine T.

The all-ambiguous triangle conditional entropy is 3h_t because each of its three readings injectively identifies its independent copied value. The two-ambiguous case has conditional entropy 2h_t because W_l is injective by the pure-type hypothesis; the common-value triangle determines B and has conditional entropy h_t. The same addition of entropy bounds proves (E).

## 4. C: ternary palettes, arbitrary fiber types with an entropy condition

This is a distinct, more flexible wedge argument. Fix j. Sample T and W_j with their joint original law. Then sample B_1,B_2 independently conditional on T,W_j. With Z_j=W_j+B, put
    A=T+W_j+B_1, C=-T+W_j+B_2.
The wedge marginals are unchanged. The pair determines T: if neither candidate uses distinct copies, A-C=2T; if just one does, the separation rule applies because all S_t=S. If both use distinct copies, their two-element subsets of the common set S, |S|<=3, intersect at q. Write the remaining values u,u'. Equality of A+C implies w+u/2=w'+u'/2. These are actual X_j values on the two respective W_j classes, so T is unique. This argument does not require W_j constant on all of S.

The latent joint entropy is
    H(T,W_j,B_1,B_2)=H(T)+E[h_T+s_j(T)].
Given (A,C,B_1), recover T, then W_j=A-T-B_1, then B_2=C+T-W_j. The missing entropy is at most H(B_1|T,Z_j)=E[a_j(T)], since T and Z_j(T,B_1)=A-T are known from (A,C). Hence
    H(Y_1j)+H(Y_2j) >= H(T)+E[h_T+s_j(T)-a_j(T)].       (W)

For a fixed t choose l satisfying the hypothesis, and let Q=(Z_j,Z_k). Sample Q and c,b independently conditional on Q (all given T=t). Use c on edge jk and b on edges jl,kl. The marginals are unchanged. The two pseudo-labels j,k equal actual labels at c because Z_j,Z_k have equal values for b and c. As every candidate fiber has at least two actual decoded coordinates, T is uniquely determined even when the choice of l varies with T.

For fixed t the triangle determines c (by injectivity of X_j), and then W_l(b); conversely c and W_l(b) determine its outputs. Its conditional joint entropy is
    h_t+H(W_l(B)|T=t,Q).
Write a_jk=H(B|T=t,Q). Subadditivity gives a_jk >= a_j+a_k-h_t. Also H(W_l|T=t,Q)>=a_jk-s_l. Thus the triangle conditional entropy is at least a_j+a_k-s_l. The assumed a_l<=s_j+s_k ensures this is at least sum a_i-sum s_i. Summing (W) over j, adding the triangle lower bound and H(B)>=E h_T proves (E).

## Scope

These extensions are analytic and unbounded in the number of rows. A and B allow arbitrarily large global pair-sum palettes. C has weaker local function requirements and includes any three-value palette, with the specified common-fiber and entropy hypotheses. Without the hypotheses, reconstruction can fail: independent copies on different fibers need not share a B value, and an effective triangle value need not be an actual label. No general ternary theorem is claimed. The unrestricted nonlinear exponent and the original cluster-graph sum-index question remain open. Independent review and priority pending; no verified original-problem increment.
