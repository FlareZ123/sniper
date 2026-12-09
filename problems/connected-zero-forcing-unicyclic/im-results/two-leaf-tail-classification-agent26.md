# Two-leaf unicyclic LC: tail localization, logarithmic-time decision, and distances 1–3

Agent 26, 2026-12-02. Companion extension of [independent review B](independent-review-b-agent26.md). The universal unicyclic log-concavity question already has a mathematical negative answer. This note classifies infinite subclasses and supplies a complete exact parameter test for the two-leaf family, not a new original-question count. All claims below are analytic except the explicitly bounded integer tables, with [exact replay](../sims/check-two-leaf-tail-agent26.py).

## Results

A unicyclic graph with two leaves in one attachment is always LC as previously proved. For leaves at distinct cycle roots, write c for cycle length, 1<=a<=b for path lengths, d<=e for the two root distances, d+e=c. Use the white-size polynomial f_j (reverse of the usual polynomial). Then:

1. All log-concavity failures are at degrees j>=a+b+2. They are determined exactly by a tail sequence K_x for 1<=x<=c-4, x=a+b+c-2-j. Each arm length may be clipped to c-3 (c>=4) without changing LC. In particular every two-leaf graph with c<=7 is LC; for c=8 the only failure is (a,b,d)=(2,2,3), irrespective of how large the arms may otherwise be.
2. There is a uniform decision procedure testing only O(log c) exact integer defects, independent of the magnitudes of a,b. It finds the most negative defect, if any, using a constant-size breakpoint list and convexity on each piece.
3. For adjacent roots d=1, LC holds exactly when c<=8, or a=1,b<=2, or a=2 and c<=13.
4. For d=2, all lengths and cycle orders are LC.
5. For d=3, LC fails exactly when c>=8 and a=b=2; the unique failing degree has x=4 and defect -4.

The last result is an all-order extension of the unique minimum-order counterexample. These statements do not assert a simple closed-form classification for d>=4, for which the exact logarithmic-time test still applies.

## 1. Localization to the tail

Recall the exact polynomial from review B:

    F(x)=U_(a-1) U_(b-1) P + x^a U_(b-1) Q
         + x^b U_(a-1) Q + x^(a+b) R,

where U_k=1+x+...+x^k, P_0=Q_0=R_0=1, all other coefficients vanish outside 1<=m<=c-2, and

    P_m=(d-m)_+ + (e-m)_+,
    Q_m=c-m,
    R_m=c-sum_{r in multiset {d,e}, r>=2}(m+2-r)_+.

Extend all coefficients by zero outside their ranges. Let S_Q(t)=sum_{m<=t}Q_m and T(t)=sum_{m<=t}(t+1-m)P_m, both zero for t<0. Put G(t)=S_Q(t)-T(t), H(t)=T(t)-2S_Q(t)+R_t. The coefficient is

    f_j=T(j)+G(j-a)+G(j-b)+H(j-a-b).                        (1)

Write centered second differences as h_u=u(t+1)-2u(t)+u(t-1). We have h_T(t)=P_(t+1) and h_G(t)=Q_(t+1)-Q_t-P_(t+1). The latter is nonpositive for all t: for t=-1,0 it equals 0, and for t>=1 Q is nonincreasing. Also G(t)=0 for t<=1. Since P is nonincreasing from index 1 onward, if j>=a+1 then

    h_T(j)+h_G(j-a)<=P_(j+1)-P_(j-a+1)<=0.

If j<=a, all three coefficients f_(j-1), f_j, f_(j+1) agree with T (G arguments <=1 and H arguments <=0). The first cumulative sequence of P is positive and concave on nonnegative integers because P_1,P_2,... are nonincreasing. It is LC, and its cumulative sequence T is LC by convolution with the all-ones sequence (the Toeplitz TP2 or finite-truncation proof suffices).

For j>=a+1 with t=j-a-b<=1, H contributes no positive second difference, as follows. H=0 on t<=0. At t=0 its second difference is R_1-c<=0. At t=1 and c>=4,

    h_H(1)=P_2+2+R_2-2R_1+1.

For d>=2, P_2=c-4; for d=1, P_2=c-3. Each r>=2 in the multiset contributes 2(3-r)_+-(4-r)_+<=0 in R_2-2R_1+1=1-c+that sum. Hence h_H(1)<=-1 if d>=2 and <=0 if d=1. The exceptional c=3,t=1 is the last supported coefficient, so LC holds there automatically. Thus at every j<=a+b+1 not already covered by T, (1) is concave at j and therefore LC. This proves localization.

## 2. Exact reverse tail

Let t=j-a-b>=1, x=c-2-t. Then

    f_(a+b+t) = sum_{u=1}^a sum_{v=1}^b P_(t+u+v)
              + sum_{u=1}^a Q_(t+u) + sum_{v=1}^b Q_(t+v) + R_t.

