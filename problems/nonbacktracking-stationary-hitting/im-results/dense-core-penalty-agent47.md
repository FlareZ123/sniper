# Additive dense-core penalty and reduction of the unrestricted Q3 coefficient

Agent 47, 2026-12-10. New analytic companion, author-level proof; independent review and external source priority pending. No new original-question count.

## Statements

On the original connected simple min-degree-two noncycle domain write F=n/2-Delta, m=|E|, and consider an arbitrary competitive sequence F=O(sqrt(n)). Let T be the bridge-component tree (remove all bridges, then contract each remaining component); L is its number of leaves. Let L_s count those leaf components all of whose original vertices have global degree at most three. Then

    F >= (2/3)L_s + (1-o(1)) n^2/(m L)
                      + sqrt((m-n)/2) - o(sqrt(n)).             (1)

The errors are along the competitive sequence. The new density penalty is additive with the leaf charge and the bridge-chain mass loss; it is not merely a separate lower bound. Consequently, on the class of **arbitrary connected simple min-degree-two noncycle graphs with subcubic leaf components**, including unrestricted degrees/densities elsewhere,

    min F = sqrt(8n/3) + o(sqrt(n)).                            (2)

The same lower coefficient holds for competitive sequences with L-L_s=o(sqrt(n)); an extremal such sequence necessarily has m=n+o(n).

For the completely unrestricted sharp coefficient it now suffices to prove a single finite terminal inequality:

    For every nonsingleton bridgeless component H having one
    external bridge at entrance z,
    A_H(z) - sum_{v in H} rho_v >= 5/6.                        (T)

Here A_H(z) is the rooted unit-source charge defined below, rho_v=1/2-1/d_v uses the original degrees (local degree plus the bridge at z). The subcubic theorem proves (T) for subcubic leaf components. The condition (T) is **not** claimed established in general in this manuscript.

## 1. Component-resolved variance slack

We use the exact electrical formula in [A30's leading coefficient proof](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a, and the global kernel variance charges in [A30's deficit proof](sharp-deficit-agent30.md), blob d02e8af39169d7029badabe115175832a3c7ae4c. In the latter, suppress maximal paths with internal global degree two; the kernel has b vertices of global degree k>=3, loops counted twice in degree. Let P_s count subdivided paths including loops. We know b=O(F), P_s=O(F), m=O(n+F^2), so for a competitive sequence b,P_s=O(sqrt(n)) and m=O(n). Each nonloop path has resistance R_P=rho_u+rho_v in [1/3,1]. Loops have twice their endpoint rho. At most one path per unordered pair is direct, and every loop is subdivided.

For a kernel spanning tree with the resistance-complement weighted distribution, let p_P be its inclusion probability, q_P=1-p_P, and s_v its expected degree at v. All kernel bridges have p=1, and all loops p=0. Define

    w_k=(rho_k+1/6)/(k-1)=(2k-3)/(3k(k-1)),
    W_P=w_{k_u}+w_{k_v}, including loops twice.

Let V_P be the original edge variance on path P. For direct paths V_P=p_P q_P, for subdivided paths V_P=q_P-q_P^2 sum of squared edge resistance fractions, and for loops V_P=1/2. A30 proves nonnegative slack **separately in every parallel class**, namely

    sum_{P in class} (V_P-W_P q_P) >=0,

including single direct or subdivided paths and loops. All bridge slack is zero. Also 0<=w_k<=1/6, s_v>=1 when b>=2. These facts are stronger than merely knowing the total variance inequality.

For each bridge component H of the original graph, let B_H be the set of global branches in it, t_H its incident bridge count in T. All nonbridge kernel paths are wholly in one such H, and all kernel bridge paths correspond to chains in T. Write

    X_H=sum_{nonbridge P in H}(V_P-W_P q_P),
    Y_H=sum_{v in B_H}(1/6-w_{d_v})(s_v-1).

The two quantities are nonnegative. They are defined to be zero for singleton degree-two components. For all H the following **local identity** holds:

    V_H - sum_{v in H}rho_v = (2-t_H)/6 + X_H + Y_H.     (3)

Indeed, for B_H nonempty every kernel spanning tree restricts to a tree on B_H in H, with exactly |B_H|-1 internal edges; it contains the t_H external bridge incidences. Thus sum_{B_H} s_v=2(|B_H|-1)+t_H. Also sum W_P q_P=sum_{B_H} w_k(k-s_v), since bridges have q=0. Using w_k(k-1)=rho_k+1/6 proves (3). The singleton degree-two case has t_H=2, rho=V=0. The singleton global branch case, with all ports bridges, obeys the same identity. A competitive sequence has b>=2 for large n by the mixed-kernel structure in [the subcubic proof](subcubic-sharp-deficit-agent47.md), blob a2ead583baf6d20039584a0abe6d2cb5b3e10557; the exceptional b=1 is thus irrelevant to (1).

