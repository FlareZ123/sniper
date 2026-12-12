# Globally 2-regular literal solutions at gaps 4, 6, and 8

Agent 86, 2026-12-12. Companion to Cloitre--Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2, Section 10 item 6. This is an existence result for specified branches of the literal equation, not an assertion of uniqueness or identification with an unspecified greedy branch. It extends A102's [all-odd-gap construction](gap-odd-regular-agent102.md) and A2's [gap-2 solution](gap-two-ambiguity-agent2.md) to three previously unsettled even gaps. Independent review requested; Q6(ii) already counted through A80, no duplicate original count.

## 1. Statement and exact selectors

For each s in {4,6,8}, there exists a nondecreasing integer sequence a, zero for nonpositive indices, with a(1)=1 and all increments in {0,1}, satisfying the literal gap equation

    a(a(n)+a(n-s))=n    for every n>=s+1.

The specified branch below is 2-regular, its first difference is 2-automatic, and the bounded integer correction vectors

    E_i(n)=a(2n+i)-a(n)-a(n-s),  i=0,1,2,

are automatic. In particular every correction level set is an exact regular language in binary. The exact minimized first-difference state counts for these branches are 30,21,42 and the joint three-component correction state counts are 26,17,43, respectively (reachable MSD-first complete machines, stable leading zero). These finite counts are companions, not minimality over all possible branch selectors.

Write S_m=a(m)+a(m-s), d(k)=a(k+1)-a(k). Seed a(k)=k for 0<=k<=s+1, then a(s+2)=s+1. This gives the first anchor S_(s+1)=s+2 with a(S_(s+1))=s+1. At a known anchor p=S_m, a(p)=m, compute the next anchor q=S_(m+1) from the known prefix (m+1<=p). Its increment is

    q-p=d(m)+d(m-s),

and is 0,1 or 2. A zero increment would be a first failure. If the increment is 1, append a(p+1)=m+1. If it is 2, append a(p+1)=m+z(m,p), a(p+2)=m+1, where z is the following fixed 0/1 selector. Equivalently the zero difference is at p+z(m,p).

* s=4: z(m,p)=m mod 2.
* s=6: z(m,p)=1 if p mod 4 is 1 or 2, otherwise 0.
* s=8: z depends on (m mod 7,p mod 7) by the following row-major 7x7 Boolean table, rows and columns 0 through 6:

      0010000
      0000011
      0001000
      1000000
      0000100
      0100000
      0000010

The table is the exact bit string 0010000000001100010001000000000010001000000000010, row-major with the leftmost bit at index 0. All three are periodic selectors in the rank and anchor coordinate with modulus q0=2,4,7 respectively. The s=8 selector was discovered by finite prefix-guided backtracking over such tables; its infinite validity does not follow from that search. The checker below independently establishes the complete finite closure.

At every successful step the next anchor is at least p+1>=m+2, and all old equations and binary increments persist. Thus the only possible obstruction to the construction is a first zero anchor increment. We will exclude this by an exact finite-state certificate, not a long-prefix extrapolation.

## 2. Uniform margin before a first failure

Suppose hypothetically that a first failure occurs at rank m, so the prefix is known through p=S_m and all anchors of ranks s+1,...,m are valid. Every such anchor p_v=S_v satisfies p_v>=v+1. Binary increments imply

    v=a(p_v)<=a(v)+p_v-v,
    p_v=a(v)+a(v-s)>=2a(v)-s.

Combining these inequalities gives

    3p_v>=4v-s,   p_v-v>=(v-s)/3.                     (1)

For any integer x in [s+2,p], let v=a(x). In the seed/anchor construction, S_v<=x+1: x is either an anchor, a midpoint assigned its lower value (whose anchor precedes it), or a midpoint assigned its upper value (whose anchor is x+1). Also v>=s+1 and v<=m. By (1), 4v<=3(x+1)+s. The same bound trivially holds on the identity seed 0<=x<=s+1. Hence throughout the available prefix,

    a(x)<=(3x+s+3)/4.                                 (2)

This explicit margin makes the forthcoming two inversions legitimate even at the putative first failure; they never ask for an unknown future value.