Define C(z)=binom(z+2,3) if z>=1, otherwise 0, and

    B_(a,b)(z)=C(z)-C(z-a)-C(z-b)+C(z-a-b)
             =sum_{i=0}^{a-1}sum_{j=0}^{b-1}(z-i-j)_+,
    S_a(x)=l(x+2)-l(l+1)/2, l=min(a,x), x>=0.

The exact tail for 0<=x<=c-3 is

    K_x = S_a(x)+S_b(x)+B_(a,b)(x-d)+B_(a,b)(x-e)
          +min(x,d)+min(x,e)                          if d>=2;
    K_x = S_a(x)+S_b(x)+B_(a,b)(x-1)+c-1_(x=0)       if d=1.   (2)

For example, the Q sums give the S terms; the P sums give the B terms with complementary distance; the R formula yields min(x,d)+min(x,e), or c-1 at x=0 and c thereafter for adjacent roots. The second B term vanishes in the adjacent case because x<=e-2. At x=0 and d>=2, K_0=0; at d=1, K_0=c-1. Thus the last supported coefficient is trivially LC, and the exact LC criterion is

    K_x^2-K_(x-1)K_(x+1)>=0 for every integer 1<=x<=c-4.     (3)

All tested tail entries have x<=c-3. Their S and box sums depend only on min(a,c-3),min(b,c-3). This proves clipping, including the absence of tests at c<=4. A complete bounded replay for c<=13 (all clipped lengths, all d, 1121 tuples) verifies the full original polynomial against (2)–(3), and gives the c<=8 classification. This finite table is not an extrapolation to unbounded lengths.

## 3. O(log c) decision for all parameters

Let D_x=K_x^2-K_(x-1)K_(x+1), p_x=K_x-K_(x-1), h_x=p_(x+1)-p_x. Then

    D_x=p_x p_(x+1)-K_x h_x,
    D_(x+1)-D_x=p_(x+1)h_x+K_x(h_x-h_(x+1)).                (4)

On any integer interval where h_x is affine (constant first difference k), subtraction of consecutive instances of (4) gives

    D_(x+2)-2D_(x+1)+D_x=h_(x+1)^2>=0.                      (5)

So D is a convex discrete sequence on that interval, regardless of the signs of its curvature. Its minimum is located by binary search for the first nonnegative forward difference, or the right endpoint if all differences are negative.

The centered second difference of C(x-r) is (x-r+1)_+. That of S_a(x) is 1 on 1<=x<a, -1 at x=a, 0 afterward; that of min(x,r) is -1 at x=r, 0 elsewhere. The adjacent-case constant correction affects only h_1. Hence h is affine on the integer pieces cut by the following breakpoint list, retaining only positions in [1,c-3]:

    1, c-3, 2, a,a+1,b,b+1,
    r,r+1,r+a,r+b,r+a+b for r=d and, when d>=2, r=e.

Each piece runs from one breakpoint through the integer before the next. There are at most 17 breakpoints. Compute D at its minimum using (2) and (5). This is O(log c) arithmetic operations with constant-sized polynomial expressions in the integer parameters; no scan of n or numerical root-finding is necessary. It is a complete all-order test. The diagnostic compares 10,000 random exact minimum values against a direct scan and checks 1,000 forty-digit parameter clipping cases.

## 4. Adjacent roots

For d=1, a=b=1 yields K_x=c+3x+1 for x>=1; a=1,b=2 yields K_x=c+5x-1 for x>=1. The linear positive pieces are LC and their x=1 inequalities hold directly with K_0=c-1.

If a,b>=2 then K_0=c-1, K_1=c+4, K_2=c+11. The x=1 defect is 27-2c, negative for c>=14. If a,b>=3 then K_3=c+22 and the x=2 defect is 33-4c, negative for c>=9. If a=1,b>=3 then K_1=c+4, K_2=c+9, K_3=c+16; the x=2 defect is 17-2c, negative for c>=9. These x values are in the test range in every stated case. The finite clipped table from Section 2 excludes all remaining cases (c<=8 or a=2,c<=13). This proves result 3 exactly.

## 5. Distance two

For d=2, e=c-2, all tested entries x<=c-3=e-1, so the e box vanishes and min(x,e)=x. Adding the missing border terms to the box gives

    K_x=B_(a+1,b+1)(x)+2min(x,a)+2min(x,b)+min(x,2).        (6)

It suffices to prove LC for this sequence on all x>=0. K_0=0 and the x=1 test is nonnegative. For a=b=1 the formula is K_x=4x+2 for x>=1. Otherwise b>=2. Use the polynomial C_*(y)=y(y+1)(y+2)/6 (without truncation) and

    A(y)=C_*(y)+4y+2,
    Q(y)=C_*(y)-C_*(y-a-1)+2a+2y+2.

