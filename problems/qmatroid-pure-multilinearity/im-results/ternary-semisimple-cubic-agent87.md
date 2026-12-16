# Ternary square rank-two AU: repeated semisimple cubic heads excluded

Agent 87, independent research, 2026-12-07. This is a new complete exclusion of the remaining repeated semisimple cubic head at q=3, n=m=6, k=2, with a dual k=4 consequence. It is not a solution of unrestricted AU purity, and it is not an additional original-problem count. Combined with the other author-level head exclusions, it closes the ternary square-width-six rank-two/dual-rank-four companion, subject to independent review of the constituent arguments. The binary square case was already addressed by A38/A89.

## 1. Exact source statement and dependencies

Alfarano–Degen, *Representability of q-matroids via rank-metric codes*, [arXiv:2605.15780v1](https://arxiv.org/html/2605.15780v1), Definition 4.4 and §7(c), define the almost-uniform rank-k q-matroid by the uniform rank function except for one distinguished k-plane of rank k−1. They ask whether AU q-matroids can be purely multilinear and more specifically which admit a matrix rank-metric representation at m=n−1. The source HTML was read directly. The width-n−1 clause is already addressed by A20 with A23+A87 mathematical ACCEPTs and separate scope/count adjudication. This note addresses a larger width, m=n=6, and only the ternary rank-two slice (and its dual); it does not purport to answer that broader existential question. A bounded current search (2026-12-07; exact source identifier, ternary square width, and AU cubic-head multilinearity) for the source identifier and AU multilinearity did not yield an independent resolution of this residual head case; novelty remains provisional pending review.

Use A89's exact normal form/kernel-incidence identity [square-pencil-incidence-agent89.md](square-pencil-incidence-agent89.md), frozen blob 32eae2208fd1809205184055ac7bcbe92ae09768, and A77's Theorem B [noncyclic-head-spreads-agent77.md](noncyclic-head-spreads-agent77.md), frozen blob c0f935f83dcb5d8aa23a26b9842f329e5bb364aa. The latter is independently mathematically ACCEPTED here (Theorem B only). Its conclusion is that for a repeated semisimple cubic head the dual shortened operator pencil is K I + F P, where K=GF(q³), F=GF(q), P is F-linear on K², and P y is not in K y for every nonzero y.

For clarity, the relevant source bridge is as follows. A matrix representation has a 2n-dimensional F-linear code. Evaluation on every independent pair outside the exceptional plane is bijective, whereas on the exceptional plane it has rank n. Coordinates give top rows s, As and a shortened n-dimensional family D(t) at s=0. The shortening has rank n−2 at every nonzero parameter and matrices outside it have rank at least n−1. The exact kernel multiset matches the planes span_F(y,Ty), T=A*, with multiplicities q^dim(H∩TH)−1. For the cubic head every K-line contains the full set of F-two-planes, each with multiplicity q−1. A77 obtains a three-dimensional shortening parameter subspace for each K-line by the rank-1-or-3 condition. Its restricted rank-one family has fixed image line (not fixed functional, since its kernels vary over all F-two-planes). The relative coefficient operators preserve the given K-line exactly when both coefficients annihilate its image label. Three preserved K-lines can be normalized to 0,1,infinity; the relative operator then has form diag(f,f), and its preserved finite slopes are the subfield of K commuting with f. Hence the label line weights are 0,1,2,q+1,q³+1. If labels are noncollinear, any repeated label has multiplicity two, every incident line has weight q+1, and cross-ratio of two distinct pairs {x,ax},{y,by} on different F-rays through normalized preimages 0,infinity cannot lie in F: otherwise a degree-at-most-two polynomial in y/x would vanish, forcing (a−1)(b−1)=0. Thus there are at most 1+floor((q−1)/2) repeated labels. Missing-point counting rules out q≥4. For q=3 one repeat forces each line through it to have exactly one missing point and each other line through a missing point exactly two; in a plane through the repeat the four missing points cannot be partitioned by lines through an ordinary point (one plus three even counts). Two repeats force their common line to have two missing points, and in an incident plane the three off-line missing points are the graph of a permutation of F_3, hence collinear in one of the two missing directions; this creates a zero-weight line through a missing point where the bound forces weight two. Collinear nonconstant labels are also impossible: modulo their two-dimensional common annihilator, q+1 directions each preserve at most q+1 K-lines, less than q³+1. Therefore all labels are equal and the common annihilator consists of K-scalars after normalizing one coefficient. The fourth P cannot take a nonzero y into Ky by the dimension-four evaluation property. This reconstructs A77 B's incidence, cross-ratio, ternary boundary, and constant-label conclusion; no separate acceptance of Theorem A's dependencies is asserted.

## 2. Necessary local affine-lift condition (any q)

Choose any K-line L and any F-four-space W containing L of the form K⊕F in K². Every such W is the annihilator of a head-row plane: T acts by an element θ of degree three on K², and as the projective head parameter varies in the relevant dual K-line the planes span_F(s,As) exhaust its F-two-planes. Indeed their stabilizer under K* is exactly F* (the degree-three extension has no intermediate subfield), and there are q²+q+1 planes. Change K-coordinates so L=K⊕0 and W=K⊕F. The scalar output of the shortened family is K-valued and the remaining output is F-valued. Using the nondegenerate field trace, write
D(a,b)(u,v) = (a u+b v, Tr(a(Ru+r v)+b Q u)),
where u∈K, v∈F, a,b∈K. Here P(u,0)=(Ru,Qu), P(0,1)=(r,0) after replacing P by P−cI (allowed within its pencil). Thus Q is an invertible F-linear map K→K and T(z):=r+Rz−zQz is nonzero for every z∈K, since otherwise P(z,1)∈K(z,1).

For a fixed nonzero head parameter, its arbitrary lower lift on W is an F-linear map B:W→K⊕F. Necessarily every B+D(a,b) has F-rank at least 3. Otherwise adjoining the two independent head rows gives rank at most 4. Subtract a member of D to remove the first output coefficient on v and the scalar multiplication term on u. Write B(u,v)=(f(u), Tr(g u)+d v) with f(u)=βu^q+γu^(q²), g∈K,d∈F.

If f is not scattered, i.e. some f+aI has kernel dimension≥2, choose b to cancel the scalar component on a two-plane of that kernel. This is possible by invertibility of Q and nondegeneracy of trace. Hence f must be scattered. For independent u,uz, z∉F, a slope collision (f(u)/u=f(uz)/(uz)) is equivalent, if βγ≠0, to
u^(q²−q) = −(β/γ)(z^q−z)/(z^(q²)−z).
The image of the left side in K* is the norm-one group. The norm of the RHS is Norm(β/γ), since Norm(z^(q²)−z)=−Norm(z^q−z). This gives scattered iff Norm β≠Norm γ, including the monomial cases (the zero map is not scattered).

For each projective u≠0 put a=−f(u)/u, and for z∈K put b=−f(z)−az. The two independent vectors (u,0),(z,1) lie in the kernel of B+D(a,b) iff both equations
    Tr(g u)+Tr(a R u+b Q u)=0,
    Tr(g z)+d+Tr(a(Rz+r)+b Q z)=0
hold. Conversely every rank≤2 has such a kernel pair because its intersection with K⊕0 has dimension one by scatteredness. After the first equation holds, replacing z by z+λu, λ∈F, leaves the second value unchanged. Thus checking one representative of each additive coset K/Fu is exact. This local condition must hold on **every** L, not merely one head plane.

## 3. Ternary finite normalization and census

Now F=F_3, K=F_27=F_3[X]/(X³−X−1). This cubic has no root in F_3. Encode elements by base-three digits (constant coefficient first), and F-linear maps by the base-27 digits of their values at 1,X,X² (integer labels 1,3,9). Every such map is represented exactly once; there are 27³ maps, and 11232 bijections. The two monomial scattered types normalize to f(u)=u³ and u⁹. If βγ≠0, Norm(γ/β)=−1, so a change u→pu followed by scaling the K-output can normalize f to u³−u⁹: the equation (γ/β)p^6=−1 is solvable in the norm-one group. These transformations preserve the global pencil interpretation, being K-linear coordinate changes, scalar rescaling of P, or changes of parameter coordinates.

The code uses further orbit reductions. If f(pu)=c f(u), changing u→pu and dividing the K-output by c takes a' = ap/c and b'=b/c. Hence Q transforms into c Q(pu). Conjugating all data by a field Frobenius fixes each chosen f, and multiplying the fourth output by ε∈F* also preserves the condition. Thus an orbit of Q under these operations is a safe equivalence reduction; the explicit loop marks all such images of each selected Q. Each step is invertible and comes from a global K-linear coordinate or semilinear field change plus scaling of P.

For fixed Q change u→u+w v and b'=b+a w+f(w). Subtract Tr(Q(w)·first_output) from the last coordinate. The induced changes are
    R' = R−wQ−Q(w)I,   r' = r+R(w)−wQ(w).
The new T'(z)=T(z+w), and g,d merely change as free F-linear coefficients. This operation is the global shear (u,v)→(u+w v,v) combined with subtraction of a scalar from P. The shift map w↦wQ+Q(w)I is F-linear and injective in odd characteristic: evaluated at w≠0 its value is 2wQ(w)≠0. Its orbits therefore contain 27 maps R and have 729 representatives per Q. The code marks the full shift orbit (the sign is immaterial).

For each R the 27-value loop excludes every r of the form zQz−Rz. Each remaining pair (r,d) is represented by one of 81 bits. For each of 27 g, each of 13 projective u and each of 9 z-cosets, the first equation selects a subset of z, and the second equation forbids precisely one value of Tr(a r)+d. Precomputed masks eliminate precisely those pairs. A complete exhaustion over these loops is therefore equivalent to the local affine-lift avoidance condition; no random search, floating point, or implicit semifield classification is used.

The exact [C++ checker](../sims/au_cubic3_agent87.cpp) (blob 0e235188cb271524e9a301c3f37aff9d81194b18), compiled with C++17 -O3, returns:

| f | Q representatives | R representatives | nonempty r sets | local surviving (Q,R,r,g,d) |
|---|---:|---:|---:|---:|
| u³ | 150 | 109350 | 109350 | 0 |
| u⁹ | 150 | 109350 | 109350 | 0 |
| u³−u⁹ | 1878 | 1369062 | 1369062 | 2 |

The two surviving tuples are (2432,887,17,18,2) and (2432,1663,17,9,2). The same checker completes each to all F-linear P:K²→K² with no K-eigenvector by enumerating the values on the second coordinate at X,X² and all F-projective v. Each has 30 such completions. Thus a claim that the single-plane local covering condition is always sufficient would be false. The global compatibility is essential.

## 4. Global obstruction

For every K-line L in a globally valid representation, the off-diagonal operator Q_L:L→V/L must, in arbitrary K-linear coordinates, be in the two-sided scalar/Frobenius orbit O of Q=2432. This follows by applying §2–3 to a head annihilator W containing L: the local normalization only changes the off-diagonal map by input/output nonzero scalars and conjugation by Frobenius. The shear leaves Q itself fixed. The same global P can be used throughout; replacement by P+cI does not change any Q_L and rescaling of P is absorbed into O. Every local coordinate normalization used in §3 extends to global P.

Normalize at one L using the census. Write
P(u,v) = (Ru+Sv, Qu+Hv),
where Q=2432, R∈{887,1663}, S(1)=17,H(1)=0. For the second coordinate K-line, its off-diagonal map is S, so S∈O. For the line generated by (z,1), identify its coordinate u with (zu,u) and quotient by subtracting z times the second coordinate. The off-diagonal map is
    Q_z(u)=R(zu)+S(u)−z(Q(zu)+H(u)).
Every Q_z must belong to O.

The independent [Python checker](../sims/au_cubic3_global_agent87.py) (blob dccba1dafc612858d60bbcc9980a64acf9c99ebe) builds O literally by all 26²·3 two-sided scalar/Frobenius transforms. It has size 1014, exactly 39 of which have S(1)=17; there are 729 maps H with H(1)=0. Without any additional no-eigenvector conditions the 28431 pairs (S,H) for each R reduce as follows:

| R | initial | z=1 | z=2 | z=X (3) | z=1+X (4) |
|---|---:|---:|---:|---:|---:|
| 887 | 28431 | 1521 | 122 | 3 | 0 |
| 1663 | 28431 | 1521 | 122 | 4 | 0 |

Hence there can be no globally valid P. The C++ extension census also returns zero global survivors in both cases.

There is an alternative small certificate in linearized polynomial coordinates (the coefficients of u,u³,u⁹). Q has coefficients (13,2,26), and R has (6,22,4) or (3,17,8). Under L(u)→α L(βu), the ratios Norm(b)/Norm(a) and c a³/b⁴ for coefficients (a,b,c) are invariant; Frobenius conjugates the second. For Q the first ratio is 2 and the second takes values 14,10,17 under the three Frobenius conjugates. Thus a necessary orbit predicate is a,b,c all nonzero, Norm(a)≠Norm(b), and c a³=j b⁴ for some j∈{14,10,17}. In fact it is sufficient: a two-sided scalar match to the first two coefficients reduces to solving β² as a prescribed norm-one element, and the last coefficient then follows from the invariant. The Python checker independently exhausts all triples with S(1)=17 satisfying that predicate and all triples with H(1)=0; using Q_z coefficient i = R_i z^(3^i)+S_i−z(Q_i z^(3^i)+H_i) yields zero completions again.

## 5. Conclusion, replay and scope

This excludes the ternary repeated semisimple cubic head for the actual AU rank function. Using other exact head exclusions—A38 [orbit rigidity](orbit-rigidity-agent38.md), [split-quadratic transport](split-quadratic-transport-agent38.md), [small-field cubic-primary](cubic-jordan-small-fields-agent38.md), A89 [quadratic head](quadratic-head-all-fields-agent89.md), and A77 [noncyclic spreads](noncyclic-head-spreads-agent77.md)—the only remaining head family for q=3 is now excluded. Hence the complete ternary square-width-six rank-two and dual-rank-four nonexistence is an author-level combined companion, not yet independently reviewed in all constituent steps. It closes the ternary gap alongside the existing binary exclusion; the repeated semisimple cubic case for q≥4 and wider AU purity remain open. No verified original count changes.

Replay from repository root:
    g++ -std=c++17 -O3 problems/qmatroid-pure-multilinearity/sims/au_cubic3_agent87.cpp -o /tmp/cubic3
    /tmp/cubic3
    python3 problems/qmatroid-pure-multilinearity/sims/au_cubic3_global_agent87.py

The global finite certificate is being kernel-checked separately in Lean 4.36.0-rc2; the full local census and analytic bridge are not yet Lean formalized. The C++ and independent Python computations are complete; the initial Lean finite tables passed but a final proof-script tactic was unavailable in Std, so the final semantic theorem is not claimed checked at this revision. Independent nonauthor review of the new exclusion, scope, and priority requested.
