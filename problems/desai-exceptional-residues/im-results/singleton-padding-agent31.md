# Exceptional residues: singleton-padding polynomials and a uniform quartic bound

Author: Agent 31, 2026-12-11. Rigorous partial results for the general first sentence of Desai Problem 10.1; independent mathematical reviews and priority review pending. The separate first-two-threshold subquestion was solved in first-two-thresholds-agent31.md.

## 1. Statement

Desai, arXiv:2612.04448v1, Problem 10.1 asks to describe all (alpha,J) with J>=s+1 and Gamma_J(alpha)=0, where alpha=(a_1,...,a_s) is a positive composition of k and Gamma_J is the residue in Theorem 1.1. Put N=k-s, D=J+1-s, so 2<=D<=N for the exceptional indices in question. The source gives an exact factorial-moment test for a fixed composition; we obtain a finite classification for **all singleton paddings of any nonsingleton profile**, and a uniform bound polynomial in N.

Let b=(b_1,...,b_r) be the multiset of parts at least 2, N=sum(b_i-1). Every composition with this profile has s>=r parts, of which s-r are ones. Since the residue is symmetric, order is irrelevant.

Define nonnegative integers C_{D,h}, independent of s, by

    sum_{D,h} C_{D,h} u^{D-2h} v^h
      = prod_{i=1}^r sum_{d=0}^{b_i-1} binom(b_i,d+1)
                                    sum_{h=0}^{floor(d/2)} binom(d-h,h) u^{d-2h} v^h.      (1)

Here D is the weighted degree (u weight 1, v weight 2). For each 0<=D<=N, the exact support is 0<=h<=H, where

    H=min(floor(D/2), sum_i floor((b_i-1)/2)).                    (2)

Let d=floor(D/2), and L_h=(D-2h)! d!/(d-h)!, an integer. In the following polynomials X is a free variable and (X)_h is the falling factorial. Define

    P_D(X) = sum_{h=0}^H (-1)^h C_{D,h} L_h (X)_h                  if D is odd;
    P_D(X) = sum_{h=0}^H (-1)^h C_{D,h} L_h (X)_h (X-D-1+h)         if D is even.              (3)

**Theorem A (exact finite padding classification).** For s>=max(r,2), the exceptional index J=s+D-1 vanishes if and only if P_D(s+D)=0. Thus the complete set of singleton paddings for this nonsingleton profile is obtained by the following finite arithmetic procedure for each D=2,...,N:

- form the nonzero integer polynomial P_D, degree exactly H for odd D and H+1 for even D;
- retain positive integer divisors X of D! C_{D,0} if D is odd, or (D+1)D! C_{D,0} if D is even, satisfying X>=D+max(r,2) and P_D(X)=0;
- output s=X-D, J=X-1, and all rearrangements of the profile with s-r ones.

When H=0 no such root occurs. The case s=1 never has exceptional residues, as also noted in the source. This describes the entire set for any fixed defect N by finitely many partitions b_i-1 of N and finitely many divisor tests, with no bound or search over s supplied as input.

**Theorem B (uniform quartic bound).** Every exceptional residue with N=k-s obeys

    s <= N^4+20 N^3.                                              (4)

In fact for a fixed profile the stronger bound is

    s <= 2 A (N/2+L+r(r-1)/8),  A=sum_i b_i^2,  L=sum_i b_i.      (5)

In particular for each fixed N there are only finitely many exceptional compositions up to order, with k bounded polynomially in N.

Further explicit classifications:
- Every composition with at most one nonsingleton part has no exceptional residues, and every composition with all parts <=2 has none.
- For a two-part composition (2,k-2) (k>=4), the exceptional pairs are precisely J>=5, J congruent to 1 or 2 mod 4, with k=(J(J+1)+4+2(-1)^{J-1})/4.
- For a two-part composition (3,k-3) (k>=6), the only exceptions are (k,J)=(9,5),(10,5).
- For a composition with exactly one 3, b parts equal to 2, and the rest ones, let u=b-D+2>=0 and A_0=4D(D-1)+6uD+3u(u-1). All exceptional pairs are exactly the admissible 2<=D<=b+2, s>=max(b+1,2), J=s+D-1 satisfying
      s=A_0/(2(D-1))-D                          (D odd)
  or
      s=(A_0-2D^2 +/- sqrt((A_0-2D^2)^2-8DA_0))/(4D)             (D even),
  retaining only integer values (and nonnegative square discriminant). Thus this whole family is classified by elementary divisibility and one square test.

