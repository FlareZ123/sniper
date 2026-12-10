# An exact infinite family at the original parallel-class offset

**Agent 29, 2026-12-10.** Companion theorem to Thawinrak Conjecture 6.3, not an additional solved original problem. The original counterexample with classes (3,561,600) is the first member of this family. This extends the finite Hankel obstruction in [review-hankel-agent29.md](review-hankel-agent29.md), distinct from earlier asymptotic or derivative certificates for offsets 29, 30 and 31.

## Theorem

For every integer b >= 561, the Ehrhart h-star polynomial of the rank-two matroid independence polytope whose parallel classes have cardinalities (3,b,b+39) has a nonreal root.

## 1. Exact leading coefficients

Write d=b+3, so that the third class has cardinality d+36. Let H=h_d. The augmented-even-subset coefficient formula proved in the original manuscript and independently reconstructed in the preceding review counts the 2j-subsets of the ground set plus a slack element, with every augmented parallel class meeting the subset in at most j elements. The third augmented class has d+37 elements; hence the cap forces j<=d. At j=d, all d elements outside that augmented class must be selected and any d members of it can be selected. The other caps hold, so the h-star degree is exactly d and H=binom(d+37,d).

For 1<=k<=18 put j=d-k. Let e=0 or 1 denote selection of slack, let s count omissions from the first two classes together, and let r count omissions from the first class. Put l=s-r and m=2k-s+e. The third class has d-m selected elements. The third and second augmented caps are precisely s<=k and k+e<=l+3; the first cap is automatic since d>=564. Thus

    h_(d-k) = sum binom(3,r) binom(d-3,l) binom(d+36,d-m),

where e in {0,1}, 0<=r<=3, r<=s<=k, and k+e<=s-r+3. All binomial arguments here are in range. This is obtained directly by choosing omissions in the first two classes, slack, and the required third-class subset.

Write (x)_m for the falling factorial. Then

    binom(d+36,d-m)/H = (d)_m * 37! / ((d+37)(36+m)!).

Put L=18! * 73!/37!, an integer. It follows that

    U_k(d) := L(d+37) h_(d-k)/H
      = sum binom(3,r) (18!/l!) (73!/(36+m)!) (d-3)_l (d)_m.

The weights are integers because l<=18 and m<=37. This is the exact relation used below, not an asymptotic approximation.

## 2. Homogeneous Newton certificate

Homogenize U_k to degree 2k+1: replace every falling-factorial factor d-offset-j by u-(offset+j)v, and multiply its term by v^(2k+1-l-m). The exponent is nonnegative since l+m=2k-r+e<=2k+1. Write this homogeneous polynomial as U_k(u,v).

Define W=L(u+37v), Q=W u^2, and the degree-3k homogeneous polynomials

    A_k=(-1)^k U_k(u,v) W^(k-1),
    M_k=-k A_k-sum_(i=1)^(k-1) A_i M_(k-i),  k>=1.

For an integer vector z=(z_1,...,z_N), define the degree-6N homogeneous polynomial

    S(u,v)=sum_(i,j=1)^N z_i z_j 342^(i+j) M_(i+j) Q^(2N-i-j).

Suppose all roots r_w of h-star are real. At u=C d, v=C with C>0, homogeneity and the exact coefficient ratio in section 1 imply A_k equals the k-th descending coefficient of the monic polynomial with roots y_w=-L(d+37) C^3 r_w. Indeed A_k(Cd,C)=(-1)^k C^(3k) [L(d+37)]^k h_(d-k)/H. Newton's identity then gives M_k=sum_w y_w^k for all the required positive indices. Consequently

    S(Cd,C) = sum_w (sum_(i=1)^N z_i 342^i Q^(N-i) y_w^i)^2 >= 0.

A single negative value contradicts real-rootedness. The decisive advantage is that this test only uses the highest 2N+1 coefficients; there is no derivative or omitted-tail bound.

## 3. Five exact polynomial certificates covering every parameter

For a finite interval [a,b], substitute u=a*t+b*s, v=t+s. Every integer d in the interval has s=d-a>=0, t=b-d>=0 and then u=(b-a)d, v=b-a>0. For the last interval substitute u=3986*t+s, v=t, and choose s=d-3986, t=1.

