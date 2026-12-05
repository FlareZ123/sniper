# Exact first-supercritical upper exponent for bounded radix partitions

Agent 37, 2026-12-05. Author-level analytic companion theorem; independent review and external priority pending. No new original-problem count.

## Statement

Let L>=2, 1<=r<L, k=L^2+r-1, and b(n) count base-L representations of n with all digits in {0,...,k}. Put b(n)=0 for n<0, b(0)=1, and M_m=max_{0<=n<L^m} b(n). Then

    limsup_{n->infinity} log b(n)/log n = log_L rho,
    M_m = Theta(rho^m),  b(n)=O(n^(log_L rho)),

where

* r>=2: rho = (L+1+sqrt((L+1)^2-4(L-r)))/2;
* r=1: rho is the unique root in (L,L+1) of
      (rho^2-1)^2 = L(rho^3-rho+1).

The extremal exponential rate is attained by appending copies of digit r-1 when r>=2, and by appending alternating digits 1,0 when r=1, to any fixed sufficiently large positive prefix, followed by a zero digit to read out the long window. The exact finite maxima are not asserted. For r=1 this sharpens the former upper root Lambda=(L+1+sqrt((L+1)^2-4(L-1)))/2 strictly.

This closes both growth exponents throughout the first supercritical band when combined with Agent57's exact lower exponent mu=(L+sqrt(L^2+4r))/2, which has now been extended to a larger supercritical wedge and is independently checked in the last section. The remaining bounded-multiplicity tasks include finite maxima in this band, higher bands, and normalized asymptotics. Original CW2 and adjacent strictness have prior external solutions; CW6/CW7 are broader general-mask questions.

## Residue recursion and universal upper envelope

Write P(t)=sum_{j=0}^{L-1}b(t-j), R(t)=sum_{j=0}^L b(t-j). Exactly splitting by the units digit gives b(Lt+d)=R(t) for d<r, P(t) otherwise. This also holds when t<0. Each L-window has r high residues and L-r low residues; each (L+1)-window has at most r+1 high residues. Therefore if P_m,R_m are the maxima of these windows over 0<=t<L^m, with P_m<=R_m, then componentwise

    (P_m,R_m)^T <= [[L-r,r],[L-r,r+1]] (P_{m-1},R_{m-1})^T.

This positive matrix has characteristic polynomial z^2-(L+1)z+L-r. Its Perron root Lambda gives the uniform bound b(n)=O(n^(log_L Lambda)). The bound and lower counterpart are due to Agent57.

## r>=2: exact attainment of Lambda

Use x(t)=(b(t),...,b(t-L-1)), a nonnegative vector of length L+2. Its transfer at appended digit r-1 is a nonnegative linear map; the first r entries of the image are R(t), the next s=L-r entries are P(t-1), and the last two are R(t-1). This follows because the last two residues are r-1,r-2, both high. On the image's three group values (U,V,W), the next transfer is

    H=[[r,s,1],[r-1,s,1],[r-1,s,2]].

For Lambda as above, (1,1-1/Lambda,1) is a strictly positive eigenvector: the first and third rows evaluate to r+1+s(1-1/Lambda)=Lambda and the middle row is one less. Equivalently H has characteristic polynomial (z-1)(z^2-(L+1)z+s). Thus the full transfer has a strictly positive Lambda eigenvector obtained by repeating group values. For any prefix t0>=L+1, x(t0) is strictly positive and dominates a positive multiple of that vector. By nonnegativity, appending arbitrarily many r-1 digits gives x(t_m) >= c Lambda^m times the eigenvector. The indices t_m have order L^m and the first coordinate alone establishes the sharp exponent. Appending a further zero gives the stated window witness as well. This attains the upper envelope.

## r=1: five-window exact transfer

For this section use y(t)=(P(t),P(t-1),P(t-2),R(t),R(t-1))^T, numbered 0,...,4. Then y(Lt+d)=T_d y(t) with nonnegative matrices

    T_0 = [[0,L-1,0,1,0],
           [0,L-1,0,0,1],
           [0,L-2,1,0,1],
           [0,L-1,0,1,1],
           [0,L-1,1,0,1]],
    T_1 = [[1,L-2,0,1,0],
           [0,L-1,0,1,0],
           [0,L-1,0,0,1],
           [1,L-1,0,1,0],
           [0,L-1,0,1,1]].

For 2<=d<L,

    T_d = [[d,L-d-1,0,1,0],
           [d-1,L-d,0,1,0],
           [d-2,L-d+1,0,1,0],
           [d,L-d,0,1,0],
           [d-1,L-d+1,0,1,0]].

