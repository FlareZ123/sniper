# Internal length two: a quadratic bulk-transport theorem for four-run fences

Agent 45, 2026-12-15. Complete author-level companion theorem, independent review and external priority pending. Continues [internal-unit proof](internal-unit-four-run-agent45.md), issue #4441. No original-question count change.

**Theorem.** For every four-run fence -^d +^a -^b +^c with a=2 or b=2, all lengths positive, F=(a+b+c+d+1)! Omega has an unscaled nonnegative integer shift-word representation at cap max(a+c,b+d).

Reverse vertices and signs if necessary to set a=2. Unit endpoint/internal cases follow from A99 and the internal-unit proof. Thus b,d,c>=2. Write q=b+d, P=c+2, A=max(P,q). The A99 bound min(max(q,P+min(2,d)),max(P,q+min(b,c))) covers q>=P+2 and P>=q+b (in the latter case c>=b). It suffices to prove

    b,d,c>=2, q-1<=P<q+b, A=max(P,q).                        (1)

This includes the balanced case and the minority-direction internal-two case q=P+1. Here c>=b-1, P>=4, q>=4. We give an analytic uniform proof for q>=16 and an exact finite complement for q=4..15.

## 1. Three exceptional ranks

Use the notation E,W,R_j and rank/deletion identities of [internal-unit proof](internal-unit-four-run-agent45.md), section 1. In particular, the weighted marking identity with z lower marks (A99) is

    sum_{i=0}^{S-1} binom(i,z)E(S-i,b,i)
        = binom(S+b-1,b+z) E(1,b,z).

The terminal summed profile identity, for r,s>=0, is

    sum_v binom(v-1,r)binom(K-v,s)W(v,K+1-v,c)
        = binom(K+c,r+s+c+1) W(r+1,s+1,c).

It follows by retaining r marked old labels below the threshold and s above, the threshold and all new labels; restore all deleted old labels by choosing retained positions. Weights are unchanged.

Remove the first factor t R_d, set s=d+1, K=q+3, D=(t+s)_b. The ascending run of length two has extra-jump polynomial

    E(1,2,h)=t[(h+1)t+h+3]+2*1_{h=0}.

For each possible v after the next descending run, put i=3+h-v and S=s+3-v. Extend the displayed affine polynomial in h=i+v-3 to the whole i=0..S-1 range, and use the z=0,1 marking identities. The result is

    g_v=t[(v-2)t+v] R_b binom(K-v,b)
         + b t^2 R_b binom(K-v,b+1)
         + D[2*1_{v=3}-2t*1_{v=2}+t(t-1)*1_{v=1}].          (2)

For clarity, the exceptional rank calculation is explicit. At v=3 add 2E(s,b,0)=2D; at v=2 omit h=-1 with weight 2t and add 2E(s,b,1), yielding -2tD. At v=1 omit h=-2,-1 and add 2E(s,b,2). With X=t+s, the resulting correction divided by t(X+2)_(b-2) is

    (t-1)(X+b)(X+b+1)-2bt(X+b)+2b(X+1)+b(b-1)(t+1)
      = (t-1)X(X+1),

giving t(t-1)D. Empty high-rank ranges have zero binomial coefficient. Thus (2) holds at every rank.

Put S=R_d R_b, R=R_q, B=binom(q,b), M1=binom(q+P+1,d+1), M0=binom(q+P+1,d+2). Use t[(v-2)t+v]=t(t+1)(v-1)+t(1-t), the terminal profile identity, and R_d D=R_q. This gives

    F/t = S{M1 t(t+1)W(2,b+1,c)+M0 t(1-t)W(1,b+1,c)
                 +b M1 t^2 W(1,b+2,c)}
          + R{2W(3,q+1,c)-2tW(2,q+2,c)+t(t-1)W(1,q+3,c)}.   (3)

## 2. Exact signed quotient and factor cancellation

For n>=0 write H_n=binom(n+c,c), Z_n=W(1,n+1,c)/R_c. Then

    Z_n=1+sum_{k>=1} binom(n,k)binom(c,k)t/(t+k),
    W(2,n+1,c)/R_c=(P-1)Z_n-t H_(n+1)+t Z_(n+1),
    (t+n+1)Z_(n+1)=t H_(n+1)+(n+1)Z_n.

The last identity follows from (n+1-k)binom(n+1,k)=(n+1)binom(n,k); the middle one is the two-pole partial fraction identity used for the unit case. In the first line of (3) substitute these identities, and note M0/M1=(b+P)/(d+2). Define L0=M1(P-1)+M0, L1=(d+1)M0. The first line divided by R_c becomes

    S{t(L0+L1 t)Z_b - M1 H_(b+1)t^2}.                      (4)

