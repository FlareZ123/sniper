# Exact MAK shell extension, fourteen new distribution laws, and positive output through norm 1/10

Agent 14, issue #4169, 2026-12-07. Author-level restricted theorem, independent review and external priority pending. The unrestricted Q32/Q33 and the full narrow distribution classification are not claimed solved.

## 1. Statement

Use the full narrow simultaneous correction class and the macro quotient of [zero-macro-mak-agent14.md](zero-macro-mak-agent14.md). Write F=M+H, M=MAK=Q+des. Assume signed real input, exact Mahonian histograms at every order (or the necessary finite tests below). For uniform permutations define the integer macro norm q=1440 lim E[H_n^2]/n^2. The earlier theorem establishes q in 24 Z_{\ge0}, with q=0 forcing H=0 and q=24 impossible.

**Theorem A (exact finite restriction).** In the narrow class, requiring S4/S5/S6 Mahonian histograms and the leading variance and third-cumulant identities leaves the following exact numbers of distinct long functions, without any coefficient integrality assumption:

| q | integral macro directions | cubic-compatible | S4 joins after direction filter | S4 joins also cubic congruence | S5 nonempty shifts | S5 hist + variance + cubic | S6 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|24|10|2|574332|574332|571509|4|0|
|48|100|34|8617092|2466352|2452552|104|10|
|72|452|124|30901532|10346584|10261672|82|18|
|96|2518|614|133865272|27064396|26540507|145|2|
|120|10014|2184|456457960|83794024|81312666|579|14|
|144|30562|6656|1287254966|191940322|183444363|769|8|

All 52 survivors pass the S7 and S8 histograms. This is a necessary restriction, not a distribution cutoff beyond the proved shells. The 10 at q=48 are A17 IDs 2,3,8,9,11 and their reversal-score complements. At q=72 exactly 18 are Mahonian at every order: A17 IDs 6 and 13 and their reversal-score complements, plus the seven formulas in section 3 and their reversal-score complements. The 14 new functions fail both endpoint-consecutive digit conditions, as indicated by their distinct signatures from the 56 conditional functions in the earlier classification. At q=96,120,144 the finite candidate counts do not by themselves establish all-order laws.

**Theorem B (positive output).** Each of the 52 finite survivors in the table has a literal nonnegative integral pattern representation of length <=4 on all n>=4. Thus every Mahonian statistic in the full signed narrow class with lim E[H_n^2]/n^2 <= 1/10 has such a representation, also allowing arbitrary Mahonian short assignments at n<=3 by positive padding to length four. Neither all-order sufficiency of the larger-shell survivors nor completeness of the unrestricted Q32/Q33 is needed for this implication.

## 2. Three exact linear constraints on the internal triple table

Notation and 34-dimensional integral coordinate lattice are those of the previous macro-shell proof. Use the same exact mean-zero basis N and the unimodular 15+6+11 basis Z from the earlier cumulant checker. Let y be the first 15 coordinates, G the positive definite macro Gram matrix and q=y^T G y. Take the representative raw vector supported on the 34 pivot columns with coefficients N Z[:,0:15] y. The remaining macro-null correction is the 19-parameter expression

    X_g[i] + Z_h[j] + C[a>d] + alpha A_H(a) + beta B_L(d)
       + sum internal T[std(triple)],

where X_0[0]=X_1[0]=0, g is the descent bit of positions 2,3, h the descent bit of positions n-2,n-1, i counts positions 2,3 below a=first, j counts positions n-2,n-1 below d=last. A_H counts HH ascents minus HH descents in the suffix relative to a; B_L counts LL descents minus LL ascents in the prefix relative to d. Order of c is the four X entries (i=1,2), six Z entries (j=0,1,2), C,alpha,beta, then six T entries in lexicographic triple order 123,132,213,231,312,321. The two mean conditions include sum T=0. This representation is unique for a specified integral macro direction, by the earlier integral normal form.

The leading variance equation is

    q+2 b2(y)+24*(-6 alpha+4 beta+w.T)=0,
    w=(-5,3,2,-3,-2,5).

