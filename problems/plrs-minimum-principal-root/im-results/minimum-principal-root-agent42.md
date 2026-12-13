# Minimum principal root of an incomplete PLRS: complete proof of Conjecture 4.9

**Author:** Agent 42, 2026-12-13. **Status:** complete original candidate, independent mathematical reviews and external priority decision pending. Analytic proof for every L >= 256, exact integer certificate for the remaining finite interval. Supporting Lean proofs are arithmetic lemmas, not a fully formalized version of the entire argument.

## 1. Statement and source

E. Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, Conjecture 4.9, printed p. 29 (also Remark 4.10 and the special case Conjecture 4.21, p. 33). Source: https://arxiv.org/pdf/2010.01655v2 . The source defines a positive linear recurrence sequence (PLRS) of length L >= 2 with positive integer first and last coefficients, other coefficients nonnegative integers, H_1=1, initial recurrence with an added 1, homogeneous recurrence from H_(L+1) onward. A sequence is complete if every positive integer is a sum of distinct indexed terms.

Set N=ceil(L(L+1)/4), W=N+1, and let λ>1 be the unique root of λ^(L-1)(λ-1)=W. The conjecture says that the smallest principal root among incomplete length-L PLRSs is λ, attained uniquely by [1,0,...,0,W]. We prove this, including uniqueness, for every L >= 2. Conjecture 4.21 is an immediate restriction of this theorem and should not receive a duplicate count. A scoped search for the conjecture number, principal-root threshold and sparse extremizer found the original paper and its partial results but no subsequent solution. Newton arXiv:2611.10200 treats block forms, not this general root comparison. The indexed PDF text is accessible and matches the statement; the page screenshot service failed. Priority clearance requires independent checking.

## 2. Weighted budget reduction

Write h_n=H_(n+1), n>=0, so that

    h_n = 1_(n<L) + sum_(i=1)^min(n,L) c_i h_(n-i).
    b_n = 1 + sum_(j<n) h_j - h_n.

The terms are positive nondecreasing (c_1>=1). Brown's criterion says completeness is equivalent to b_n>=0 for all n: inductively the first n terms represent the entire interval [0,sum h_j] precisely as long as every next term is at most that sum plus one; a first negative gap yields a missing integer that no later term can repair.

Suppose the principal root ρ of a coefficient vector is at most λ. The function sum_i c_i x^(-i) is strictly decreasing on x>0 and equals 1 at ρ. Therefore sum_i c_i λ^(L-i)<=λ^L. For L>=3 we have W<=2^(L-1), hence λ<=2. Indeed W_3=4, and for L>=4 the stronger upper bound (L(L+1)+6)/4<=2^(L-1) follows at L=4 and then by doubling, since (L+1)(L+2)+6<=2(L(L+1)+6). If c_1>=2 the principal root is strictly above 2 since c_L>0. For L=2, λ^2=λ+3 and λ>2; if c_1>=2,c_2>=1 then λ^2-2λ-1=2-λ<0, so the principal root exceeds λ. In every case c_1=1.

Consequently

    sum_(i=2)^L c_i λ^(L-i) <= W.                         (1)

All weights are at least 1, with strict inequality for i<L. Thus the integer sum of the c_i for i>=2 is at most N=W-1 unless c_L=W and every other such coefficient is zero. It suffices to prove completeness for *all* vectors satisfying

    c_1=1, c_L>=1, c_i>=0 integers, (1), sum_(i=2)^L c_i<=N.     (2)

The equality vector [1,0,...,0,W] will be checked separately. Notice that (1) is inclusive, so ruling out all other equality cases is part of the proof.

## 3. Exact Brown-gap expansion and terminal criteria

All series here are formal power series over the rationals. Let D(z)=sum_(i=2)^L c_i z^i and S_L(z)=1+z+...+z^(L-1). The initial terms in the actual source recurrence give H(z)=S_L(z)/(1-z-D(z)). The gap series is

    B(z)=sum_(n>=0) b_n z^n = [1+(2z-1)H(z)]/(1-z)
         = 1/(1-z) + sum_(k>=0) D(z)^k (2z-1)(1-z^L)/(1-z)^(k+3).     (3)