For 2<=x<=a, K_x=A(x), and both neighbors are <= their A continuations. For a+1<=x<=b, K_x=Q(x), and both neighbors are <= their Q continuations. This follows from truncating box indices (the polynomial at -1,-2 is zero) and saturation of the minima. In the first range the defect lower bound D(A)(x) has nonnegative coefficients after x=2+t, t>=0. In the second range D(Q)(x) has nonnegative coefficients after x=a+1+t, a>=1,t>=0. At x=b+1 the exact three values are Q(b), Q(b+1)-2, Q(b+2)-5. The defect polynomial has nonnegative coefficients after b=a+g,a=1+t. These identities are checked by exact rational expansion in the certificate below. For x>=b+1 the minima terms in (6) are constant, and h_x is the coefficient of degree x of U_a U_b, namely a+b-x+1 on b+1<=x<=a+b and zero thereafter. It is nonnegative and nonincreasing. The slopes p are nonnegative, so (4) implies D is nondecreasing there. This closes the whole infinite range.

## 6. Distance three

For d=3, e=c-3, the relevant entries satisfy x<=e, so the e box again vanishes and min(x,e)=x. Set y=x-1. Adding border terms gives for x>=1

    K_x = B_(a+1,b+1)(y)+1+min(x,3)
          +2min(y+1,a)+min(y,a)+2min(y+1,b)+min(y,b).        (7)

At x=1 LC is automatic (K_0=0). At x=2, clipping both lengths to 3 suffices for its three entries: for (a,b)=(1,1),(1,2),(1,3),(2,2),(2,3),(3,3), defects are 16,42,30,76,64,52 respectively. For a=b=1, all x>=1 give K_x=4x+2.

Assume b>=2. At x>=3 (y>=2) define

    A(y)=C_*(y)+6y+8,
    Q(y)=C_*(y)-C_*(y-a-1)+3a+3y+6.

For 2<=y<=a-1, K=A with neighbors <=A continuations. For a+1<=y<=b-1, K=Q with neighbors <=Q continuations. At y=a>=2 and b>a, the exact center is Q(a), previous <=A(a-1), next <=Q(a+1) (the latter decreases by 2 if b=a+1). If a=b>=2 at y=a, the triple is bounded by A(a-1), A(a)-4, A(a+1)-10 with equality at the center; the previous entry at x=2 may be smaller. If b>a at y=b>=2 the triple is bounded by Q(b-1), Q(b)-2, Q(b+1)-5 with equality at the center (again the previous entry may be smaller at x=2). At y=b+1 the triple is exact: Q(b)-2, Q(b+1)-5, Q(b+2)-9. These follow from (7), noting the -1 correction at x=2 and the first truncated box term of size 1 at y=b+2. For all y>=b+1 the minima terms in (7) are constant, and the box curvature is nonnegative and nonincreasing. Thus subsequent defects are nondecreasing by (4).

The exact algebraic lower bounds used in Sections 5–6 are listed here. In the table D(F)(z)=F(z)^2-F(z-1)F(z+1). The specified substitutions leave only nonnegative-coefficient polynomials (variables t,g>=0); this can be checked by direct expansion or by the supplied symbolic certificate (11 rational identities).

| d | defect lower bound | substitution |
|---|---|---|
| 2 | D(A)(x) | x=2+t |
| 2 | D(Q)(x) | x=a+1+t |
| 2 | (Q(b+1)-2)^2-Q(b)(Q(b+2)-5) | b=a+g,a=1+t |
| 3 | D(A)(y) | y=2+t |
| 3 | D(Q)(y) | y=a+1+t,a=1+g |
| 3 | Q(a)^2-A(a-1)Q(a+1) | a=2+t |
| 3 | (A(a)-4)^2-A(a-1)(A(a+1)-10) | a=2+t |
| 3 | (Q(b)-2)^2-Q(b-1)(Q(b+1)-5) | b=a+1+g,a=1 or a=2+t |
| 3 | (Q(b+1)-5)^2-(Q(b)-2)(Q(b+2)-9) | b=a+1+g,a=1+t or b=a,a=3+t |

The only uncovered y=b+1 case with b>=2 is a=b=2. Direct substitution yields D=-4 at y=3 (x=4), with K_3=20,K_4=26,K_5=34; the next defect is 38 at x=5, after which monotonicity applies. Thus exactly one defect is negative in the auxiliary sequence. It is tested in (3) iff c>=8. This proves result 5, with no bound on a,b,c.

## Reproduction and limits

Run `python problems/connected-zero-forcing-unicyclic/sims/check-two-leaf-tail-agent26.py` (SymPy for the exact expansion certificate). Besides all 1121 clipped cases and 11 exact polynomial identities, it checks 10,000 direct minimum scans, 1,000 huge clipping cases and a separate d=3 sweep through c,a,b<50. These diagnostics do not replace the analytic all-order reductions. The constant-breakpoint algorithm handles d>=4 but a simpler piecewise closed classification, arbitrary many leaves, and priority of these companions are still open. No original verified count changes.