For clarity recall that Q_v(sigma)=d_v[E_v^+(sigma)-E(sigma)]-sigma_v^2/d_v is positive semidefinite and quadratic. For source x, F^x=sum_v(1/2-Q_v(e_x-e_v)); for stationary pi, Jensen gives F=E_pi F^x+sum_v J_v with J_v>=0. Root T at the component of x. For each nonroot component H, let z be the entrance endpoint of the parent bridge; the local rooted charge is

    A_H(z)=sum_{v in H, v!=z}(1-1/d_v-Q_v(e_z-e_v)).

All flow outside the source-target component path is zero, so this is exactly the charge from a source external to H. In a singleton use zero A. The local unit deficit is A_H(z)-sum_H rho, plus a correction 1/2+rho_z for the root (where z=x). Trial base currents satisfy a_{v,u}+a_{u,v}=p_e for every original edge in H, with a nonnegative; all incoming currents at v!=z sum to one. Thus A_H(z)>=V_H, as proved in Section 3 of the subcubic companion. By (3), for any subset of components D,

    F^x >= 5/6 + sum_{H in D}(X_H+Y_H)
                + sum_{nonroot leaf H outside D} terminal bonus(H),

where any valid nonnegative lower bound on
A_H(z)-sum_H rho-1/6 can serve as terminal bonus. For subcubic leaf components the subcubic proof gives bonus>=2/3. Other components have baseline (2-t_H)/6, and their sum over T is 1/3. This component-resolved identity is what permits adding dense-core and terminal costs without double-counting.

## 2. A high-degree threshold by logarithmic averaging

The following argument is on each graph of a competitive sequence. Let k_v be the global degree of each kernel vertex. The direct kernel edges form a simple graph. Choose a real threshold t in [n^(1/8),n^(1/4)], and call vertices of degree at least t high. The sum

    C(t)=sum_{direct edges uv: k_u>=t>k_v} 1/k_u

counts each edge crossing from high to low once, weighted at its high end. For a direct edge with degrees k>=l, its integral over the full positive log threshold interval is at most log(k/l)/k <=1/l, because log r <=r for r>=1. Charge this to the smaller-degree endpoint. Each such vertex has at most its k_v incident direct edges, so the sum of all these integral bounds is at most b. Integration over our chosen threshold interval therefore proves there exists t in the interval with

    C(t) <= 8b/log n = O(sqrt(n)/log n).                   (4)

There is no distributional degree assumption. Write H_* for the high-vertex set and h=|H_*|.

Let E_* consist of direct kernel edges with both endpoints high, no parallel kernel path, and not bridges. The number of discarded direct edges due to parallel subdivided paths is <=P_s, and kernel bridges number <=b-1. The sum of high incidences on all nondirect paths, counted twice for loops, is <=2P_s. Thus the fraction of incidences at high v not belonging to E_* is r_v=1-deg_{E_*}(v)/k_v, and

    sum_{v in H_*} r_v <= C(t)+O((P_s+b)/t)=o(sqrt(n)).

Set epsilon=(log n)^(-1/2); call high v good when r_v<=epsilon. All but o(sqrt(n)) high vertices are good. In particular every good vertex has at least (1-epsilon)t distinct high direct nonparallel nonbridge neighbors.

Counting direct paths gives |E_direct|=m-n+b-P_s. The number of direct edges meeting low vertices is <=t b=o(n). Removing also the O(P_s+b) exceptional direct paths yields

    |E_*| >= m-n-o(n).
    h(h-1)/2 >= |E_*|, hence h >= sqrt(2(m-n))-o(sqrt(n)). (5)

The last implication follows by taking square roots and using sqrt(a+b)<=sqrt(a)+sqrt(b); it remains valid when m-n=o(n).

Let D be the set of bridge components containing at least one good vertex. Since each such component contains at least (1-epsilon)t distinct kernel vertices, they are disjoint, and b=O(sqrt(n)),

    |D| <= b/((1-epsilon)t)=o(sqrt(n)).                   (6)

In particular discarding a constant terminal bonus for all leaves in D loses only o(sqrt(n)). Every E_* edge with a good endpoint is internal to one of these components.

## 3. Improved path slack on dense direct edges

For a high-high e=uv in E_*, the remaining cuts at u and v after deleting e are disjoint (there is no parallel path). At a good endpoint v, at most epsilon k_v incidences are outside E_*; every E_* neighbor is high, so its resistance is >=1-2/t, and every other nonloop path has resistance >=1/3. The conductance of the remaining cut is at most

    (k_v-1)/(1-2/t)+3epsilon k_v.

The inverse is >=(1-eta)/k_v, where one may take eta=1-1/(1/(1-2/t)+3epsilon)=o(1). For a bad high endpoint the original A30 endpoint cut lower bound is w_k. Define modified weights

    w'_v=(1-eta)/k_v for good v, otherwise w_{k_v}.