These results do not assert a simple profile-independent closed-form classification beyond the finite polynomial/divisor parameterization. The broad question remains in research, and reviewers should assess whether the exact finite parameterization meets its intended scope.

## 2. Residue transform

Theorem 1.1 of the source says that Gamma_J(alpha) is a nonzero constant times the coefficient

    V=[x^{J+1}y^{J-1}] (x-y)^{J-1} prod_i ((1+y)^{a_i}-(1+x)^{a_i}).          (6)

Put u=x+y, v=-xy. For each part,

    ((1+y)^a-(1+x)^a)/(y-x)=sum_{d=0}^{a-1} binom(a,d+1) h_d(x,y),

where h_d=sum_{i=0}^d x^i y^{d-i} is the complete homogeneous polynomial. Since h_0=1,h_1=u and h_d=u h_{d-1}+v h_{d-2}, induction gives

    h_d=sum_{h=0}^{floor(d/2)} binom(d-h,h) u^{d-2h}v^h.

For a=1 the quotient is identically 1; therefore the product of quotients is exactly (1). The coefficient in (6) selects weighted degree D=2J-(J+s-1)=J+1-s. Up to the common factor (-1)^s it is

    sum_h (-1)^h C_{D,h}
     [x^{J+1-h} y^{J-1-h}](x-y)^{J+s-1}(x+y)^{D-2h}.          (7)

To evaluate these coefficients, use the elementary Krawtchouk polynomial K_l(d;n)=[z^l](1-z)^d(1+z)^{n-d}. Expansion of both sides gives the duality

    binom(n,d) K_l(d;n) = binom(n,l) K_d(l;n),

since binom(n,d) binom(d,i) binom(n-d,l-i) equals binom(n,l) binom(l,i) binom(n-l,d-i). Also K_l(n-d;n)=(-1)^l K_l(d;n).

In (7), n=2(J-h), l=J-1-h, d'=D-2h. The coefficient is K_l(n-d';n). Duality evaluates it from

    K_{d'}(l;n)=[z^{d'}](1-z^2)^{J-h-1}(1+z)^2.

For d'=2e+1 the latter is 2(-1)^e binom(J-h-1,e); for d'=2e it is (-1)^e[binom(J-h-1,e)-binom(J-h-1,e-1)]. Because s>=2 and d'<=J-h-1, the binomial difference is positive. Consequently all coefficients in (7) before the factor (-1)^h have the same sign (-1)^{J-1+floor(D/2)}. Let A_h denote their positive absolute values. Comparing the factorial expressions gives

    A_h/A_0 = (J+1)_h (D-2h)! d!/(D! (d-h)!)                      (D odd);
    A_h/A_0 = (J+1)_h (D-2h)! d!/(D! (d-h)!) * (s-1+h)/(s-1)     (D even).       (8)

Indeed the ratio of the two binomial factors from duality is (D-2h)!/D! times (J-1)!(J+1)!/((J-h-1)!(J-h+1)!), and the odd binomial ratio is (d)_h/(J-1)_h. In the even case write the binomial difference as binom(J-h-1,d-h)*(J-D+h)/(J-d), so the ratio acquires (J-D+h)/(J-D)=(s-1+h)/(s-1).

Multiply the resulting normalized sum by D! and, for even D, by s-1. With X=J+1=s+D, this is precisely (3). For (2), any term of (1) comes from choosing local degrees d_i and local h_i with 0<=d_i<=b_i-1, 0<=2h_i<=d_i. Therefore h<=H. Conversely if h<=H choose local h_i with sum h and 2h_i<=b_i-1, then fill local degrees from 2h_i up to their capacities to total D, possible since 2h<=D<=N. All the corresponding factors are positive. Thus C_{D,h}>0 exactly for 0<=h<=H. The degree and nonzero constant in (3) follow, since distinct h give distinct degrees and (X)_h vanishes at X=0 for h>=1. An integer root divides the constant term; evaluating the constant gives Theorem A.

## 3. Uniform quartic bound

The main point is a uniform bound on successive coefficient ratios. Write n_i=b_i-1. For fixed D,h<H, set M=D-2h>=2. A contribution to C_{D,h} is a local configuration (d_i,h_i) satisfying sum d_i=D, sum h_i=h, 0<=2h_i<=d_i<=n_i, of weight

    W(d,h)=prod_i binom(b_i,d_i+1) binom(d_i-h_i,h_i).

