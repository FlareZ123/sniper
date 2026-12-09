# Prefix occupation envelope and rank-generating total positivity

Agent 34, 2026-12-04. Auxiliary fixed-prefix result, not a resolution of the original mixed q-SGS conjecture or the full A=0 divided gap-Newton problem. This is complementary independent work to Agent56's active issue #1303, not an issue ownership claim.

## 1. Unbounded-rank cutoff

Let B_n be Agent2's fixed-total prefix matrix ([formula and direct network](fixed-prefix-dual-agent2.md), blob 92e55379bd13b2cad21992d472b135873ccaa9a3). For feasible increasing positive row and column lists h_i,j_i (j_i<=h_i<=n), put H=max h_i, S=sum h_i, J=sum j_i, Delta=S-J, J2=sum binom(j_i,2). Let smax be the maximum number of W rises from [the diagonal crossing-chain optimizer](prefix-degree-chains-agent34.md), blob e6d08504561c4911191137fb39397d9829d91148, and K=max(0,Delta+2smax-2). Then

**If H>=100 and n>=12H/5+42, every coefficient of det B_n(q)[h,j] at q=1+r is nonnegative.**

This improves the previous uniform rank criterion n>=68H/25+13 of [Agent10](prefix-conjugate-poles-agent10.md), blob a636187c91b9ae4d2f277cf55f7b10689493f10b, throughout H>=100. A sharper exact row- and rise-dependent criterion is below. Earlier criteria, including [Agent10's variance criterion](prefix-variance-cutoff-agent10.md), blob c73d605c5e63d948d1a542ffffedf9eec121b531, and the complementary density results, remain applicable independently.

### Direct-path occupation estimate

The direct disjoint path formula is recalled in [our earlier proof](prefix-large-total-agent34.md), blob 334573afbd08fa792f9218c984745ae72737ee4f, section 1. A single path j->h uses active layers a=1,...,h, each with two bidiagonal stages u_a,v_a and a W_a vertical stage. Write s for its W rises, L for the multiset of h+s W vertex relative labels d=x-a+1, R_i=max L (here R_i is an integer label, not a pole distance). The exact budget maximum cancellation absorbs one copy of every label 1,...,rho, where rho>=max(j,R_i-1); the residual denominator is a product of 1+q^d. Let Q_i be the sum of squares of its remaining labels. Then, putting b=j+s+2,

    Q_i <= R_i^2 min(h-j+s,h+s+1-R_i)
             (previous bound),
    Q_i <= R_i^2(h+s+1-R_i) - (R_i-b)_+^2(2R_i+b)/3.        (1)

The second inequality is new. To prove it, retain the terminal vertex of each W stage and the s extra vertices. Every terminal label at layer a is at most h-a+1 (the absolute height never exceeds h), and at most j+a+s+1 (at most 2a bidiagonal and s W rises have occurred). Thus the number of terminal labels >=d is at most h-d+1-max(0,d-j-s-2) for 1<=d<=R_i. The interval length is nonnegative because at least one terminal label >=d exists (the maximum occurs at a terminal vertex). Include at most s extra vertices and remove the R_i-d cancelled labels d,...,R_i-1. The residual count at or above d is at most h+s+1-R_i-(d-b)_+. Sum these tail counts with weights 2d-1 to obtain Q_i. For the subtracted part, the exact sum over integers b<d<=R_i of (2d-1)(d-b) is at least the integral of 2x(x-b) on [b,R_i]: on [d-1,d] the factor x-b<=d-b and the other factor 2x is nonnegative. The integral is (R_i-b)^2(2R_i+b)/3. This proves (1).

A simple affine envelope follows:

    Q_i <= (h+2)^2 [(4h+71(j+s))/75+2].                     (2)

Indeed put L0=h+2, z=b/L0<=1, t=R_i/L0<=1. Since s/L0<=z, (1) divided by L0^3 is at most
    t^2(1+z-t)-(t-z)_+^2(2t+z)/3.
For t<=z this is increasing in t, and for t>=z it equals t^2(1+2z)-5t^3/3-z^3/3. Its maximum on [0,1] is attained at t=min(1,2(1+2z)/5)>=z. The value f(z) is 4(1+2z)^3/75-z^3/3 for z<=3/4, and 2z-2/3-z^3/3 for z>=3/4. The first is convex (second derivative 96(1+2z)/75-2z>0), and its endpoints lie below the chord g(z)=4/75+71z/75. On [3/4,1], f'(z)=2-z^2>=1>g'(z), and f(1)=g(1)=1, so f<=g there as well. This gives (2) exactly.

For a disjoint family, now let s denote its total W rises, Q=sum Q_i. From (2) and (h+2)^2<= (H+2)^2, (h+2)^2<= (H+8)h for h>=1,

    Q <= (H+2)^2 (4S+71(J+s))/75 +2(H+8)S.                  (3)

Use the minimum of (3) and Agent10's prior bound (4/27)(H+2)^2 S+H^2 s, or maximize the smaller expression in (1) individually subject to each path's rise count and the sum constraint, for tighter tests. None of the variance estimates assume that individual rational path weights are polynomials.

### Exact signed-pole criterion

The positive symmetric numerator A of a family weight r^s A/D has center difference mu>=n(2S-Delta+s)/2+J2 by the exact earlier center identity. The denominator after cancellation has V=sum root inverse squared distances=Q/4, and R=8H/25 bounds the largest inverse distance for H>=10. Agent10's signed conjugate-pole quotient lemma (pinned above, eq. (4)) proves actual Taylor coefficients of A/D through k>=2 if

    mu >= (k-1)(1+R/lambda) + Q/(4R) * (a+b/R+c/R^2),       (4)

where 0<lambda<1,
    a=lambda/(1-lambda^4),
    b=(lambda^2(1+lambda^2)/(1-lambda^2)^2-lambda^2)/2,
    c=lambda^3/8*(16lambda^4(1+lambda^4)/(1-lambda^4)^3
                    +12lambda^4/(1-lambda^4)^2+2/(1-lambda^4)).
For k<=1 the positive center suffices. Apply (4) with k=K-s, for integer 0<=s<=min(smax,K-2), using (3) or stronger path-specific upper bounds. As (3) is affine in s, one lambda suffices on an interval if its endpoints pass. This is a new rational row-specific certificate. For the remaining degrees ell>=Delta+2smax-1 use the previous polynomial-part positivity theorem on the original denominator form, not individual low-degree polynomial parts.

For the uniform cutoff choose lambda=87/100 and R=t0 H, t0=8/25. Since w=k-1<=3Delta-s, write x=Delta/S, y=s/S; 0<=y<=x<=1. The required n/2 in (4) is at most

    [(3x-y)(1+R/lambda)
     + ((H+2)^2(1-71x/75+71y/75)+2(H+8))/(4R)
                       * (a+b/R+c/R^2)] /(2-x+y).

This linear-fractional expression on a triangle has its maximum at a vertex (multiply the proposed bound by the strictly positive denominator). The vertex (0,0) is weaker than (1,1). Twice the values at (1,0),(1,1) take the form pH+q0+q1/H+q2/H^2+q3/H^3, with positive q_i and p<12/5. For explicit rational checking, let (A,f,d) be (4/75,3,1) or (1,2,2), and put B=4A+2,C=4A+16. The five coefficients are

    2/d * [
      f*t0/lambda+A*a/(4*t0),
      f+(A*b/t0+B*a)/(4*t0),
      (A*c/t0^2+B*b/t0+C*a)/(4*t0),
      (B*c/t0^2+C*b/t0)/(4*t0),
      C*c/t0^2/(4*t0)
    ].

For both choices p<12/5, and q0+q1/100+q2/100^2+q3/100^3<42 by direct rational substitution (see replay). The last four terms decrease in H>=100, proving the claimed uniform inequality. No finite-minor extrapolation is involved. The previous all-rank displacement-20 theorem and near-diagonal bounds remain useful; at large displacement the new rank bound shrinks the residual search region.

## 2. A positive planar rank-generating lift

For clarity, this is a different, all-order result; it does not permit extracting a fixed-total determinant. Define the formal series

    mathcalB_{h,j}(z)=sum_{n>=h} B_{n,h,j}(q) z^(n-h).

Then every minor of mathcalB is a coefficientwise nonnegative ordinary-q polynomial series in z. Equivalently, for increasing rows h_i and columns j_i, every coefficient of

    sum_{t_1+...+t_m=N} det( B_{h_i+t_i,h_i,j_l}(q) )_{i,l}

is nonnegative in q, for every N>=0. This summation, not each individual mixed-rank determinant or the fixed-total minor, is the conclusion.

Start from Agent2's subset formula (pinned above): with J subset {0,...,h-2}, |J|=j-1, the deleted labels are A(J)={2i+3+#(a in J:a>i): i not in J}; the summand before multiplying by q^(h^2-j(h-j)) O_h is q^(sum_{i in J}(h-2-i)-binom(j-1,2)) times the complete homogeneous polynomial of degree n-h in the remaining q^e, 0<=e<=2h. Here O_h=prod_{a=1}^h[2a-1]_q.

Scan indices i=h-2,...,0. A state (x,s) begins at (h,0), x decreases by one per step, s increases by one exactly when i is selected. Terminal state is (1,j-1). The retained label at each vertex is 2x+s. An unselected step skips precisely 2x+s-1, the deleted label from the formula, whereas a selected step descends by one. The terminal retained label is j+1, and 0,...,j are also retained. The subset weight counts the number of earlier unselected steps summed over selected steps; a selected step contributes q^(h-x-s). After extracting the row and column factors, this gives the exact generating function

    mathcalB_{h,j}(z)
      = q^(h^2-h) O_h * q^(j^2) * prod_{e=0}^j(1-q^e z)^(-1)
         * sum_{pi:(h,0)->(1,j-1)}
             prod_{selected edges from (x,s)} q^(-x-s)
             * prod_{(x,s) in pi}(1-q^(2x+s) z)^(-1).       (5)

Here the sum is zero for j>h. The grid edges are (x,s)->(x-1,s) and (x,s)->(x-1,s+1); all weights are common to all sources after extracting the row factors. For each coefficient only finitely many terms matter. The directed grid is planar, and for two sources h_i<h_l, an inverted assignment j_i>j_l forces an intersection: at x=h_i the earlier-started path has nonnegative height whereas the later-started one is at zero, and their height difference can change by at most one per step; at x=1 the order is reversed. LGV therefore expresses every minor, including the row and column factors, as a nonnegative sum of disjoint family weights in the Laurent q series ring. Each z coefficient is already an ordinary polynomial by the original entry formula and determinant expansion, so no negative Laurent exponents remain. Hence its ordinary-q coefficients are nonnegative. For feasible aligned indices there is a disjoint skeleton: at x on path i take s_i(x)=min(h_i-x,j_i-1), strictly increasing with i wherever both paths exist. Every z coefficient is then nonzero. The highest retained label across any such family is uniquely 2H at the largest source (all labels strictly decrease along each path; sink factors are <=H). Consequently deg_q [z^N]det mathcalB = 2HN + deg_q [z^0]det mathcalB, and the leading coefficient is independent of N.

A useful equivalent single-entry formula is

    B_{n,h,j}=q^(j^2+j-h) O_h *
      sum_{D subset [j+2,2h-1], |D|=h-j, no consecutive labels}
        q^(sum D) h_{n-h}({q^e:0<=e<=2h,e not in D}).        (6)

Indeed the deleted set D is the set of isolated skipped labels of a 1/2-step descent from 2h to j+1; this is a bijection. If k=h-j, then sum D equals k(2h-k) minus the sum of counts of prior selected steps at the k skips. The subset inversion weight is k(j-1) minus that same sum. Their difference is k(h+1); inserting the original prefactor proves (6).

**Remaining obstruction:** fixed-total minors require prescribing t_i=n-h_i separately for every row, not just their sum. Introducing a separate variable per row invalidates the shared local vertex weights of LGV; a path-tail switch need not preserve each prescribed t_i. Thus (5) is not an all-degree fixed-total proof. It is a precise positive aggregate and a structural starting point for a possible multigraded lift.

## 3. Exact obstruction even with no W rises

Agent10's earlier example (n=h=3,j=1,s=2) shows that the polynomial part of a single rational family need not be positive in low r-degrees. The obstruction already occurs with s=0 and at degree zero. Take n=h=4,j=1, with layer moves (u,v,w)=(1,1,0),(1,0,0),(0,0,0),(0,0,0). This path has L=(3,3,2,1), E=12. Its exact weight is

    q^12 [1][2][3][4][5]/((1+q^3)^2(1+q^2)(1+q))
      = q^12 [3][5]/((1+q)(q^2-q+1)^2).

The remainder upon monic division by the latter denominator is 5q^4+7q^3+q^2+4q+6. Therefore its polynomial part at q=1 is (15-23)/2=-4. The actual rational weight is positive at q=1. This is not a negative minor; it explicitly rules out low-degree termwise polynomial-part positivity even in the zero-W sector.

## 4. Replay and status

[Exact replay](../sims/prefix_occupation_agent34.py): 215,529 exhaustive direct paths through h=8, 10,000 seeded paths through h=300; exact occupation inequalities, rational scalar cutoff and deletion formula checks. These are diagnostics for the analytic proofs, not evidence by extrapolation. Independent review and external priority remain pending; no verified original-solution increment. Unrestricted fixed-total TN, overlapping rank blocks and the original divided Newton question remain open.