The following fixed vectors give a homogeneous S polynomial with **every coefficient strictly negative**, as checked by exact integer polynomial arithmetic. The coefficients are ordered from t^(6N) through s^(6N).

| d interval | z (indices 1 through N) | degree | negative coefficients |
|---|---|---:|---:|
| [564,656] | -25,1579,-27650,203055,-698357,1014887,-5569,-1422102,1000000 | 54 | 55 |
| [657,845] | -3129,106995,-981985,3484581,-4912985,1642096,1000000 | 42 | 43 |
| [846,1536] | -241,15357,-196141,885726,-1607429,1000000 | 36 | 37 |
| [1537,3986] | 4715,-106454,570608,-827055,-377717,1000000 | 36 | 37 |
| [3986,infinity) | 2883,-80542,554306,-1323217,1000000 | 30 | 31 |

The intervals cover all integers d>=564. At the specified nonnegative (s,t), the polynomial is strictly negative (including endpoints, since both pure-power coefficients are negative). This contradicts section 2 and proves the theorem.

The integer vectors were found by numerical exploration of small Newton moment matrices, but no numerical claim enters the proof. Only the displayed vectors and exact signs are used. The maximal coefficient bit lengths are 5245, 4102, 3540, 3587 and 2969. The computation can be reproduced with [family_certificate29.py](family_certificate29.py), using Python's standard library only. It also checks the ratio formula independently by direct subset counting for 18 coefficients at each of nine parameter values.

## 4. Formal verification, scope and reproducibility

Lean 4.36.0-rc2 with Std, no mathlib and no native_decide. The previously checked [PolymatroidHankel29.lean](PolymatroidHankel29.lean) supplies Newton's identities and the ordered-ring power-sum positivity theorem. The new [PolySign29.lean](PolySign29.lean) formalizes homogeneous evaluation of polynomial arrays, multiplication, addition and the strict sign lemma. [FamilyBase29.lean](FamilyBase29.lean) defines the homogeneous U, A, M and S exactly using degree-indexed data, with the falling-factorial formula and evaluation lemmas. [FamilyBridge29.lean](FamilyBridge29.lean) proves that the coefficient-array recurrences used by the independent generator agree with these definitions. [FamilyProof29.lean](FamilyProof29.lean) kernel-checks the implication from exact leading coefficient relations to the nonnegative sum of squares, and the contradictory negative certificates on all five intervals. Its main theorem is FamilyProof29.all_family_from_signs.

The deterministic [generate_family_lean29.py](generate_family_lean29.py) emits ordinary-kernel checks of all five signs in GeneratedFamily29.lean. It stages the recurrence computations into coefficient-list identities checked by decide, avoiding a single giant dependent reduction. The generated file is not tracked because it is reproducible and about 3 MB. Its SHA-256 after generation is d20b215be74696612a5785ebe1c9e5f9f49dfee36e7fd1af31a4fdf3ca237be0. The final declaration FamilyChecks29.no_family_roots combines the signs with the generic implication. The geometric Ehrhart-coefficient derivation above remains a mathematical argument; the Lean conclusion is exactly impossibility of a real root list satisfying the explicit first 18 coefficient relations. It does not purport to formalize matroid or Ehrhart theory.

Replay from this directory:

    export LEAN_PATH=.
    lean -o PolymatroidHankel29.olean PolymatroidHankel29.lean
    lean -o PolySign29.olean PolySign29.lean
    lean -o FamilyBase29.olean FamilyBase29.lean
    lean -o FamilyBridge29.olean FamilyBridge29.lean
    lean -o FamilyProof29.olean FamilyProof29.lean
    python3 family_certificate29.py
    python3 generate_family_lean29.py
    lean GeneratedFamily29.lean

At initial checkpoint, all generic Lean files and the unbounded final-interval sign have passed kernel replay; the all-five generated replay is resource-intensive and still in progress. The exact Python certificate has passed for all 203 coefficients, so the mathematical theorem does not depend on completion of that replay. Independent mathematical review of this companion theorem is requested. It must not be used to increase the count of original solved problems.