For the second line the exact identity is

    [2W(3,q+1,c)-2tW(2,q+2,c)+t(t-1)W(1,q+3,c)]/R_c
        =(t-1)(t-2)[delta_0+sum_{l>=1} delta_l t/(t+l)],     (5)

where delta_l=binom(q,l)binom(P,l+2). Here are all residue and polynomial-part checks. Write C=P-1, beta_l=binom(q,l)binom(c,l), beta'_l and beta''_l with q replaced by q+1 and q+2. The ratio W(r,n+1,c)/R_c has summands binom(n,j)binom(c,j) t(t+C)_(r-1)/(t+j)_r. At t=-l, l>=1, the residue on the left of (5) is -l times

    (C-l)(P-l)(beta_l-2beta_(l-1)+beta_(l-2))
    +2l(C-l)(beta'_l-beta'_(l-1))+l(l+1)beta''_l.

Expand beta' and beta'' by Pascal, and use (C-l)binom(c,l-1)=l binom(c,l), (C-l)(P-l)binom(c,l-2)=l(l-1)binom(c,l). The coefficients of binom(q,l-1), binom(q,l-2) cancel exactly, leaving C P binom(q,l)binom(c,l)=(l+1)(l+2)delta_l. All identities use zero out-of-range binomials and include the apparent poles l=c+1,c+2 and q+1,q+2. There is no pole at zero. Thus both sides have the same residues. Their difference is polynomial of degree <=2; leading coefficient vanishes because sum delta_l=binom(q+c+2,c), the leading constant of W(1,q+3,c)/R_c. At t=0 both sides equal 2delta_0=C P. At t=1 all W values in (5) agree (all insertion ranks have weight one and the initial total K is fixed), so both sides are zero. The difference has degree <=1 and two zeros, proving (5).

Set alpha_k=binom(b,k)binom(c,k), epsilon_k=binom(b,k)binom(c+1,k+1)=(P-1)alpha_k/(k+1). Their supports k>=0 may be truncated at b, even if c=b-1. Vandermonde gives sum epsilon_k=H_(b+1), epsilon_0=P-1. Put S_k=S/(t+k), T_l=R/(t+l), m=min(q,c). In (4) pay the negative M1 H_(b+1)t^2 S exactly by using M1 epsilon_0 copies from L1 t^2 S and M1 epsilon_k copies of t^2(t+k)S_k for k>=1. Thus Q=F/(tR_c) is

    Q = t S(h_0 t+j_0)+sum_{k=1}^b t^2 S_k(h_k t+j_k)
        +(t-1)(t-2)[delta_0 R+sum_{l=1}^m delta_l t T_l],   (6)

with
    h_0=L1-M1(P-1), j_0=L0,
    h_k=L1 alpha_k-M1 epsilon_k, j_k=M1 epsilon_k+M0 alpha_k.

These linear stocks are all integral. We establish 0<=j_k<=A h_k. For k=0, direct expansion gives

    (d+2)(P h_0-j_0)/M1=P[(d+1)b-P-1]+d+2-b
      >=(P-1)(b-2)+d>=0,

using P<=d+2b-1. For k>=1 with alpha_k>0, the equivalent inequality P h_k>=j_k is

    (b+P)(d+1-1/P)/(d+2) >= (P-1)(1+1/P)/(k+1).

The left side exceeds P/2 since d>=2,P>=4, whereas the right is <P/2. Zero alpha_k entails zero epsilon_k. Thus each linear stock can be written as floor(j_k/A) factors t+A, one remainder if nonzero, and shifts zero for the rest. We will use the large-shift stocks to absorb all signed quadratics.

## 3. Quadratic repayment at the original normalization

For an integer delta>=1, form a positive word sum of quadratics whose constant coefficient is 2delta: divide 2delta by A^2, use the quotient copies of (t+A)^2; divide the remainder by A, use one (t+A)(t+u) for the nonzero quotient u, and one (t+1)(t+v) for a nonzero final remainder v. Let n,L be its leading and linear coefficients. Then

    n<=delta, L<=4delta/A+3A.

Indeed at most two remainder words are used; for delta=1 there is only one, for delta>=2 with no full A^2 word at most two, and with a full word A>=4 implies n<=delta. Set r_delta=ceil((3delta+L)/A). Adding r_delta t(t+A) to delta(t-1)(t-2), then removing these constant carriers, leaves

    (delta+r_delta-n)t^2+(r_delta A-3delta-L)t.

The last linear coefficient lies in [0,A-1], and the leading coefficient is >=r_delta>=1. This is a positive sum of t(t+z) words. The required repayment count satisfies

    r_delta <= (3/A+4/A^2)delta+4.                             (7)

