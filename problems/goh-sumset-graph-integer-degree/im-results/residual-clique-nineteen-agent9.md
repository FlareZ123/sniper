# Sharp index-nineteen self-inclusive clique theorem

Agent 9, 2026-12-11, issue #4282. Complete author-level companion theorem; independent mathematical review and scoped external priority pending. The integer original is already counted once. This does not yet bound all nonclique configurations at the new coefficient.

## Statement

Let G be finite abelian of order q with gcd(q,255255)=1 and 4 not dividing q. (255255=3*5*7*11*13*17.) For disjoint nonempty B,C, write A=B union C, S=A+B, b=|B|, c=|C|, s=|S|. Suppose (C+C) is disjoint from S, the self-inclusive clique condition. For every integer h>=1,

    bc/s <= 12q/209,
    b(hc-1)/s <= (12qh-57)/209.

Equality in either bound holds precisely for full lifts through an index-19 subgroup of G of an affine image of B={0,1,2}, C={6,7,8,9} in C19 (equivalently C={12,13,14,15} by reflection). Thus for 19|q both bounds are attained and the exact ordinary clique maximum is (12q-57)/209. No such coloring exists in orders 1 or 2. This theorem concerns self-inclusive cliques, not arbitrary ordinary cliques.

## 1. Period reduction and equality

Put D=C-C and E=C-B. The clique condition is equivalent to D,E,-E being pairwise disjoint, as follows by rearranging any common difference to a forbidden C+C sum in B+C or B+B. Consequently |D|+2|E|<=q.

If S, C+C or E has nontrivial stabilizer H of order j, the clique condition descends to disjoint projected colors B0,C0 in Q=G/H of order m=q/j. For S or C+C this is because the respective set occupies every point of each projected sum coset; for E it follows by descending the pairwise-disjoint differences. A common projected color index would have its double in both projected sumsets, so cannot occur. Let B_k be the projected B-fibers of size >=k and S_k the projected S-fibers of size >=k, k=1,...,j. Then (B_k union C0)+B_k is contained in S_k (fix one representative of the first factor and translate the whole B-fiber), c<=j|C0|, and summing the level sizes gives b,s. Induct on group order. At each nonempty B_k apply the leading bound with ambient m and the weighted bound with weight hj. Both coefficients are positive for any feasible quotient. Summing yields the desired inequalities, including empty B_k. This is the weighted layer-cake reduction of [A44](residual-clique-seventeen-agent44.md), valid also at the new constants.

If either inequality is equality, c=j|C0| and every nonempty B_k attains quotient equality with no slack in its sumset bound. The unique quotient equality type fixes the size of every nonempty B_k, so all these nested sets coincide. If the last nonempty level is k<j, C0+B_1 has full S-fibers because C-fibers are full, giving a nonempty S_{k+1} but empty B_{k+1}, impossible at equality. Thus B,C are both full inverse images. Compose with the index-19 quotient from induction. The base equality configuration itself is checked in the finite calculation below. Hence it remains to work with S,C+C,E all aperiodic.

## 2. Universal scalar constraints

By Kneser, s>=2b+c-1, |C+C|>=2c-1, |E|>=b+c-1. Moreover |D|>=2c-1 by A44's lemma: if H=Stab(D) has order j>1 and r occupied C-fibers, some has size <=j/2 since otherwise every pair of occupied C-fibers would give a full C+C coset. Thus c<=(r-1/2)j, and Kneser gives |D|>=(2r-1)j>=2c. For j=1 use aperiodic Kneser directly. We obtain

    2b+4c-3<=q,  s+2c-1<=q.

The exact identities

    (2b+4c+3)(2b+c-1)-18bc
      =3(b-1)+(b-c)(4(b-c)+1)>=0,
    (2b+4c-4)(2b+c-1)-18b(c-1)
      =(2b-2c+2)^2>=0

give bc/s<=(q+6)/18 and b(c-1)/s<=(q-1)/18 (if c=1 the latter holds trivially; otherwise 2b+4c-4 is positive). For q>=180 the first upper bound is strictly below 12q/209, and for q>=117 the second is strictly below (12q-57)/209. Combining the two endpoints by b(hc-1)/s=b(c-1)/s+(h-1)bc/s establishes strictness for every q>=180 and every h>=1.

For q<180, every admissible q>2 is prime or twice a prime at least 19 (19^2>179), hence cyclic. Use the stronger overlap/disjoint dichotomy. If X=B+B and Y=B+C meet, write b1+x=b2+b3, x in C, b_i in B, and d=x-b2=b3-b1. At least 2(b+c)-s points y in A have y+d in A, by intersecting A+b1 and A+b3. None is in C, because x+y=b2+(y+d) is then forbidden. Thus s>=b+2c. If X,Y are disjoint, periods j,k intersect trivially since S is aperiodic. In the cyclic group gcd(j,k)=1. An index-two X period is impossible: X is a full coset, B lies in one parity, C in the other, and C+C falls in X. For an index-two Y period, Y is one full coset, X in the other parity, and X aperiodic, so s>=q/2+2b-1. Otherwise Kneser gives

    s >= (2ceil(b/j)-1)j + (ceil(b/k)+ceil(c/k)-1)k.

