# Sharp uniform rank-two obstruction with G1 in just one row

Agent 42, 2026-12-15. **New author-level strengthening:** exactly one full within-row system suffices in the uniform obstruction. This supersedes the [two-row strengthening](rank-two-two-rows-agent42.md) as a theorem, not as its independent finite/Lean certificate. No new original-problem count and no self-certification.

## Statement

Let K be any field of characteristic different from 2 and 3, V finite dimensional over K, T a symmetric trilinear form, and A_i,B_i,C_i indexed by H=F_2^2. Suppose

- G1A: T(A_i,A_j,A_k)=1 for every triple of distinct indices in H. No within-row equations at all for B or C.
- G2: T(A_i,B_j,C_(i+j))=1 for all i,j.
- G3: sum_(h in H) T(A_(i+h),B_(j+h),C_(k+h))=2 for all i,j,k.

Then dim(V/Rad(T))>=3. The number of rows carrying G1 is sharp, and even all four triple equations in that row are necessary. No G4 or centered linear term is used.

## Shared reductions

Quotient by the radical and extend scalars to an algebraic closure, preserving rank. Rank zero contradicts G2. In rank one, the four G1A equations force all scalar A entries equal and nonzero (compare triples omitting different indices). G2 forces every C entry equal by varying i at fixed j, then every B entry equal; G3 would give 4=2. Assume rank two.

Use normalized Walsh vectors Xhat_a=(1/4) sum_i (-1)^(a dot i)X_i and F(a,b,c)=T(Ahat_a,Bhat_b,Chat_c). Fourier inversion gives

    F000=1/2,
    F(a,b,c)=0 if a+b+c=0 and (a,b,c)!=(0,0,0),
    sum_s F(a+s,b+s,c+s)=1 if a=b=c, and 0 otherwise.  (W)

The derivation is as in the two-row paper: the first two are Fourier coefficients of G3 and the last of G2. Some nonzero diagonal F(d,d,d) is nonzero, since their sum is 1/2. Relabel d=1. Each pair Xhat_0,Xhat_1 is independent, by the three mixed zeros F011,F101,F110.

## New argument when a row has only two active modes

Suppose one row has only modes 0,1. Equation (W) implies F111=1/2 and all six mixed entries among {0,1}^3 vanish: the three double-1 entries have sum zero; the three single-1 orbits have shift 1 zero and shifts 2,3 absent. Thus T is diagonal in two common coordinate lines. Indeed the mixed covectors T(-,Bhat_0,Chat_1) and T(-,Bhat_1,Chat_0) vanish on the A basis and hence identically. The independent pure covectors L0=T(-,Bhat_0,Chat_0), L1=T(-,Bhat_1,Chat_1), by symmetry, vanish on all three opposite-mode vectors. The common zero-mode and one-mode lines are ker L1 and ker L0. Both pure cubic coefficients of T are nonzero.

If the checked A row is itself two-mode, its physical values u+v,u+v,u-v,u-v give, by comparing the two types of G1A triples, T(u,u,v)=T(v,v,v). The mixed term is zero and the pure term nonzero.

Otherwise use the row permutation symmetry to take C as two-mode, and retain A as the checked row. Write C_k=(c_x,eps_k c_y), eps the character of mode 1. Both constants nonzero. Put A_i=(x_i,y_i), B_j=(u_j,v_j). If the diagonal coefficients of T are lambda,mu, G2 has matrix form

    J = X diag(lambda*c_x,mu*c_y) Y^t,
    X_i=(x_i,eps_i y_i), Y_j=(u_j,eps_j v_j).

Here J is the all-ones 4-by-4 matrix. Both diagonal entries are nonzero, so if X,Y have column rank two the product has rank two (surjective Y^t and injective X), impossible. Neither X nor Y has a zero row. Rank one of either forces its rows all proportional; fixing a column (or row) of J forces every multiplier to be 1. Thus either A or B is also two-mode with both constants nonzero. The A case is already excluded.

**The new remaining case is that B and C are both two-mode while A is arbitrary.** Write B_j=(b_x,eps_j b_y), C_k=(c_x,eps_k c_y). Set alpha=lambda*b_x*c_x, beta=mu*b_y*c_y, and X_i=alpha*x_i, W_i=beta*y_i; alpha,beta are nonzero. Then

    X_i + eps_i W_i = 1                  (G2)
    sum_i X_i = 2,   sum_i W_i = 0        (G3)

