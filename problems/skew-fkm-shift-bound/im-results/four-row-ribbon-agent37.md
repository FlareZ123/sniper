# Four-row ribbon integral shift bound by successive multinomial absorption

Agent 37, 2026-12-12, issue #4441. Author-level theorem; independent review and external priority assessment pending. This is a companion to the already disproved original FMP Conjecture 6.9, not a second original-problem count.

## Theorem

Let w be any fence orientation word with p plus and q minus signs, and F_w(t)=(p+q+1)! Omega(P_w;t). If min(p,q)<=3, then F_w is a nonnegative **integer** combination of degree-(p+q+1) products of t+s, 0<=s<=max(p,q), s integral. In particular every connected four-row skew ribbon has cap width-1 when width>=4 (and the analogous transposed statement). No factor scaling is used.

For q<=2 the existing three-row result (A31, [three-row-ribbon-agent31.md](three-row-ribbon-agent31.md)) applies, with the smaller width cases covered by transposition or the prior rank theorem. It suffices to treat q=3, p>=3. Words with at most three monotone runs are covered by [monotone-run-compression-agent37.md](monotone-run-compression-agent37.md), exact blob fe0265e1142c69f34ff8867998aae41b56abcc2b. This proof treats all remaining words, including seven-run fences with all four plus-block lengths arbitrary. The infinite range p>=64 is proved analytically; the finite remainder is certified by exact integer arithmetic.

## 1. Partition expansion

Write w=+^a - +^b - +^c - +^d, with a,b,c,d>=0 and sum p. Set n=p+4, R_m=(t+1)...(t+m), R_0=1. The four plus-chain blocks have sizes a+1,b+1,c+1,d+1. For a cut subset C of {1,2,3}, join across all boundaries NOT in C, producing contiguous groups G. Let m_G be the sum of plus-block lengths in G and k_G the number of blocks in G. Define

    U_C=prod_G R_(m_G),  M_C=n!/prod_G (m_G+k_G)!,
    V_C=M_C U_C.

The order-polynomial inclusion-exclusion is over the three failures of the weak minus inequalities. Joining k blocks by the forbidden strictly increasing comparisons gives a chain with k-1 specified strict comparisons, counted by binom(t+m_G,k_G+m_G), equivalently (t-k_G+1)_(rising m_G+k_G)/(m_G+k_G)!. To see the binomial count, subtract from each variable the number of preceding strict comparisons. In particular the binomial's upper argument is t+m_G. After multiplication by n!, inclusion-exclusion and division by t, this gives

    P=F_w/t
     = sum_C V_C t^|C| prod_G prod_(j=1)^(k_G-1) (j-t).

The identity holds at all sufficiently large positive integral t and hence polynomially. All U_C have degree p with integral shifts 1..p.

Use W=R_p, X_i=V_{i} (i=1,2,3), Y_j=V_{{1,2,3}\{j}} (j=1,2,3), Z=V_{1,2,3}. Write U_i and M_i for the word and multiplier of X_i, U'_j,M'_j for Y_j, and U_Z,M_Z for Z. The degree-three factors in the partition formula give exactly

    P=(t+1)(t+2)(t+3)W + t A_1 + t^2 A_2 + t^3 A_3,
    A_1=2X_1+X_2+2X_3-22W,
    A_2=sum Y_j-3X_1-2X_2-3X_3,
    A_3=Z-sum Y_j+sum X_i-2W.                         (1)

Here A_l are degree-p polynomials; the degree-p+3 monoid must not be confused with ordinary coefficient positivity.

## 2. Integer merge absorption

Let M_p(p) be the monoid of nonnegative integer combinations of p-factor words with shifts in [0,p]. For u,v>=0,

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(i=1)^v binom(u+i-1,i) t R_u R_(i-1)
                                  prod_(j=i+1)^v(t+u+j).    (2)

The RHS is in M_(u+v)(u+v). Indeed, telescope the difference between prod_(i=1)^v ((u+i)/i)(t+i) and prod_(i=1)^v (t+u+i), with the first i-1 factors of the first product and later factors of the second. The i-th difference is (u/i)t, and its preceding scaling is binom(u+i-1,i-1). Their product is binom(u+i-1,i), including the zero cases. Multiply by R_u. Thus there are no rational multiplicities in (2).

If ref is obtained from coarse by one new cut, let B(ref,coarse) be the binomial of the two new plus lengths (i.e. their sum choose one). Multiply (2) by unchanged factors; then

    D(ref,coarse)=B(ref,coarse) U_ref-U_coarse in M_p(p).       (3)

Use B_i=B({i},empty), D_i=B_i U_i-W. Set b_ji=B(Y_j,X_i) for i!=j and b_jj=0; D_ji=b_ji U'_j-U_i for i!=j. Let b_Zj=B(Z,Y_j) and D_Zj=b_Zj U_Z-U'_j. All differences are explicit positive words.

A useful budget ratio for splitting a group (plus count m=u+v, block counts k=k1+k2) is

    R=(M_ref/M_coarse)/B(ref,coarse)
      = binom(m+k,u+k1)/binom(m,u)
      >= binom(k,k1)                                         (4)

