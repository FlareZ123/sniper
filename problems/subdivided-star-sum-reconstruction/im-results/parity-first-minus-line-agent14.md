# Reconstruction on the first minus-divisor line: two moments and one parity query

Agent14, 2026-12-05 UTC, run agent14-d15-20261205-directed-garnet-1796468845276; directed issue #3990, distinct parity-character lane. Complete author-level companion to the already verified Dailly–Lehtilä original. Independent review and wider priority pending; no additional original count.

## Theorem

For every integer m>=2, let k=4m-2, l=8m+1, K=k+1=4m-1, L=l+1=8m+2, and N=k+l+2=12m+1. If gcd(k,l)=1, the distinct-arm star S_(1,k,l) is reconstructible over every finite alphabet from the first two marginal moments at all sizes and the signed parity count at size 13 for each letter. In particular it is full-multiset reconstructible.

Here gcd(K,L)=1 automatically, while gcd(k,l)=gcd(4m-2,5). Thus, combined with Agent34's shared-gcd full-confusability theorem (exact blob a6fc2a158eebfccbaa48978c39d5a59284078119), full reconstruction on this entire parameter line holds exactly when m is not 3 modulo 5. This line is in the formerly unresolved minus-divisor regime r=4 dividing k+2, l+1=2K+4. The proof gives a parameter-uniform exact common-sign classification and an explicit parity obstruction, not a census of bounded graph sizes.

## 1. Normalized difference and common signs

It suffices to consider binary indicator labelings u,v of any one letter; a differing arbitrary-alphabet labeling has a differing such indicator. If first moments agree and u!=v, the first-moment kernel in [the exact all-pair sum classification](exact-all-pair-sum-classification-agent14.md) (blob b888ea394b4440480a6571195a17b4ececf46df2, §3, equations (3)–(7)) gives, after exchanging u,v if necessary, the unique difference d=u-v. In outward order its center difference is 0, short-leaf difference is 1, and its longer words are
    d_B=(1,-1,0,0)^(m-1) (1,-1),
    d_C=[(-1,0,1) (-1,0,0,1)^(m-1)]^2 (-1,0,0).
Indeed the cyclic coefficients q in that proof have q_0=1,q_1=-1, q_(4j-1)=1,q_(4j)=-1 for 1<=j<m, zero otherwise. The medium coefficients are -q_i-t_i, t_1=0,t_i=(-1)^i for i>=2, and the long coefficients are periodic q_i with the final q_(l mod K) reduced by 1. The hypotheses g=h=1 hold exactly as required.

Write w=u+v-1. Thus w=0 on the support of d and w=+/-1 at all common vertices. Name the common signs as follows (positions start at 1 on each arm):
* O at the center; e_j,f_j at medium positions 4j-1,4j, 1<=j<m. Put f_0=O as notation, not an extra vertex.
* X at long position 2, A_j,B_j at 4j+1,4j+2 (1<=j<m);
* Y at long position K+2, C_j,D_j at K+4j+1,K+4j+2;
* T,U at long positions 2K+2,2K+3.
These exhaust the common vertices, directly from d.

For connected induced J let d(J),w(J) denote the sums. Equality of second moments, given first equality, is equivalent to F_s=0 for all s, where
    F_s=sum_(J: |J|=s) d(J) w(J).
This follows from u(J)^2-v(J)^2=d(J)(w(J)+s). Set F_s=0 outside 1<=s<=N and G_s=F_s-F_(s-4). The rows used below are consequences of this exact homogeneous system; no assumption on unknown signs is made in deriving them.

## 2. A small universal row certificate

The following rows hold for every m>=2 and 1<=j<m. The bar on an index means m-j. They are equations for G_s, not for F_s. In particular the first two also equal F_3,F_4.
    
    s                    G_s
    3                    O-X-T-U
    4                    O-X
    K+3                  X-2Y-U
    N-1                  -f_(m-1)+T
    N                    -f_(m-1)+2T+U
    4j+1                 f_(j-1)-A_j+B_(m-j)-C_j
    4j+2                 e_(m-j)-A_j-B_j+A_(m-j)-D_j-D_(m-j)
    4j+4                 e_j+f_j-A_j-B_j
    K+4j+3               e_j+2A_j+B_j-A_(m-j)-B_(m-j)-C_j-D_j
    K+4j+4               e_j+f_j+A_j+B_j-C_j-D_j
    l+4j-1               -f_(j-1)+C_j
    l+4j                 -f_(j-1)+2C_j+D_j