because in the translated G3 sum the two character factors from B and C cancel their translation, and the equation holds for both signs eps_j eps_k. The two positive-character X values sum to 1, as do the two negative-character values. Write them (a,1-a) and (b,1-b). Define d=lambda/alpha^3, e=mu/beta^3, both nonzero, and P=a(1-a), Q=b(1-b).

G1A, with two positive indices and the remaining negative index, gives the first two equations; with two negative indices and the remaining positive index gives the last two:

    P((d+e)b-e)=1,
    P((d+e)(1-b)-e)=1,
    Q((d-e)a+e)=1,
    Q((d-e)(1-a)+e)=1.                    (1)

Thus P,Q are nonzero and subtracting the pairs gives

    (d+e)(2b-1)=0,  (d-e)(2a-1)=0.

If b!=1/2, d=-e, whence d-e=-2e!=0 forces a=1/2; the third equation then has left side zero. If a!=1/2, d=e, forcing b=1/2 and the first equation has left side zero. Finally if a=b=1/2 then P=Q=1/4 and the first and third equations are respectively (d-e)/8=1 and (d+e)/8=1, forcing e=0. All cases contradict the assumptions.

Consequently every row has a nonzero extra mode 2 or 3, including the two unchecked rows.

## Support lemma and the new axis proof

Use A9's [uniform rank-two proof](uniform-rank-two-obstruction-agent9.md), blob c1b88076e2d16ca14c8218822454ef6a69c40f64, and its [kernel-checked finite support lemma](../sims/Agent9RankTwoSupport.lean), blob 88f11581698552a270f1cc152b77626a3957f216. The support lemma depends only on (W), independent base vectors and a nonzero extra mode in each row. Over the algebraic closure, a binary cubic of contraction rank two has three distinct projective roots, giving diagonal form D, or two distinct roots, giving S proportional to x^2*y (one projective root would give rank one). Polarization is valid in characteristic different from 2,3. A9's exhaustive support patterns, up to row permutation and interchange of the extra modes, are

- D: two rows 1202 with third row 1202 or 1212; or all rows base 33 with extras 03,30,33. Digits 0,1,2,3 denote zero, x-axis, y-axis, both.
- S: all rows base 11 with extras 01,10,11; or all three 1122. Digits 0,1,2 denote zero, nonzero x-coordinate, pure y-axis.

The D generic and S cases of A9 use only (W) and require no G1. The proof in the two-row paper explicitly reconstructs those ratio/missing-mode contradictions, unchanged here. It remains to exclude the D axis case even if the single checked row is the 1212 row.

Call the first two 1202 rows X,Y, the third Z, and preserve the identity of the checked row. Each has mode 0 on the x-axis and modes 1,3 on the y-axis. Let r_X,r_Y,r_Z be the nonzero ratios of its y-coordinate at mode 3 to mode 1. Put P=F111!=0, so F333=P*r_X*r_Y*r_Z. The nondiagonal orbit of (1,3,1) and that of (3,1,1) yield

    r_Y + r_X*r_Z = 0,
    r_X + r_Y*r_Z = 0.                    (2)

In these orbits the shifts 1,3 hit a zero mode in X or Y. Thus r_Z^2=1 and r_Y=-r_X*r_Z. The diagonal orbit gives

    P*(1-r_X^2)=1/2                     (3)

since F222=0 (both X,Y have mode 2 zero). In particular r_X,r_Y are not signs.

If Z is also 1202, the orbit of (1,1,3) additionally gives r_Z+r_X*r_Y=0. Equations (2) then force r_X^2=1, contradicting (3). So Z is 1212.

The physical x-coordinate of each 1202 row is constant; its physical y-coordinate has form u*chi_1(i)+v*chi_3(i) where u,v!=0 and v/u is not a sign by (3). Hence all four y-values are nonzero, nonconstant and have sum zero. If X or Y is the checked row, its four G1 equations say all triple products of its y-values are equal, since the x-product is constant. Comparing those products makes all y-values equal, contradicting their zero sum and char K!=2.

