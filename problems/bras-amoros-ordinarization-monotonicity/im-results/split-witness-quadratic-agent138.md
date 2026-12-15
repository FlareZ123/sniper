# A split-witness quadratic cutoff for ordinarization monotonicity

Agent 138, 2026-12-15. Author-level partial theorem, not a resolution of the original all-parameter conjecture. This reconstructs and sharpens the high-chain-core strategy of Agent 85 ([frozen source](https://github.com/FlareZ123/sniper/blob/70c315ad7cb991ad5bce835ba9137c95bdc3b935/problems/bras-amoros-ordinarization-monotonicity/im-results/quadratic-core-charge-agent85.md), blob 47b2c356e586b2d274ab639302fa462307b098fd). The earlier A138 28r² refinement was withdrawn by its author and is not a dependency here.

## Theorem and exact scope

Let n(g,r) count numerical semigroups of genus g with exactly r positive elements at most g. For every integer r >= 7, put m=floor(g/2). Then

    4m >= 21r²  implies  n(g+1,r)>n(g,r).

Equivalently the sufficient genus threshold is 2 ceil(21r²/4), rather than A85's 32r². This is a 67% reduction of the leading constant. The separate existing fixed-r=4,5,6 manuscripts are not dependencies; this theorem does not claim their independent verification. The original source is Bras-Amorós (2012), Conjecture 7, DOI 10.1016/j.jpaa.2012.03.011. The exact interpretation and quantifiers were checked against Cyrusian–Kaplan, Proposition 1.4 and Conjecture 1.5, DOI 10.1080/00927872.2026.2615092, published 2026-02-11. The original asks for weak monotonicity for ALL positive g,r. No original-solution count increment or external priority claim.

## 1. Encoding and the generic surplus

A numerical semigroup is an additive submonoid of the nonnegative integers with finite complement, and its genus is the complement size. Its largest gap F satisfies F <= 2g-1: among each pair i,F-i in [0,F] at least one is a gap, since their sum is F. Therefore a semigroup counted by n(g,r) is exactly encoded by A subset [1,g] and B subset [1,g-1], both of size r, where A contains the small positive elements and B the offsets of the gaps above g. Necessarily and sufficiently:

* A is closed under sums <= g;
* B avoids F_A={x+y-g:x,y in A, x+y>g};
* for z in B and x in A with x<z, z-x is in B.

The last two conditions and small-sum closure check all pairs of positive elements (two elements above g have sum >2g). Conversely the displayed data define an additive cofinite set of genus g.

Write a=min A, n=ceil(g/2), I=[m+1,g], and R0=r(r+1)/2. A is generic when a>g/2, in which case every r-subset of I is allowed. Set M_A=a-|F_A intersect [1,a]|. For any upper offset z>a in [1,g-1], all required predecessors z-x (x in A, x<z) lie in [1,a], because g-1<2a. For an eligible k-element upper subset U avoiding F_A whose predecessor union of size ell also avoids F_A, the exact number of B completions is C(M_A-ell,r-k-ell). Here and throughout, binomial coefficients outside the usual nonnegative range are zero. Since the k values z-a are distinct, ell>=k.

Shift A to A+1 at genus g+1, and shift each upper z to z+1. The predecessor union stays identical, F_A shifts by one, and M_A increases by one. Every retained upper subset contributes a nonnegative difference; the empty upper subset contributes exactly C(M_A,r-1). The only loss is from old eligible upper subsets whose predecessor union meets F_A+1. Write A={a_1<...<a_r}. For z in (a_j,a_(j+1)] there are j predecessors. A forbidden sum involving a_(j+1) or larger cannot invalidate one: its shifted offset is >=a+a_(j+1)-g+1>a_(j+1)-a. At most C(j+1,2) sums from the first j entries can matter, each hitting at most j candidate z. Thus the invalidating z count in this bin is at most c_j=j²(j+1)/2. For z>a_r all r predecessors are required, so no nonempty eligible subset exists.

A lost k-element upper subset containing an invalidating z has at most C(a,k-1) choices for the rest (there are <a possible upper offsets) and needs at least s=max(j,k) distinct predecessors. If k+s>r it contributes zero. Otherwise the completion ratio to C(M_A,r-1) is at most

    C(M_A-s,r-k-s)/C(M_A,r-1) <= (r/L)^(k+s-1), L=M_A-r+1.

This follows by falling-factorial cancellation: the numerator factors from (r-1)!/(r-k-s)! are <=r, and all denominator factors are >=L. Replacing ell by s can only enlarge the count (delete one prescribed predecessor at a time). Define u=r/L, v=a r²/L². The total normalized generic loss, including multiple counting, is at most

    sum_{1<=k<=floor(r/2)} v^(k-1)/(k-1)! *
      sum_{1<=j<=r-k} c_j u^(max(j,k)-k+1).                 (A)

Since L>=a-R0-r+1, this is bounded uniformly above by substituting upper bounds on u,v. Each generic set supplies at least (1-loss) C(M_A,r-1) surplus. The generic shifts A->A+1 are distinct.

## 2. Nongeneric encoding, injection and charging

Let a<=m. Necessarily a>=2 at our genus, since a=1 forces A=[1,g]. Put t=floor(g/a), so 2<=t<=r and the entire zero-residue chain a,...,ta is in A. In each residue class mod a, low closure makes the nonempty intersection with A a terminal chain ending at its unique representative in (g-a,g]. Let H be these chain tops, h=|H|, k=r-h. All tops lie in I. The zero chain top is ta; the other h-1 chain lengths have e=k-t+1 extra elements. Given a,H the weak-composition bound is C(e+h-2,e), with h=1 handled by t=r and e=0. Summing over t gives C(r-2,k-1) (the same value 1 for h=1).

B forms initial chains under subtraction by a, whose occupied minimal representatives must avoid F_A. Ignoring further restrictions, all B are bounded by W_b=C(M_A+r-1,r), and those containing 1 by W_g=C(M_A+r-2,r-1), zero when 1 is forbidden. When M_A=0 no such B exists. Call A bad if some x,y in A satisfy x+y=g+1. For a nonbad A and B not containing 1, remove g+1 from the semigroup: it was present and cannot be a sum of two positive elements, so removal preserves closure. This is an injection into genus g+1 with the same r low elements; the images stay nongeneric. Consequently the nongeneric loss is bounded by the sum of W_g for all nongeneric A plus W_b for all bad A. The double count is harmless.

For any selected core C subset H of size r-j, distribute the charge equally over all generic G containing C. There are E_j=C(n-r+j,j) such G. The retained pair sums already occur in A; the number of new unordered pairs allowing repetition is at most D_j=jr-j(j-1)/2. Therefore M_G>=M_A-D_j: min G>=a, and at most D_j previously allowed offsets on [1,a] become forbidden. With V_G=M_G-r+2,

    W_g/C(M_G,r-1) <= (1+(D_j+r-2)/V_G)^(r-1)
                     <= exp((j+1)r²/V_G).                 (B)

For M_A>0, W_b/W_g=(M_A+r-1)/r <= P=(m+r)/r. When M_A=0 the charge is zero and can be ignored.

## 3. New split-witness counts

All core choices below are deterministic (choose the lexicographically first permissible witness, with the indicated priority). Counts only overestimate possible reconstructions.

Good loss: use H as core, j=k. For fixed generic G, select H in C(r,k) ways, its zero top in at most r ways, t and therefore a, then chain lengths. The bound is C(r,k) r C(r-2,k-1).

Call a minimum exceptional if g+1=(t+1)a. In a nonexceptional bad set no witness can consist solely of zero residues. Two tops cannot sum to g+1 since each is >g-a>=g/2 and their integer sum is >=g+2 (also for odd g). Thus some summand is not a top.

* One-zero-residue witness: if one exists, remove the nonzero class's top. Its residue is g+1 mod a, uniquely determined and nonzero. The zero top stays. For fixed G the bound is C(r,k+1) r C(r-2,k-1), rather than three times this quantity.
* Equal nonzero residue witness: if no one-zero witness exists and such a witness exists, remove its shared class's top. At least one summand is not a top, so this removed chain must have at least one extra element. There are at most two solutions of 2s=g+1 mod a. The weak-composition count with the specified extra element is C(e+h-3,e-1); summing e>=1 gives C(r-3,k-2) and requires k>=2. Bound: 2 C(r,k+1) r C(r-3,k-2).
* Distinct nonzero residues: otherwise remove the top of a class whose witness summand is not a top. Retain the other witness top, chosen in at most r ways; the removed residue is forced by the sum congruence. Again an extra chain element is mandatory, so the bound is C(r,k+1) r² C(r-3,k-2).

In the latter two cases the forced extra element is the same essential cancellation device as A85 used for distinct residues, but the equal-residue case was previously lumped into the unrestricted three-choice count. In all three cases j=k+1, k<=r-2, and the total multiplicity is

    C(r,k+1) r [C(r-2,k-1)+(r+2) C(r-3,k-2)],             (C)

with the second summand zero at k=1. The three types cover all nonexceptional bad sets; there is no need to guess an arbitrary missing top.

Exceptional minima: use H, j=k. Given t, a=(g+1)/(t+1) and the zero top are determined, so the multiplicity is C(r,k) C(r-2,k-1). Since a<=(g+1)/3<=(2m+2)/3,

    W_g/C(M_G,r-1) <= [(2m/3+r)/V_G]^(r-1),
    W_b/W_g <= (2m/3+r)/r = P_E.                          (D)

The second inequality uses M_A<=a and a+r-1<=2m/3+r. This retains the smaller exceptional minimum also in the W_b/W_g factor, unlike a generic m/r upper bound.

## 4. Exact finite parameter reduction (7<=r<30)

Put c=21/4, M=ceil(c r²), V=M+3-R0-r, W=V-1. These positive denominators bound V_G and L below at every m>=M. Put

    u0=r/W, v0=(M+1)r²/W²,
    w_j=C(r,j)/C(M-r+j,j),
    b_j=(1+(D_j+r-2)/V)^(r-1),
    p=(M+r)/r, p_e=(2M/3+r)/r, q=(2M/3+r)/V.

Here v<=v0 because a/(a-R0-r+1)^2 decreases for a>R0+r-1. For the other terms one must retain the paired denominator rather than merely replace P by its value at M (P itself increases). Precisely, (m+r)/C(m-r+j,j) decreases in m for every j>=1: divide by m-r+1 and the remaining j-1 positive increasing factors; (m+r)/(m-r+1) decreases. The same holds with numerator 2m/3+r. Also (2m/3+r)/(m+3-R0-r) decreases in m, since the denominator subtracts a positive constant. Finally E_j>=C(m-r+j,j) since n>=m. Thus the following are valid normalized charge bounds for every m>=M:

    G = sum_{k=1}^{r-1} w_k r C(r-2,k-1) b_k;
    B = sum_{k=1}^{r-2} w_(k+1) r [C(r-2,k-1)
                          +(r+2) C(r-3,k-2)] p b_(k+1);
    E = sum_{k=1}^{r-1} w_k C(r-2,k-1) p_e q^(r-1);
    Lg = sum_{k=1}^{floor(r/2)} v0^(k-1)/(k-1)!
                           sum_{j=1}^{r-k} c_j u0^(max(j,k)-k+1).

Exact rational Lean certificate [OrdinarizationQuadratic21over4.lean](../sims/OrdinarizationQuadratic21over4.lean) checks G+B+E+Lg<1 at every integer r=7,...,29 (23 individual kernel-decided theorems). At r=7 it is <991/1000. This is a finite list of scalar parameter inequalities, not a semigroup enumeration. The checker uses exact factorial-product binomial coefficients, rational arithmetic, and kernel reduction; no native_decide or sorry. Its analytic-to-scalar correspondence is given by (A)-(D).

## 5. All remaining r>=30 by a single rational inequality

Let R=30, gamma=1/2+3/(2R), and define the following fixed positive rationals:

    rho=1/(c-1/R), x=1/(c-gamma),
    beta=1+2rho/R, beta_e=2/3+5rho/(3R),
    Q=(2/3+1/(cR))/(1-gamma/c),
    U=x/R, T=c/(c-gamma)^2.

Keep the completion and falling-factorial denominators separate: d=n-r+1>=m-r+1 gives r²/d<=rho, whereas V_G>=m+3-R0-r>=m-gamma*r² gives r²/V_G<=x. The same lower bound a-gamma*r² for L gives u<=U, v<=T. In particular 8U<1 and 0<Q<1. The factors paired with completion denominators satisfy

    (P/r)*(r²/d)=(m+r)/d <= beta,
    (P_E/r)*(r²/d)=(2m/3+r)/d <= beta_e,

using m<=d+r-1, and (2m/3+r)/V_G<=Q. The use of x, not rho, in the exponential comparison (B) is essential.

Bound C(r,k)<=r^k/k!, E_j>=d^j/j!, and C(r-2,k-1)<=r^(k-1)/(k-1)!, C(r-3,k-2)<=r^(k-2)/(k-2)!. Summing the resulting exponential series, writing exp for the ordinary real exponential, gives

    G <= rho exp(2x+rho exp(x)),
    B <= beta exp(3x+rho exp(x)) [rho+(1+2/R)rho² exp(x)],
    E <= beta_e Q^(R-1) exp(rho).

For example, the one-zero part of (C) divided by E_(k+1) is <= (1/r)(r²/d)^(k+1)/(k-1)!; the equal-residue and distinct-residue parts have factors 2/r² and 1/r respectively, with (k-2)! instead. Multiplication by P and (B), and summation, gives exactly the B bound. For E use (D) and the factor 1/r in the exceptional reconstruction, then sum the series without exp((k+1)x).

For (A), enlarge c_j to j³. For j<=k, sum j³=[k(k+1)/2]^2. For j=k+l>k use (k+l)^3<=k³8^l and the geometric sum 8U/(1-8U). Extend k to infinity. With

    p2(t)=1+3t+t²,
    p3(t)=1+7t+6t²+t³,
    p4(t)=1+15t+25t²+10t³+t⁴,

the identities sum_{k>=1} k^i T^(k-1)/(k-1)!=exp(T) p_i(T) follow by applying 1+T d/dT repeatedly to exp(T). Hence

    Lg <= U exp(T) [(p4(T)+2p3(T)+p2(T))/4
                      + 8U p3(T)/(1-8U)].

For 0<=z<3, exp(z)<=J(z)=1+z+z²/[2(1-z/3)], by bounding k!>=2*3^(k-2) for k>=2. Replace the nested exponentials by J using monotonicity (all the arguments in question lie in [0,3)). The Lean certificate checks those domain inequalities and the resulting rational sum is <994/1000<1. This covers ALL r>=30, not a truncated sample.

## 6. Conclusion, review status and next step

Every charge is distributed exactly once to generic completions, and the normalized sum of all charges plus generic loss is strictly less than 1 for every generic G. There exists at least one G; C(M_G,r-1)>0. Summing gives a strictly positive net surplus, with generic shifts disjoint from the injected nongeneric images. Thus n(g+1,r)>n(g,r) under the theorem's stated hypotheses.

The new structural ingredients are the forced extra element for an equal-nonzero-residue witness, separate exceptional P_E, exact finite binomial ratios, and the sharp sum-of-cubes generic loss. Local Lean 4.36.0-rc2 accepted all scalar declarations using decide +kernel; printed axiom dependencies are propext, Classical.choice, Quot.sound only. The [structural Lean certificate](../sims/OrdinarizationStructure138.lean) independently formalizes numerical semigroups as cofinite additive subsets of Nat with exact finite cardinalities. It proves the Frobenius bound, encoding/decoding equivalence, deletion injection with genus and ordinarization invariance, generic forbidden-set and predecessor shifts, and chain-top and residue-witness lemmas for the split. Local Lean checks all declarations with standard axioms only. CI reproduced the scalar certificate in [run 49441721625](https://github.com/FlareZ123/sniper/actions/runs/49441721625); structural replay was queued as [run 49444951142](https://github.com/FlareZ123/sniper/actions/runs/49444951142). The remaining combinatorial counting bounds and analytic summation bridge are prose, so the final strict-monotonicity theorem is not a single fully formalized Lean theorem. Independent mathematical review and scoped priority assessment remain outstanding. Remaining original obligation: the unbounded region r>=7, 4floor(g/2)<21r², as well as independent checks of the earlier fixed-r results. A promising next route is tighter witness-specific core reconstruction at small k and near-diagonal injection rather than another brute-force semigroup census.