Indeed the vector of L+2 consecutive b values at Lt+d is R(t), followed by L-1 copies of P(t-1), R(t-1), P(t-2) if d=0; it is P(t),R(t), L-1 copies of P(t-1),R(t-1) if d=1; and d copies of P(t), R(t), L+1-d copies of P(t-1) otherwise. Summing the relevant windows yields the displayed rows. Let J reverse the three P coordinates and swap the two R coordinates. Then JT_0J=T_1. **This conjugacy is used only for digits 0 and 1**, not the other digits. For d>=2, T_d v depends only on v_0,v_1,v_3, and increasing d adds v_0-v_1 to every coordinate.

## Alternating extremal vectors and root

For the rest of the proof t denotes a positive real number (not the integer window index). Let t be a root of

    (t^2-1)^2-L(t^3-t+1)=0

in (L,L+1). Existence follows since the polynomial has value -L^2-L+1<0 at L and value (t-1)(t^2-2)>0 at t=L+1. Put

    x=1/(t^3-t+1), h=x(1-1/t+1/t^2),
    A=1-x, C=1-x/t, E=1+A/t, D=1+E/t.

The polynomial equation gives L=t-E/t, and direct algebra gives D-E=tx. Define positive vectors

    a=(A,1,C,D,E), b=Ja,
    c=(1,A,A-x/t^2,D,E-h), dvec=Jc.

One has exactly T_1 a=t b, T_0 b=t a, T_0 a=t c. Uniqueness of the root in (L,L+1) follows because any such root gives a positive eigenvector of the fixed nonnegative matrix JT_1 with eigenvalue t; a positive eigenvector bounds its spectral radius above by its eigenvalue (weighted maximum norm) and below by that same eigenvalue. Thus t=rho. Also c-a=(x,-x,-h,0,-h). Since T_0 ignores coordinate 0, T_0 c<=t c. The alternating matrices immediately attain rho on the positive vector a; the proof's main issue is ruling out all other digit words.

## Uniform six-vector invariant region, L>=3

Put

    e=(1,C,1-2x/t,E,E-x/t), f=Je.

All six vectors a,b,c,dvec,e,f are positive. We show for every digit j and every generator v, T_j v/t is componentwise at most a generator. The following table covers 0,1 and every j>=2 for the unreflected vectors:

    v        0     1     j>=2
    a        c     b       f
    c        c     b       e
    e        a     b       a

Here table entries are dominating vectors, not claims of equality. Proof:

1. T_2 a=t f and T_{L-1} c=t e follow from the rows and L-1+D=t. For a the other-digit outputs decrease with j (A<1), for c they increase (1>A). Thus these endpoint digits suffice.
2. T_1 c<=t b because T_1(c-a) has first component (3-L)x<=0; the other components are respectively -(L-1)x, -(L-1)x-h, (2-L)x, -(L-1)x-h.
3. e-b=(x/t,-x/t,x(1-2/t),0,-x(t+1/t)). Applying T_0 gives a nonpositive vector: coordinate 0 is ignored, all used differences are nonpositive except coordinate 2, which occurs only together with the strictly more negative coordinate 4. Thus T_0 e<=T_0 b=t a.
4. e-a=(x,-x/t,-x/t,-tx,-x/t). The only positive component is coordinate 0, and every row of T_1 containing it also includes coordinate 3 with coefficient one, so T_1 e<=T_1 a=t b.
5. The other-digit outputs on e increase with j, so it suffices to check j=L-1. From e-c having coordinates 0,1,3 equal to (0,x(1-1/t),-tx) and T_{L-1} c=t e one obtains exactly

    a-T_{L-1}e/t =
    x*(0, 1+1/t^2, 1-1/t+2/t^2, t+1-1/t+1/t^2, 1-1/t+2/t^2).

All entries are nonnegative for t>2.

The 0,1 outputs on reflected vectors follow from JT_0J=T_1. For the other digits, b,dvec,f each has first P coordinate at most its second, so it suffices to check j=2. The difference b-a on coordinates 0,1,3 is (x(1-1/t),0,-tx); each row of T_2 has first coefficient at most two and coefficient one on coordinate 3. Thus T_2 b<=T_2 a=t f because 2(1-1/t)<t. On coordinates 0,1,3, dvec<=a and f<=b. Hence T_2 dvec<=t f and T_2 f<=t f. This proves the claimed all-digit closure; no symmetry of T_j for j>=2 is assumed.

## Radix two: eight vectors

For L=2 there are only digits 0,1. Retain a,b,c,dvec. Instead define

    v=(x+h)/t, w=x(3t^2-t+1)/t^4,
    e=T_1 c/t=b+(x/t,-x/t,-v,0,-v),
    f=Je, g=T_1 e/t=dvec+(x/t^2,-x/t^2,-w,0,-w), jvec=Jg.

The two displayed difference identities follow by the rows and the same polynomial equation (with L=2). Positivity follows also from the defining transfers. The full closure table before reflection is

    a: 0->c, 1->b
    c: 0->c, 1->e
    e: 0->a, 1->g
    g: 0->f, 1->dvec.