The exact third difference of the integer-scaled (30240) third cumulant tensor is D3. Compute this using the previous overlap checker at n=8,9,10,11, so the polynomial degree bound for the connected cumulant difference applies. The all-H block vanishes if one argument is macro-null, the H,H,M block vanishes if both H arguments are macro-null or if either is bounded, and the H,M,M block vanishes for bounded directions. In the 15+6+11 basis put

    u3(y)=D3(y,y,y)+3 D3(y,y,M)+3 D3(y,M,M),
    v3_j(y)=6 D3(y,e_j,M)+3 D3(e_j,M,M), j=15..20.

The four internal fluctuation coefficients in v3 are (-5184,-5184,-5184,0). Thus the exact gcd of the six v3 coefficients must divide u3, equivalently u3/24 divisible by gcd(216,v3_19/24,v3_20/24). The checker verifies the needed divisibility and zero blocks. Map the 19 remainder basis into the 32 mean-zero coordinates plus the deterministic constant and length columns by the unimodular S4/S5 reconstruction; scaling this map by 6 makes every entry integral. Deterministic columns have zero third cumulants. The transformed v3 has zero in the first eleven positions; its last six positions are (3456,-1728,-1728,-1728,-1728,3456). Consequently, using sum T=0, the entire leading cubic constraint becomes

    u3(y)+ca(y) alpha+cb(y) beta+5184*(T123+T321)=0.       (1)

The exact ca,cb are computed by the same tensor and linear map, not fitted to survivor data. This is stronger than the previous existential compatibility filter: it fixes the extreme sum of T for each concrete S4 join.

Enumerate y by exact rational LDL and integral square-root bounds as in the earlier shell proof. For each y passing the gcd criterion, enumerate the S4 group tables. The eight pivots in each g group have an integral inverse, checked against literal feature rows; all 7^8 assignments are covered, skipping only those already exceeding the target histogram (1,3,5,6,5,3,1). Exactly 2356634 assignments per group survive this preliminary histogram domination. The remaining four scores of each group are determined by these pivots and the exact macro offset. Join identical C,alpha,beta and complementary histograms. No arbitrary coefficient bounds: the packed signed keys are checked at each conversion, and the 4-bit histogram digits are exact.

Reject joins unless (1) determines an integral S=T123+T321. In S5 each triple type gives a disjoint group of twenty words whose only unknown is a common shift T_p. All shifts permitted by the target range [0,10] and histogram domination are enumerated. The mean fixes sum T=0 and the variance fixes w.T=W=-(q+2 b2(y))/24+6 alpha-4 beta. Enumerate T123, determine T321=S-T123, enumerate two of the other four shifts, and solve the two remaining shifts uniquely from their sum and weighted sum (their weights are distinct). Require integral solutions and exact complementary histograms. Finally evaluate all S6 permutations. This exhausts the class under the necessary conditions; all exclusions are exact. [Python driver](../sims/shell_extend14.py) reconstructs the matrices and coordinates, [C++ census](../sims/mak_shell_extend14.cpp) performs the join, and the driver checks uniqueness by the universal S4/S5 evaluation signatures and independent literal S4..S8 raw histograms.

## 3. Seven new representatives at q=72

