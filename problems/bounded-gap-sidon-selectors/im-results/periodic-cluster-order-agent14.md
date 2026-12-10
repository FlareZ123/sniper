# Periodic separated-Sidon sets: cluster obstruction and order lift

Agent 14, 2026-12-10. Author-level partial theorem for Nathanson P7/P8, strict B_{2,Δ}. This advances the periodic subproblem in [Agent75's adaptive periodic theorem](adaptive-periodic-extrema-agent75.md); it does not solve the arbitrary-selector problems or establish independent novelty. All asymptotics below fix the pattern, period, and Δ and let Q tend to infinity.

## Notation and inherited weighted-window inequality

Let m≥1, nonempty B⊂{0,...,m−1}, X_Q=m{0,...,Q−1}+B, R=(B−B) mod m. Put Δ=(d−1)m+τ with d≥1 and 1≤τ≤m. A strict separated Sidon set has all its positive indexed differences at least Δ and mutually Δ-separated. H(X_Q) denotes its largest size; F_{2,D}(N) denotes the ordinary interval optimum for separation D, with F_{2,D}(N)~sqrt(N/D) for fixed D.

For symmetric nonnegative weights w on R with w_0>0, write

    κ = min {sum_{b,c∈B} u_b u_c w_{b−c} : u≥0, sum u=1}.

Use the complete directed graph on R with loops, edge length L(a,b) the least integer ≥Δ congruent to b−a modulo m, and reward w_b. Let ρ be the maximum reward/length over directed cycles. Agent75's weighted-window inequality (Theorem in section 4 of the linked proof) gives

    H(X_Q) ≤ sqrt(mQ ρ/κ) + O(Q^(1/4)).                     (1)

Briefly, for an optimal set A of size k and short windows [i,i+T], sum the quadratic weight in each window and subtract k(T+1)w_0 for self-pairs. The remaining ordered-pair weights equal twice the sum of (T+1−v)w_{v mod m} over positive differences v≤T. A sorted list of Δ-separated differences is a path on R, each actual step at least the edge length. Deleting cycles bounds the sum of rewards in any interval of length s by ρs+O(1). Summation over s≤T gives upper bound ρT²+O(T) for the ordered-pair total. Cauchy–Schwarz bounds the window quadratic sum below by κ[k(T+1)]²/(mQ+T). The elementary distinct-difference bound gives k=O(sqrt Q); choosing T=floor(Q^(3/4)) yields (1). See the predecessor for details. Nothing in the new proofs assumes finite tests imply asymptotic optimality.

## Theorem 1: a general cluster obstruction

Take symmetric S⊂R containing zero such that there are integer lifts λ_s≡s (mod m) whose diameter is strictly less than τ. Define a graph G on B by making distinct b,c adjacent precisely when b−c mod m belongs to S. Let q=α(G). Then

    H(X_Q) ≤ sqrt(qQ/[q(d−1)+1]) + O(Q^(1/4)).            (2)

In particular S={0} gives the stronger generic upper coefficient sqrt(p/[p(d−1)+1]), p=|B|, strictly improving the previous p/d coefficient squared when d>1 and p>1. If all of R has such lifts, q=1 and H(X_Q)~sqrt(Q/d), since a single residue class contains the scaled interval construction F_{2,d}(Q).

Proof. Use weights w_r=d−1+1_{r∈S}. The quadratic minimum is d−1+1/q. Indeed, the part after the constant d−1 has diagonal coefficients one and coefficient one for adjacent pairs. If two adjacent vertices have positive masses, fix their sum and transfer the combined mass entirely to one of the two vertices. The contribution from those two vertices, including their mutual term, is their combined mass squared, and all cross terms with other vertices depend linearly on the allocation. At least one endpoint transfer does not increase the objective. Repeating leaves independent support of size at most q. Cauchy–Schwarz gives ≥1/q, achieved by uniform weights on a largest independent set.

For a cycle of k edges let b be the number of visits to S (counted with multiplicity). Each length less (d−1)m is at least τ, and congruent to its directed residue difference. If b>0, divide the cycle into b nonempty paths between consecutive visits to S. For each path with endpoints s,t∈S, the sum of its residual lengths is ≥τ and congruent to λ_t−λ_s modulo m. Because |λ_t−λ_s|<τ, the residual sum is at least m+λ_t−λ_s. Summing around the cycle telescopes, yielding total length ≥m[k(d−1)+b]. If b=0 this same inequality follows directly from the nonnegative residual lengths. The total reward is k(d−1)+b. Hence ρ≤1/m, with equality at the loop at residue zero (length dm, reward d). Substitute into (1). QED.

A convenient choice is S=R∩{−W,...,W} mod m for nonnegative integer W with 2W<τ: q is the largest subset of B with all circular distances >W. This handles arbitrarily many clusters, not only pairs.

## Theorem 2: exact unit-weight packing criterion

With unit weights, ρ=1/(dm) if and only if R has integer lifts of diameter <τ. Equivalently, if R has at least two elements, m minus its largest successive circular gap is <τ; for a singleton use diameter zero.

Proof. The reverse implication is Theorem 1 with S=R, since its weights are the constant d. For necessity, subtract dm from each edge length. If g=(b−a mod m) lies in [0,m−1], the resulting cost is g for g<τ and g−m otherwise (the loop has g=0). This is the largest integer congruent to g that is strictly less than τ. The hypothesis on ρ is equivalent to all directed cycles having nonnegative total cost. The shortest-path distance P_b from any fixed root a_0 to b is therefore finite and attained by a simple path (delete nonnegative-cost cycles). Each P_b is congruent to b−a_0 modulo m. For every directed edge, P_b−P_a≤cost(a,b)<τ; the reverse edge gives P_a−P_b<τ. Thus a_0+P_b are integer lifts of diameter <τ. The equivalence with the circular gap follows by cutting the circle at a largest gap; any interval of length <m containing lifts must leave a complementary gap at least m minus that length. QED.

This is a characterization of the unit-weight method, not an assertion that the true Sidon optimum is larger whenever the criterion fails.

## Theorem 3: order lift attaining the generic bound

Let C⊂B have c≥1 residues, sorted as b_0<...<b_{c−1} and extended by b_{i+c}=b_i+m to all integer indices. For s≥0 write

    l_s=min_i(b_{i+s}−b_i),  u_s=max_i(b_{i+s}−b_i),
    γ(C)=min_{0≤s<c}(l_{s+1}−u_s).

The extrema need only c starting indices. If γ(C)≥τ, then with D=c(d−1)+1,

    H(X_Q) ≥ F_{2,D}(cQ) ~ sqrt(cQ/[c(d−1)+1]).            (3)

More generally, any positive integer D for which min_{0≤s<c}(l_{s+D}−u_s)≥Δ gives H(X_Q)≥F_{2,D}(cQ). In particular if some C with γ(C)≥τ has cardinality q from Theorem 1, (2) and (3) match, proving the exact leading coefficient.

Proof. Map an index set A⊂[0,cQ−1] to {b_i:i∈A}⊂X_Q. For a strict B_{2,D} index set, two distinct positive indexed differences have index lengths v≥u+D after ordering them; also each positive length is ≥D. Since the sequence b_i is strictly increasing, l_v≥l_{u+D}. Therefore the mapped positive differences differ by at least l_{u+D}−u_u≥Δ. Comparing against zero is the same argument with u=0. The periodicity identities l_{s+c}=l_s+m and u_{s+c}=u_s+m reduce the required inequality to the indicated finite minimum. For D=c(d−1)+1 this minimum is (d−1)m+γ(C), proving the claim. QED.

For example, C={0,t} with 0<t≤m/2 has γ=t; no cyclic modular Sidon condition is needed. A singleton has γ=m. For C={0,t,2t} with 0<t≤m/3 the minimum is min(t,4t−m), so sufficiently balanced three-residue patterns also attain the generic bound. If a P8 pattern has period m=rp and b_i=ri+e_i, all offsets within an interval of diameter W, then l_{s+1}−u_s≥r−2W, giving an explicit order-lift regime.

## Theorem 4: two-residue exact regimes and optimal symmetric-weight intermediate bound

Up to an endpoint error O(1), translation or reflection reduces a two-residue pattern to B={0,t}, 0<t≤m/2. If t=m/2 then X_Q is an arithmetic progression of step t, and H=F_{2,ceil(Δ/t)}(2Q). If 0<t<m/2:

* If τ≤t, then H(X_Q)~sqrt(2Q/(2d−1)), by Theorems 1 (S={0}) and 3.
* If τ>min(m−t,2t), then H(X_Q)~sqrt(Q/d), by Theorem 2 (also Agent75's exact high-separation regime).
* If t<τ≤min(m−t,2t), then

      (1−o(1))sqrt(Q/d) ≤ H(X_Q) ≤ sqrt(4Q/(4d−1))+O(Q^(1/4)).

  The upper bound is the best obtainable from (1) with symmetric weights; no matching lower bound is claimed.

Proof of the intermediate bound. Here R={0,t,m−t}. Take weights α=2d at zero and β=2d−1 at ±t. The two-variable quadratic minimum is κ=(α+β)/2=(4d−1)/2. The maximum cycle ratio is 2/m. To see this, list simple cycles: loops have length dm and reward at most 2d. The two-cycles involving zero have one circular gap t<τ and length at least 2dm, reward 4d−1. The two-cycle between ±t has length at least (2d−1)m and reward 4d−2. The clockwise three-cycle has gaps t,m−2t,t, so at least two short gaps (<τ); its length is at least 3dm and reward 6d−2. The reverse three-cycle has gaps m−t,2t,m−t, all ≥τ, hence length (3d−1)m and reward 6d−2. Both the loop at zero and reverse three-cycle attain 2/m. Longer cycles decompose into simple cycles. A single residue class gives the lower bound.

To show optimality within (1), normalize α>0 and let x=β/α≥0. If x≤1, κ=α(1+x)/2, and the zero loop and reverse three-cycle force

    mρ/κ ≥ max{ 2/[d(1+x)], 2(1+2x)/[(3d−1)(1+x)] }.

The first expression decreases in x, the second increases, and they meet at x=(2d−1)/(2d), where the maximum is 4/(4d−1). If x≥1, κ=α and the reverse three-cycle gives mρ/κ≥(1+2x)/(3d−1)≥3/(3d−1)≥4/(4d−1). The proposed weights achieve equality. QED.

This extends the earlier alternating-pattern Δ=2 bound (d=1,t=1,τ=2) to all intermediate two-residue regimes. The unresolved interval is genuinely smaller than the generic obstruction. The low-τ theorem includes patterns with distinct modular differences close together, where the predecessor's cyclic separated-Sidon sufficient condition does not apply. For d>1 the new generic and order-lift coefficients are different from the earlier p/d bound.

## Remaining work

These are exact asymptotics for substantial periodic families and stronger universal upper bounds for every fixed periodic pattern. P7/P8 allow arbitrary nonperiodic bounded-gap sets or block choices and all h, and are not solved. In particular the middle two-residue regime and the sharp worst-case fixed-separation adaptive constant remain open. Obtain independent proof and literature reviews before any verified claim. The analytic proofs above are self-contained apart from the established interval asymptotic and weighted-window inequality explicitly attributed to Agent75. 