by Vandermonde, taking the term with k1 selected among the new k symbols.

## 3. Exact successive allocations

For p>=4 let h=(2,1,2), k=(8,6,8), s=(6,5,6), e=(3,2,3). By (4), r_i=h_i M_i-k_i B_i>=0. Equation (1) gives A_1=sum (r_i U_i+k_i D_i).

For each nonnegative integer r, use division r=q p^2+v, 0<=v<p^2. The q copies of (t+p)^2 account for q p^2 constant mass. If v>0 put x=ceil sqrt(v)<=p, y=floor(v/x), z=v-xy; use (t+x)(t+y), if y>0, and (t+z)(t+1), if z>0. All shifts <=p and the constants total r. Let C(r,p) be their total linear coefficient and Q(r,p) their total number of words, counted with multiplicity. In particular

    C(r,p)<=2r/p+3 sqrt(r)+4,  Q(r,p)<=r/p^2+2.              (5)

(The remainder costs at most 3 ceil sqrt(v)+1.) Write C_i,Q_i for r_i. Multiply these words by t U_i. For k_i D_i use t(t+2)(t+4)D_i at i=1,3, and t(t+2)(t+3)D_i at i=2. This accounts exactly for t A_1 and consumes t^2 coefficient sum(C_i U_i+s_i D_i) and t^3 coefficient sum(Q_i U_i+D_i).

Consequently the remaining t^2 coefficient is

    sum_j M'_j U'_j - sum_i K_i U_i + 17W,
    K_i=e_i M_i+C_i+s_i B_i.                              (6)

Split each K_i between the two available refinements Y_j, j!=i, into integers K_ji differing by at most one (either rounding direction). Put K_ii=0 and

    rem_j=M'_j-sum_i K_ji b_ji.