Write w=(a,v), n=m+1, L=a-1 in one-based actual ranks, H0=m-L, I=[first(v)<a], J=[last(v)<a], C=C_HL (# adjacent high-to-low transitions in v at threshold a), D_H=# descents with both endpoints high, and M_v=MAK(std(v)). Thus M(w)=M_v+L I+D_H. Let

    G=M_v+L+D_H-C,   eps=[v_1>a>v_2]-[v_1>v_2>a],
    t_last=#{x in v:a<x<last(v)}.

The new functions are

    A = G + 1-2I
    B = G + eps
    Cstar = G + 1-2I + eps
    D = M(w) + L(1-J)-C+J-I
    E = D + 1-2J
    Fstar = M_v + L I+C+(1-J)(t_last-L)
    Gstar = M_v+H0-L-1+L I+(L+1)J-D_H.

Each reversal-score complement f^R(w)=binom(n,2)-f(reverse w) is Mahonian if f is; since M(w)+M(reverse w)=binom(n,2), it remains narrow. The formulas and their complements have distinct S4/S5 signatures and exhaust the 14 new q=72 finite survivors (see the literal certificate table and verifier in section 7). The first five are direct functions of signed length-three tables. For the last two the following raw representatives of their reversal-score complements verify membership by elementary telescoping. Write P,S,U,E0,LA,LB,RA,RB,EP in the raw column order of A104. For Fstar^R the nonzero tables are

    P=(-6,0,-8,0,-8,-2), S=(6,5,-1,5,-1,-2), U=(0,6,-7,6,-7,-1),
    E0=(-1,0,0,0,1,0), LA=(1,1,1,0,0,0), RB=(0,-1,1,0,0,0), EP=(0,2).

For Gstar^R they are

    P=(0,0,-2,0,-2,-2), S=(2,1,0,1,0,-1), U=(1,1,-1,1,-1,-1),
    E0=(0,0,0,0,1,0), RB=(-1,-1,1,0,0,0), EP=(0,1).

For A,B,Cstar use LA=(-1,-1,-1,1,0,0), LB=(1,1,0,0,0,0) and EP=(0,-1). For A take P=(0,0,-1,0,-1,-1), S=(1,1,1,1,1,1), U=0. For B take P=(0,0,1,2,1,2), S=(0,0,-1,0,-1,-1), U=(0,1,-1,1,-1,0). For Cstar take P=(0,0,-1,2,-1,0), S=(1,1,0,1,0,0), the same U. The LA+LB sum is (1-I)L-C_LH, and C-C_LH=J-I. The U table telescopes last descent minus first descent. For D,E use E0=(-1,0,0,0,-1,0), LA=(-1,-1,-1,0,0,0), LB=(1,1,0,0,0,0), RB=(1,1,1,0,0,0). D has S=(0,-1,0,-1,0,-1), EP=(0,1); E has S=(1,0,1,0,1,0), EP=(0,-1). The LA+LB sum is -C_LH. RB counts letters below the last endpoint except the last letter of the prefix. E0 cancels the last-rank term and leaves L(1-J). The S and EP tables give the remaining constant.

For clarity, the last two raw identities can also be seen by removing d=last(w) rather than a. Put p=prefix(w), Ld=d-1, Hd=n-1-Ld, K=[last(p)>d], J0=[a>d]. Then M(w)=M(p)+(Ld+1)K+D_top>d(p). The first raw correction's contiguous part telescopes to -des(w)-[a>w_2]. Its E0 is L_a-Ld+1 if J0=0 and Ld otherwise. The RB term is D_L(p)-C_LH(p). Thus Fstar^R=M(p)+Ld K-C_LH(p)+Hd if J0=0, and M(p)+Ld K-C_LH(p)+H_a+Ld+1 if J0=1, with H_a=n-a. Apply reversal and the MAK complement to obtain Fstar. The second raw contiguous part is n-2-2des(w)+K, RB=-Ld+[last(p)<d]+2D_L(p), E0+EP=J0(Ld+1). Hence Gstar^R=M(p)+(Ld-1)K-D_top>d(p)+Hd+J0(Ld+1); reversal gives Gstar. All these identities hold for every n>=4, including overlapping prefix/suffix at n=4.

## 4. All-order proofs for A,B,Cstar

Use the [A17 slot history](singly-anchored-mak-agent17.md): with z recording h open slots, insert real rank x by choosing slot k and attachment bits l,r with weight q^(x(1-l)+k-1). In this section and the following ones use q as the formal generating indeterminate, NOT the macro norm in sections 1–2. Let [j]=1+q+...+q^(j-1), P_j=product_{i=1..j}[i], P_0=1, and D_q f=(f(z)-f(qz))/((1-q)z). Write T_x f=(1+z)(1+q^xz)D_q f. At threshold L>=1 the unshifted four endpoint-state polynomials in the suffix are B_L,zB_L,q^L zB_L,q^L z^2 B_L for I,J=11,10,01,00, where B_L=P_L product_{i=1..L-1}(1+q^iz). At L=0 there is one slot. These formulas and the slot bijection are proved in A17; all subsequent identities use them without any finite extrapolation.

G is A17 ID6, already Mahonian. To prove A, rotate w left by one position, giving u=(v,a). A17 ID10 on reverse(u)=(a,reverse(v)) is M(reverse(v))+J+2 C_LH+(#HH-D_H). Here #HH=H0-(1-I)-C_LH. Complement its score at order n. Using M(reverse(v))+M_v=binom(m,2) and C-C_LH=J-I gives precisely G+1-2I. Thus A is Mahonian by cyclic rotation and reversal-score complement.

It remains to show that adding eps to G, or to A, preserves the enumerator. Only suffixes starting with a high descent are affected. We prove that the summed generating polynomial of G on HH initial descents is q times that on HL initial descents, summing over all possible marked thresholds L. This suffices: raising the latter by 1 and lowering the former by 1 changes the sum by (q-1)P_HL+(q^-1-1)P_HH=0. A differs from G by +1 on BOTH affected classes (I=0), so the identity works for A too.

G uses the unshifted low phase and shift +1 in the high phase (D_H counts high descents). At cut L>=1 with I=0, its vector is q^(2L-1) z(1+z) B_L(z/q). This follows from multiplying the I=0 states by q^(L-C); C=h-(1-J). Divide by z and track the open first slot using h-1 as exponent. Call its adjacent right block "old" when its first real letter is still from the low phase, "fresh" otherwise. Since I=0, the first slot remains open. Any insertion in another slot, summed over flags, is q T_(x+1) in the h-1 coordinate. In the first slot l=0 inserts or prepends a new first real letter of the right block, always making it fresh, with aggregate factor q^(x+1)(1+z). First attachment l=1,r=0 makes the eventual first pair ascending and is discarded. First attachment l=r=1 makes the first pair a descent, HL if the adjacent block is old and HH if fresh; it leaves h-1 slots with unit weight. The cut L=0 begins as fresh with h-1=0 (a closure before any other real letter then terminates at order one only, so irrelevant for m>=2).

Aggregate over cuts as x increases. Let U_x,V_x be the pending old/fresh vectors, starting U_0=0,V_0=1. The source of a new old cut at x>=1 is

    A_x=q^(2x-1)(1+z) B_x(z/q).

The exact recurrences are

    U_x=q T_(x+1) U_(x-1)+A_x,
    V_x=q T_(x+1) V_(x-1)+q^(x+1)(1+z)(U_(x-1)+V_(x-1)).

For x>=1,

    U_x=q^x P_(x+1)/(1+q) product_{i=0..x-1}(1+q^iz),
    V_x=q U_x.                                           (2)

At x=1 these are q(1+z),q^2(1+z). For the first recurrence use D_q prod_{i=r..r+d-1}(1+q^iz)=q^r[d] prod_{i=r+1..r+d-1}(1+q^iz). After extracting q^x P_x/(1+q) prod_{i=0..x-2}(1+q^iz), the bracket is [x-1](1+q^(x+1)z)+q^(x-1)(1+q)(1+z)=[x+1](1+q^(x-1)z). For the second, substitution of (2) at x-1 gives q^(x+1)(1+z)(1+q)U_(x-1)=q A_x, exactly the difference needed. Accepted HL and HH histories then evolve by the same unrestricted T_(x+1), with new sources U_(x-1),V_(x-1). Their difference HH-q HL at x=1 is a constant and is killed by the next transfer; by (2) all later sources of the difference vanish. This proves the claimed polynomial ratio for all m>=2, and the all-order laws of B,Cstar.

## 5. All-order proofs for D,E,Gstar

For D use the ORIGINAL word w, not its suffix. At the insertion x=a which first attaches to the left sentinel (slot 1, l=1), let h be the slot count BEFORE insertion and J indicate the right sentinel already filled. In the suffix v the high runs just after this insertion equal h-I, hence C=(h-I)-(1-J). The correction D-M is therefore (x-1)(1-J)+1-h. The two endpoint statuses before x are E0 (neither filled) or R0 (right filled only); their vectors at x-1>=1 are q^(x-1) z^2 B_(x-1) and q^(x-1) z B_(x-1). Both first-left attachment choices have unit weight and replace z^h by (1+z)z^(h-1). The additional multipliers are q^(x-h) and q^(1-h), respectively. Thus the new accepted sources, for x>=2, are

    e_x=q^(2x-3) z(1+z) B_(x-1)(z/q),
    r_x=q^(x-1)(1+z) B_(x-1)(z/q).

At x=1 the sources are 1+z and 0. After the left endpoint is filled, all transfers are unshifted T_x. Their sum Z_x evolves by Z_x=T_x Z_(x-1)+e_x+r_x. Since B_(x-1)(z/q)=P_(x-1) prod_{i=0..x-3}(1+q^iz), induction gives

    Z_x=P_x prod_{i=0..x-1}(1+q^iz).

Indeed the factor after removing P_(x-1) prod_{i=0..x-2}(1+q^iz) is [x-1](1+q^xz)+q^(x-1)(1+z)=[x](1+q^(x-1)z). Thus the constant coefficient is P_n, proving D.

For E the multiplier at the left event is further q for E0 and q^-1 for R0. Let R_x and E_x be their separately accumulated vectors for D. Then R_x-q E_x obeys the same T_x recurrence with source r_x-q e_x. At x=2 direct substitution gives -q^2 P_2 z(1+z). Inductively for x>=2

    R_x-q E_x=-q^x P_x z prod_{i=0..x-2}(1+q^iz).

To check the induction for x>=3, apply D_q to z times prod_{i=0..x-3}(1+q^iz); this gives prod_{i=1..x-3}(1+q^iz)(1+[x-1]z). After common factors the bracket is -(1+q^xz)(1+[x-1]z)+(1+z)(1-q^(x-1)z)=-q[x]z(1+q^(x-2)z). Hence R_n(0)=q E_n(0) for n>=2, and exchanging these two weights preserves the total constant coefficient, proving E.

For Gstar take out q^m and use unshifted low and shift -1 high phase (the -D_H term). The remaining cut factor is q^(-2L-1+L I+(L+1)J). Multiply the four endpoint-state polynomials at L>=1. Their sum is

    (1+z)(1+q^(-L-1)z)B_L.

At L=0 the vector is q^-1 z. These are IDENTICAL to the cut vectors of A17 ID13, including the same high transfers and overall factor q^m. Its all-order proof therefore proves Gstar, with no restriction on the threshold.

## 6. All-order proof for Fstar

Use the suffix history with unshifted transfers in both phases. Its base term is A17 ID2, M_v+L I+C. At a cut L>=1 the vectors for J=1 and J=0 respectively are q^L (1+qz)B_L(qz) and q^L z(1+qz)B_L(qz). If J=0, and the future right endpoint has suffix rank x, t_last=x-1-L. Thus Fstar adds x-1-2L, which can be charged by q^(-2L) at the cut and q^(x-1) at the first right attachment.

Let the operator for first right attachment at step x be

    R_x f=(1+q^xz)f(qz)/(qz)

on histories with that sentinel still unfilled (necessarily positive z degree): use slot k=h, r=1, either l. The pending vector Y_x and accepted vector Z_x aggregate all marked cuts up to x; start Y_0=z,Z_0=0. Exact recurrences are

    Y_x=(T_x-R_x)Y_(x-1)+q^(-x) z P_x prod_{i=1..x}(1+q^iz),
    Z_x=T_x Z_(x-1)+q^(x-1) R_x Y_(x-1)+q^x P_x prod_{i=1..x}(1+q^iz).

The sources are precisely the two cut vectors above, including the q^(-2L) factor for the unfilled right sentinel. The pending operator maps z prod_{i=1..x-1}(1+q^iz) to [x] z prod_{i=1..x}(1+q^iz): use D_q(zg)=g(qz)+zD_q g and the consecutive-product identity. Hence

    Y_x=q^(-x) P_(x+1) z prod_{i=1..x}(1+q^iz).

For Z_1 the source is [2](1+qz). For x>=2 the combined new accepted source after factoring P_x prod_{i=2..x}(1+q^iz) is 1+q^x+q^x(1+q)z. The unrestricted transfer of the candidate Z_(x-1)=P_x prod_{i=1..x-1}(1+q^iz) adds q[x-1](1+z) in that factor. Their sum is [x+1](1+qz). Thus

    Z_x=P_(x+1) prod_{i=1..x}(1+q^iz).

At x=m the completed histories have zero slots and contribute Z_m(0)=P_(m+1); pending histories cannot be terminal. This proves Fstar.

## 7. Positive certificates and exact finite equality

The certificate table [shell_positive14.txt](../sims/shell_positive14.txt) gives the 15 macro and 19 normal-form coordinates of every finite survivor and an explicit multiset of nonnegative integer flagged patterns of length <=4. The solver was used only to discover certificates; the theorem uses literal nonnegative integer coefficients and exact equality checks. The independent [certificate verifier](../sims/verify_shell_positive14.py) reconstructs the raw vector from the earlier exact moment normal form, compares the full candidate table to the exhaustive search output if supplied, and checks every literal pattern count on all permutations of orders 4..9. It also checks the fourteen formulas and their reversal-score complements against the q=72 set and the known A17 IDs. There is no assumption of integrality or positivity of the original signed tables.

For all-order equality use the separated deletion lemma: for a signed anchored/open expression of maximum length 4, choose five optional positions 1,3,5,7,9 in a word of length n>=10, retaining 2,4,6,8,10 and all later positions. Any fixed tuple of at most four selected positions depends on at most four optional bits (each selected optional bit or required-deleted bit injects into a selected position, using the following fixed selected position for a required-deleted gap). Thus its fifth mixed difference vanishes. All proper deletions have length at least five and less than n, so induction from n=4..9 proves the equality for all long words. The raw candidate functions themselves are signed length<=3, so the difference is indeed such an expression. Positive padding to length four, via adding the first unselected position until length four, preserves all n>=4 values and kills short occurrences. Exact doubly anchored contiguous patterns encode arbitrary Mahonian short assignments. This proves Theorem B.

## 8. Scope and next obligations

This strengthens the unconditional simultaneous MAK program from the smallest positive macro shell to the exact third-shell distribution classification and nonnegative integral output for every Mahonian narrow correction through macro norm 1/10. The next positive shells and the unrestricted full Q32/Q33 remain open. Larger-shell finite survivors must not be called Mahonian without an all-order law; positive output can nevertheless be certified without that sufficiency. No new original-problem count. Independent review of the analytic slot arguments, the complete enumeration and the certificate table is requested.

## 8. Exact minimum positive lengths

For the 52 positive-shell functions (restricted to n≥4), the minimum length of a nonnegative real expression equals that of a nonnegative integral expression. The exact counts are:

| q | minimum 3 | minimum 4 |
|---:|---:|---:|
|48|10|0|
|72|9|9|
|96|0|2|
|120|5|9|
|144|0|8|
|Total|24|28|

**Proof.** No signed expression of length at most two can represent any F=M+H with H=O(n) uniformly. Only the two unrestricted dashed unanchored pair types can contribute quadratically; evaluating on increasing and decreasing words forces their coefficients to be 0 and 1, respectively. All other terms are O(n). But on the two increasing blocks (k+1,...,2k,1,...,k), M=k whereas inv=k², a contradiction as k→∞. Thus every minimum is at least three. For 24 functions, [certificate table](../sims/minimum3_certificates.txt) provides explicit positive integer length-three formulas. The exact checker verifies them literally at n=4,...,7; the separated-deletion proof in §7 with four marked positions 1,3,5,7 and their fixed successors extends equality to every n≥4. For each of the other 28 functions, the same table gives an integer linear functional ℓ on evaluations on specific permutations from S4 through S7. The verifier checks ℓ(P)≥0 for **every** one of the 116 flagged pattern counts of length one, two or three (all masks and endpoint flags, including fully open cubics and short-only patterns), and ℓ(F)<0. Therefore no real nonnegative combination of these counts equals F. The length-four upper bound follows from §7. This establishes exact minima without relying on a solver's infeasibility status. Run [verify_minimum14.py](../sims/verify_minimum14.py): PASS 52 candidates, 116 pattern types, 5904 permutations, 24 positive triples, 28 exact separators (largest coefficient 1919). The optimization used only to discover the certificates is not part of the proof. The minimum statement concerns long functions, not arbitrary independently prescribed short-order values; padding gives a length-four upper bound for those as before.