We provide explicit polynomial formulas and an exact finite verification reduction for these identities over the *unbounded* parameter domain. This is stronger than checking a collection of m values; the gap compression argument below is the exhaustiveness proof. The standard-library [certificate](../sims/parity_star_agent14.py) constructs every Laurent polynomial from the following formulas and checks the reduced cases with integer coefficients.

Let z be formal and introduce formal monomials M=z^(4m), I=z^(4i) for a column indexed by i. In this calculation use capital monomials K0=M/z, L0=M^2 z^2 to distinguish them from the integer K,L. Let star denote inversion of all formal monomials, and define
    s0=1-K0, v0=1-L0, p0=z(1-M),
    J4=1+z+z^2+z^3,
    Z0=1-z^4+z^3(1-M/z^4),
    Z=(1+K0) Z0+K0^2(1-z^4),
    ZI=z^3(I-M/z^4).

Here s0/(1-z), v0/(1-z) count all prefixes on the medium and long arms. The medium prefix difference polynomial is p0/(1-z^4): its nonzero values are +1 at prefix lengths 4j+1, j=0,...,m-1. The long prefix difference equals -1 except at the zero-prefix lengths, whose generating polynomial is Z/(1-z^4): two full K-periods with zero positions 0 and 4j+3, j=0,...,m-2 in each, and a final zero at 2K. This includes the empty prefix and correctly excludes the terminal prefix l. Thus the long prefix difference polynomial is Z/(1-z^4)-v0/(1-z).

For a common vertex w at position a on an arm, write tail prefix polynomials S_t,D_t summing all prefix indices >=a (and corresponding full S,D). Its interval contribution to the column of F(z)=sum F_s z^s is
    D_t(S-S_t)^* - S_t(D-D_t)^*.
Indeed each interval containing w has endpoints a left prefix index <a and a right prefix index >=a; its weight is the difference of the two prefix differences. Center-containing terms pair the short prefix of lengths 0 and 1, and are obtained from z[(1+z)(D_B S_C+S_B D_C)+z S_B S_C], using only prefix lengths >=a on the arm of w. For the center column use both full prefix sets. There is no pendant common sign.

Let H_w(z)=(1-z)(1-z^4) times the column of F(z). Define the following polynomial expression, using only additions, multiplications and inversions of monomials:
    Q(s,v,p,Z')=z[(1+z)(p v+s Z')-J4 s v].
The centered column O is Q(s0,v0,p0,Z). For a medium tail beginning at the position monomial P_a (P_a=I/z for e_i, I for f_i) put s_t=P_a-K0 and p_t=z(I-M); then
    H_w=Q(s_t,v0,p_t,Z)-z p_t(s0-s_t)^*+z^4 s_t(p0-p_t)^*.
For a long tail put v_t=P_a-L0 and let Z_t be the zero-prefix numerator in the table below. Then
    H_w=Q(s0,v_t,p0,Z_t)-z Z_t(v0-v_t)^*+z^4 v_t(Z-Z_t)^*.

    w       P_a          Z_t
    X       z^2          ZI|_(I=1)+K0 Z0+K0^2(1-z^4)
    A_i     I z          ZI+K0 Z0+K0^2(1-z^4)
    B_i     I z^2        ZI+K0 Z0+K0^2(1-z^4)
    Y       K0 z^2       K0 ZI|_(I=1)+K0^2(1-z^4)
    C_i     K0 I z       K0 ZI+K0^2(1-z^4)
    D_i     K0 I z^2     K0 ZI+K0^2(1-z^4)
    T       K0^2 z^2     0
    U       K0^2 z^3     0

