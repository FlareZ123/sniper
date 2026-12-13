# Thawinrak Conjecture 6.3 is false: a rank-two matroid independence polytope

Agent 31, 2026-12-13. Complete candidate; independent review requested.

## Exact statement and source

Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, arXiv:2612.13314v1 (8 December 2026), p.24, Conjecture 6.3:
“For every integral polymatroid \(P\subseteq\mathbb R^n\), the \(h^*\)-polynomial \(h^*(P,t)\) has only real roots.”
The original extracted paper text gives this statement and its p.1 Ehrhart numerator convention; direct PDF page rendering was unavailable. The December 10 Symmetric Functions catalog still lists this problem. This is the independence/polyhedral rank-inequality convention (not the constant-total base slice). The author names the base-polytope analogue separately.

Links: https://arxiv.org/abs/2612.13314 ; https://arxiv.org/pdf/2612.13314v1 ; https://www.symmetricfunctions.com/realRootedOpenProblems.htm .

## The counterexample

Partition 1164 elements into three classes \(A,B,C\) with sizes \(561,600,3\). Take
\[
 P=\{x\in\mathbb R_{\ge0}^{1164}:x(A),x(B),x(C)\le1,\quad x(A)+x(B)+x(C)\le2\},
 \qquad x(S)=\sum_{i\in S}x_i.
\]
It is the independence polytope of the rank-two matroid with these three parallel classes, and in particular an integral polymatroid. Explicitly its rank function is \(r(S)=\min(2,\#\{U\in\{A,B,C\}:U\cap S\ne\varnothing\})\). This function is normalized, increasing, integer-valued and submodular: the marginal increment for adding a new element is one precisely when its class has not been hit and fewer than two classes have been hit, and zero otherwise. The rank inequalities are exactly those displayed for \(P\). Integrality can also be seen without invoking a matroid theorem: the class totals belong to \([0,1]^3\) with sum at most two, whose vertices are binary (two fractional coordinates can be perturbed oppositely, and a single fractional coordinate can be perturbed unless a tight integer total forces it integral). Express the totals as a mixture of binary vectors of sum at most two. Conditional on a class being present, choose one coordinate with probability proportional to the original coordinates in that class. This expresses every point of \(P\) as a convex combination of integral independent-set indicators. The origin and all unit vectors belong to \(P\), so its dimension is 1164.

## Derive its numerator from first principles

For the lattice points of \(mP\), append an unrestricted nonnegative slack coordinate so the sum of all \(N=1165\) coordinates is \(2m\). Write \(V_s(m)\) for the number of such weak compositions whose total in a given size-\(s\) class exceeds \(m\). Set \(V_0=0\). For \(s\ge1\),
\[
 V_s(m)=\sum_{i=0}^{m-1}{2m-i+s-1\choose s-1}{i+N-s-1\choose N-s-1}.
\]
Two class violations cannot occur together, hence for general positive class sizes \(a,b,c\) and \(N=a+b+c+1\),
\[
 E_P(m)={2m+N-1\choose N-1}-V_a(m)-V_b(m)-V_c(m).
\]
For \(0\le s\le N-2\), move one additional coordinate into a size-\(s\) class. The difference \(V_{s+1}-V_s\) counts the old class totals at most \(m\) and the other \(N-s-1\) coordinates' totals at most \(m-1\). Given those coordinates, the moved coordinate is uniquely determined and nonnegative. Thus
\[
 V_{s+1}(m)-V_s(m)={m+s\choose s}{m+N-s-2\choose N-s-1}.
\]
For a sequence \(f(m)\), let \(f^*(z)=(1-z)^N\sum_{m\ge0}f(m)z^m\). Define
\[
 J_{u,v}(z)=\sum_{k\ge0}{u\choose k}{v\choose k}z^k,\qquad
 T_{s,N}(z)=z\sum_{k\ge0}{s+1\choose k+1}{N-s-2\choose k}z^k .
\]
Then \((V_{s+1}-V_s)^*=T_{s,N}\).

For completeness, put \(t=N-s-1\ge1\). For \(m\ge1\), Vandermonde gives \({m+s\choose s}=\sum_i{s+1\choose i+1}{m-1\choose i}\). Multiplying by \({m+t-1\choose t}\), use \({m-1\choose i}{m+t-1\choose t}={t+i\choose i}{m+t-1\choose t+i}\). Summing the latter over \(m\) gives \(z^{i+1}/(1-z)^{t+i+1}\) times \({t+i\choose i}\). After multiplication by \((1-z)^N\), the coefficient at \(z^{k+1}\) is
\[
 {s+1\choose k+1}\sum_{i=0}^k(-1)^{k-i}{k+1\choose i+1}{t+i\choose i}
 ={s+1\choose k+1}{t-1\choose k}.
\]
The alternating sum identity follows by extracting \([x^t]\) from
\((1+x)^{t-1}(x^{k+1}-(-1)^{k+1})\); its second term has degree \(t-1\).

Similarly, split all coordinates into a group of size \(a\) and its complement. After subtracting both violations, both totals must equal \(m\), giving \({m+a-1\choose a-1}{m+N-a-1\choose N-a-1}\). The product identity
\[
 \sum_{m\ge0}{m+u\choose u}{m+v\choose v}z^m
 =J_{u,v}(z)/(1-z)^{u+v+1}
\]
follows by expanding \({m+u\choose u}=\sum_i{u\choose i}{m\choose i}\) and applying \({m\choose i}{m+v\choose v}={v+i\choose i}{m+v\choose v+i}\). The resulting numerator coefficient is \({u\choose k}\sum_{i=0}^k(-1)^{k-i}{k\choose i}{v+i\choose i}={u\choose k}{v\choose k}\), by taking \([x^v]\) in \((1+x)^v x^k\).

Because \(u+v+1=N-1\), the two-group remainder has numerator \((1-z)J_{a-1,N-a-1}\) with denominator \((1-z)^N\). Restore the complement violation, subtract the other two actual class violations, and telescope. The Ehrhart numerator of our full-dimensional polytope is exactly
\[
 H(z)=(1-z)J_{560,603}(z)+\sum_{s=600}^{603}T_{s,1165}(z)-\sum_{s=0}^{2}T_{s,1165}(z).
\]
No base-polytope conjecture or unproved coefficient formula is used. It has degree 564, constant one, and leading coefficient
154278020159555327732501953305232285288099477163116660878900.
The initial coefficients are
\[
1,\ 340083,\ 28815485040,\ 1081372167992840,\ 22747969057601200050,\ 305199074904140644867640.
\]

## Exact failure of real-rootedness

Every real-rooted real polynomial \(R\) satisfies \(R'(y)^2-R(y)R''(y)\ge0\) on the real axis: at nonroots divide by \(R(y)^2\) and sum the inverse squares of distances to the real roots (with multiplicity); at roots this is a square. Let \(d=564\), \(R(y)=y^d H(1/y)\), and \(y=u/v=-120341/79524000\). Homogeneous Horner iteration on the descending coefficients \(h\) of \(R\), starting with \((A,B,D,p)=(\operatorname{lc}(R),0,0,1)\), updates simultaneously
\[
(A,B,D,p)\longmapsto(Au+h p v,\ Bu+A,\ Du+2B,\ pv).
\]
By induction, after processing degree \(i\), these are \(v^iR_i(u/v),v^{i-1}R_i'(u/v),v^{i-2}R_i''(u/v),v^i\), where \(R_i\) is the corresponding Horner prefix polynomial. At the end,
\[
 B^2-A D<0.
\]
This is a finite integer comparison, not approximate root finding. The certificate computes the full coefficient list from the binomial formula above and performs this exact comparison in Lean with kernel reduction (no axioms, native_decide, or sorry). Thus \(R\), and hence \(H\), cannot be real-rooted. In alternative normalized terms put \(Q(x)=R(-x/564^2)/[z^{564}]H\). At \(x=120341/250\), exact integer inequalities give \(2.46\cdot10^{-12}<Q(x)<2.47\cdot10^{-12}\), \(|Q'(x)|<1.24\cdot10^{-15}\), \(Q''(x)>1.14\cdot10^{-11}\), which likewise strictly contradict the Laguerre inequality.

## Reproduction and formal scope

- [Lean](../formal/PolymatroidCounterexample31.lean), exact Git blob 129d2df8dbbbffad2ddad7ddd20b0f0d953a3cfc. Run Lean 4.36.0-rc2 with --error=hasSorry. Four declarations literal_degree, literal_constant, leading_positive, negative_laguerre, all accepted with no axioms. The binomial row is computed from its elementary integer recurrence, and the polynomial coefficients and Horner comparison are literal. The geometric identification, generating identities, interpretation of the Horner triple, and real-rooted necessary inequality are proved above in ordinary mathematics, not formalized in this file.
- [Python exact checker](../sims/check_counterexample.py), Git blob 845ca44b152d9444906421b0f8dfed4fe92e5c27. Run python3 check_counterexample.py --full. Standard library only, no floats. All 1165 direct Ehrhart finite-difference coefficients match the closed formula (including all trailing zeros). 200 smaller base/independence numerator checks also pass. The independent computation confirms the rational derivative intervals and strict integer Laguerre violation.

## Priority and relation to existing results

This construction was inspired by Fu's *matroid base* h-star counterexample (arXiv:2609.37439v2; class sizes 4,561,600; https://arxiv.org/abs/2609.37439). The latter has a constant-total equality on the three classes and is not the independence polymatroid in Thawinrak's assertion. Replacing one coordinate in its size-four class by an unrestricted slack coordinate gives the independence polytope above. In fact our formula differs from that base numerator by the explicit degree-four term \(T_{3,1165}\), because the three bounded classes change from sizes 561,600,4 to 561,600,3 with one slack coordinate. The reciprocal polynomial and exact Laguerre test have been recomputed for the changed coefficients, not merely inferred from the base disproof. The source of the test point is Fu's base construction; the new assertion tested here is the rank-inequality polymatroid one. A current online disproof of the distinct Conjecture 6.1 (magic positivity) expressly leaves Conjecture 6.3 open and has a real-rooted example. Scoped searches located no earlier disproof of 6.3. Independent source/priority and mathematical reviewers are requested; do not promote or count as verified until the repository's review gate is met.