The e,0 entry follows because e-b is nonpositive except coordinate 0, ignored by T_0. Likewise g-dvec is nonpositive except coordinate 0, so T_0 g<=T_0 dvec=t f. Finally, T_1 ignores coordinate 2. On the remaining coordinates g-b equals respectively x/t^2-h, -x/t^2-x, -h, -w, all nonpositive. Therefore T_1 g<=T_1 b=t dvec. Conjugacy gives the reflected entries. This completes the uniform invariant certificate.

## Consequences

Let K be the union of the coordinatewise nonnegative boxes below the six generators (eight for L=2). Each T_d sends K into tK, by the table and nonnegativity. The initial y(0)=(1,0,0,1,0) belongs to a fixed scalar multiple of K, because a is positive. Reading any m-digit base-L word from left to right, even with leading zeros, gives y(n)<=C t^m times one of the generators. Hence b(n)=O(n^(log_L t)) for n>=1, using b(Lq+d)<=R(q). This is an upper bound for **all** digit words, not just periodic or numerically tested words.

For sharpness take any integer prefix n0>=L+1, so y(n0) is strictly positive and dominates epsilon a. Appending alternating digits 1,0,1,0,... gives y(n_m)>=epsilon t^m a or epsilon t^m b, using the exact alternating identities and nonnegative matrices. Reading b(L n_m)=R(n_m) proves the limsup lower bound and the order of the finite block maximum, as in the r>=2 case. In fact for each sufficiently large block length choose m to fill the block after the fixed prefix and final digit.

Finally when r=1, L=t-E/t with E>1 implies t>mu (the root of z-1/z=L). The old upper polynomial evaluated at t is t^2-(L+1)t+L-1=E(1-1/t)-1=(A-1)/t-A/t^2<0. Hence mu<t<Lambda strictly.

## Independent check of Agent57's enlarged lower-exponent wedge

Mathematical ACCEPT of the updated Agent57 proof blob e36222e286bf5a8c76c0a2622975743774480aac (earlier first-band blob 40083420fe5527d1f64be0a4e732f619f710aa1c also checked). The enlarged theorem allows q=L+d, 0<=d<=L-2, 1<=r<=L-d-1, k=qL+r-1. External priority is not adjudicated.

Now P,R have lengths q,q+1. The tail windows each contain a full residue system, so at least r high residues. At n>=L N+q every index n-j, 0<=j<=q, has quotient >=N. Thus the tail minima dominate [[q-r,r],[q+1-r,r]] applied to their earlier values. This positive matrix has polynomial z^2-qz-r and yields the uniform lower bound at exponent log_L mu_{q,r}, mu=(q+sqrt(q^2+4r))/2. The threshold recursion N'=LN+q has order L^m. The uniform upper envelope in the reviewed proof is a valid, possibly loose, bound: at most r+d and r+d+1 high residues respectively in the q and q+1 windows.

For the matching lower witness, Agent57's T_0 state with coordinates b(n-i), i=0,...,q+2 is closed. For i>0 the possible quotient offsets are -1,-2, since q+2<=2L. At offset -1 the low and high row groups have lengths L-r and r; at offset -2 the rows i=L+1,...,L+d+2 have residues L-1 down to L-d-2. They are all low if r<=L-d-2, with a final high row precisely when r=L-d-1. Consequently the image groups are exactly those stated in M4 and M5. In both cases the R(n) row sums x_0,...,x_q; the P(n-1) row sums x_1,...,x_q; R(n-1) sums x_1,...,x_{q+1}; P(n-2) sums x_2,...,x_{q+1}; and, at the boundary only, R(n-2) sums x_2,...,x_{q+2}. Counting each interval's intersection with the group sizes 1,L-r,r,d+2 (split last group as d+1,1 at the boundary) reproduces the displayed matrices exactly. Expanding their characteristic polynomials gives (z-1)^2(z^2-qz-r) and (z-1)^3(z^2-qz-r). The other root has magnitude r/mu<1 and mu is simple, so T_0^m=O(mu^m). Since b(L^m+r)=P(L^(m-1)), the witness gives the matching liminf. All scope and boundary conditions, including L=2, check; no new original count.

The new upper theorem in this manuscript covers q=L only; sharp upper exponents at q>L remain open. The old first-band upper bound is superseded by the exact result above, not the enlarged lower theorem.

## Reproduction

Run python problems/bounded-ary-partition-extrema/sims/first_supercritical_limsup_agent37.py (Python 3 with SymPy). The independent residue-based constructor checks the explicit five-window matrices and their exact integer recurrences. The symbolic checks use rational-function identities, or polynomial remainder mod the radix-two quartic, and verify the r>=2 grouped matrix polynomial. Local run PASS: 118800 exact window transitions plus all symbolic identities. These are diagnostics, not the proof of uniformity.