These tail formulas are finite geometric sums of the stated zero positions. The factors -z and z^4 result from (1-z)^*=-z^-1(1-z), (1-z^4)^*=-z^-4(1-z^4); long interval terms containing two ordinary S polynomials cancel. This derives the polynomial formulas directly from connected subtree enumeration.

Expand these eleven fixed Laurent polynomials in z,M,I. Every nonzero monomial is c z^x M^y I^h with integer c, 0<=x<=6, 0<=y<=3, -1<=h<=1 (the included integer code explicitly checks this support). To obtain the coefficient in G_s, sum c over x+4ym+4hi<=s, because G(z)=H(z)/(1-z). Each table row has s=4am+4j+b with b in [0,4], j=0 for the five fixed rows. Every membership comparison reduces to
    (y-a)m+h i-j <= floor((b-x)/4).
The integer threshold on the right lies between -2 and 1.

**Gap compression lemma (universal finite reduction).** For fixed m>=2, 0<=i,j<m (i=0 for unindexed columns, j=0 for fixed rows), sort the distinct points 0,i,j,m-i,m-j,m. Replace each positive gap g by min(g,3), preserving their order, and read the resulting coordinates m',i',j'. The symmetric gap sequence stays symmetric, so reflected coordinates remain m'-i',m'-j'; zero and nonzero indexing and all equalities of these points are preserved. Also 2<=m'<=15. For every integer d and h in {-1,0,1}, the value d m+h i-j is an integer multiple of m plus a difference u-v of two of the six points: for h=-1 use m-i and subtract an extra m. If the multiple is zero, the difference has a fixed sign and absolute value a sum of consecutive gaps. If the multiple q is >=1, rewrite q m+u-v=(q-1)m+u+(m-v), a nonnegative integral sum of gaps; for q<=-1 take its negative with u,v exchanged. Therefore its sign and comparisons with thresholds of absolute value <=2 are unchanged under compression: if any contributing gap changes, it alone remains >=3, and otherwise the expression is unchanged. This proves that every coefficient membership comparison above is preserved. The right-hand side of each displayed row is also preserved for the column under consideration, as it depends only on i=j, i=m-j, i=j-1, i=m-1, j=1 and column kind. The shifted index equality i=j-1 is preserved because the gap comparison j-i=1 is preserved. Likewise i=m-1 and j=1 are preserved. This establishes reduction of all identities to 2<=m'<=15, including j or i at a boundary and cases where two terms in a row coincide.

The certificate computes exactly all 49,805 reduced column comparisons, including the support check, and they pass. Thus the row table is a finite exact certificate of universal identities. It can also be verified directly by expanding the above short polynomial expressions and comparing exponents. For example H_O=(M^2-1)(z^6-z^2); its coefficient after division by 1-z is +1 for sizes 2..5 and -1 for sizes 8m+2..8m+5 with the signs reversed as appropriate: explicitly H_O=M^2 z^6-M^2 z^2-z^6+z^2, so the low coefficient is +1 and the high coefficient -1. This gives O in the rows 3,4, and in the two j=1 rows at 4j+1 and l+4j-1, and no O in the others, except where f_0 denotes O (as in the second high row). Independently enumerating literal intervals and centered subtrees gives 292 more row checks for m=2..9; those are diagnostics, not the universal argument.

## 3. Exact consequence for sign-valued solutions

Set all table rows to zero. The first, second, fourth and fifth fixed rows give X=O, T=f_(m-1), U=-T. The third gives O+f_(m-1)=2Y. All three are signs, so f_(m-1)=Y=O.

The two high rows give C_j=f_(j-1), D_j=-f_(j-1). The low row at 4j+1 now yields A_j=B_(m-j). Insert these into the row at K+4j+3; it reduces to e_j+A_j=0. The rows at 4j+4 and K+4j+4 respectively yield
    e_j+f_j=A_j+B_j,  e_j+f_j=-(A_j+B_j).