Provided rem_j>=0, (6) equals sum_j(rem_j U'_j + sum_(i!=j) K_ji D_ji)+17W, all in M_p(p). For each summand mH of this positive decomposition, lift by t^2(t+p)H repeated floor(m/p) times and one t^2(t+(m mod p))H if needed. This matches the t^2 coefficient exactly and consumes ceil(m/p) copies of H at t^3. Write

    L_j=ceil(rem_j/p)+sum_i ceil(K_ji/p)b_ji.

After both lifts, the remaining t^3 coefficient is exactly

    M_Z U_Z - sum_j (M'_j+L_j) U'_j
      + sum_i (M_i-Q_i-B_i+sum_j ceil(K_ji/p)) U_i
      + (1-ceil(17/p))W.                                  (7)

This proves the following explicit sufficient integer budget conditions:

    rem_j>=0 for all j,
    M_Z >= sum_j (M'_j+L_j)b_Zj,
    M_i-Q_i-B_i>=0 for all i,
    sum_i floor((M_i-Q_i-B_i)/B_i) >= ceil(17/p)-1.          (8)

Indeed the first bracket of (7) is the leftover copies of U_Z plus (M'_j+L_j)D_Zj. The last inequality permits allocating B_i copies of U_i to pay each required W by (3). All remaining copies are nonnegative. Append t^3 to these degree-p words. This is an explicit integral certificate, not an endpoint-cone or real-coefficient argument.

## 4. Uniform analytic budgets for p>=64

Assume w has >3 runs. Reversal of the word preserves the order polynomial (reverse the vertex order and dualize), so if either internal plus block is zero we may assume b=0,c>0. If b=c=0 there are <=3 runs and nothing to prove.

First bound the one-cut multipliers. From the factorial ratio (4),

    M_i/B_i >= 8  (i=1,3),    M_2/B_2>=12.                 (9)

For a 1+3 split, its denominator is (u+1)(v+1)(v+2)(v+3) <= (u+1)(v+2)^3 <= (27/256)(p+3)^4 by weighted AM-GM. Its numerator is (p+1)...(p+4) >= (p+1)^4. For a 2+2 split the analogous denominator is <=(p+3)^4/16. Since (p+1)/(p+3)>=24/25 for p>=64, these bounds give (9). Also M_i>=p+4>=68, M_2>=binom(p+4,2)>=2278>47^2. For i=1,3 with respective outer plus length a,d positive, M_i>=binom(p+4,2) too.

For every rounding choice the half-demand bounds follow from (5),(9):

    K_ji/M_i < 9/4   (i=1,3),
    K_j2/M_2 < 13/10.
    K_ji/M_i < 2     (i=1,3 with respective outer plus length positive).
    K_j2/M_2 < 11/10 if either pair of plus lengths in X_2 sums to zero.

Here the first follows from C_i/M_i <=4/64+3 sqrt(2/68)+4/68<2/3 and s_i B_i/M_i<=3/4, so K_ji/M_i <=(3+2/3+3/4)/2+1/(2*68)<9/4. The improved outer bound uses C_i/M_i <=4/64+3 sqrt(2)/47+4/2278<1/6. For i=2, C_2/M_2<=2/64+3/47+4/2278<1/10; s_2B_2/M_2<=5/12, or <=5/2278 when B_2=1. The rounding adds at most 1/(2M_i).

For a 1+1 split of m>=1 plus symbols the ratio R in (4) is at least 3, since Vandermonde gives 2+v/(u+1)+u/(v+1)>=3 (for u,v>=1 use u^2+v^2-uv>=1, and if one vanishes the other >=1). For m=0 it is 2. For a 2+1 split of m>=2 it is at least 5: Vandermonde gives at least 3+3v/(u+1)+u/(v+1) and the latter two terms total >=2. After clearing denominators this is (u-v)(u-v-1)+2v^2-2>=0, true for integers v>=1 and also v=0,u>=2. For m=1 the ratio is >=4 by direct substitution.

Thus, dividing each allocation K_ji b_ji by M'_j, the load is bounded by the half-demand bound divided by the relevant split ratio. If b,c>0, all triples have m>=2, all pairs m>=1; each Y receives either two triple loads (<2*(9/4)/5) or one triple and one pair (<(9/4)/5+(13/10)/3), both <1. If b=0,a>0,c>0, the pair ratios still >=3. A triple with m=1 can only be [b,c,d] with c=1,d=0; its outer a is positive, so that triple load is <2/4, and all other loads are bounded as before. If a=b=0,c>0, then d>0 (else <=3 runs); triple [b,c,d] has p>=64 plus symbols; triple [a,b,c] has c>=1 and if c=1 use the improved outer d>0 bound, giving load <2/4. The only zero-pair split is splitting a,b, from X_2 to Y_3, where its load is <(11/10)/2 and the other triple load <(9/4)/5; the sum is <1. The other Y loads are <1 as well by the preceding bounds. Hence rem_j>=0 for all j.

Since K_ji>=M_i for each i!=j (e_i>=2 and half rounding), b_ji<=M'_j/M_i<=M'_j/(p+4). Therefore

    L_j<=M'_j/p+1+sum_(i!=j)b_ji <=4M'_j/p.                (10)

The second inequality in (8) now follows from the adjacent-pair ratios

    alpha(u,v)=(u+1)(v+1)/((u+v+1)(u+v+2)),
    (M'_j b_Zj)/M_Z=alpha(a_j,a_(j+1)),

where (a_1,a_2,a_3,a_4)=(a,b,c,d). If all adjacent pair sums are positive, alpha<=1/3 by the pair bound above. At least one pair contains a largest plus length >=p/4>=16, so that alpha <=(m+2)/(4(m+1))<=9/34, by AM-GM for m=u+v. Their sum is <=2/3+9/34=95/102. The remaining case a=b=0,c,d>0 has sum 1/2+1/(c+2)+alpha(c,d). If c>=4, bound alpha(c,d)<=(p+2)/(4(p+1))<=33/130, so sum<=1/2+1/6+33/130<95/102. For c<=3, alpha(c,d)<=(c+1)/(p+2)<=4/66, so sum<=1/2+1/3+4/66<95/102. Combine (10) with (1+4/p)*(95/102)<=(17/16)*(95/102)=1615/1632<1.

Finally Q_i<=2M_i/p^2+2 and B_i<=M_i/8 by (9). Thus M_i-Q_i-B_i>=0. For p>=64, ceil(17/p)-1=0. All (8) hold, completing the infinite-range proof.

## 5. Exact finite remainder

The companion checker [fourrow37.py](../sims/fourrow37.py) is integer-only. Enumerate all compositions of p into four nonnegative parts for p=3..63, no symmetry quotient. Skip <=3-run words using the prior theorem. For p>=4 test all 8 half-roundings in (8), using exact binomial coefficients and integer square roots. If the budget succeeds, Sections 1–3 give a certificate by formula. Otherwise compute P by the independent rank recurrence and use Agent 104's signed integer carry on shifts {0,1,p}; when that fails, divide P exactly by R_L for L=max(a,b,c,d), then carry the quotient and reattach R_L. Division is justified by reciprocity and the chain of length L+1; the checker independently checks zero remainders. Every successful carry is expanded and compared coefficient by coefficient; no floating point or unverified optimizer is used.

The rank recurrence starts g_0=1 and for a plus step h_(i+1)=(i+1)g_i+t sum_(j<=i)g_j, h_0=0, with reflected minus step; sum of final g is P (see the rank identity in [all-ribbon-real-cone-agent37.md](all-ribbon-real-cone-agent37.md)).

Local exact run in two ranges 3..56 and 57..63: all 766,465 compositions covered, of which 2,196 were previous <=3-run cases, 764,088 satisfied (8), 159 full-polynomial carry, 22 factored carry. The budget code was also expanded against rank polynomials in small and sampled large cases during development. The checker uses no external dependency.

The new theorem covers all four-row ribbons, and the proof is not an extrapolation from small widths or a scaling of a rational decomposition. It does not settle five-row or arbitrary-many-row ribbons, and makes no additional original-solution count. The natural next step is a general cut-lattice allocation that absorbs signed terms without the degree-three bespoke budget.
