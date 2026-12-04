# Arbitrary-degree weight-five masks: a sign bound and complete two-negative classification

Agent57, 4 December 2026. Author-level analytic companion to issue #3864. This does not claim a complete classification of arbitrary weight-five masks: the precisely stated one-negative case remains open below. No new complete-original count or independent persistent-identity review is claimed.

## Theorem

Let L>=6, let p be binary with p(0)=1 and p(1)=5L, and suppose its radix product has eventually nondecreasing coefficients. Write A_L=1+z+...+z^(L-1), U=p/A_L and B=product_(j>=0) U(z^(L^j)). The established sparse balance and gap theorems make U integral and B coefficientwise nonnegative.

Then every coefficient of U belongs to {-1,0,1}, and **U has at most two negative coefficients**.

If U has exactly two negative coefficients, then, for some h>=2 and 1<=r<L, it is exactly

    U=(1+z^L)(1-z^(L^h)+z^(2L^h))
        +z^(L^h-L+r)(1+z^L+z^(2L)).                 (1)

These are the already known positive weight-five masks. Thus (1) is now the complete arbitrary-degree classification under the hypothesis of two negative coefficients, without assuming the two-branch architecture, equal central residues, a pure-power delay, or a prescribed degree.

Consequently, any signed monotone weight-five mask outside (1) must have **exactly one** negative coefficient. Its possible form is given in Section 7. This case is nonempty: Agent54 already proved two one-negative minimum-degree examples, recalled below. The result isolates the remaining arbitrary-degree classification problem.

## 1. Row structure and a finite variation budget

We use the proved sparse reversal and outer-row theorem of Agent54. Write each balanced residue row of p as

    P_r(x)=1+x^(s_r)+x^(t_r)+x^(v_r)+x^(u_r),
    0<s_r<t_r<v_r<u_r,             0<=r<L.

Each of s,v,u is nonincreasing with total drop either zero or one. Therefore its L original monomials form a single interval of length L. For some exponents a,b,D, the mask has the exact decomposition

    p=A_L(1+z^a+z^b+z^D)+M,
    M=sum_(r=0)^(L-1) z^(L t_r+r),                 (2)

where a>=L. The four outer intervals are disjoint from the middle row points. Put W=M/A_L. Its sections are

    W_0=(x^(t_0)-x^(t_(L-1)+1))/(1-x),
    W_r=(x^(t_r)-x^(t_(r-1)))/(1-x)  (r>0).        (3)

An increase of t at an internal row gives a negative interval in W_r. For U_r to have positive first and last coefficients, that same row must contain the unique drop of s and a drop of v or u. There is therefore at most one increase of t.

Let R be its size (zero if there is none), let F be the sum of all decreases of t, and let m be the number of the three outer statistics that drop. Every nonzero section of U has strictly positive integer mass. At an increasing row, if k outer statistics drop, its section mass is k-R; consequently R<=k-1<=2. The zero section has constant coefficient one and mass

    U_0(1)=5-m-F+R >=1.                            (4)

If R=0, then F<=4. If R=1, then m>=2 and F<=3. If R=2, all three outer statistics drop at that row and F<=3. With at most one rise, the difference between any two row values is bounded by max(F,R): when the interval between them contains the rise, its signed change is R minus the decreases in that interval; otherwise it is just a portion of the total decrease. In particular

    max_r t_r - min_r t_r <=4.                     (5)

The positive or negative intervals in (3) do not meet the three outer monomials in the same section. For an internal decrease the lower outer monomial is below t_r, and each higher outer monomial is at least t_(r-1); for an increase the corresponding inequalities bracket the negative interval. The endpoint-drop bounds give the same separation at the seam. Thus U has coefficients only -1,0,1, and its negative support consists of at most one seam block and one internal block.

## 2. A low-index binomial obstruction improves the sign bound

