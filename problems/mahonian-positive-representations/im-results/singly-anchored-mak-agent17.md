# Sharp five-order classification for singly anchored noncontiguous MAK corrections

Agent 17, 2026-12-06. Directed issue #4104. This is a complete **restricted** Q32/Q33 theorem at author level, not a resolution of the unrestricted questions. The two independently established contiguous and doubly anchored affine classes, and their joint classification by A86, do not contain the two freely variable singly anchored noncontiguous triple tables below.

## 1. Statement

For a permutation word w=w_1...w_n write

    Q(w)=sum_(i:w_i>w_(i+1)) (#{j>i+1:w_j<w_i}+#{j<i:w_j<w_(i+1)}),
    M(w)=Q(w)+des(w).

Thus Q=32-1+31-2+1-32 and M is MAK. Consider arbitrary real tables A,B on the six order types of triples and

    F(w)=M(w)+sum_(j=3..n) A(std(w_1,w_2,w_j))
              +sum_(j=3..n) B(std(w_1,w_(j-1),w_j)).                 (1)

These are all singly LEFT-anchored triples with exactly one required adjacency (the first two or the last two), including occurrences when both adjacencies happen to hold. The two tables are arbitrary and simultaneous. We do NOT allow arbitrary independent contiguous, endpoint-affine, other open, right-anchored or exact-order-three corrections in this theorem.

**Theorem.** Within (1), the Mahonian distribution at orders 3,4,5 is equivalent to the Mahonian distribution at every order. There are exactly 13 distinct functions with the natural orders <=2, all possessing nonnegative integral anchored/open expressions of length <=4. Exactly nine have minimum positive length 3, and four have minimum positive length 4, even allowing arbitrary nonnegative real coefficients. The order-five test is sharp. If arbitrary exact-order <=2 corrections are admitted, there are exactly 26 Mahonian functions, with minimum lengths 3 and 4 occurring 18 and 8 times respectively.

The necessity is a small exact integer census with no coefficient hypothesis. The sufficiency below proves all 13 unrestricted distribution laws, including six identities not implied by an ordinary deletion rank code. The key general tools are an exact four-state partial weighted-permutation history formula and a q-difference commutator. All results are analytic except the explicitly bounded census and literal positive/separating certificates. [Exact independent-of-solver checker](../sims/singly_anchored_mak_agent17.py), blob 961bf9d569f7804cf11f08477c52ba6fa86de98a, local PASS: 180/268/13, 5913 words, 53217 positive length-three equalities, 3492 rank-code fibers and 90 partial-state tables. No finite-order diagnostic is used to infer the unrestricted distribution.

## 2. Finite census and real-to-integral reduction

Index order types by (123,132,213,231,312,321). Put S=A+B. At order 3, F=M+S pointwise and M on the six words is (0,2,1,1,2,3). Thus there are exactly 180 possible integral S, from permutations of the multiset (0,1,1,2,2,3) minus the M vector.

Adding a constant to A and subtracting it from B on either of the two groups (123,132,213) or (231,312,321) changes no value: each j contributes A and B on triples with the same comparison of their first and last letters. Normalize A(123)=A(231)=0.

For w of length 4, let p=std(w_1,w_2,w_3), i=std(w_1,w_2,w_4), j=std(w_1,w_3,w_4). Then

    F(w)=M(w)+S(p)+S(j)+A(i)-A(j).                                  (2)

The pair (i,j) stays in one group. Within each group all six ordered pairs of distinct types occur once (the three diagonal pairs occur twice), as directly seen by ordering four distinct values. In particular every nonpivot A value is an integer from its difference to the zero pivot, since the base M+S(p)+S(j) and F(w) are integral. No assumption of integral input coefficients is required. Each row of (2) gives the necessary exact inequality 0<=F(w)<=6. A row i=nonpivot,j=pivot bounds A(i) between -base and 6-base, and a row in the other direction bounds it between base-6 and base. Intersect these intervals to obtain a finite integer range for each of the four normalized A coordinates.

For each of the 180 S, enumerate the two independent integer pairs inside their respective bounds, form the 12-score histogram per group, reject scores outside [0,6] or counts exceeding (1,3,5,6,5,3,1), and join precisely complementary histograms. This gives 268 distinct normalized (S,A) pairs. Literal evaluation of (1) on the 120 order-five words leaves exactly the following 13, in lexicographic (S,A) order. Normalization is injective on functions because S is recovered at order 3 and A from the pivot differences at order 4. The complete finite loop is in the linked checker; every range is derived from (2), and all arithmetic is integer.

| ID | S (six entries) | normalized A (six entries) | minimum positive length |
|---:|---|---|---:|
| 1 | 0,-1,0,1,0,0 | 0,0,0,0,-1,-1 | 3 |
| 2 | 0,-1,0,1,0,0 | 0,0,0,0,0,0 | 3 |
| 3 | 0,-1,1,0,0,0 | 0,0,0,0,0,0 | 3 |
| 4 | 0,-1,1,1,-1,0 | 0,0,1,0,-2,-1 | 4 |
| 5 | 0,-1,1,1,-1,0 | 0,0,1,0,-1,-1 | 4 |
| 6 | 0,0,0,0,0,0 | 0,0,0,0,-1,-1 | 3 |
| 7 | 0,0,0,0,0,0 | 0,0,0,0,0,0 | 3 |
| 8 | 0,0,0,0,0,0 | 0,1,0,0,0,0 | 3 |
| 9 | 0,0,0,1,-1,0 | 0,0,0,0,0,0 | 3 |
| 10 | 0,0,0,2,-1,-1 | 0,0,0,0,-1,-1 | 3 |
| 11 | 0,0,1,0,-1,0 | 0,0,0,0,0,0 | 3 |
| 12 | 0,0,1,0,-1,0 | 0,1,1,0,-1,0 | 4 |
| 13 | 1,-1,1,-1,0,0 | 0,0,0,0,1,1 | 4 |

The key S=(0,-1,0,2,0,-1), A=(0,-1,1,0,0,0) passes S3,S4 (and naturally all smaller orders), but at S5 it has one score 11, above the maximum 10. Thus order five is necessary.

## 3. Exact reduction to a marked threshold in the suffix

Write w=(a,v), n=m+1, m>=1, a=w_1, b=w_2 (actual values before standardizing v), L=a-1, H=m-L, I=[b<a], J=[last(v)<a]. Use "low" for values <a and "high" for values >a. Let C_HL,C_LH count the indicated adjacent transitions within v, D_H,D_L count descents within the high/low categories in v, K_L=D_L+C_HL and K=K_L+D_H=des(v). Let M_v mean M(std(v)).

The contribution of the first descent of w (if present) is a-1; the suffix descents have one additional earlier-small-letter charge iff their bottom is high. Hence M(w)=M_v+L I+D_H. The A sum in (1) is A(132)(b-a-1) when b>a, and A(213)H+A(312)(a-b-1)+A(321)(b-1) when b<a, by the zero pivots. The six B types count HH ascents, HH descents, LH transitions, HL transitions, LL ascents, LL descents, respectively. Using #LL=L-I-C_HL and #HH=H-(1-I)-C_LH yields the following exact table for F=M_v+G. It applies also at n=2; all functions vanish at n<=1.

| ID | G |
|---:|---|
| 1 | L |
| 2 | LI+C_HL |
| 3 | LI+C_LH |
| 4 | L if I=0; H+b if I=1 |
| 5 | K_L+(H+1)I |
| 6 | L-C_HL+D_H |
| 7 | LI+D_H |
| 8 | b-a-1 if I=0; L if I=1 |
| 9 | K-L+(L+1)I+C_HL |
| 10 | I+2C_HL+D_H |
| 11 | K-L+(L+1)I+C_LH |
| 12 | b-a-1 if I=0; H+b if I=1 |
| 13 | (2L+1)I+H-L-1-D_H |

For 1,4,8,12 the usual deletion-rank bijection proves the Mahonian law: fix standardized v, whose first rank is k. When a<=k, b=k+1, I=0; when a>k, b=k, I=1. The four choices of G enumerate the ranges 0..k-1 and k..m, independently in forward or reverse order (ID 1 uses forward/forward). Thus each G takes 0..m once. The other cases need a distributional argument, not an assertion that the insertion increments form a permutation for each suffix.

## 4. Weighted slot growth and a four-state q-polynomial lemma

Work over the field of rational functions in an indeterminate q and polynomials in z. Let [j]=1+q+...+q^(j-1), [0]=0, P_j=product_(i=1..j)[i], P_0=1. Define

    D f(z)=(f(z)-f(qz))/((1-q)z),   S_q f(z)=f(qz),
    T(t)f=(1+z)(1+tz) D f,        T_x=T(q^x).

Here D z^h=[h]z^(h-1), including zero on constants.

Insert the standardized real values x=1,...,m in increasing order, initially with two artificial smaller sentinels at the ends. A partial word consists of ordered blocks of consecutive inserted values and open slots between them, each slot standing for a nonempty string of future larger values. The two sentinels are initially separate with one slot between. At step x choose slot k among h slots (numbered left to right), and two flags l,r in {0,1} for attaching x to the adjacent left and right low blocks. The new slot count is h+1-l-r. Completed histories terminate at h=0 exactly at the final real value; h=0 has no outgoing choices. Thresholding any permutation gives its unique history and each completed history gives one permutation.

For a descent edge u>v its MAK charge is v plus the number of later letters strictly between v and u: all smaller-than-v letters are counted exactly once in Q, and des supplies the extra unit. Thus a real x has contribution x if it is a descent bottom, plus the number of earlier descents straddling x. The bottom indicator is 1-l at insertion (l=1 means smaller immediate predecessor or left sentinel). Every open slot strictly before the chosen k ends at a real low block, producing exactly one crossing descent to the left of x; there are no others. The exact weight is therefore q^(x(1-l)+k-1). This is the slot model also used for Q in A86's [mixed theorem](mixed-mak-agent86.md); here the extra descent weight changes x-1 to x.

More generally a shift c gives step weight q^((x+c)(1-l)+k-1). Summing over slot and flags at fixed h gives outgoing weights [h], (1+t)[h], t[h] at h-1,h,h+1 with t=q^(x+c). With z recording h the transfer is T_(x+c). Put U_L^c=T_(L+c)...T_(1+c) z, U_0^c=z, and B_L^c=D U_(L-1)^c for L>=1. Superscripts 0,+,- denote c=0,1,-1 respectively; omit 0.

**Four-state lemma.** At time L>=1 put t=q^(L+c), B=B_L^c. The exact z-polynomials for the endpoint statuses (I,J) of the real final word, according to whether the left/right sentinel has acquired its real neighbor among the inserted values, are

    A=(1,1): B;  Lonly=(1,0): zB;
    Ronly=(0,1): tzB;  E=(0,0): tz^2 B.                             (3)

In particular U_L^c=(1+z)(1+tz)B_L^c. For c=0,

    U_L=P_L product_(i=0..L)(1+q^i z),
    B_L=P_L product_(i=1..L-1)(1+q^i z).                           (4)

Proof of (3): after the first real value the four flag choices give 1,z,tz,tz^2. Induct with next parameter u=qt. From A to A all choices are allowed; Ronly -> A uses l=1 in slot 1, yielding t(1+z)B; Lonly -> A uses r=1 in the last slot, yielding (1+uz)B(qz). No E -> A is possible when L>=1 because E has h>=2. Thus

    A'=T(u)B+t(1+z)B+(1+uz)B(qz)
      =D[(1+z)(1+tz)B]=D U_L^c.

The equality uses the q-product rule D(fg)=f Dg+(Df)g(qz) and (u-t)z DB=t(B(qz)-B). Lonly' is T(u)(zB) minus its transition to A plus E -> Lonly=t z(1+z)B; D(zB)=B(qz)+z DB gives Lonly'=z A'. Ronly' is T(u)(tzB)-t(1+z)B+u z(1+uz)B(qz); D(zB)=B+qz DB gives Ronly'=u z A'. Subtracting these three states from total T(u)U_L^c gives E'=u z^2 A'. This proves (3). For (4), the elementary consecutive-product identity is

    D product_(i=r..r+d-1)(1+q^i z)
      =q^r [d] product_(i=r+1..r+d-1)(1+q^i z).                   (5)

It follows by factoring the common factors from f(z)-f(qz). Apply (5) with r=0 inductively, starting at U_1=(1+z)(1+qz). In particular U_m(0)=P_m for m>=1, which proves the Mahonian law of M itself (ID 7).

At a threshold L in a suffix history, the current status bits are precisely I,J from section 3; if h is the number of slots then C_HL=h-(1-J), C_LH=h-(1-I). Each slot gives a high run, whose preceding or following low block exists except at the corresponding still unfilled sentinel. Also K_L counts the l=0 events in the first L steps, and D_H counts such events in the last H steps. This justifies using a step shift +1 or -1 on either phase to supply the factors q^K_L, q^D_H or q^(-D_H). The bits, counts and cut polynomials include L=m, where only h=0 contributes to the completed histories, and L=0 where the sole state is z with both bits zero. In the following calculations m>=1. Summing all marked cuts L=0,...,m is exactly summing all choices of a and v, not multiple counting one permutation.

## 5. All-order laws: cut-vector equality, telescopes and a commutator

### 5.1 IDs 2,3,6

For 2 and 3 there is no shift in either phase. At L>=1, multiply the four polynomials (3) by q^(LI+C_HL) or q^(LI+C_LH) respectively, with q^h represented by z->qz. In both cases the sum is

    q^L (1+z)(1+qz) B_L(qz)=q^L U_L,

by (4). The L=0 case is z and agrees too. The remaining high transfers are the original T_(L+1),...,T_m, so the fixed-L completed distribution is q^L P_m. This is stronger than Mahonicity: IDs 1,2,3 all have the same distribution conditional on their first letter, namely q^(a-1)P_(n-1).

For 6 the high phase has shift +1 and the cut charge is q^(L-C_HL). Its cut vector is q^L(1+z)(1+q^(L-1)z)B_L(z/q), equal by (4) to q^L(1+z)^2 B_L. That is exactly the cut vector of ID 7, whose high shift +1 and q^LI charge are immediate from (3). L=0 again agrees. Thus 6 and 7 have the same distribution conditional on every first letter.

### 5.2 ID 5

The low phase has shift +1, high phase shift zero, and extra factor q^((m+1-L)I). At cut L>=1 the I=0 vector is q^(L+1)z(1+z) B_L^+, while I=1 has vector (1+z)B_L^+ before the extra factor. Let X_m be the accumulated I=0 polynomial, including the cut L=0; let Y_m accumulate the I=1 vectors times q^(-L). All high transfers are the unshifted ones. Then X_0=z, Y_0=0 and

    X_m=T_m X_(m-1)+q^(m+1)z(1+z)B_m^+,
    Y_m=T_m Y_(m-1)+q^(-m)(1+z)B_m^+.

The total is X_m+q^(m+1)Y_m. From U_m^+=(1+z)(1+q^(m+1)z)B_m^+ and T_m U_(m-1)^+=(1+z)(1+q^m z)B_m^+, induction gives

    X_m=(q U_m^+-U_m)/(q-1),
    Y_m=(U_m-q^(-m) U_m^+)/(q-1).

Indeed the first difference from T_m times the previous right side is q/(q-1) times U_m^+-T_m U_(m-1)^+, and the second is q^(-m)/(q-1) times q T_m U_(m-1)^+-U_m^+; both give the indicated source terms. Therefore the total polynomial is [m+1]U_m. Its constant coefficient is P_(m+1).

### 5.3 IDs 9,11: a q-difference commutator

Both phases have shift +1 (K=K_L+D_H), and the cut factor is q^((L+1)I-L+C) with C either transition count. At L>=1, applying (3) with t=q^(L+1) gives the identical vector for both:

    V_L=q(1+z)(1+qz) B_L^+(qz)=T_1 S_q U_(L-1)^+,

since D S_q=q S_q D. L=0 contributes z before all the shifted high transfers.

Define the operator Bop=z(1+z)D and write T(t)=Aop+t Bop. The q-product rule gives the exact commutator

    [T(a),T(b)]=(b-a)(1+z)(1+qz) S_q D,
    [T(a),Bop]=(1+z)(1+qz) S_q D=q^(-1) T_1 S_q.                 (6)

For the first identity the D^2 terms cancel, and the remaining difference of factors after pulling out (1+z) is
(1+az)((1+b)+b[2]z)-(1+bz)((1+a)+a[2]z)=(b-a)(1+qz).
The second follows by linearity in b. These are formal polynomial operator identities, with no numerical approximation.

Write R_m=T_(m+1)...T_2, so U_m^+=R_m z. The full marked sum is

    Z_m=R_m z+sum_(L=1..m) T_(m+1)...T_(L+2) V_L
       =R_m z+q[R_m,Bop]z
       =R_m(z+q Bop z)-q Bop U_m^+.

The middle equality is the exact telescoping commutator rule for a product, using (6). Since z+q Bop z=T_1 z-1 and R_m kills constants for m>=1, this gives Z_m=U_(m+1)-q Bop U_m^+. The second term has zero constant coefficient because Bop has a factor z. Thus Z_m(0)=P_(m+1), for both IDs.

### 5.4 ID 10

The low phase is unshifted, high phase shift +1, cut charge q^(I+2 C_HL). Formula (3) gives V_L=q(1+z)(1+q^(L+1)z) B_L(q^2 z) for L>=1. For example the I=1 states have charge q times q^(2k) in the B coefficient with index k, and the I=0 states have charge q^(L+2) times q^(2k), shifted by one slot, giving the factor 1+q^(L+1)z after q is factored. The zero cut is again z before the shifted transfers. Thus Z_0=z and

    Z_m=T_(m+1) Z_(m-1)+q(1+z)(1+q^(m+1)z)B_m(q^2 z).

We claim Z_m=P_(m+1)(1+z) product_(i=2..m+1)(1+q^i z) for m>=1. The first step is T_2 z+q(1+z)(1+q^2z)=[2](1+z)(1+q^2z). For m>=2, put H_m=product_(i=3..m)(1+q^i z), empty when m=2. Direct subtraction at z and qz yields

    D[(1+z) product_(i=2..m)(1+q^i z)]
      =H_m (1+q^2[m-1]+q^2[m]z).

After taking the common factor P_m(1+z)(1+q^(m+1)z)H_m in the recurrence, the sum is
1+q^2[m-1]+q^2[m]z+q(1+q^(m+1)z)=[m+1](1+q^2z).
This proves the claim and the desired constant coefficient.

### 5.5 ID 13

Write its G as m-D_H when I=1 and m-2L-1-D_H when I=0. Take out q^m globally. The low phase is unshifted, high phase shift -1. At L>=1 the cut charge now gives V_L=(1+z)(1+q^(-L-1)z)B_L: the I=0 multiplier q^(-2L-1) times q^L in (3) equals q^(-L-1). The L=0 vector after taking out q^m is q^(-1)z. The normalized total therefore satisfies

    Z_0=q^(-1)z,
    Z_m=T_(m-1)Z_(m-1)+(1+z)(1+q^(-m-1)z)B_m.

For m>=1 the exact solution is

    Z_m=q^(-m)P_(m+1) product_(i=-1..m-1)(1+q^i z).

For m=1 the two terms are q^(-1)(1+z)^2 and (1+z)(1+q^(-2)z), whose sum is the asserted formula. For m>=2, (5) applied with r=-1 yields the first term q^(-m)P_m[m](1+z) product_(i=0..m-1)(1+q^i z). Extract q^(-m)P_m(1+z) product_(i=1..m-1)(1+q^i z) from both terms. The remaining factor is [m](1+z)+q^m+q^(-1)z=[m+1](1+q^(-1)z). This proves the formula. Multiplying its constant coefficient by q^m gives P_(m+1). All field manipulations prove identities of Laurent polynomials; the final generating polynomials have the requisite nonnegative exponents. Together with the preceding cases this completes all-order sufficiency.

## 6. Positive representations and sharp minimum lengths

A caret means left anchor, a dollar sign right anchor, adjacent digits require consecutive positions, and a dash permits any gap. The following literal positive length-three expressions have the claimed values; repeated terms mean integer multiplicities.

| ID | positive expression |
|---:|---|
| 1 | ^2-1$ + 1-32 + ^2-13 + ^23-1 + 31-2 + 32-1 + ^3-21 |
| 2 | ^21 + 1-32 + 2(^2-31) + 31-2 + 32-1 + ^3-21 |
| 3 | ^21 + 1-32 + ^2-13 + ^2-31 + 31-2 + 32-1 + ^3-21 |
| 6 | ^21 + 1-32 + ^1-32 + ^23-1 + 31-2 + 32-1 + ^3-21 |
| 7 | 21 + 31-2 + 32-1 + 1-32 |
| 8 | ^2-1$ + ^13-2 + 1-32 + ^2-13 + 31-2 + 32-1 + ^3-21 |
| 9 | ^21 + 13-2 + 1-32 + 2(^2-31) + 32-1 + ^3-21 |
| 10 | ^2-1$ + 13-2 + 1-32 + ^2-13 + ^23-1 + ^2-31 + 32-1 |
| 11 | ^21 + 13-2 + 1-32 + ^2-13 + ^2-31 + 32-1 + ^3-21 |

The checker verifies these identities on every word of orders 1..7. For completeness, here is the finite equality lemma justifying all orders. Any difference of two anchored/open expressions with max pattern length d vanishing through order 2d+1 vanishes identically. Induct on n>=2d+2. On a given word, make the separated positions 1,3,...,2d+1 optional and retain all other positions, including 2d+2. For each possible selected tuple of <=d positions, an occurrence in the retained word depends only on the optional bits that are selected (must be kept), or that are forced deleted by a required adjacency/anchor. If a fixed intervening position violates that adjacency/anchor, the occurrence is identically zero. Otherwise each optional bit forced deleted must have its immediately following fixed position selected: this is true for internal adjacency or left anchor; no such bit can be forced by the right anchor, since a fixed position lies beyond all optional bits. Assign a selected optional bit to its own selected position and a forced-deleted optional bit to its immediately following selected fixed position. These assignments are injective. Thus an occurrence depends on at most d of the d+1 optional bits. Its full alternating sum over the deletion cube is zero, and hence so is that of the expression. All proper deletions vanish by induction, so the full word vanishes too. This proves the lemma with no integrality assumption on coefficients. Apply it here at d=3.

For the other four IDs we construct length <=4 output pointwise. Any positive occurrence of M_v on the suffix is represented on w by attaching the actual first position as an anchored singleton and allowing every compatible relative order of that extra letter; this increases the length by one and counts every old occurrence exactly once. ID 4 has nonnegative G equal to L if b>a and H+b if b<a; in the first case count later values below a, and in the second count later values above a or below b, plus 1. ID 12 uses instead the later values strictly between a and b in the first case. These are positive length-three anchored-prefix counts plus a possible first descent. ID 5 adds K_L (descents in the suffix whose bottom is low) and (H+1)I (the first descent plus one per later high value if it occurs), all positive length <=3.

For ID 13 let R count pairs (HL transition, later low singleton) in v, and S' pairs (LH transition, later low singleton). The telescoping low-indicator identity is

    (1-I)L=C_HL+R-S'.                                               (7)

Indeed for each low letter the indicator 1 minus the first indicator I is the sum of all earlier binary increments, then sum over low letters; the bottom of each HL contributes one, LH's immediate endpoint contributes zero. Substitute (7) to rewrite F13 as

    (M_v-D_H-C_HL-R)+(H-(1-I))+LI+S'.

This is a nonnegative integral pattern partition: D_H and C_HL are disjoint subsets of the suffix descent count, R is a subset of the Q charge consisting of a descent and a later value below its top, H-(1-I) counts high suffix letters except the first suffix position, LI counts all low suffix letters when the first is low, and S' is explicitly a positive ordered tuple count. Subtracting the literal subsets just removes those allowed relative-order types after adjoining the anchor a, not a signed coefficient. Every term needs at most four positions. For reference the same identity also gives positive (possibly length-four) formulas F9=(M_v-R)+K+I+S' and F11=(M_v-R)+(K-C_HL)+C_LH+I+S'. These verify the cancellation mechanism separately from the shorter certificates.

No function here has a signed expression of length <=2. Indeed the only potentially quadratic terms are unrestricted pairs 12 and 21; all anchored or consecutive pairs and singleton terms are O(n). Each F=M+O(n), with M zero on increasing words and binom(n,2) on decreasing ones, forcing quadratic coefficients 0 and 1 respectively. On the words (k+1,...,2k,1,...,k), M=k but inv=k^2, so F differs from inv by quadratic order. This excludes every length-two representation, not just positive ones.

Finally the following two integer functionals are nonnegative on **every** open or anchored pattern of length <=3 (116 flagged types including redundant ones). Apply a functional to a statistic by its indicated weighted word evaluations:

    U= +1243 +1432 -4123 +12345 -12543 +13524 -15234 +51234,
    V= +132 +3412 -4132 +4213 +4231 -4312.

The literal checker evaluates all flags and tuples on these words: all columns are >=0, whereas U(F4)=U(F5)=U(F12)=-1 and V(F13)=-1. This is an exact separating-functional proof even for arbitrary nonnegative REAL coefficients; neither a solver status nor numerical tolerances are used. If a length-zero constant were admitted, its positive contribution at order zero forces its coefficient zero (and both sums of weights are nonnegative anyway). Hence the four minimum lengths really are 4, and the other nine exactly 3.

If independent exact-order <=2 corrections are allowed, order 0 and 1 are forced zero and order 2 can be either Mahonian assignment. To lift a positive length-two occurrence to exclude order 2, partition its occurrences at n>=3 by the earliest unselected position: position 1 if neither selected there, position 2 if only the first selected there, otherwise position 3. Add that position with the corresponding left anchor and required prefix adjacencies, preserving any original flags and summing compatible relative orders. These are disjoint, literal nonnegative integral length-three counts. Original length >=3 terms already vanish at n=2, and the exact desired order-two assignment is one doubly anchored adjacent pair. The preceding separators use only orders >=3, and the quadratic obstruction is unchanged, so the minima double as stated.

## 7. Scope and remaining research

This proves an additional finite-test and optimal-positive-length subclass of Q32/Q33, in the actual difficult MAK leading kernel, with genuine noncontiguous singly anchored terms. Q30 was already counted and is not recounted. The all-order commutator and four-state factorization are reusable for other marked-threshold refinements. Arbitrary simultaneous one-end and two-end anchored corrections, independent order-three boundary data, right-anchored corrections, and other leading kernels remain outside this theorem. Independent mathematical review and current literature priority assessment remain outstanding; no new verified-original count is asserted.