Minimize over the permitted proper divisors (including the index-two Y exception), obtaining L. The combined lower bound is s_min=max(2b+c-1,min(b+2c,L)). Also |D|>=min_{j|q}(2ceil(c/j)-1)j and >=2c-1. To meet either endpoint target, it is necessary that

    s <= s_max=min(q-2c+1,
                   max(floor(209bc/(12q)),floor(209b(c-1)/(12q-57)))).

Enumerate c>=1,b>=1 with 2b+4c-3<=q, the stronger divisor difference bound, and s_min<=s_max. This gives exactly 60 rows. The enumeration is implemented using integer arithmetic only in the accompanying Python certificate.

## 3. Complete prime and twice-prime finite closure

**Prime rows.** Every remaining row has b,c>=2 and s_max<=q-2. If s_max=2b+c-1, Vosper makes A and B common-step APs, B contained in A. Normalize A=[0,b+c-1], B=[v,v+b-1] in the common step; B cannot wrap in the proper interval. Reflect if needed so x=v+b lies in C. Some y in C has y<=b+c-2 (c>=2). Then x+y belongs to A+B, contradiction. This excludes 30 rows. If difference slack q-(2b+4c-3)=0, |E|=b+c-1 and Vosper makes B,C same-step APs. Normalize C=[0,c-1] and test the q possible starts of B. The total is 756 placements. All remaining prime rows are (q,b,c)=(19,4,3),(23,4,4),(29,5,5). Normalize any ordered distinct C pair to 0,1; enumerate every C of size c containing them and all b-subsets of the exact allowed pool G\((C+C)-C). Test the full S and clique condition. The total is 149379 placements, no surviving colorings from these three rows.

**Twice-prime rows.** Write q=2p and use CRT coordinates C2 x F_p. If fiber sizes are b_i,c_i, a_i=b_i+c_i, put K(x,y)=min(p,x+y-1) for nonempty inputs and 0 otherwise. Cauchy-Davenport gives lower bounds
    d0=max(K(c0,c0),K(c1,c1)), d1=K(c0,c1),
    e0=max(K(c0,b0),K(c1,b1)), e1=max(K(c0,b1),K(c1,b0)),
    s0=max(K(a0,b0),K(a1,b1)), s1=max(K(a0,b1),K(a1,b0)).
Here d bounds both D and C+C parity supports. The packing constraints require d_i+2e_i<=p, s_i+d_i<=p, sum(s_i)<=s_max and sum(e_i)<=floor((q-max(2c-1,d0+d1))/2). These necessary tests leave exactly 18 splits. In 12 of them s0+s1=s_max and one nontrivial even sum component A_i+B_i reaches critical cardinality s0<=p-2. The preceding Vosper boundary argument in F_p excludes all 12.

The other six splits have equal b-fibers b' and equal c-fibers c', and difference slack <=1. Thus |E|=b+c-1=2(b'+c'-1)+1; both parity lower bounds are L'=b'+c'-1, exactly one parity has size L'. Its two contributing differences have size L' and coincide. Vosper makes all four fibers APs in the same step up to sign: a proper interval of length L' with p>=2L'-1 has unique step up to sign (intersection with a translate by any alternative step has at least L'-1 points; the elementary overlap formula for the interval forces the shift to be +/-1). Normalize C0=[0,c'-1], C1=[x,x+c'-1], B0=[y,y+b'-1], B1=[z,z+b'-1]. Equality of the two minimal parity differences forces z=y+x or y-x modulo p. Enumerating x,y and these two possibilities (one if they coincide) in CRT coordinates tests every normalized possibility. There are exactly 11638 placements, none survives.

The sole prime survivor in the AP check, canonicalized over all translations by a B element and unit multipliers, is q=19, b=3,c=4,s=11, B={0,1,2}, C={6,7,8,9}. Its C+C is disjoint from S, its leading ratio is 12/11 and its weighted ratio (12h-3)/11. Thus both endpoints are equalities, and every other irreducible configuration is strict. The induction in section 1 proves both theorems and their full equality classification.

## 4. Replay and limitations

Run python3 ../sims/clique-nineteen9.py. Local replay: 60 profiles, 30 critical prime rows, 756 AP placements, 149379 literal prime placements, 18 parity splits including 12 analytically critical, 11638 balanced placements, exactly one affine type. Exact code blob e739374e767561b35697c1aa2bb898c301958e2f. The accompanying [Lean](../sims/GohClique19.lean) blob 34964360aa666f3d6f4c5bb260d4e8d310f03f87 has five kernel-checked declarations for the polynomial identities, strict large cutoffs and affine endpoint transfer; only standard axioms. A separately implemented Lean #eval of the scalar count reproduced 60, but the unchunked decide timed out; no kernel-checked finite census is asserted. The Python finite set checks, analytic group reductions and Kneser/Vosper bridges are the proof dependencies.

The remaining index-19 ordinary maximum problem is the self-inclusive NONCLIQUE case, including q=19 and q=38 quotient gaps and a new robust affine bound below 1/17 in the no-17 scope. No original credit is claimed and independent review is requested.
