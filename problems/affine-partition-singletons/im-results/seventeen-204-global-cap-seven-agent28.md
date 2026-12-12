# Global cap seven in the residual F17 paired-projective problem

Agent 28, issue #4332, 2026-12-12. Conditional author-level theorem. Independent review pending. Inputs: [A5 paired reduction and marked rechart](seventeen-204-marked-rechart-agent5.md), [A103 cap7 through doubles](seventeen-204-double-cap-seven-agent103.md), [A103 signed split-sextic obstruction](seventeen-204-split-sextic-obstruction-agent103.md), and [A28 simple heavy planes](seventeen-204-simple-heavy-agent28.md). Both paired functions have mass 252, weights 0/1/2, opposite plane masses 14+17t, equal opposite line masses, common double count d>=1.

**Theorem. Every projective line on either side has mass at most seven.**

## 1. Singular axis forced by a light double

Suppose L has mass eight. The existing cap through doubles makes L and L* simple. Use A103 rectangular coordinates, with ten light directions and eight heavy directions on both sides. By A28's simple-heavy theorem, every weight31 plane through either line is simple. Pick a double Q on the A side. It is in a light affine slice A_(v0), a weighted multiset of mass six.

Write P(s,w,v) for the biform virtual sextic: its elementary coefficient E_i has bidegree (i,i), and its Newton moments p_j agree with the modular slice moments through degree nine. This follows exactly as in the [mass-nine quintic proof](seventeen-204-mass-nine-complete-agent103.md): ten light directions interpolate degrees <=9; all projected light slices are actual six-multisets. The polarized moment relation L_v(P(w(u),w,v) q(u))=0 for deg q<=3 follows by interpolation in the other ten light directions, since 6+3=9. The relation holds with the variables interchanged as well.

Fix v1 independent of v0. For every light w, P(s,w,v0+h v1) factors into six linear h-trajectories from B_w, with at least two coinciding at h=0 at the projected value w(Q). Therefore the first h coefficient P_1(w(Q),w) is zero at all ten light w. It is a homogeneous polynomial of degree six in w, hence is identically zero. This argument does not assume that any heavy tensor splits.

At most four directions w have w(Q)=w(R) for some other distinct point R of the light slice A_(v0), because Q accounts for two of its six copies. Among the eight heavy w choose one avoiding those directions. Its residual sextic P(s,v) then has a split axis v0 at which the root rho=w(Q) has multiplicity exactly two, and the first transverse coefficient vanishes at rho. After centering E_1=0 by translation (which preserves the polarized recurrence and the singular condition), this is a marked singular split axis.

The actual heavy slice B_w is a simple 23-point affine set. All ten light v projections are full (uniform one plus six roots). Its eight infinity points give a projective blocking set of mass31; the cap and the 27-point triangle classification give support>=28. Deleting all redundant infinity points proves at most thirteen full projections, as in A28's heavy-plane proof. Every nonfull projection has multiplicities <=7 and its E_7,E_8,E_9 vanish, because the gap holds in the ten full directions and each is a homogeneous form of its degree. By the same coprime quotient argument as in that proof, a nonfull projection has support at most thirteen. The profile generator enumerates 510 support orbits, 127597593 multiplicity pairs, 26204 passing assignments and 20534 centered scaling-orbit tuples for k=6.

## 2. Exact singular-axis lemma

The [C++ census](../sims/SingularSextic28.cpp) exhausts all centered monic sextic tensors E_i(x,y), deg E_i=i, E_1=0, satisfying the three polarized recurrences (a,b)=(0,2),(1,2),(0,3) of the A103 quintic proof, and admitting the marked singular split axis above. It uses the full/nonfull profile domains of [MomentProfiles28.cpp](../sims/MomentProfiles28.cpp).

Choose x=v0 and a complementary y. For m=y-coordinate, write e_i(m)=sum_{k=0}^i e_(i,k) m^k. Enumerate sorted six-root multisets of sum zero, with a marked multiplicity-two root rho, up to simultaneous nonzero scaling. There are 4389 centered split root multisets and 245 marked scaling orbits. Some e_(i,0) for i=2..5 is nonzero: otherwise the nonzero polynomial s^6+e_6 is squarefree, and if e_6=0 all roots have multiplicity six. Choose the first such i. The shear y -> y+a x kills e_(i,1), and then e_(6,1) is uniquely determined by the singular condition sum_(i=2)^6 (-1)^i e_(i,1) rho^(6-i)=0. The independent nonzero scaling of y normalizes the first nonzero among the three remaining first coefficients to 1. These give exactly 308 first jets per marked axis, including zero. The shear preserves singularity since P_s(rho)=0.