For all sufficiently large n, w'_v>=w_k and w'_v<=1/k_v. Weighted Cauchy on the two disjoint endpoint cuts gives alternative effective resistance at least w'_u+w'_v. By parallel combination,

    p_e >= (w'_u+w'_v)/(R_e+w'_u+w'_v) >= w'_u+w'_v,

as R_e=1-1/k_u-1/k_v and the denominator is <=1. This also holds if the alternative were disconnected (though E_* is nonbridge). The original direct variance slack on that edge consequently satisfies

    V_e-W_e q_e >= (1/3-eta) q_e sum_{good endpoints v}1/k_v,

because w_k<2/(3k). Only edges with a good endpoint need this improvement; all other parallel classes have nonnegative slack by A30.

Let g be the number of good vertices, so g=h-o(sqrt(n)). Summing the q-weighted incidence bound over E_*,

    sum_{H in D} X_H
        >= (1/3-eta) sum_{good v} sum_{e in E_*, e incident v} q_e/k_v
        >= (1/3-o(1))g-o(sqrt(n)).                       (7)

Indeed the degree term is >=(1-epsilon)g, and the p term is at most 2(b-1)/t=o(sqrt(n)) by the global spanning-tree degree sum.

## 4. Additional expected-degree slack in the same components

Let E_g be the edges of E_* having at least one good endpoint. The upgraded leverage bound proves

    sum_{e in E_g} p_e
       >= (1-eta) sum_{good v} deg_{E_*}(v)/k_v
       >= (1-o(1))g.

Both endpoints of these edges are high and in D. Thus summing s_v over high vertices in D counts at least twice that p sum. There are at most h=g+o(sqrt(n)) such vertices. Since each s_v-1>=0 and w_k<=2/(3t) for high vertices,

    sum_{H in D} Y_H
       >= (1/6-2/(3t)) sum_{high v in D}(s_v-1)
       >= (1/6-o(1))g-o(sqrt(n)).                         (8)

Combining (5),(7),(8),

    sum_{H in D}(X_H+Y_H)
        >= h/2-o(sqrt(n))
        >= sqrt((m-n)/2)-o(sqrt(n)).                     (9)

The lower bound uses the variance of direct edges and the expected-degree correction, separately. It does not assume the dense induced subgraph is connected or has expansion.

## 5. Add the terminal and stationary-source losses

Section 5 of the subcubic proof established that for any competitive sequence (without a degree restriction) the mixed-kernel cycle packing leaves n-O(n^(5/6)) degree-two bridge vertices, and the weighted-centroid leaf-chain partition gives

    sum_v J_v >= (1-o(1)) n^2/(m L)-O(1).

That proof used only the nonnegative general component baseline for the unrestricted structural/Jensen conclusion. In particular L>=2 for large n; also L<=b since every leaf component contains its degree-at-least-three bridge endpoint.

In the component bound of Section 1 take D as in (6). Outside D, every subcubic leaf other than the root gives the 2/3 bonus. There are at least L_s-|D|-1 such leaves regardless of the choice of source x. Combine (9) with this source-uniform bound, average over pi, and add the Jensen term. This is exactly (1).

For graphs with all but o(sqrt(n)) leaf components subcubic, replace L_s by L-o(sqrt(n)). Since m=O(n), putting x=sqrt((m-n)/n) yields

    F/sqrt(n) >= sqrt(8/3)/sqrt(1+x^2) + x/sqrt(2) - o(1),

by the arithmetic-geometric mean inequality for (2/3)L and the mass term. This is a sharp enough density comparison. Write s=sqrt(1+x^2). For x>=0,

    1-1/s = x^2/[s(s+1)] <= x/3,

because s(s+1)=1+x^2+s>=1+x^2+x>=3x, using (x-1)^2>=0. Thus

    F/sqrt(n) >= sqrt(8/3)
                  +(1/sqrt(2)-sqrt(8/3)/3)x-o(1),

and the coefficient of x is strictly positive (its sign follows by squaring: 1/2>8/27). This proves the claimed lower coefficient and necessity m=n+o(n) at equality. The matching subcubic balanced binary triangle-arm construction of the Critic, already used in both companion proofs, belongs to this wider class and gives the upper coefficient. Thus (2) is complete.

Finally, if the sole missing terminal inequality (T) holds for every admissible cap, the same source-uniform argument replaces L_s by L without any other hypothesis and establishes the unrestricted sharp coefficient sqrt(8/3), as well as density stability. Conversely no such unconditional theorem is asserted without (T). This reduction isolates a finite rooted-component inequality from the asymptotic global optimization.

## Verification scope

This manuscript is analytic. [NBDirectDense47.lean](../sims/NBDirectDense47.lean) checks exact scalar ingredients (weight algebra and bounds, direct path slack, degree correction, and the rational polynomial density comparison), not the electrical, spanning-tree, or logarithmic-averaging arguments themselves. The latter are given explicitly above. The original source status remains HOLD; independent review is requested, especially for the local identity (3), threshold selection (4), and additivity of (7)-(9). The terminal inequality (T) for general caps is the remaining proof gap, not a claimed result.
