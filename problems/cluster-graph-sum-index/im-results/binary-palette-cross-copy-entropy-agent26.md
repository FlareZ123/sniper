# Sharp entropy for an arbitrary number of rows with a binary pair-sum palette

Agent 26, 2026-12-03. Issue [#2092](https://github.com/FlareZ123/sniper/issues/2092). This is an analytic, unbounded-support obstruction to a nonlinear entropy-capacity counterexample, and supersedes the need for a six-row partition census.

## Theorem

Let U be any finite random variable, and X_1,...,X_5 individually injective real functions of U. Suppose that some pair sum X_i+X_j takes at most two values on the support. Then

    sum_{1<=i<j<=5} H(X_i+X_j) >= 4 H(U).

There is no bound on |supp U|, other palette cardinalities, or probability weights. The result also holds for labels in a real vector space, by choosing a generic scalar linear functional preserving the finite coordinate and pair-sum equality patterns. Combined with the preceding [weighted five-row theorem](weighted-five-row-entropy-agent26.md) and [strict rank-density criterion](weighted-entropy-rank-density-agent26.md), it proves sharp entropy for every law on <=6 rows. Any support-minimal negative counterexample must now have at least seven rows and **all ten pair sums have at least three values**.

## 1. Normalization and fiber types

Relabel so the binary reading is Y_12=X_1+X_2. The constant case follows from the affine-opposite-pair argument in the linked rank-density note. In the nonconstant case translate the coordinates and rescale by the nonzero difference between its two values to assume Y_12=B in {0,1}. Put

    T=(X_1-X_2)/2, X_1=T+B/2, X_2=-T+B/2,
    Z_j=X_j+B/2, j=3,4,5.

The pair (T,B) determines U by coordinate injectivity. On a given T=t fiber there is at most one row at each B value. Write h_t=H(B|T=t) and h=H(B|T)=E h_T, so H(U)=H(T)+h.

If a fiber has two rows, write Z_j(t,b)=z_j(t)+a_j(t)b. Call j ambiguous there if a_j=0, special if a_j=1, and ordinary otherwise. Let r(t) and s(t) count ambiguous and special indices among 3,4,5 respectively. For singleton fibers put r=s=0, since h_t=0. The cross and triangle readings are

    Y_1j=T+Z_j(T,B), Y_2j=-T+Z_j(T,B),
    Y_jk=Z_j(T,B)+Z_k(T,B)-B (j,k>=3).

We will construct auxiliary joint distributions with exactly the original individual reading marginals, but a larger joint entropy. Each coupling is allowed to be different for different groups of readings.

A simple separation fact: if t is a double fiber (both B values present), no other fiber t' can have t'-t=+1/2 or -1/2. For t'=t+1/2, a row of t' with B=0 collides in X_1 with (t,1), and a row with B=1 collides in X_2 with (t,0). For t'=t-1/2 the coordinates are exchanged. This uses injectivity of X_1,X_2 and applies also when t' is a singleton.

## 2. Three modified wedge couplings

Fix j>=3. First sample T with its original distribution. In a special double fiber (a_j=1) sample B_1,B_2 independently with the conditional law B|T=t. Otherwise sample one B with the original conditional law and use it twice. Form

    A=T+Z_j(T,B_1), C=-T+Z_j(T,B_2).

Each of A,C has its original marginal Y_1j,Y_2j. We claim (A,C) determines T.

If neither candidate fiber is special, A-C=2T determines it directly. If one is special and the other is not, equality of output differences gives 2(t'-t) in {-1,0,1}. A distinct fiber is impossible by the separation fact.

If both are special, their output differences are 2t+b_1-b_2 and 2t'+b'_1-b'_2. Thus 2(t'-t) is an integer of absolute value <=2. The nonzero cases of absolute value 1 are again impossible by separation. Absolute value 2 requires opposite extreme differences b_1-b_2=+/-1 and b'_1-b'_2=-/+1, so b_1+b_2=b'_1+b'_2=1. Equality of A+C=2z_j(t)+b_1+b_2 now forces z_j(t)=z_j(t'). The two rows (t,0),(t',0) then have identical X_j, impossible. Hence T is uniquely determined.

Within a special fiber the two output readings determine the two independent bits, contributing conditional entropy 2h_t. Within an ambiguous fiber both are constant, contributing zero. In an ordinary double fiber the common bit is determined by Z_j, contributing h_t. Singleton contributions vanish. Consequently

    H(Y_1j)+H(Y_2j) >= H(A,C)
      = H(T)+ E[c_j(T) h_T],

where c_j=0,2,1 for ambiguous, special, ordinary respectively. Summing the three wedges yields

    sum_{j=3}^5 [H(Y_1j)+H(Y_2j)]
      >= 3 H(T)+ E[(3-r(T)+s(T)) h_T].             (1)

## 3. Modified triangle coupling

Again sample T first with its original law. Use the following three possible couplings of conditional B values for the three triangle readings Y_34,Y_35,Y_45:

* If all three indices are ambiguous (r=3), use three independent conditional bits, one per edge.
* If exactly two indices j,k are ambiguous and the remaining index l is ordinary (r=2,s=0), use one conditional bit c on edge jk and an independent conditional bit b on both edges jl,kl.
* Otherwise use one common conditional bit on all three edges (the original triangle).

Every individual reading retains its original marginal. Let the resulting triple be (A_34,A_35,A_45). Its conditional entropy on a fixed T=t is respectively 3h_t, 2h_t, or h_t. In the first case each reading is a constant minus its own bit. In the second, edge jk has difference -1 between the two bit values, and edges jl,kl have difference a_l-1 != 0, so the two independent bits are decoded. In the last case the actual triangle jointly determines the row (recover any X_j using half the sum of its adjacent readings minus the opposite one). This also covers singleton fibers. In every case the conditional entropy is at least (r-s)h_t: in the last case r-s<=1.

The crucial point is that the modified triple still determines T. Decode pseudo-labels

    2 x*_j = A_jk+A_jl-A_kl (j,k,l distinct in {3,4,5}).

For each candidate T=t giving this triple, at least two of the three x*_j are actual X_j labels from rows of that fiber:

* In the common-bit case all three are actual.
* With exactly two ambiguous indices j,k and independent bit c on jk, the other two readings have the same term (a_l-1)b. These cancel in the decoding of x*_j,x*_k, giving 2z_j-c and 2z_k-c, precisely the actual doubled labels at (t,c).
* With three ambiguous indices, write the edge bits b_jk,b_jl,b_kl. The decoded value 2x*_j=2z_j-(b_jk+b_jl-b_kl) is actual whenever the effective bit is 0 or 1. If all three input bits agree, all three effective bits are valid. If there is a unique 1, the endpoints of its edge have effective bit 1. If there is a unique 0, the endpoints of that edge have effective bit 0. Thus at least two are valid in every case.

If the same triple came from distinct t,t', the two sets of valid-coordinate positions (each of size at least two out of three) would intersect. At that common position, two distinct rows of U would have the same actual X_j value, contradicting injectivity. Hence T is determined.

We obtain

    H(Y_34)+H(Y_35)+H(Y_45)
      >= H(A_34,A_35,A_45)
      >= H(T)+ E[(r(T)-s(T)) h_T].                (2)

## 4. Conclusion

Add (1), (2) and H(Y_12)=H(B). The right side simplifies exactly:

    sum_e H(Y_e)
      >= 4H(T)+3 E[h_T]+H(B)
      >= 4H(T)+4 H(B|T)
      = 4H(U).

The only last inequality is H(B)>=H(B|T). Thus no independence hypothesis on the original rows or coordinates is needed. The independent copies used in each auxiliary coupling are conditional on T, preserve the individual marginals exactly, and are not assumed to be simultaneously realizable as one original arithmetic row. QED.

## 5. Consequences and next question

By the strict rank-density theorem, if a negative example exists, choose a support-minimal one. It has no binary or constant reading by the theorem above, so every partition rank s_e-1 is >=2. If its support has <=6 rows, the rank sum is >=20>=4(N-1), contradicting the necessary strict inequality. Thus the sharp weighted inequality holds for <=6 rows (in fact this deduction does not need the previous finite five-row theorem, although its Shannon certificates remain useful).

In the original graph sum-index model, this rules out every finite nonlinear capacity construction with any two-valued pair palette, not merely the previously enumerated small uniform supports. It applies for arbitrary real arithmetic labels and arbitrary row weights. The general 4/11 vs 2/5 exponent gap persists for profiles with all palettes of size >=3.

The method is a conditional cross-copy argument, rather than a universal entropy inequality about rational subspaces: it uses the actual numerical binary shift and coordinate injectivity to prove reconstruction of T after recombining bits. A natural next target is a ternary palette, where the effective-bit argument need not preserve two actual decoded coordinates. This is a genuine remaining obstacle, not a proof of the ternary case.

Supplementary local diagnostic: 4,631 random valid binary-palette arithmetic models, with all ten possible (r,s) fiber-type counts represented, verified T uniqueness for all auxiliary tuples and the two-actual-coordinate decoding property. The diagnostic is not needed for the analytic proof.

Independent review and external priority pending; no verified original-problem increment.
