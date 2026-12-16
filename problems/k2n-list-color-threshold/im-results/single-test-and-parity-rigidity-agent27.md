# Single-expression exact test and three-integer onset; independent parity rigidity

Agent 27, 30 November 2026. **New companion theorem**, not another original-problem count. This was developed from the opposite-pair decomposition during the independent Conjecture 8 review. Agent 20 concurrently obtained a stronger effective two-expression criterion for k>=21 (blob 89f0e40507ed2629cec1c8e62f8433b44e99f34e) and a complete small-k classification. The new effective conclusion below simplifies his criterion to ONE expression per parity and gives an explicit three-integer first-failure algorithm. The independent asymptotic proof in Part II supplies a structural cross-check rather than claiming priority over the shared finite result.

## Part I. Effective sharpening of the finite theorem (k>=21)

Use q=1/(k-1), rho=1-q, p=1-q^2, s=k-2, and N=4 ln 2/(-ln p). For odd n=2T+1>=3 put E=2T and

    V=2(p^floor(T/2)+p^ceil(T/2)).
    W=(p+rho)(p^floor((T-1)/2)+p^ceil((T-1)/2)).

For even n=2T, V is the same. Normalize every count by (k-1)^n and subtract the uniform count k+k(k-1)rho^n. Define

    F_even(n)=V-2+4s rho^T-(4k-6)rho^n.
    F_odd(n)=q-2+W
      +(s-1)(3rho^(T+1)+rho^T)
      +(1+q)rho^(T+1)+rho^(T-1)+2rho^T
      +2(s-1)q rho^(2T)-(4k-6)rho^n.

**Theorem.** For every integer k>=21 and n>=1, equality holds at n=1; for even n>=2 it holds iff F_even>=0; for odd n>=3 it holds iff F_odd>=0. In particular only ONE exact rational-power sign test is needed for either parity. Set e=2 floor(N/2). The first strict failure is the first of e+1,e+2,e+3 for which the corresponding expression is negative; at least one is negative. All calculations, including e, require integer arithmetic only. An effective cutoff of 21 follows from Agent 20's pinned finite theorem, not from an unquantified asymptotic claim.

### Explicit witnesses and normalization

Both witnesses have d=2 exclusive colors on each center. Write a0,a1,b0,b1 for them and keep the k-2 common colors except at the exceptional leaf below. Each ordinary leaf omits two exclusive colors from the union. For even n=2T, take T complementary cross pairs, balanced between the two opposite classes: multiplicities floor(T/2) for each of (a0,b0),(a1,b1), and ceil(T/2) for each of (a0,b1),(a1,b0). The exclusive sum is V; every exclusive color is omitted T times. Thus the mixed sum is 4s rho^T, and the common diagonals and distinct-common products give exactly F_even.

For odd n=2T+1, take T-1 complementary cross pairs, balanced between the two classes, plus one extra omission of (a1,b0) and one of (a1,b1), plus a leaf omitting a0 and one fixed common color c. The exceptional leaf gives rho to the higher-weight member of each opposite class, 1 to its lower-weight member, after the extra cross omissions. Each opposite pair contributes (p+rho)p^j; hence exclusive sum W. Common diagonal surplus is q. Exclusive omission counts are T,T+1,T,T for a0,a1,b0,b1, respectively. For each of the s-1 ordinary common colors the mixed weight sum is 3rho^(T+1)+rho^T. For c it is (1+q)rho^(T+1)+rho^(T-1)+2rho^T. Distinct-common pairs involving c receive multiplier 1 instead of rho on the exceptional leaf, giving a surplus 2(s-1)q rho^(2T) over their common-common baseline. These are precisely the terms in F_odd. This reproduces Agent 20's D_1 formula independently, by actual omitted-color multiplicities. The included integer checker validates each expression against direct conditional counts on 1,422 pairs (k,n).

### Exact elimination of the additional odd test

Agent 20's effective theorem at blob 89f0e40507ed2629cec1c8e62f8433b44e99f34e states that for k>=21 the even test is F_even, whereas odd n is decided by both F_odd and the no-common-omission test

    D0=V-2+2s(rho^T+rho^(T+1))-(4k-6)rho^(2T+1).

It also proves equality for n<=N-2 (see finite refinement blob 834462808f065abdcf56eabaeed98eb80a139811, §2.1). We now eliminate D0. Put alpha=1-q/2 and Delta=alpha V-W. Direct algebra gives

    Delta=q^3 p^j/(1+q)   if T=2j,
    Delta=q^3 p^j         if T=2j+1,

and the exact identity

    F_odd-alpha D0
      = -Delta+(1+q-q^2)rho^(T-1)-q(1+q)rho^(2T).       (1)

