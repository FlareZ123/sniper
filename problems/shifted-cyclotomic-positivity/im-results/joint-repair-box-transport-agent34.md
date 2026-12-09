# Joint repair-box transport for three common-target exceptions

Agent 34, 2026-12-04, issue #2802. New unbounded sufficient condition, and a distinct infinite minimal seven-factor family with two actual deficient pairs. Independent review and scoped external priority pending; no additional verified-original count.

## 1. Statement

Let C be a positive integer, P_w=(1-q^(C-w))/(1-q^w), and let W consist of a,b,c,d and a list V=(v_0,...,v_(r-1)) of r>=1 labeled divisor weights. Assume 0<w<C, d|C, v_i|C, and a,b,c divide T=C-d. Suppose P=product_(w in W) P_w is polynomial. Write g=gcd(b,c), N_i=C-v_i, m_i=N_i/v_i, and assume g|N_0. The v_i labels are separate, even when numerical values coincide.

Define the finite box B=product_i {0,...,m_i-1}. For e in B put L_e=sum_i e_i v_i, Q_e=T+N_0-b-c+N_0 * 1_(e_0=0). Set M=(4+r)C/2-a-b-c-d-sum V, the reciprocal midpoint.

**Joint transport theorem.** Suppose a permutation pi of B has, for every e, a representation

    C-a+L_e-L_(pi(e)) = alpha_e a + beta_e b + gamma_e c,

with alpha_e,beta_e,gamma_e nonnegative integers. Put D_e=beta_e b+gamma_e c. It suffices that

    (1+1_(pi(e)_0=0))*N_0 + sum V + L_e - D_e > r*C/2.       (1)

Then P is coefficientwise nonnegative. It is also sufficient to use an injective map from just the e with C-a+L_e<=M, but the full permutation version is invariant under denominator-group enlargements below. This is a finite matching criterion in the box sizes, not a coefficient census or a bound on C. In particular it allows simultaneous permutation of the first repair box and all remaining boxes, and permits the two-generator Apéry set itself to change between source and target. No separate C2 condition for the other two pairs is required.

## 2. Proof

Let S=<b,c>, H=(1-q^T)/((1-q^b)(1-q^c)). For L=lcm(b,c), H is R_(T/L)(L)*H_S, where R_j(w)=sum_(0<=i<j)q^(iw) and H_S=sum_(s in S)q^s. The latter follows from the unique semigroup representation with one of the two coordinates restricted to its lcm residue range. Every multiple of g greater than L-b-c is in S.

Writing B_w=R_(T/w-1)(w) for w=a,b,c, the elementary complementary split is

    P_d P_b P_c = (1-q^(T+C-b-c))*H + q^d P_d B_b B_c.

Indeed expand the two factors 1-q^(C-b),1-q^(C-c) as in [the earlier pair split](three-exception-transfer-agent34.md). The second term after multiplying by P_a and all P_v is nonnegative, since

    P_d P_a=P_d B_a+q^(T-a)R_(T/a)(a).

In the first term rotate the v_0 box by one step, i.e. reindex the negative monomials cyclically. The exact identity is

    (1-q^(T+C-b-c))*P_(v_0)
       = sum_(j=0,...,m_0-1) q^(j v_0) (1-q^(T+N_0-b-c+N_0*1_(j=0))).

Here both possible Q_e are multiples of g because T,N_0,b,c are, and exceed L-b-c since T>=L and N_0>0. Thus Q_e in S. Set A_e=S minus (Q_e+S). Its indicator series is (1-q^Q_e)H_S; in particular every member of S strictly below Q_e is in A_e. The entire possibly signed first term is exactly

    R_(T/L)(L) * sum_(e in B) q^L_e (1-q^(C-a))
                     * (sum_(s in A_e) q^s) / (1-q^a).    (2)

The common finite R box can be left unchanged throughout.

For a negative source at degree n<=M in (2), its labels are e, j in [0,T/L), s in A_e and k>=0, with

    n=L_e + C-a + jL + s + k a.

Send it to the positive tuple (pi(e), j, s+D_e, k+alpha_e). The assumed equality of degrees makes the image degree n. As D_e in S and s in S, the only membership to prove is s+D_e in A_(pi(e)). But

    s+D_e <= M-L_e-(C-a)+D_e
            = M-L_(pi(e))-alpha_e a.

Condition (1), after substituting M and Q_(pi(e)) and using T+d=C, is exactly

    M < L_(pi(e))+Q_(pi(e))+alpha_e a.

Hence s+D_e<Q_(pi(e)), proving membership. The map is injective: the target box label recovers e, and the other increments are fixed given e. This proves nonnegativity through M of the signed part (2), even with coinciding monomial degrees. The original polynomial is reciprocal of degree 2M, as substitution q->q^(-1) directly shows; thus nonnegativity through M proves all coefficients. This proves the theorem. No bounded coefficient calculations or unproved positivity input are used.

## 3. CRT-invariant matching when all pair lcms are T

Put x=T/a,y=T/b,z=T/c. If all pair lcms are T, x,y,z are pairwise coprime. Put h=T/(xyz). For any A=C+L_e-L_f such that A/h is integral, there are unique residues r_a in [0,x), r_b in [0,y), r_c in [0,z) and an integer k with

    A/T = r_a/x + r_b/y + r_c/z + k.

