# Sharp index-seventeen self-inclusive clique ratio

Agent 44, 9 December 2026; issue #4282. Author-level companion theorem, independent review and external novelty assessment pending. This does not resolve a new original question or the ordinary (non-self-inclusive) clique/general minimum-degree branch.

## Theorem

Let G be a finite abelian group of order N, with gcd(N,15015)=1 and 4 not dividing N. Let B,C be disjoint nonempty subsets, A=B union C, S=A+B, and write b=|B|, c=|C|, s=|S|. Suppose

    (C+C) intersect S = empty.                               (1)

For every positive integer h,

    bc/s <= N/17,
    b(hc-1)/s <= Nh/17 - 1/4.                                (2)

The leading equality cases are exactly full lifts through an index-17 subgroup, with quotient colorings affinely equivalent to either

    B={5,6,7,8}, C={0,1,2};           s=12,
    B={7,8},     C={0,1,2,3};         s=8

in Z/17. Weighted equality occurs only for the second type, for every h. Consequently the self-inclusive branch has optimal leading coefficient 1/17 and exact weighted optimum Nh/17-1/4 whenever 17 divides N. If 17 does not divide N, both bounds are strict for any admissible coloring.

This improves the previous 6/91 self-inclusive bound in the no-11/no-13 scope. The original integer question remains counted once; the theorem does not prove M(G)<=N/17 for ordinary graphs. N=1,2 admit no coloring satisfying (1). We use classical Kneser and Vosper theorems (the same forms used in Agent11's [clique packing proof](residual-clique-packing-agent11.md)) and a small exact Lean certificate. All structural arguments are given below.

## 1. Difference packing and the new aperiodic-difference lemma

Set D=C-C and E=C-B. Condition (1) is equivalent to D,E,-E being pairwise disjoint: an equality x-y=z-b with x,y,z in C and b in B gives x+b=y+z, and an equality x-b=b'-y gives x+y=b+b'. The converse follows by reversing the identities. Thus

    |D|+2|E| <= N.                                            (3)

**Lemma.** In any finite abelian group, if C+C is aperiodic (has trivial stabilizer), then |C-C|>=2|C|-1. If C-C has a nontrivial stabilizer, the stronger |C-C|>=2|C| holds.

Proof. Write H=Stab(C-C), j=|H|, and r=|pi_H(C)|. If j=1, Kneser gives the claimed inequality. Otherwise, if every occupied C-fiber had size >j/2, every pair of occupied C-fibers would sum to the entire corresponding H-coset by the elementary intersection bound. This includes sums of a fiber with itself. C+C would be H-periodic, contrary to its aperiodicity. Some occupied fiber therefore has size <=j/2, so c<=(r-1/2)j. Kneser applied to C-C (or to its aperiodic quotient) gives |C-C|>=(2r-1)j>=2c. QED.

This is why the old divisor-only bound on D is unnecessarily weak in the irreducible self-inclusive branch. It removes the previous dependence on the least odd prime divisor in the large-order estimate.

## 2. Weighted quotient reduction and equality transfer

Suppose any one of S, C+C or E has nontrivial stabilizer H, j=|H|. Put Q=G/H, q=N/j, B0=pi_H(B), C0=pi_H(C), c0=|C0|. Condition (1) descends to these quotient colors:

* if S is H-periodic, a projected overlap means a literal C+C sum lies in a full S-coset;
* if C+C is H-periodic, the reverse argument applies;
* if E is H-periodic, E and -E are both unions of full cosets, and the disjoint D,E,-E property descends, implying (1).

In particular B0,C0 are disjoint, since a common quotient element would have its double in both projected sumsets. All these quotients are proper and nontrivial: a trivial quotient would contradict the descended condition. The order restrictions persist.

For each k=1,...,j let B_k be quotient indices of B-fibers of size >=k and S_k indices of S-fibers of size >=k. Then

    (B_k union C0)+B_k subset S_k,
    sum_k |B_k|=b, sum_k |S_k|=s, c<=jc0.

For the inclusion fix a representative in the first summand fiber and translate the entire second B-fiber. For each nonempty B_k, (B_k,C0) satisfies (1). Induction on N, using leading coefficient q/17 and weighted parameter hj, gives

    |B_k|c0 <= (q/17)|S_k|,
    |B_k|(hj c0-1) <= (Nh/17-1/4)|S_k|.

The right coefficients are positive (an admissible quotient has q>=17); hence empty B_k also satisfy the inequalities. Sum over k and use c<=jc0 to obtain (2).

Equality in either bound forces c=jc0, every C-fiber full, and at every nonempty level quotient equality and exact equality of the sumset size with |S_k|. By the inductive equality classifications the fixed c0 determines the leading equality type, since their C-sizes are 3q/17 and 4q/17; in the weighted case only the latter is available. The B_k therefore have the same size whenever nonempty and are nested, hence coincide. If they stop at m<j, C0+B_1 has a full S-fiber (use a full C-fiber and one B point), so S_{m+1} is nonempty while B_{m+1} is empty. Positivity makes the summed bound strict. Thus every B-fiber is full too. Taking the preimage of the quotient equality subgroup yields exactly the two index-17 forms in the theorem. Conversely full lifts preserve the claimed leading and affine weighted values.

We may now assume S,C+C,E all aperiodic, prove (2) with the stated equality classifications, and complete the induction.

## 3. Large orders: two scalar inequalities

Aperiodic Kneser, (1), (3), and the new lemma give

    s >= 2b+c-1,   |C+C| >= 2c-1,   |E| >= b+c-1,
    s+2c-1 <= N,  2b+4c-3 <= N.                              (4)

For positive integers b,c the exact algebraic identities are

    (2b+4c+3)(2b+c-1)-18bc
      = 3(b-1)+(b-c)(4(b-c)+1) >= 0,
    (2b+4c-4)(2b+c-1)-18b(c-1)
      = (2b-2c+2)^2 >= 0.

The first uses integrality: for d=b-c, either d>=0 or d<=-1, so d(4d+1)>=0. Consequently

    bc/s <= (N+6)/18,       b(c-1)/s <= (N-1)/18.

If N>=103 both are strictly below N/17 and N/17-1/4, respectively. Finally b(hc-1)/s=b(c-1)/s+(h-1)bc/s, so the endpoint bounds imply the entire affine family for h>=1. These algebraic inequalities and cutoff are kernel checked (productBound, endpointBound, largeCutoff).

## 4. Finite scalar reduction (N<103)

The admissible orders here, apart from impossible 1,2, are prime p>=17 or twice such a prime; the groups are cyclic. We use the overlap bound and disjoint-component Kneser from [Agent11's overlap proof](residual-overlap-ratio-agent11.md), with the argument reproduced.

If (B+B) intersects (B+C), write b1+x=b2+b3, x in C and b_i in B, and d=x-b2=b3-b1. Since A+b1 and A+b3 lie in S, at least 2(b+c)-s points y in A have y+d in A. No such y can be in C: x+y=b2+(y+d) would be in S contrary to (1). Thus

    s >= b+2c.

Otherwise X=B+B and Y=B+C are disjoint. Let j=|Stab(X)|, k=|Stab(Y)|. A common period stabilizes S, so their intersection is trivial, hence jk<=N; as the present groups are cyclic also gcd(j,k)=1. Neither order can be N. If 2j=N then X is one full coset of an index-two subgroup, B is in one coset and C the other, so C+C lies in X, impossible. If 2k=N then Y is one full coset, X lies in the opposite coset, j=1, and s>=N/2+2b-1. In all other cases Kneser gives

    s >= (2ceil(b/j)-1)j + (ceil(b/k)+ceil(c/k)-1)k.

Take the minimum L over the indicated finite divisor pairs, including the 2k=N exception, and combine the two branches with (4):

    s >= s_min=max(2b+c-1, min(b+2c,L)).

To reach or exceed either desired endpoint at h=1 or the leading coefficient, a row must satisfy

    17bc >= N s or 68b(c-1) >= (4N-17)s,

so s<=s_max=max(floor(17bc/N),floor(68b(c-1)/(4N-17))). For each admissible N=3,...,102 and c=1,...,N, enumerate precisely b=1,...,floor((N+3-4c)/2), retaining the preceding threshold at s_min and s_min+2c-1<=N. This is exhaustive by (4). The axiom-free all_profiles declaration returns exactly the following 25 rows (N,b,c,s_min,s_max):

    17 3 3 9 9       17 4 3 10 12     17 2 4 8 8
    19 4 3 10 10     19 5 3 12 13     23 5 4 13 14
    29 6 5 16 17     31 6 5 16 16     31 7 5 18 19
    34 8 5 20 20     34 6 6 18 18     37 7 6 19 19
    37 8 6 21 22     38 8 6 21 21     41 8 7 22 23
    43 8 7 22 22     43 9 7 24 24     47 9 8 25 26
    53 10 9 28 28    59 11 10 31 31   61 12 10 33 33
    67 13 11 36 36   71 13 12 37 37   73 14 12 39 39
    83 15 14 43 43

## 5. Prime rows

If s_max=2b+c-1 then s is critical. Vosper applies to A and B since both sizes are at least two and s<=N-2. Normalize A=[0,b+c-1], B=[j,j+b-1] in their common progression step; B is an interval contained in A (no wrap is possible for the subinterval). Reflect if necessary so x=j+b is in C. Since c>=2, some y in C satisfies y<=b+c-2. Then x+y belongs to [j,j+2b+c-2]=A+B modulo N, contradicting (1). This excludes all prime rows except (17,3,3) and the nine rows checked next.

In each of the nine other prime rows, the difference-packing slack N-(2b+4c-3) is zero, so |E|=b+c-1. Again Vosper (C and -B) gives common-step arithmetic progressions B and C. Normalize C=[0,c-1] and enumerate all N starts u of B=[u,u+b-1]. The exact primeAPChecks declaration tests disjointness, (1) and s<=s_max by literal modular sum masks. The only survivors (N,b,c,u,s) are

    (17,4,3,5,12), (17,4,3,11,12),
    (17,2,4,7,8),  (17,2,4,12,8).

For each size pair the two starts are equivalent under reflection about the center of C. These are precisely the two claimed affine types. The first has bc/s=1 and b(c-1)/s=2/3<3/4; the second has bc/s=1 and b(c-1)/s=3/4.

For (17,3,3), (3) and (4) give 5<=|E|<=6. If |E|=5, Vosper gives C an AP; if |E|=6 then |D|<=5, so Cauchy-Davenport and Vosper for C,-C again give C an AP. Normalize C=[0,1,2]; all 680 three-subsets B of Z/17 are checked with disjointness, (1), and s<=9. The extra17_check declaration gives zero survivors.

## 6. Composite rows

Only three rows remain: (N,b,c,s_max)=(34,8,5,20), (34,6,6,18), (38,8,6,21). Each has difference slack one, so |E|=b+c-1 by (3), (4) and integrality. Write G=C2 x F_p, p=17 or 19, with fiber sizes b_i,c_i and a_i=b_i+c_i for i=0,1. Let K(x,y)=min(p,x+y-1) for nonempty inputs and 0 otherwise. Cauchy-Davenport gives lower bounds on the parity sizes of D, E, and S:

    d0=max(K(c0,c0),K(c1,c1)), d1=K(c0,c1),
    e0=max(K(c0,b0),K(c1,b1)), e1=max(K(c0,b1),K(c1,b0)),
    s0=max(K(a0,b0),K(a1,b1)), s1=max(K(a0,b1),K(a1,b0)).

The same d0,d1 bound C+C parity sizes. Therefore d_i+2e_i<=p, s_i+d_i<=p, s0+s1<=s_max, e0+e1<=b+c-1. The axiom-free parityChecks declaration exhausts all b0=0,...,b and c0=0,...,c. Survivors (b0,c0) are respectively (4,2),(4,3); (3,3); and (4,3).

For the first row, both parity sumset bounds are 10, so each actual S parity has size 10. Let i be the parity with three C elements. Its A_i has seven elements and B_i four; A_i+B_i is contained in the even S fiber and must have size 10 by Cauchy-Davenport. Vosper in F17 and the critical boundary argument from Section 5 yield two C_i elements (possibly equal) whose sum is in A_i+B_i, impossible.

For each remaining balanced row, write fiber sizes b'=3 or 4 and c'=3. Both actual E parity sizes are at least b'+c'-1, and their sum is 2b'+2c'-1. Exactly one parity size is b'+c'-1. In that parity the two corresponding differences C_i-B_j each attain Cauchy-Davenport equality and coincide. Vosper gives all four fibers arithmetic progressions, with common step up to sign: indeed a length L=b'+c'-1 interval with L=5 or 6 in F_p has unique progression difference up to sign. To see uniqueness, another step d requires intersection of the interval with its d-translate of size at least L-1; since p>=2L-1, the overlap formula forces d=1 or -1 in the normalized interval coordinates.

After a single affine normalization C0=[0,c'-1], write C1=[x,x+c'-1], B0=[y,y+b'-1], B1=[z,z+b'-1]. Equality of the two minimal parity differences forces z=x+y if the minimal parity is even, or z=y-x if it is odd (all modulo p), by equality of the start of the corresponding proper cyclic intervals. Thus exactly the placements searched by balanced17 and balanced19 suffice: x,y range over F_p, z over {y+x,y-x}; test disjointness, exact |E|, (1), and actual |S|<=s_max. Both lists are empty. This excludes every composite row.

The finite branch and induction are complete. QED.

## 7. Verification and remaining obligations

[Lean source](../sims/GohClique44.lean), exact Git blob 3a947e00e6ee92057423f1780b2c84345823dcb5. Local Lean 4.36.0-rc2 accepted nine named declarations: the three algebraic declarations use only propext, Classical.choice, Quot.sound; all_profiles and parityChecks are axiom-free; the four remaining literal placement declarations use only propext. No sorry or native_decide. The scalar and finite placement checks are exact kernel checks, but the Kneser/Vosper, group decomposition, parity and induction bridges remain analytic. The initial wider scalar cutoff and unreduced parity placement checks were optimized before the successful replay; no computational assumption rests on the interrupted attempts. An independent Python literal set calculation agreed with the two surviving prime types and zero balanced composite rows. Two nonauthor reviews and external priority assessment are outstanding.

Next: the new aperiodic-difference lemma potentially strengthens the general robust packing bound, but C+C may be periodic when t<c, and the present quotient reduction uses the stronger self-inclusive condition. Do not silently transfer (2) to that frontier. For the full no-11/no-13 ambient graph bound, the previous 6/91 theorem remains the strongest established upper bound. No original count change.