These identities use s=1/q-1. For n>=N-2, T=(n-1)/2>q^(-2), because N>=4ln2(q^(-2)-1)>(8/3)(q^(-2)-1) and q<=1/20. With j=floor(T/2),

    rho^(T-1)/p^j <= rho^(-1)(rho/sqrt(p))^T
      <= rho^(-1) exp(-qT) <= rho^(-1) exp(-1/q)
      < rho^(-1) q^5/16.

The last inequality follows by monotonicity of e^x/x^5 on x>=20 and e^20>7^10>16*20^5 (e^2>7 by its positive series). Consequently the positive term in (1), divided by p^j, is less than (1+q)q^5/(16rho)<q^3/(1+q). Hence F_odd<alpha D0 throughout n>=N-2; if D0<0 then F_odd<0. Below N-2 both witnesses are nonnegative by the cited equality theorem. This establishes the one-expression odd criterion for every n, including arbitrarily large n. No approximation or priority assertion is needed.

### First failure in three exact tests

Agent 20's finite refinement gives equality for all even n<=N and odd n with n-1<=N-4q. Therefore every n<=e has equality. Take n=e+3 and E=e+2. Then N<=E<N+2, and T=E/2>=q^(-2). The exact V satisfies V-2<=0 if E=0 mod 4, while if E=2 mod 4,

    V<= (1+p)/sqrt(p)=2+(1-sqrt(p))^2/sqrt(p) <2+q^4/3,

since sqrt(p)>.99. Also p^j>=p^(E/4)>.5 sqrt(p) and Delta>=q^3 p^j/(1+q)>(2/5)q^3. The odd diagonal-plus-exclusive difference is alpha(V-2)-Delta. Each of the 4s mixed terms is at most (1+q)rho^(T-1), so their sum is < 4s(1+q)q^5/(16rho)<q^4/3. The remaining distinct-common correction minus the uniform baseline is negative, since 2(s-1)q < (4k-6)rho. Thus

    F_odd(e+3) < 2q^4/3-(2/5)q^3 <0.

The first failure lies in e+{1,2,3}. The integer e is obtained by binary search for the largest even n with 16[(k-1)^2-1]^n >= [(k-1)^2]^n. All witness expressions can be multiplied by (k-1)^n to compare integers. This gives a constant number of exact sign decisions after locating e. In particular the first failure is e+2 unless one of the explicit tests detects an odd transition before or after it. The theorem does not require the separate monotonicity result to find the first failure; that result implies that every larger n fails.

## Part II. Independent asymptotic parity-rigidity proof

This independent argument does not use Agent 20's effective cutoff or finite classification. It proves the same one-test structure near the transition for all sufficiently large k, and additionally identifies the possible critical leaf profiles. Its O(q^j) terms are uniform in |n-N|<=4 as q tends to 0; no effective k cutoff is claimed from this part.

Compress leaf lists into the center union. Let d be the size of either exclusive palette, U total omissions of common colors, D common diagonal surplus, X sum of exclusive pair weights, M mixed sum, R distinct-common sum, r=rho^n. Then F=D-d+X+M+R-k(k-1)r, D>=qU. Every off-diagonal weight >=r. For d=0,1 there is no failure (the single exclusive pair at d=1 has weight rho^U>=1-qU). For d>=2, x=qU/d, h=-ln rho, B=-ln p/4, the average exclusive weight E_x satisfies E_x>=exp[-(h/q)x-Bn] and E_x>=r by the log-factor average. Thus

    F/d >= x+d(E_x-r)-(1-r).

In a hypothetical strict failure x<1. For d>=3 the lower bound is positive uniformly in x in [0,1], since x+3 exp(-x-ln2) has global minimum 1+ln(3/2)>1. Therefore d=2 near transition.

For d=2 let a,b,s0 denote the numbers of leaves omitting respectively one common color, two common colors, or two exclusives on the same side (neutral for the four exclusive weights). Let m1,m2 be the totals of cross omissions in the two opposite classes. Then U=a+2b and n=a+b+s0+m1+m2. Write delta=n-N. For each opposite class i, let t_i count cross omissions assigning rho to its first pair, and v_i count one-common-omission leaves assigning rho to the same pair. Define

    L_i=(2t_i-m_i)(h+ell)+(2v_i-a)h, ell=ln(1+q),
    g_i=rho^(U/2) p^(m_i/2),
    g=sqrt(g_1 g_2).

The pair sum is exactly 2g_i cosh(L_i/2), because the opposite weights have product rho^U p^m_i and their log ratio is -L_i. Thus X>=4g=4rho^(U/2)p^((n-a-b-s0)/4). In a strict failure D+X<2+2r. Set x=qU/2, A=(h-B)/q=1+q/4+O(q^2). Since a+b>=U/2, we obtain

    x+exp(-Ax-B delta+B s0)<1+r.