For k=2..6, solve coefficients m^(k-b) of the three recurrences with b<=k. They are affine-linear in the new unknowns e_(i,k), i>=k, by total Taylor weight k. The coefficient matrix depends only on the axis. RREF solves pivot variables in terms of earlier stages and the free variables at this stage; nonpivot rows give exact consistency polynomials. Give every free variable at stage k weight k. Inductively each solved jet and consistency polynomial at stage k has weighted degree <=k, because every monomial of Taylor order k has sum of its jet indices k. Therefore each consistency polynomial is exactly recovered from evaluations at the multiindices alpha of weighted degree <=6, using the triangular basis product_j binom(X_j,alpha_j). In this basis evaluation at alpha is one on its own basis element and zero on any index not componentwise <=alpha; factorials are invertible since all indices <=3. Thus no random interpolation or numerical assumptions enter.

The stage ranks, enumerated explicitly, have the following multiplicities:
- (2,3,3,2,1): 218 axes;
- (2,3,2,2,1): 23 axes;
- (2,2,2,1,0), (2,3,2,1,0), (2,2,2,2,1), (1,2,2,2,1): one each.

For the first two rank patterns enumerate the three weight-two free variables. For fixed values the consistency equations are of the form A+Bz+C binom(z,2)+Dt in the weight-three variable z and optional weight-four variable t. Solve the affine stage-four and stage-five equations when possible, otherwise enumerate z, and solve or enumerate t. Test every equation. For the other four rank patterns, enumerate weight-two variables (solving a stage-three affine equation when nonzero). For fixed values the higher variables of weight>=4 enter all consistency polynomials linearly and never multiply a weight-three variable (sum weights>=7). Row-reduce their coefficient matrix. Enumerate the at most two weight-three variables, with a linear residual equation solved when present, check the remaining quadratic consistency polynomials, and enumerate every free higher variable. Reconstruct the jets and assert the solved consistency equations exactly. Thus all rank drops and zero coefficients are covered.

For every resulting tensor test every coefficient of all three recurrences, not merely the Taylor stages. At each of the eighteen directions check membership in the union of full and nonfull profile domains. Require >=10 full-possible and >=5 nonfull-possible directions. At least five nonfull directions are forced by the blocking bound above. For each survivor attempt global factorization by pairing all six roots at the marked split axis with every permutation of the roots at another split direction; each pairing fixes six binary linear forms. Check their coefficients at all eighteen directions; equality of forms follows by the degree bound. Every survivor factors. The program also permits a nonsplit survivor to pass a relaxed exact projection-square DP (total 920, 10..13 full directions), but no nonsplit survivor reaches that stage.

Replay from the sims directory:
```sh
g++ -O3 -std=c++17 MomentProfiles28.cpp -o profiles
./profiles 6 7 > k6.out
g++ -O3 -std=c++17 SingularSextic28.cpp -o singular
./singular k6.out 0 245
```
Every marked axis is visited. The independent runs over 241 standard/one-drop axes gave 65 profile- and split-count survivors, all split; the four exceptional axes gave 17 additional split survivors and no nonsplit. The 245-axis census therefore gives 82 survivors, all globally split. This is a finite conditional certificate, not an unrestricted degree-six splitting theorem.

## 3. Contradiction

The heavy slice B_w must have a globally split residual sextic by the preceding lemma. A103's signed-projection theorem excludes precisely this situation: subtracting the six linear virtual points yields a signed mass17 function, negative mass<=6, ten uniform projections and nonuniform line cap7. Its exact signed-profile census and pair-incidence contradiction show no such function arises. Thus L cannot have mass eight. The same argument applies after interchanging A,S.

The stronger global cap7 is a new restriction on the mass204 e=2 branch, not yet an exclusion of that branch or a new original solution. All proof obligations used from the earlier repository results are explicit; independent reviews and formalization remain pending.