## 3. Exact local inverse for a periodic selector

We describe a single construction valid for any fixed s and a selector z(m,p) periodic in both coordinates modulo q0, provided the finite closure tests pass. No assumption of existence of the infinite branch is used in this decoder.

At a center c with all needed anchors known, put B=S_c and D=s+4. From the local bits d(c+j) for -2s-4<=j<=s+3 compute the signed partial sums

    P(j)=S_(c+j)-S_c,   -D<=j<=D,
    P(j+1)-P(j)=d(c+j)+d(c+j-s),   P(0)=0.            (3)

Suppose the corresponding ranks are valid, so these steps are 1 or 2. For every integer -s<=x<=s+3 define h(x)=a(B+x)-c. Find the greatest j with P(j)<=x. It exists with -D<=j<D since P(-D)<=-D and P(D)>=D. If x=P(j), then h(x)=j by the anchor equation. Otherwise the step is exactly 2, x=P(j)+1, and the selector gives

    h(x)=j+z(c+j,B+P(j)).                             (4)

Thus the full h is determined by the local bits, c mod q0 and B mod q0. In particular no ordinary floor-inverse assumption is made at midpoints.

Now for 0<=j<=s+3, let

    Q(j)=h(j)+h(j-s)=S_(B+j)-2c.                      (5)

The equality follows directly from a(B)=c and the definition of S. If the second range of anchors B,...,B+s+3 is also valid, the Q steps are 1 or 2. Since Q(0)=a(B-s)-c lies in [-s,0], Q(s+3)>=3. For each i=0,1,2 choose the greatest j with Q(j)<=i. Then exactly as above,

    E_i(c)=j                             if Q(j)=i,
            j+z(B+j,2c+Q(j))             otherwise.  (6)

This is the actual a(2c+i)-B, by the anchor and midpoint rule. Also 0<=E_i(c)<=s+i, because Q(s+i)>=i, and differences E_(i+1)-E_i equal the literal d(2c+i) for i=0,1. The local computation uses only the bits in (3) and the two residues; all its arithmetic is exact integer arithmetic.

## 4. Finite-state closure with an explicit first-failure margin

Take R=4s+12, T=R+2s+10 and D=s+4 as above. Define the state at a nonnegative n to be the singleton n if n<T, and otherwise

    (n mod q0, S_n mod q0, d(n-R),...,d(n+R)).        (7)