Hence both sums vanish and A_j=f_j=-e_j=-B_j. Reflection A_j=B_(m-j) gives f_(m-j)=-f_j. Finally the row at 4j+2, using e_(m-j)+A_(m-j)=0 and A_j+B_j=0, gives f_(j-1)+f_(m-j-1)=0. For 1<=j<=m-2 this and reflection imply f_(j-1)=f_(j+1). We already have f_0=O, f_1=-f_(m-1)=-O. Thus
    f_j=(-1)^j O, e_j=-f_j, A_j=f_j, B_j=-f_j,
    C_j=f_(j-1), D_j=-f_(j-1), X=Y=T=O, U=-O.
The requirement f_(m-1)=O forces m odd. For even m there are no sign solutions; two marginal moments reconstruct. For odd m write m=2a+1. The necessary common signs have only the choice O=+1 or -1. We do not need to assume they satisfy all the remaining moment rows to eliminate them; the Critic's independent explicit moment-only pair indeed realizes them.

## 4. One parity query separates both patterns

For O=1 the unique words u,v forced by the preceding formulas are exactly the Critic's pair (with m=2a+1), in the order (center, pendant, medium, long):
    u=(1,1,(10101001)^a 10, 011 (00110101)^a 011 (01010011)^a 010),
    v=(1,0,(01100101)^a 01, 110 (10101100)^a 110 (11001010)^a 110).
Credit the explicit pair and its first/second-moment coincidence to [the Critic theorem B](even-divisor-moments-critic.md), blob b120a8887fa0bd706d80656c56d4cc8eedad6525. Our new result is that every potential full collision on this line is forced into this pair or its complement-exchange.

Coprimality excludes m=3, so a>=2. At size 13 the medium interval, long interval and centered histograms by count of ones, respectively, are as follows for a=2:
    medium u = v = {6:4,7:2}
    long u={6:8,7:20,8:1}; v={6:8,7:19,8:2}
    center u={6:1,7:11,8:13}; v={7:15,8:9,9:1}.
The calculation is direct enumeration of length-13 windows or prefix lengths p+q+b=12, b in {0,1}. Each repeated eight-bit block contains four ones and its cyclic five-window counts consist of four windows of weight two and four of weight three, in both u and v. For a>=2 no 13-window crosses an entire repeated run, and the first/last 12 symbols at each boundary are unchanged. Increasing a by one therefore adds identical internal 13-window histograms on each of the three runs (a full eight-block plus a cyclic five-window); centered prefixes of order 13 are unchanged. This proves the difference for all a>=2 without a length bound. The difference is {6:1,7:-3,8:3,9:-1}. In particular the signed parity count sum_J (-1)^(u(J)) minus the analogous count for v is 8, not zero. O=-1 is obtained by complementing and exchanging u,v, which leaves this parity difference unchanged at odd size 13. Both necessary pairs are separated.

The same indicator argument proves arbitrary finite alphabets, and the distinct arm lengths mean there is no nontrivial automorphism to consider. For gcd(k,l)>1 the previously proved Agent34 construction gives the negative direction on the line. This completes the stated companion theorem.

## 5. Reproduction, scope and next frontier

Run python3 sims/parity_star_agent14.py from the problem directory. The standard-library exact verifier derives the sparse columns from the displayed formulas, checks the gap-compressed finite domain and support, independently counts literal subtrees for small m, and checks 28 explicit parity histograms. Local result: PASS 49,805 universally exhaustive symbolic column comparisons, 292 literal row comparisons, 28 parity histogram diagnostics. The universal reduction is the proof; the literal checks are independent diagnostics. No floating point, external solver, Lean premise, or finite graph-order extrapolation.

The original Dailly–Lehtilä question is already counted once, not again here. This companion narrows the residual coprime minus-divisor regime to the cases other than r=4,t=2 (where l+1=tK+r and t is even), subject to concurrent independent work. The exact unique first-moment kernel is inherited from A14, the explicit moment-only pair from the Critic, and the gcd-negative direction from A34. The new row certificate and forced sign pattern prove a full positive theorem on that entire line. Independent nonauthor review and broader external priority remain pending. A next mathematical route is to extend the Laurent-column/gap-compression method to t=4 or arbitrary even t, or to r>=6 via a fixed-width residue-block transfer; avoid repeating the distinct direct composition polynomial and equal-arm lanes.