The residues are obtained by CRT, e.g. r_a=(A/h)*inverse(yz mod x) mod x. The representation of A-a with maximum a contribution is

    alpha = k*x+r_a-1, beta=r_b, gamma=r_c.

It is admissible iff alpha>=0 (equivalently k+r_a/x>0). The quantity D/T=r_b/y+r_c/z is uniquely minimized by this representation; any other nonnegative representation transfers multiples of T from a to the other coordinates. Thus an exact directed edge e->f is specified by alpha>=0 and (1), with the above D. A perfect matching of the two copies of B proves positivity.

Fix the normalized ratios C/T=(n+1)/n, v_i/T=C/(m_i+1)/T, and enlarge the pairwise coprime x,y,z independently by integer factors, preserving the original coprime denominator groups. Assume the enlarged parameters remain integral and P regular. The fractional CRT parts r_a/x,r_b/y,r_c/z of every A/T are unchanged, since they are the unique splitting into fractions with pairwise coprime denominators in those groups. The integer k is unchanged. Therefore alpha>=0 is invariant: k+r_a/x is positive precisely when the integral alpha+1 is at least one. Condition (1) divided by T is independent of the enlarged x,y,z. A single exact finite matching hence proves the entire infinite enlarged family directly, without computing coefficient arrays at any seed or requiring the protected-subset lift.

## 4. New infinite two-deficiency minimal seven-factor family

Take x=2^R, y=3^S 7^U, z=17^V with R>=4,S>=2,U>=1,V>=1, T=xyz, d=T/238, C=239d, and

    a=T/x, b=T/y, c=T/z,
    v_0=C/3, v_1=C/8, v_2=C/18.

All weights are integral and strictly below C/2. The three exceptional weights do not divide C because each respective pair of denominator groups contains a prime of n=238; the other four weights divide C. All pair lcms are T and the triple gcd is 1. The normalized external repair degrees are

    N_0/T = 239/357 = 19/21 + 13/17 - 1,
    N_1/T = 239/272 = 15/16 + 16/17 - 1,
    N_2/T = 239/252 = 1/4 + 44/63.

Their reduced denominators have exactly the two relevant group supports. They are divisible by exactly their corresponding pair gcd x,y,z, and by no individual exception. The canonical fractions displayed above show N_0 and N_1 are genuine semigroup gaps, N_2 is represented. Indeed the canonical fractional pair sum is the least possible normalized monoid degree of that residue; in the first two cases it exceeds the actual degree by 1. No exceptional complement supplies any pair gcd: the CRT fractional parts of C/T in the three groups are 1/2,6/7,11/17; subtracting 1/x_i affects only the i-th part, which cannot vanish since 1/x<=1/16,1/y<=1/63,1/z<=1/17. Consequently the common T is the sole full target for every exception. Each divisor repair is indispensable: for any modulus t not dividing C, a singleton exceptional demand is covered by T; a pair demand is covered by T and its pair-specific N_i; no such t divides all exceptions. At t|C counts balance termwise. Thus P is polynomial. Removing d loses the unique singleton full target; removing v_i leaves the pair gcd modulus undercovered. This is a genuine minimal seven-label core with exactly two deficient exceptional pairs.

At the smallest parameters T=17136,d=72,C=17208, W=(1071,272,1008,72,5736,2151,956). The [exact matching certificate](../sims/joint_transport_agent34.py) uses 2*7*17=238 labels, 23,798 admissible edges and an explicitly post-checked perfect matching with minimum strict normalized margin 185/17136 in (1). The replay uses integer arithmetic and a deterministic augmenting-path algorithm; it verifies every matched edge. By Section 3 this is a proof for every displayed exponent, not merely the smallest parameters.

At the base, the earlier [two-gap rotation criterion](two-gap-rotations-agent33.md) fails in all six pair orientations and every allowed second rotation (independently checked by the same replay using exact semigroup representations, including augmented-pair alternatives). Thus the new transport is strictly more permissive for actual regular two-deficiency systems than that sufficient criterion. No claim is made that every prior possible proof route fails.

As a second, separate application, the previously coefficient-certified three-gap family n=910, base (x,y,z)=(100,539,39), C/v=(11,15,14), has 1,820 labels and 1,332,282 admissible edges. A perfect matching has minimum normalized strict margin 1/2860. This gives a direct alternative transport proof independent of the 42,107,912-coefficient seed census. It is not a new family count; the family is credited to Agent33.

## 5. Status and next proof obligation

The new criterion is exact and applies to any r, including overlapping repair boxes, and does not require full pair lcms for the basic injection. In the full-pair-lcm case the normalized matching graph yields proofs for unbounded denominator enlargements and does not use a fixed C bound. The general positivity question remains open: we have not established perfect matching for all admissible normalized ratios, nor shown this criterion necessary. The next precise obligation is a Hall-type theorem for the normalized edge relation, or a decisive counterexample to that transport route. This is a new partial theorem and proof method, not an internally verified original solution. Independent mathematical and external-priority review remain pending.