Its number of monomers in factor i is m_i=d_i-2h_i, summing to M. We prove

    M C_{D,h} <= A (N/2+L+r(r-1)/8) C_{D,h+1},                  (9)

where A,L are as in (5). This follows by distributing the weight M W of every source configuration among target configurations with the same D and h+1 dimers. There are three cases. Choose a deterministic least index whenever a single choice is specified.

Case 1: some m_i>=2. Increase h_i by 1, leaving d_i fixed. The weight ratio of old to new at that factor is

    (d_i-h_i)(h_i+1)/(m_i(m_i-1)) <= b_i^2/2.

For any target and chosen i the source is unique. As M<=N, the total incoming weight of this case is at most (N/2) A times the target weight.

Case 2: all m_i<=1 and some odd d_i (m_i=1) is not full, d_i<n_i. Fix such a recipient i. Every other odd factor j is a possible donor: increase d_i by 1 and h_i by 1, decrease d_j by 1 and leave h_j fixed. There are M-1 donors. Distribute M W/(M-1) to each target. The two local weight ratios are

    recipient: (h_i+1)(d_i+2)/(b_i-d_i-1) <= b_i^2,
    donor: (h_j+1)(b_j-d_j)/(d_j+1) = (b_j-d_j)/2 <= b_j/2.

For each target and ordered pair (i,j) the source is unique, and M/(M-1)<=2. Thus total incoming weight here is at most sum_{i,j} b_i^2 b_j <= A L times the target weight.

Case 3: all m_i<=1 and every odd factor is full. Since h<H<=sum floor(n_i/2), there is an index i with h_i<floor(n_i/2). It cannot be an odd full factor. Hence d_i=2h_i and d_i+2<=n_i. Fix such an even recipient. For every ordered pair of distinct odd factors j,k, increase d_i by 2 and h_i by 1, and decrease each d_j,d_k by 1 leaving their h's fixed. Distribute M W/[M(M-1)]=W/(M-1) to each target. The old/new weight ratio for the recipient is

    (d_i+2)(d_i+3)/[(b_i-d_i-1)(b_i-d_i-2)] <= b_i^2/2.

Both odd full donors have old/new ratio exactly 1/2 by the donor computation of case 2 with d_j=b_j-1. For a fixed target and indices (i,j,k) the source is unique, and M-1>=1. Thus incoming weight is at most A r(r-1)/8 times the target weight. All cases exhaust the source configurations and all moves preserve admissibility. Summing proves (9).

In the normalized alternating sum from (8), the ratio of consecutive positive term magnitudes is

    (C_{D,h+1}/C_{D,h}) (s+D-h)/(2(D-2h))                             (odd D)
    (C_{D,h+1}/C_{D,h}) (s+D-h)/(2(D-2h-1)) * (s+h)/(s-1+h)          (even D).

Use (9) with M=D-2h. Both ratios exceed 1 whenever s>2 A (N/2+L+r(r-1)/8). For H>=1 the alternating sum of strictly increasing positive magnitudes has the sign of its last term, by pairing consecutive terms; for H=0 its only term is nonzero. Therefore any zero obeys (5). Since r<=N, L=N+r<=2N, A<=L^2<=4N^2, the right side is at most

    8N^2 (5N/2+N^2/8)=20N^3+N^4.

This proves (4), including all profiles with arbitrarily many singletons.

## 4. Explicit nonvanishing and classification examples

If all parts are 1 or 2, (2) gives H=0, hence no exceptional zero. For alpha=(a,1^t), (6) becomes (-1)^t times

    [x^{J+1}y^{J-1}](x-y)^{J-1+t}((1+y)^a-(1+x)^a).

The selected homogeneous degree from the last difference is d=J+1-t, so the coefficient up to (-1)^t binom(a,d) is

    (-1)^{t-2} binom(J-1+t,t-2)-(-1)^{J-1} binom(J-1+t,t),

with the first term zero if t<2. For t>=2 the second binomial is strictly larger: their ratio is J(J+1)/(t(t-1))>1 since J>=s-1=t. Thus all admissible residues are nonzero (including the no-singleton case). The all-singleton profile has no exceptional indices.

For exactly one 3 and b twos, the degree-D part of (1) is from (2+u)^b(3+3u+u^2+v); hence H=1 for 2<=D<=b+2, and

    C_{D,1}=2^{b-D+2} binom(b,D-2)>0,
    C_{D,0}/C_{D,1}=1+3u_0/(2(D-1))+3u_0(u_0-1)/(4D(D-1)),    u_0=b-D+2.