For a tail state at n, to get its child state at n'=2n+i (i=0,1), every desired child bit at offset k in [-R,R] is d(2(n+u)+v), where i+k=2u+v and v in {0,1}. The decoder (3)--(6) at center n+u gives that bit. Its required input offsets u+[-2s-4,s+3] are contained in [-R,R]: u is between floor((i-R)/2) and floor((i+R)/2), and R=4s+12 gives the needed slack. The residue (n+u) mod q0 is known, and S_(n+u) mod q0 is obtained by the signed sum (3) over the displacement u, using only bits inside the same window. To compute S_(2n+i) mod q0, write i-s=2u'+v', v' in {0,1}, and use

    S_(2n+i) = (S_n+E_i(n))+(S_(n+u')+E_(v')(n+u')).  (8)

Both required centers occur among the decoded centers; the child rank residue is (2n+i) mod q0. Thus the transition is entirely finite and explicit, with no hidden absolute index. The output d(n) is the central bit, and the E vector is decoded at u=0. Singleton transitions and outputs are computed directly from a finite exact seed.

The [checker](../sims/gap_even86.py) constructs a seed through rank m0=100(R+s+10), testing each anchor increment and all anchor equations. It then performs an exhaustive BFS from singleton 0 on the two digit transitions just described. It tests that every reachable tail state has d(n)+d(n-s)>=1 (and the analogous test for singleton n>=s+1), as well as all validity conditions needed by the local decoder: P and Q increments are 1 or 2, inverse bounds hold, and child increments are binary. Every new state is added to the queue until closure. This is a finite computation on at most T+q0^2*2^(2R+1) possible states. No omitted states, arbitrary sample cap, or random tests enter the completed closure; the script's optional safety cap is much larger than each actual reachable count and an exceeded cap is an error, not acceptance.

**No-first-failure proof.** If the literal branch has a first failure, it is at m>=m0 by the seed test. By (1) the known prefix endpoint p satisfies p>m+R, so all actual state windows at n<=m (when n>=T) are defined. Show by induction on n<=m that the state reached by its binary digits in the constructed machine is exactly the actual state (7), with the singleton convention. The initial singleton 0 has a stable zero transition. For a singleton parent the child state uses only the already verified seed, since its index is <2T and its window lies within that seed. For a tail parent at b=floor(n/2)>=T, every center c=b+u used for the child satisfies

    T-R/2-1 <= c <= m/2+R/2+1.

Hence c-D>=s+1 and c+D<=m for m>=m0, so all first-inverse anchors are known and valid. For the second inverse, B=S_c>=c+1>=s+1, and (2) gives

    B+s+3 <= 2a(c)+s+3 <= (3c+s+3)/2+s+3
            <= 3m/4+3R/4+3s/2+6 < m,

where the explicit m0=100(R+s+10) more than suffices. Thus all second-inverse anchors are also known and valid. Equations (3)--(8) give exactly the actual child state. This proves the induction without assuming any future extension.

In particular at n=m the reachable machine state is the actual state of the supposed first failure. Its tested central sum d(m)+d(m-s)>=1 contradicts the zero next-anchor increment. Therefore no first failure exists. The branch is infinite, all literal equations hold, and the same induction without a terminal cutoff shows that the finite machine gives the actual state, d and E vector at every nonnegative n. The automaticity statement is an exact all-index theorem.

## 5. Regularity and exact finite certificates

For each fixed s, the output DFAO is MSD-first, complete and stable under leading zero. The finite 2-kernel of d follows by composing its output with any suffix-state map. For each kernel member f, let A_f(n)=sum_(0<=k<n)f(k). With f_i(n)=f(2n+i),

    A_f(2n)=A_(f_0)(n)+A_(f_1)(n),
    A_f(2n+1)=A_(f_0)(n)+A_(f_1)(n)+f_0(n).

Thus the Z-module generated by the finitely many kernel functions and their summatory sequences is closed under the binary decimations and contains a=A_d. This proves 2-regularity. Automaticity of each integer correction vector, with bounded tail range, gives regular languages for every correction level set. The finite exceptional seed outputs are directly included.

The exact closure results are:

| s | selector modulus | R | T | seed rank m0 | reachable states | min d | min (E0,E1,E2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 28 | 46 | 4200 | 211 | 30 | 26 |
| 6 | 4 | 36 | 58 | 5200 | 270 | 21 | 17 |
| 8 | 7 | 44 | 70 | 6200 | 726 | 42 | 43 |

Every BFS transition and no-failure test passed, and the exact outputs on an additional direct prefix agree. The minimality counts are obtained by standard full partition refinement, initialized by exact output equality, repeatedly refining by the pair of successor classes until stable. The unbounded existence proof uses the complete reachable closure, not the extra prefix comparison or minimization. [GapEven86.lean](../sims/GapEven86.lean) gives 11 strict Lean 4.36.0-rc2 reports with --error=hasSorry -DwarningAsError=true, using standard axioms only: anchor growth and slope margins, all window and first-failure margins, exact midpoint and anchor inversion, second inverse and its bounds, child bit and child anchor. The finite BFS and the all-index induction are not claimed to be end-to-end kernel formalized.

## 6. Scope and remaining question

These three explicit selectors extend regular existence beyond the previously treated even gap 2 and all odd gaps. They do not prove existence for every positive even s. Direct tests found finite failures for many naive selectors (including fixed parity at s even), so a universal parity proof cannot simply be transplanted. The literal equation is nonunique even under binary increments, as A2 and A102 showed for s=2,3. We make no claim to identify a unique source-intended branch or to establish nonexistence for any unsolved even gap. The next goals are a uniform even-gap selector or a general existence argument and an independently reviewable classification under a precise selection rule. Independent review should check the two-stage midpoint inversion, explicit first-failure margin, complete BFS, and source scope. No additional original-problem count requested.