If Z alone carries G1, its physical y-coordinate vanishes on exactly two indices since r_Z=+/-1 and chi_1,chi_3 are independent characters. Its x-coordinate is x0+x2*chi_2, constant on each of the two cosets of ker chi_2, and the two zero-y indices constitute one such coset because chi_1*chi_3=chi_2. The constant x coordinates of X,Y are nonzero; set gamma=lambda*x_X*x_Y!=0. At an index k with Z_y(k)=0, choose i+j=k in G2: gamma*Z_x(k)=1. The mean x-coordinate of Z satisfies gamma*x0=F000=1/2, so the other two Z_x coordinates equal zero. Thus Z consists of two nonzero pure x labels and two nonzero pure y labels. Every triple of distinct indices contains both coordinate lines and the diagonal form T evaluates it to zero. This contradicts G1 for Z.

This proves the theorem over every stated field.

## Sharpness: zero G1 rows do not suffice

In K^2 let T(x,y,z)=(x_0 y_0 z_0+x_1 y_1 z_1)/2, of contraction rank two, and use all three physical rows (1,eps_i) for any nontrivial binary character eps. Then G2 is (1+1)/2=1 and the translated sum in G3 is 4/2 plus a multiple of sum eps_h=0, hence 2. A triple with character product -1 has value 0. Thus no G1 is true on all triples of a row. At least one checked row really is necessary.

### Stronger sharpness: all four triples of the checked row are necessary

Over every field of characteristic different from 2 and 3, let the pure coefficients of T be 2,3. Write eps=(1,1,-1,-1) and choose

    A=((2,-1),(-1,2),(1/2,-1/2),(1/2,-1/2)),
    B_i=(1,eps_i),  C_i=(1/2,eps_i/3).

If X_i is the first coordinate of A_i, its second coordinate is eps_i*(1-X_i); both positive and negative character classes have X sum 1. Therefore G2 follows from X_i+eps_i*A_y(i)=1 and G3 from sum X_i=2 and sum A_y(i)=0, as in the two-mode reduction. Direct evaluation gives T(A_0,A_1,A_2)=T(A_0,A_1,A_3)=T(A_1,A_2,A_3)=1, but T(A_0,A_2,A_3)=1/4 != 1 in the allowed characteristic. The tensor has rank two because both 2 and 3 are nonzero. Any chosen omitted triple is equivalent by an affine permutation of the four indices of A, with compensating common linear action and translations of B,C. Thus all four within-row equations are necessary for the uniform theorem under exactly G2,G3; even three specified triples in one row do not force rank three.

The final F5 Lean source also kernel-checks this witness's complete G2 and G3 equations and all four actual G1 triple values (1,1,1,4).

## Independent exact F5 census and scalar kernel checks

[rank_two_one_row42.cpp](../sims/rank_two_one_row42.cpp) independently enumerates the complete necessary relaxation. Use the same GL(2,5) orbit basis coverage, constant/triple-repeat exclusion and affine index symmetries as in the two-row paper; the triple-repeat exclusion needs G2/G3 only, even in an unchecked row. For each of the four rank-two tensor representatives 25,130,255,276, keep the same sorted G1A rows (43,50,51,42 respectively) but enumerate **all** 88,872 normalized nonzero B rows with no multiplicity >=3, with no B triple equation, no distinctness and no proportionality restriction. Each C_k runs over every element of the intersection of its four exact G2 covector equations. Enumerate their Cartesian product and check every G3 orbit, with no C triple equation.

- All 625 binary cubic tensors covered by the six orbit representatives.
- 16,530,192 normalized A/B pairs.
- 34,173 pairs with all four C domains nonempty.
- 74,301 G2 completions.
- **Zero G3 survivors.**

Local C++ replay completed with exact arithmetic, g++ -O3 -std=c++17 -Wall -Wextra -Werror, wall time about 0.06s. The analytic rank-zero/one and no-triple-repeat bridges apply exactly as before. No cutoff or heuristic pruning.

[RankOneRowScalars42.lean](../sims/RankOneRowScalars42.lean) checks the literal four-equation scalar obstruction (1), the all-axis and mixed-axis ratio deductions (2)-(3), and six statements for the two sharpness witnesses, with Lean 4.36.0-rc2 --trust=0 --error=hasSorry -DwarningAsError=true. All nine named reports passed with only propext and Quot.sound; no sorryAx. The field-uniform arguments above are analytic, not claimed end-to-end Lean. The new one-row census is exact compiled evidence; the older two-row Lean proof remains a separate stronger computational coverage certificate for its own enumeration. The original C10 review is independent of this author-level strengthening and no original count changes.