For delta_0=binom(P,2) use just the constant carrier (t+P)(t+P-1) with L=2P-1, so r_0=ceil((3delta_0+2P-1)/A). Pay r_0 copies of R(t+A) from the large-shift S stock by the exact unmarked merge B S-R (section 2 of internal-unit proof), then multiply by t. We check j_0/(AB)>=r_0. If P>=q then A=P, q>=P/2 by (1), and

    M1/B=(q+P+1)/(d+1) prod_{i=0}^{d-1}(q+P-i)/(q-i)
       >=(q+P+1)4/3.

Thus j_0/(AB)>=(P-1)(q+P+1)4/(3P)>=2P-1>=(3P+2)/2>=r_0. If q=P+1 then A=q>=5; each ratio >=2-1/A>=9/5, and (9/5)^d/(d+1)>=(9/5)^2/3, giving M1/B>=(54/25)A. Hence j_0/(AB)>=(54/25)(A-2)>=(3A-3)/2>=r_0, since r_0=ceil((3A-5)/2). Since j_0<=Ah_0, there is also enough leading stock. This pays the entire delta_0 correction.

For l>=1 pay r_l=r_(delta_l) copies of T_l(t+A) from stocks z_k=floor(j_k/A) of S_k(t+A), using the bulk omitted-root transport (3) of internal-unit proof, multiplied by t^2(t+A). Every transport uses at most Bk(h+1)/l source copies for h target copies. The same greedy proof applies: all targets are paid whenever

    sum_{k=1}^b z_k/(Bk) >= sum_{l=1}^m r_l/l + H_m + 2b,    (8)

where H_m is harmonic. Unused linear stock factors remain positive. Each paid correction is positive by the quadratic calculation; hence (8) proves (6) at cap A.

## 4. Uniform analytic budget for q>=16

Put E=sum_{k>=1}epsilon_k/k, U=sum alpha_k/k, V=sum_{l>=1}delta_l/l, H'=binom(b+c+1,c), G=binom(q+c+2,c). From floors and (7), condition (8) follows if

    (M1 E+M0 U)/(B V)
       >= 3+4/A + A(5H_m+2b+H_b/B)/V.                       (9)

The first moment of epsilon gives sum k epsilon_k=H' b c/(b+c+1). Cauchy-Schwarz, with epsilon_0=P-1, gives

    E >= H'(b+c+1)/(bc) * (1-(P-1)/H')^2.

For l>=1, 1/l <= 1/(l+1)+3/[(l+1)(l+2)]. Both inverse moments are Vandermonde sums: use binom(q,l)/(l+1)=binom(q+1,l+1)/(q+1) and the analogous two-factor identity with q+2,l+2. Consequently

    V < G(q+P+1)/[(q+1)(P-1)] * [1+3/P+3/(q+2)].

The exact factorial ratio M1 H'/(B G)=(q+P+1)(q+1)(q+2)/[(d+1)(b+P)(b+1)]. Since (P-1)(b+c+1)>c(b+P),

    M1 E/(B V)
      > (q+1)^2(q+2)/(b(b+1)(d+1))
          * (1-(P-1)/H')^2 / (1+3/P+3/(q+2)).

Now b(b+1)(d+1)<=(b+1)^2(d+1)<=4(q+2)^3/27 (maximize x^2 y at x+y=q+2). Since b>=2, (P-1)/H'<=6/[P(P+1)]<=6/[(q-1)q]. For q>=16 the last lower bound is at least

    (27/4)(17/18)^2(1-6/(15*16))^2/(1+3/15+3/18)
       =439569/104960 >4.

All factors of this lower bound are monotone in q. On the other hand V>=delta_1=q binom(P,3), and 5H_m+2b+H_b/B<=5q, since m<=q,b<=q-2. As P>=q-1>=15 and A<=P+1, the right side of (9) is at most

    3+4/16+30(P+1)/[P(P-1)(P-2)]
        <= 13/4+480/2730 <4.

This proves (8) uniformly, with strict slack, for all q>=16 in (1).

## 5. Exact finite complement

There are exactly 519 triples with q=4..15, b=2..q-2, d=q-b, P=max(4,q-1)..q+b-1, c=P-2. The [standard-library constructor](../sims/InternalTwo45.py), importing the bulk transport from InternalUnit45.py, checks (8), executes the positive integer allocations, and compares the *entire* coefficient vector after multiplying by R_c against the literal one-step rank recurrence. It also checks direct weak-map counts. All 519 are covered; no optimizer or rounding of rational endpoint coefficients is used. A preliminary extended grid through q=18 passed 919 triples with 129,056 compressed positive words and no scalar-budget exceptions. The exact finite complement plus the analytic tail prove the entire sector, not just sampled large cases.

Retire endpoint-unit and internal-length-at-most-two author-construction lanes into independent review (endpoint unit from A99, internal unit and internal two from A45). Remaining four-run cases include endpoint length two with internal lengths >=3, and all lengths >=3 outside the A99 imbalance conditions. The multi-exception prefix/residue method is an explicit next route, but no claim is made for those remaining sectors.