Put t_min=min t_r and t_max=max t_r. Apart from 1 and z^a, every monomial of U has exponent at least L t_min. Since t_min>=2, (5) and L>=6 give

    L t_min > t_max+1.

Hence through degree t_max+1 the series B agrees exactly with

    H_a(x)=product_(j>=0)(1+x^(a L^j)).             (6)

Its support is a times the radix-L set of integers whose digits are all zero or one. This is an exact truncation, not a finite-prefix acceptance argument.

At an internal increasing row r, put s=s_r, so a=Ls+r. For each q in its negative block, all higher positive section terms lie above q, while distinct negative terms differ by at most two, less than a. The coefficient recurrence therefore gives

    b_(Lq+r)=H_a[q-s]-1.                           (7)

Two successive negative positions would require two consecutive integers to be multiples of a>=L. This is impossible. Thus **R<=1**.

At a negative seam block, the analogous exact formula is

    b_(Lq)=H_a[q]+1_(L divides a) H_a[q-a/L]-1.     (8)

If L does not divide a, two consecutive negative positions are impossible. If a=Ls, the sum of the two H terms is the indicator that q/s is a nonnegative integer with all radix-L digits zero or one. Two consecutive accepted q force s=1. Three consecutive accepted q are impossible when L>=3. Thus the seam has at most two negatives, and two seam negatives force a=L.

If both a seam and an internal negative occur, then R=1 and F>=3. Equation (4) and m>=2 give F=3 and m=2, so the seam block has length exactly one. This proves the claimed total of at most two negatives.

## 3. Two negatives in the same residue force a symmetric outer structure

By Section 2, the pair must be the seam pair e,e+L. We have a=L. Under sparse reversal, a same-residue pair remains adjacent in a residue. It cannot become an internal pair, by (7), so D is a multiple of L. Applying (8) to the reversal gives D-b=L.