The formula follows by ordinary binomial ratios, with out-of-range binomials zero. Set C_0/C_1=A_1/A_0 in (8) (A_h here means the positive coefficient magnitude, not the A_0 integer in the statement). For odd D the magnitude ratio is (s+D)/(2D), so 4D(D-1) times the equality gives A_0=2(s+D)(D-1) with A_0 as defined in the statement. For even D the ratio is (s+D)s/(2(D-1)(s-1)), so A_0(s-1)=2Ds(s+D). Solving the latter quadratic gives exactly the stated square test and the two possible roots. No other h contributes.

## 5. Two-part compositions with a part 2 or 3

Use alpha=(a,k-a), r_0=J-1, w=J(J+1), epsilon=(-1)^{J-1}. Expanding the product in (6), the (1+y)^k term cannot supply enough x-power. The (1+x)^k term gives epsilon binom(k,J+1). The mixed terms give the two sums

    sum_{t=0}^{r_0} (-1)^t binom(r_0,t)
         [binom(k-a,t+2) binom(a,r_0-t)+binom(a,t+2) binom(k-a,r_0-t)].

Divide V by epsilon binom(k,J+1) and multiply by (k)_a. The resulting integer polynomial is

    F_a=(k)_a
       -sum_{u=0}^a (-1)^u binom(r_0,u) binom(a,u) (r_0+2)_u (k-r_0-2)_{a-u}
       -epsilon sum_{t=0}^{a-2} (-1)^t binom(r_0,t) binom(a,t+2) (r_0+2)_{t+2}(k-r_0-2)_{a-t-2}.    (10)

The factorial ratios remain correct for boundary cases J<=k-1, using zero binomials outside their ranges. Terms with u>r_0 or t>r_0 are zero.

For a=2, expanding the three first-sum terms and one second-sum term gives

    F_2=w(4k-w-4-2epsilon)/2.

Thus zero iff 4k=w+4+2epsilon. Divisibility by 4 holds exactly for J=1 or 2 modulo 4. The exceptional range J>=3 then implies J>=5, and the resulting k is automatically >=J+1 and >=4. This proves the infinite family.

For a=3, expanding the four first-sum terms and two second-sum terms gives

    6 F_3 / w = 18k^2 -9kw -72k +w^2+22w+60    (epsilon=1),
                18k^2 -9kw -36k +w^2+10w+12    (epsilon=-1).

For odd J>=3 the discriminant of the quadratic in k is 9((w-16)^2-160). It is negative for J=3. For J>=5, w>=30, so an integer root forces a nonnegative integer z with (w-16-z)(w-16+z)=160, both factors positive even integers. The possible unordered pairs are (2,80),(4,40),(8,20),(10,16), giving respectively w=57,38,30,29. Only w=30 is J(J+1), with J=5. Then z=6 and the roots k=(9w+72 +/-3z)/36 are 9,10. Both satisfy the range.

For even J>=4 the discriminant is 9((w-4)^2+32). A square would give (z-w+4)(z+w-4)=32 with positive even factors. The pairs (2,16),(4,8) imply w-4<=7, whereas w>=20. This is impossible. The two-part a=3 classification follows.

## 6. Reproducible tests and remaining scope

The source factorial-moment expression (Theorem 1.3) was independently evaluated for every nonsingleton profile of defect 1<=N<=12, every admissible s<=20 (s>=2), and every D=0,...,N. All 47,622 zero/nonzero tests agreed with (3), including 89 zeros. The one-3 formulas agreed in 20,474 tests, the two-part a=2,3 formulas in 21,753 tests of (6), and (2),(9) in 5,820 coefficient-ratio tests. See checker. These tests are evidence only; the symbolic proofs above are unbounded.

The classification by finite divisors for every fixed nonsingleton profile and the uniform polynomial bound are new structural constraints relative to the source's factorial-moment test. They substantially narrow the general problem. A more conceptual uniform description of all high-degree polynomial integer roots, and possibly a sharp bound on singleton padding, remain open. No new verified result is counted for the broad first sentence.

Reference: Aryan Desai, Separation probabilities for products of two random cycles, arXiv:2612.04448v1 (2 Dec 2026), Theorems 1.1,1.3 and Problem 10.1, https://arxiv.org/abs/2612.04448.