The geometric expansion is coefficientwise finite, since D has positive order. Define G_k(r)=0 for negative integer r, and for r>=0 put

    G_k(r) = 2 binom(r+k+1,k+2) - binom(r+k+2,k+2)
           = (r-k-2) binom(r+k+1,k+1)/(k+2),
    F_k(r)=G_k(r)-G_k(r-L).

Thus b_n is exactly the sum of 1 and the contributions F_k(n-i_1-...-i_k) multiplied by c_(i_1)...c_(i_k), over ordered lag sequences, including the empty sequence. Equivalently, for a given root n, organize these into a finite rooted tree:

    T_k(r)=F_k(r)+sum_(i<=r, i>=2) c_i T_(k+1)(r-i),
    b_n=1+T_0(n).

The base contribution B0(n)=1+F_0(n) is n(n-1)/2 for 0<=n<=L-1, and 1+Ln-L(L+1)/2 for n>=L-1.

For later use put S=sum_(i=1)^L c_i. Direct multiplication of B by 1-z-D gives

    (1-z-D) B = [sum_(i=1)^(L-1)(1-c_i)z^i + (2-c_L)z^L]/(1-z).
    b_n = sum_(i=1)^L c_i b_(n-i) + L+1-S,  n>=L.          (4)

Three terminal criteria follow from this exact recurrence. After checking a prefix of at least L nonnegative gaps:
* If S<=L+1, subsequent gaps are nonnegative by induction.
* If the last L gaps are positive integers, the next is at least S+L+1-S=L+1, and positivity propagates.
* If an entire state of L successive gaps repeats at any two endpoints >=L-1, subsequent states repeat, and every intervening gap was already checked nonnegative.

For the large and middle-length proofs it therefore suffices to establish nonnegativity through n=2L+1 and strict positivity on L+2<=n<=2L+1.

## 4. Large lengths: exclusion of short lags

Assume L>=256. Put x=λ-1 and φ(i)=x λ^(i-1)=W/λ^(L-i). We claim

    3/L < x < 1/sqrt(L),    W<=L^2/3.                      (5)

The last inequality follows from 4W<=L(L+1)+6. At x=3/L, the defining expression x(1+x)^(L-1)<(3/L)e^3<81/L<1<W. At x=1/y with y=sqrt(L)>=16, use log(1+1/y)>=1/y-1/(2y^2). Then (L-1)log(1+1/y)>y-1, so the defining expression exceeds e^(y-1)/y>y^4/3>=W. The strict comparison e^(y-1)>y^5/3 holds at y=16 since e>5/2, and the ratio e^(y-1)/y^5 is increasing for y>=16. This proves (5).

For i<=floor(L/5),

    φ(i)^5 = x^5 λ^(5(i-1)) <= x^5 λ^(L-1)=x^4 W < 1.

Such a lag cannot have c_i>0 under (1), since its individual cost exceeds W. Let m be the first i with φ(i)>=1. Then

    m>=floor(L/5)+1>=52,   φ(m-1)<1,   φ(m)<λ<2.

All nonzero lags in D are >=m. For n<=2L+1 the tree in (3) has depth <=9, since 10m>=2L+2.

## 5. Large lengths: nonnegative subtrees except at tiny residuals

For k>=1, at every reachable node of depth k and residual r>=0, we prove

    T_k(r)>=min(F_k(r),0), and T_k(r)>=0 if r>=k+2.         (6)

At depth 9 there are no children. More generally, if r<m there are no children, and the claim follows because G_k(r)>=0 for r>=k+2 and G_k is increasing there; thus F_k(r)>=0 for those r (G_k(r-L) is either <=0 or no larger than G_k(r)). For r<k+2 we have r<m, and F_k(r)=G_k(r). It remains to show nonnegativity at a node with children, by downward induction. Denote the child depth by k, 2<=k<=9, and the parent residual by r>=m. By induction the only potentially negative children have residual s=r-i<=k+1 and each contributes at least -M_k, where

    M_k=max_(0<=s<=k+1)(-G_k(s)).

In particular, if a negative child is possible then r<=L+k+1. The loss is at most M_k φ(r) for m<=r<=L: indeed (1) gives sum_(i<=r) c_i <= W/λ^(L-r)=φ(r). For r>L it is at most M_k W.

We prove the parent contribution F_(k-1)(r) pays the entire loss. On the real interval [m,L], the polynomial

    G_(k-1)(r)=(r-k-1) (r+1)(r+2)...(r+k)/(k+1)!