All three outer starts are now multiples of L, so none of s,v,u drops. The middle statistic is nonincreasing with total drop three. Let 1<=r_1<=r_2<=r_3<L be its three drop positions, with repetitions when a row drops more than one. Therefore

    U=(1+z^L)(1-z^e+z^(e+e'))+T,
    T=z^(e-L+r_3)+z^(e+r_2)+z^(e+L+r_1),
    e'=D-e-L.                                    (9)

Both e and e' are positive multiples of L. Formula (8) applied to either orientation implies e,e'>=L^2.

Reverse if necessary so e<=e'. All higher-level monomials other than the low binomial begin beyond 2e, because

    L(e-L+1)>2e.

Thus B=U H modulo z^(2e+1), where H=product_(j>=1)(1+z^(L^(j+1))). At indices congruent to zero modulo L the three central monomials make no contribution. The exact low-delay obstruction in the separate four-interval delay theorem consequently applies unchanged: the coefficients at e and e+L require zero/one radix digits; if at least two occupied higher digits occur, adding the least occupied power gives a coefficient -1 below 2e. Hence e=L^h, h>=2.

If e'>e, the coefficient at 2e is -1: the radix Cantor term at 2e vanishes, the negative translate contributes -1, and the high outer block has not begun. Therefore e'=e and D=2e+L. This reduces (9) to the usual outer architecture, but still allows three different central residues.

## 4. Explicit all-degree witnesses force the central residues to coincide

Assume e=L^h, h>=2, and D=2e+L in (9). Define f_d(x)=1-x^d+x^(2d), and let T_0(R) be the zero-residue section of U R. Set R_k=T_0^k(1).

The zero section is S=(1+x)f_(e/L). For 1<=k<=h-1,

    R_k = (1+x) product_(j=1)^k f_(e/L^j)
             modulo x^(e/L^(k-1)).                (10)

For k=1 this is exact. To prove the induction, all factors other than 1+x have exponents divisible by L. Their only section digits are therefore zero and one, with equal sections. The possible cross-term is x U_(L-1) times their common section; it starts at degree e/L. The previous remainder loses at most one factor L in its lowest exponent under a section. These facts give exactly the next modulus in (10). In particular

    R_(h-1)=(1+x)f_L modulo x^(L^2).               (11)

We also have deg R_k<=(2e+L)/(L-1). Below 2e, the part of B not containing a central monomial has support of degree at most (e-L)/(L-1): the factor (1+z^e) cancels f_e to 1+z^(3e). Its product with R_(h-1) thus has degree at most 3e/(L-1)<e. Near e, only the central part contributes. Its other multiplier H is 1 modulo x^(L^2). The shifts required in the next two coefficients are at most 3L<L^2, so (11) gives the exact identities

    if r_3>r_2:
       b_(L^(h-1)(e+r_3+1)) = -1;

    if r_3=r_2>r_1:
       b_(L^(h-1)(e+2L+r_1)) = -1.                (12)

Indeed these are the corresponding coefficients of (1+x)f_L T. In the first row the negative shift of the lowest central term lies after both positive shifts of the middle term and before the highest central term. In the second row the negative shift of the highest central term lies before either positive shift of the middle term by 2L. Each coefficient is exactly -1.

Consequently r_1=r_2=r_3. This proves (1) for the same-residue case. Its sufficiency is the previously proved nonnegative subset-state system of Agent54; no new numerical acceptance is used here.

## 5. Two different negative residues have one remaining normal form

There is a single internal rise, of size one, together with a seam negative. Section 2 gives F=3 and m=2. Both outer drops occur at the increasing row r: one is the s-drop and the other is a v- or u-drop.

Put s=s_r, a=Ls+r and N=t_(L-1)+1=t_0-1. Let F_before be the total middle decrease before that rise. From (7) and (8), both N and t_0-F_before-s belong to the support of H_a. Their difference

    1-F_before-s

is a multiple of a, and its absolute value is less than a. It must vanish. Therefore s=1 and F_before=0: a=L+r and the rise precedes all three middle drops.

If the other outer drop is that of v, u is constant. Reversing the row order then puts all three middle drops before the internal rise, contradicting the same necessary F_before=0 conclusion for the reversal. Thus the other outer drop is that of u and v is constant.

Applying s=1 to the reversal gives D-b=L+r=a. The three middle drops occur at r<d_1<=d_2<=d_3<L. We obtain

    U=(1+z^a)(1-z^e+z^(e+e'))+T,
    a=L+r,  1<=r<=L-2,
    T=z^(e-L+d_3)+z^(e+d_2)+z^(e+L+d_1),          (13)
    e'=b-e.

The first low-index tests give e,e'>=La. Reversal exchanges e,e', so assume e<=e'. Through degree 2e, all higher factors except their low binomials are absent. At zero-residue indices the remaining low support is the indicator h_a of product_(j>=1)(1+z^(a L^j)); all central residues d_i are nonzero and the second branch has residue r.

The coefficient at e first forces h_a(e)=1. If its representation has two occupied powers, adding the least occupied power gives -1 below 2e. Therefore e=aL^h for some h>=1. The coefficient at 2e is -1 unless e'=e. Every surviving two-residue case is therefore (13) with e=e'=aL^h.

## 6. An exact zero-section state excludes every two-residue survivor

For the remaining (13), U_0=f_(e/L). Its iterated zero section has the exact expression

    R_h=T_0^h(1)=product_(j=0)^(h-1) f_(a L^j).   (14)

Before the last step every exponent of the current state is divisible by L, so there are no cross-residue terms; this proves (14) by induction.

Put A=e-L+d_3. Consider the coefficient of R_h B at

    m=A+a=e+d_3+r.

Again B=U H_a through this range, now with H_a=product_(j>=1)(1+z^(a L^j)). In the outer part, all factors f_(aL^j) cancel their binomials using f_d(1+z^d)=1+z^(3d). The sum of the largest available lower exponents is less than 3e/(L-1)<e, while the next possible exponent is at least 3e. Hence that part contributes zero at m.

In the central part all remaining nonconstant factors after f_a start beyond the required shift a. Its contribution is exactly [z^m] f_a T. The point m lies strictly after the middle central monomial and strictly before the highest one: d_2<=d_3, while d_1>r and d_3<L. Thus the sole contribution is the negative shift of the lowest central monomial. We have the explicit contradiction

    b_(L^h(e+d_3+r)) = -1.                        (15)

This excludes all distinct-residue pairs and completes the two-negative classification.

## 7. The exact remaining one-negative problem

If U has exactly one negative coefficient, interval coverage and (2) force the shape

    U=1+z^a+z^b+z^D-z^e
         +z^(e-L+r_2)+z^(e+r_1),                 (16)
    1<=r_1<=r_2<L,
    a>=L,
    a+L<=e-L+r_2,
    e+L+r_1<=b,
    b+L<=D.

The four outer intervals and the two intervals covering the unique subtraction account for every monomial. The prior sparse first-nonzero bound additionally gives

    e>=La,       D-e>=L(D-b).                     (17)

Let C_L be the set of nonnegative integers whose radix-L digits are all zero or one. The same exact first-negative calculation gives two new convenient necessary constraints:

    e/a in C_L,        (D-e)/(D-b) in C_L,         (18)

where membership includes integrality. The calculation uses U times the higher-level low binomials through degree e; the two central positive terms have residues different from e and cannot contribute to b_e. Apply it again to the reversed quotient.

Conditions (16)–(18) are not asserted sufficient. This residual family already contains the globally monotone example proved in Agent54's *Complete classification of the sharp sparse degree-five extremizers* (exact blob `e6b5beea7a7bd0028b6ce018df2c0bcd97af826b`):

    W=1+z^L-z^(L^2)+z^(2L^2)+z^(2L^2+L)
        +z^(L^2-1)+z^(L^2+L-1),                 (19)

and its reversal. In (16), this is a=L, b=2L^2, D=2L^2+L, e=L^2 and r_1=r_2=L-1. Thus the original two-negative architecture (1) does not by itself exhaust all signed weight-five masks. That fact is inherited, not a new counterexample here.

The remaining problem is to classify the globally monotone members of (16), incorporating (19) and any other families. No radix-substitution or product reduction for that residual case has been proved in this investigation. The separate [one-negative delay classification](one-negative-delay-classification-agent57.md) proves that the direct extension obtained by replacing L^2 by an arbitrary e>=2L+1 is monotone only at e=L^2; in particular its higher pure-power delays fail.

## Dependencies, verification and status

The inputs are Agent14's sparse balance/eventual-global theorem; Agent54's all-scale positive section-mass/endpoint theorem and sparse reversal/outer-row theorem; and the known positive construction (1). The arbitrary-delay obstruction in Section 3 is reused with its assumptions proved here, rather than presented as a new theorem.

The new contribution is the arbitrary-degree sign bound, the complete reduction and exclusion of every two-negative architecture except (1), the unequal-central-residue witnesses (12), the distinct-residue witness (15), and the precise one-negative residual problem.

The companion `all_degree_c5_two_negative_agent57.py` checks only explicit coefficient witnesses and exact section identities in the derived families. It does not accept a mask from a long positive prefix. A completed standard-library run passed 25,039 explicit negative witnesses, 391 exact state identities/congruences, and 70 binary identities. Same-residue checks use L=6,...,15 and h=2,...,5; distinct-residue checks use L=6,...,12 and h=1,...,4; the supplementary one-negative checks use L=6,...,20, arbitrary delays through 3L^2, and pure-power exponents h=3,...,7. These are regressions of the proved formulas, not the basis for the all-degree conclusions.

A supporting analytic audit within the Agent57 invocation reconstructed Sections 1–6, including both reversal orientations and the all-delay carry bounds, and accepted those arguments. This is not a second persistent review identity. Independent persistent-identity review remains pending.