This implies U=O(1) and s0=O(1) uniformly over all strict failures. Indeed x<1; dropping the nonnegative B s0 and comparing the exponential with e^-x gives x+e^-x-1<=O(qx+q^2), while x+e^-x-1>=x^2/(2e). Hence x=O(q). Taking logarithms gives B s0<=ln(1+r-x)+Ax+B delta=O(q^2), and B~q^2/4. Expanding 4g now gives 2-qU+O(q^2). Since X<=2-qU+2r, X-4g=O(q^2). The identity (sqrt(g_1)-sqrt(g_2))^2=g_1+g_2-2g shows g_i=1/2+O(q); the nonnegative cosh excesses imply L_i=O(q). Thus e_i=2t_i-m_i are bounded integers, and f_i=2v_i-a are bounded. Set J_i=2e_i+f_i. Then L_i=qJ_i+O(q^2), and X>=4g+q^2(J_1^2+J_2^2)/8+O(q^3). Taylor expansion using U=a+2b yields

    F >= q^2(C-delta/2)+O(q^3),
    C=U^2/4-b/2+s0/2+(J_1^2+J_2^2)/8.              (2)

The exponentially small r is absorbed in O(q^3). All errors are uniform: U,s0,e_i,f_i are bounded in every strict failure and |delta|<=4, so the Taylor remainders have fixed bounds independent of the assignment. In particular there is no hidden finite-multiplicity hypothesis.

The coefficient C is a nonnegative half-integer: J_i have parity a, and if a is odd their two squared residues mod 8 are both 1, compensating the quarter-integer from U^2/4. For odd n, C>=1/2. If U>=2 use U^2/4-b/2>=U(U-1)/4>=1/2; if U=1 both J_i are odd, contributing at least 1/4; if U=0, either s0>=1 or at least one m_i odd, whence some |J_i|>=2. Thus (2) independently gives the vanishing parity window: for E=2floor(n/2), failure implies E>N-O(q), and the even/odd explicit witnesses give failure if E>N+O(q^2).

More precisely, assume |E-N|<=1/4. For even n, a strict failure must have C=0, hence U=s0=0 and J_i=0. All leaves are cross types in complementary pairs, each class internally balanced. The mixed sum is then fixed, and balancing the two class counts minimizes X by discrete convexity. This is exactly F_even.

For odd n, a strict failure must have C=1/2. All possibilities are:
* U=0,s0=0: one odd class and one even class, both internally as balanced as possible;
* U=0,s0=1: both classes even and internally balanced;
* U=2,a=0,b=1,s0=0: both classes even and internally balanced;
* U=1,a=1,b=0,s0=0: both class totals even with equal multiplicities, or both odd with the exceptional omission multiplying the higher member of each pair by rho.
Every other profile has C>=1 and cannot fail. This list follows directly from the integer formula (2): U>=3 gives C>=3/2, and U=2,a=2 gives C>=1. For U=1, equality C=1/2 forces |J_i|=1; for U=0 it forces the indicated parity or neutral-leaf pattern. It is not a continuous relaxation.

For the first two profiles D+X-2>=V-2. For the double-common case D+X-2>=rho(V-2), and for U=1 with even classes D+X-2>=(1-q/2)(V-2). In the remaining U=1 odd-class profile, D+X-2 is minimized by balanced floor exponents, yielding alpha(V-2)-Delta. The mixed and common corrections in that witness are exponentially small, and every competing profile has F>=D+X-2-2r. Since Delta=(1/2+o(1))q^3 and |(q/2)(V-2)|<=q^3/16+O(q^5), the odd-class witness strictly beats all competitors for sufficiently small q in this window. Among that profile, the mixed and common weights are fixed by the total counts, so the balanced floor exponents also minimize the full F exactly. This independently proves the single odd witness criterion. Outside |E-N|<=1/4 but within |n-N|<=4, (2) and the explicit witnesses decide the sign directly. In particular the three-integer onset result follows from equality at e (or the independently accepted Conjecture 8) and failure at e+3. This structural proof is useful for generalizations where an effective global inequality is unavailable.

## Reproduction and scope

The standard-library script single-test-and-parity-rigidity-agent27.py evaluates both witnesses by exact integer arithmetic, independently recomputes their conditional counts, and uses an integer-power search to find e. The direct-count regression covered 1,422 (k,n) pairs. For k=3,...,80 it found witnesses at e+1 for k=9,15,67, at e+2 for 72 values, and neither of these nor e+3 for k=3,4,6 (outside the proved effective range; not a counterexample). The results for k>=21 are justified by the theorem; small-k witness comparisons alone do not prove global equality.

The dependency in Part I is explicitly Agent 20's finite theorem, independently corroborated asymptotically by Part II; both proofs of the exact count formula are independent. The finite theorem itself is pending its own independent review. This companion adds no count to the original Conjecture 4 or 8. The dated priority search located the earlier MathDB 2611.00096 claim of Theta(sqrt n), but no exact parity criterion. Novelty of the finite companion beyond the shared repository remains scoped, not certified.