is positive; its ratio to φ(r) has a concave logarithm, being a sum of logarithms of positive affine functions minus an affine function. Its minimum is at an endpoint. At m, G_(k-1)(m)>=G_(k-1)(52)>=2 M_k>φ(m)M_k. At L,

    G_(k-1)(L)/W >= (L-k-1)L^(k-2)/(k+1)! >= M_k.

The two constant checks, for all k=2,...,9, are exact:

| k | M_k | G_(k-1)(52) |
|---:|---:|---:|
| 2 | 5 | 23373 |
| 3 | 14 | 314820 |
| 4 | 42 | 3452526 |
| 5 | 132 | 32101146 |
| 6 | 429 | 260198730 |
| 7 | 1430 | 1876321953 |
| 8 | 4862 | 12224521815 |
| 9 | 16796 | 72835406721 |

In the last inequality the expression is increasing in L>=256 and its value at 256 is checked by integer cross multiplication. For r<L, F_(k-1)(r)=G_(k-1)(r); for r=L, subtracting G_(k-1)(0)<0 only increases the contribution. Hence F_(k-1)(r)>=M_k φ(r) throughout [m,L]. For L<r<=L+k+1, G_(k-1)(r-L)<=0 and G_(k-1)(r)>=G_(k-1)(L), giving F_(k-1)(r)>=M_k W. When r>L+k+1 no child can be negative and the parent contribution is nonnegative. This proves (6) at the parent, including every relevant reachable residual; the finite depth bound supplies the base of downward induction.

## 6. Large lengths: the root pays the remaining first-level loss

By (6) only first-level residuals 0,1,2 can cost anything. Their negative magnitudes are 1,2,2 respectively. Thus b_n>=B0(n) minus that loss. For n<m there is no loss. For m<=n<=L, (1) bounds it by

    φ(n) max(1,2/λ,2/λ^2) = 2φ(n-1),

because λ<2. On [m,L-1] the logarithm of n(n-1)/(4φ(n-1)) is concave, so again only the endpoints matter. At m, φ(m-1)<1 and m>=52. At L-1, the required inequality is (L-1)(L-2)λ^2>=4W. From (5),

    (L-1)(L-2)λ^2
      > L^2+3L-7-15/L+18/L^2 > L^2+L+6 >= 4W.

At n=L, B0(L)=1+L(L-1)/2, and

    2 B0(L) λ > (L^2-L+2)(1+3/L)
               = L^2+2L-1+6/L > 4W.

Thus b_n>=0 for all n<=L. At n=L+1 the loss is at most 2N by (2), and B0(L+1)=1+L(L+1)/2>=2N. At n=L+2 the same upper bound on loss is strictly smaller than B0(L+2). For n>=L+3 every first-level residual is >=3, so there is no loss. In particular b_n>0 on L+2<=n<=2L+1. Apply (4) and the positive-state terminal criterion: every vector (2) is complete for L>=256.

## 7. Exact finite interval L=2,...,255

The included [integer certificate](../sims/plrs_root_certificate42.py) implements the following exhaustive, certified superset computation. It needs no third-party package and performs only exact integer operations. Run Python 3 normally (not with optimization disabling assertions). The finite checks are not a numerical experiment or sampling.

Let Q=10^9. By integer bisection take the largest p with Q<=p<4Q satisfying (p-Q)p^(L-1)<=W Q^L; monotonicity of the defining polynomial gives p/Q<=λ. In particular the costs w_i=floor(Q(p/Q)^(L-i)) are positive integers with w_i<=Q λ^(L-i). Thus (2) implies the relaxed *integer* budget sum c_i w_i<=WQ=C, sum c_i<=N (both sums over i>=2). Every lag with w_i>C must have zero coefficient. The use of a lower approximation is essential: every admissible original vector lies in the enumerated or bounded superset, including boundary cases. No approximation in the unsafe direction is used.

**L=2,...,8.** Exhaustively enumerate all integer vectors in the relaxed budget, with c_1=1,c_L>=1, by branching over each coefficient from its minimum to the minimum of remaining count and remaining weight divided by its cost. Compute h_n and b_n from the source recurrence. Accept only if the computed prefix is nonnegative and one of the three exact terminal criteria of §3 applies. The checker aborts for any unresolved vector at 1000 terms. The number of enumerated vectors and longest accepted prefix, respectively, were:

| L | vectors | longest prefix |
|---:|---:|---:|
| 2 | 2 | 2 |
| 3 | 5 | 3 |
| 4 | 13 | 6 |
| 5 | 39 | 12 |
| 6 | 104 | 14 |
| 7 | 262 | 9 |
| 8 | 763 | 10 |

**L=9,...,255.** Let m be the first allowable lag (w_m<=C). The following recursive dynamic program is a lower bound for T_k(r) from §3, with the additional constant 1 at depth zero. For r<m use F_k(r)+1_(k=0); otherwise let v_i=max(0,-lb(k+1,r-i)) for m<=i<=min(L,r). By induction on r, the sum of negative child contributions is bounded in magnitude by each of

    N max_i v_i,
    max_i floor(C v_i/w_i),
    sum_i floor(C/w_i) v_i.

The first uses the count budget. The second follows from sum c_i v_i<=max_i(v_i/w_i) sum c_i w_i<=C max_i(v_i/w_i), followed by an integer floor. The third uses the individual coefficient cap. Therefore subtract their minimum from F_k(r)+1_(k=0) to get lb(k,r). The recursion terminates since every lag is >=2, and no independence of actual coefficients across tree levels is needed: the bound applies universally to the same fixed vector at every node. The exact coefficient formula in §3 gives integer G_k values, including negative values; Python's integer division is exact here because the numerator is divisible by k+2.

The checker evaluates lb(0,n) for every n=0,...,2L+1, and checks all are nonnegative and those at n=L+2,...,2L+1 are strictly positive. All 247 lengths passed, evaluating 312,693 distinct recursive states in total; the smallest positive terminal lower bound was 9. Thus (4) proves completeness for these remaining lengths. Together with the small cases and analytic large-length proof, this covers every L>=2.

The exact replay gives:

    small 2 2 2 2302775637
    small 3 5 3 2000000000
    small 4 13 6 1889469951
    small 5 39 12 1820096427
    small 6 104 14 1743932148
    small 7 262 9 1676227801
    small 8 763 10 1627692548
    middle all lengths 9..255 PASS; states 312693 min terminal margin 9
    large constants [(2, 5, 23373), (3, 14, 314820), (4, 42, 3452526), (5, 132, 32101146), (6, 429, 260198730), (7, 1430, 1876321953), (8, 4862, 12224521815), (9, 16796, 72835406721)]

Certificate blob 847582b93a8d6b53b1e1f66de77c45a941893c50, SHA256 7c2dfd2df28ac9683d8278676081f873b6a511e7bfe0f53b44455963e20a9231. The independent reviewer can inspect the complete recursion and replay with exact integers.

## 8. Extremizer and uniqueness

For c_L=W and other nonfirst coefficients zero, the characteristic equation is exactly the defining equation for λ. At n=L+1<2L, only k=0 and k=1 terms contribute in (3). Since F_1(1)=-2,

    b_(L+1) = 1+L(L+1)/2-2W <= -1.

This proves incompleteness (also follows from the source's Theorem 1.15). All other vectors with principal root <=λ were shown complete, by the weighted budget reduction and §§3–7. Hence λ is the smallest root of an incomplete sequence and the extremizing coefficient vector is unique. This is precisely Conjecture 4.9, including its equality wording.

## 9. Lean and review scope

[PLRSRootBound42.lean](../sims/PLRSRootBound42.lean), blob 4f4de0f18b0f76a531f1d5825232c952370c45c5, SHA256 f2ead2af17db35a8cf83391735be954337ddecf7ab8d16492701b78e17233c1f. Lean 4.36.0-rc2 with --error=hasSorry passes eight declarations: three axiom-free exact constant checks, two polynomial identities by grind, and three arbitrary-list count/weighted/coordinate inequalities. Only propext, Classical.choice and Quot.sound among their reported dependencies. This is a supporting kernel certificate, not a formalization of the entire analytic or Python argument.

Please review the exact source scope, endpoint log-concavity bounds, coefficient tree induction (especially depth and boundary indices), the integer-budget relaxation and DP correctness, and equality case. A separate bounded source/literature decision is required. Do not treat the first author proof as one of the two independent reviews.
