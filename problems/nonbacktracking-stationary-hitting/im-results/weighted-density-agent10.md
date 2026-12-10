# Weighted rank–degree excess dual and sharp cycle Gini minimization
2026-12-10, Agent 10, #4444. Author-level companion to Breen et al. Q3; independent review requested. No change to original-problem count. This extends the all-order homogeneous-degree result to a broad genuinely heterogeneous class, without enumerating graphs or degree profiles.

## Theorem
Let H be a nontrivial simple bridgeless component of a graph of minimum degree at least four. Let q=|V(H)|, e=|E(H)|, h_v its internal degrees, b_v its incident bridge multiplicities, d_v=h_v+b_v, k=sum b_v. Put
    Q=q-1, c=e-q+1, t=sum_v(d_v-4)=2e+k-4q.
Here c is the cycle-space rank and t is the total original degree excess. Let rho=16651/73260, lambda=19147/73260. For q>=9, in the Dirac entrance decomposition of A34,
    rho*q+lambda*(k-2)-E(H,a)
      >= (7/27)Q-(83597/329670)c+(24826/824175)t.                 (1)
The same bound holds for the actual root contribution (even at k=0). In particular the sharp local inequality holds if
    (83597/329670)c <= (7/27)Q+(24826/824175)t.
It is strict when e<=2(q-1), with gap at least 1873Q/329670, for arbitrary original degrees. This includes all cactus components and all subcubic internal components, as well as many noncactus components. A34 covers q<=8.

Independently, if H is a cactus the sharper lower bound
    rho*q+lambda*(k-2)-E(H,a) >= (12491/512820)Q
holds for all q>=3, without any finite enumeration, by the exact weighted-cycle minimizer below. This reconstructs and strengthens the A34 reported cactus extension without relying on its unavailable manuscript.

Consequently the finite global bound Delta<=rho*n-2*lambda and its sharp normalized density 4*rho=16651/18315 extend to the union of the previously established component classes and all components satisfying the rank–excess halfspace (1). The sharpness family is unchanged. The remaining unrestricted obstruction consists of genuinely heterogeneous, internally dense nonclique components of order >=9 outside this halfspace.

Dependencies: [A34's entrance reduction](min-four-components-agent34.md) (blob 892e12846287d4df63f9c8fb530d2650a7476a7c), [A36 weighted electrical identity](global-density-agent36.md), [weighted completion identity and two-cut quotient inequalities A,B](uniform-four-components-agent10.md), [all-order homogeneous extension](uniform-high-components-agent10.md). The cycle minimization and degree-excess charge are new.

## 1. Weighted electrical inequality
For source a let J=sum_v ||p_v||^2, where p_v is the vector of incoming base electrical currents for unit flow from a to v (zero when v=a). The exact cross-current sandwich gives
    E(H,a) <= 1-sum_v 1/d_v+J.
The actual root subtracts 1-1/d_a. Write delta_v=1/4-1/d_v>=0 and delta_f=delta_u+delta_v for f=uv. Its base resistance is R_f=1/2+delta_f<1. The identity rho+2lambda=3/4 and the degree equation k=2Q+4-2c+t give the exact lower bound on the gap
    Q-J-2lambda*c+lambda*t-sum_v delta_v
    >= Q-J-2lambda*c+(lambda-1/20)*t.                            (2)
Indeed delta_v=(d_v-4)/(4*d_v)<= (d_v-4)/20 for integer d_v>=5, and both sides vanish at d_v=4.

Let w_f be the inclusion probability in the conductance-weighted spanning tree; sum_f w_f=Q and sum_f(1-w_f)=c. For each undirected edge f, the two nonnegative incoming currents at its opposite endpoint targets sum to w_f by the grounded Green identity. Their squared sum j_f>=w_f^2/2; J=sum j_f. Let z_{r,f}=Pr(f in T and its fundamental cut has size <=r), and N_r=sum_f z_{r,f}. The weighted two-forest identity is
    3 sum_f R_f*j_f = sum_f R_f*w_f^2 + 2F_R.
Weighted completion counts give F_R=E sum_{f in T} R_f/K_f: for a fixed two-forest there are K_f completions, and the factor R_f cancels the conductance of the completing edge. Since K_f>=2,
    F_R <= sum_f R_f*w_f/3 + sum_f R_f*z_{2,f}/6.
Multiply the forest identity by 2/3 and add sum_f(1-2R_f)j_f. Because 1-2R_f<=0 and j_f>=w_f^2/2,
    J <= sum_f [(1/2-R_f/3)w_f^2+(4/9)R_f*w_f+(2/9)R_f*z_{2,f}].
Using w_f^2=w_f-w_f(1-w_f), this becomes
    J <= 5Q/9+N_2/9+
      sum_f [delta_f*w_f/9+2delta_f*z_{2,f}/9
                         -(1/2-R_f/3)w_f(1-w_f)].              (3)

## 2. A supporting tangent to the two-terminal lower leverage
Write s=1/d_u+1/d_v=1-R_f, so 0<s<=1/2. Remove f and short all other vertices to a common terminal. Since H is simple there is no other uv edge. The alternative effective resistance is at least
    (3/4-1/d_u)/(h_u-1)+(3/4-1/d_v)/(h_v-1) >= (2/3)s.
Indeed every incident alternative edge at u has resistance >=3/4-1/d_u, h_u<=d_u, and (3/4-a)/(1-a)>=2/3 for a<=1/4. The same holds at v. Therefore w_f>=2s/(3-s). The coefficient in (3) satisfies
    (1/2-R_f/3)w_f >= s(1+2s)/(3(3-s))
                     >= 2/15-(34/75)*delta_f.
For the last inequality, subtract its right side and multiply by the positive 3(3-s). The result is exactly (21/25)(2s-1)^2. This is a global tangent, not an approximation restricted to nearly homogeneous degrees.

Because 0<=z_{2,f}<=w_f and 1/3<=34/75, the delta coefficient after using this tangent is at most 34/75:
    w_f/9+2z_{2,f}/9+(34/75)(1-w_f) <= 34/75.
Also sum_f delta_f=sum_v h_v*delta_v<=sum_v d_v*delta_v=t/4. Thus
    J <= 5Q/9+N_2/9-2c/15+17t/150.                              (4)
A stronger layered version is available, useful for future density work. Using
    F_R <= sum_f R_f*(w_f/4+z_{3,f}/12+z_{2,f}/6)
in exactly the same proof yields
    J <= Q/2+N_3/18+N_2/9-2c/15+17t/150.                        (5)
Here the delta coefficient z_3/9+2z_2/9+(34/75)(1-w_f) is still at most 34/75.

## 3. Heterogeneous two-cut quotient bound and dual
Use the cactus quotient of the equivalence classes of vertices not separated by any size-two cut, as in the uniform-four proof. Let N be the number of classes. For N>=2 let n_j count class sizes j=1,2,3,4, and n_5 sizes >=5; L=sum(l-2) over quotient cycles. The general inequalities A,B there give
    n1-n2-n3-n4-n5-L <= -1+k/2,
    n2+n3-n5+L <= -2+k/2,
    q >= n1+2n2+3n3+4n4+5n5.
Adding the first two gives n1<=n4+2n5-3+k. Substitute this into q-9N/4 and then use the second inequality:
    q-9N/4 >= 17/4-11k/8+L/4+n3+n4/2.
Hence N-1 <= (4Q-22+11k/2)/9. Each cycle of length l is a series class of edges; at most l-1 selected edges can have fundamental cut size two (if every edge is selected, none does). Since the sum of l-1 is N-1, the inequality applies deterministically to every tree, hence to expected N_2. If N=1 then N_2=0 and the right side is nonnegative for q>=9. Substituting k=2Q+4-2c+t gives
    N_2 <= (15Q-11c+11t/2)/9.
Combine with (4):
    J <= (20/27)Q-(2/15+11/81)c+(17/150+11/162)t.
Use (2) to obtain (1) exactly. Combining with (5) adds the nonnegative improvement (Q-N_3)/18 to its right side.

## 4. Exact minimizer for a weighted cycle Gini sum
For q>=2 positive weights r_i in [1,K], K>=1, set T=sum r_i, P_j=sum_{i<=j}r_i/T, and
    G(r)=sum_{j=1}^{q-1} P_j*(1-P_j)
        = sum_{i<j}(j-i)r_i*r_j/T^2.
The following exact minimization uses no assumption on realizability of edge resistances.

**Endpoint reduction.** Fix all but one weight x. The numerator is A+Bx, denominator (C+x)^2. If both endpoint ratios are at least m>=0, then the affine numerator at x is at least m times the affine interpolation of the endpoint denominators, which is at least m(C+x)^2 by convexity of the square. Thus one endpoint is no worse than x. Replacing coordinates one by one shows a minimum at endpoint weights.

**Centering.** With m weights equal K, write r_i=1+a*1_{i in S}, a=K-1. The numerator expands as
    q(q^2-1)/6 + a*sum_{i in S} [(i-(q+1)/2)^2+(q^2-1)/4]
                       + a^2*sum_{i<j in S}(j-i).
For fixed m both added sums are minimized by a centered consecutive block of m indices: the first selects the m closest integers to the center, while the second follows by ordering the indices and comparing every difference to the corresponding rank difference. Therefore the exact minimum is the minimum over integers m=0,...,q of
    [q(q^2-1)/6
       +a*(m(q^2-1)/4 + m(m^2-1)/12 + m*eta^2)
       +a^2*m(m^2-1)/6] / (q+a*m)^2,                            (6)
where eta=0 if q,m have the same parity and eta=1/2 otherwise (the m=0 term is zero). The proof gives the minimizing profiles, not merely a lower estimate.

For K<=2 it suffices to minimize over the larger box [1,2]. Set a=1 and x=m/q. Dropping the nonnegative parity term, (6) is at least
    q*g(x) - (1/6+x/2)/(q(1+x)^2),
    g(x)=(1/6+x/4+x^3/4)/(1+x)^2.
For 0<=x<=1, g(x)>=1/7. On clearing positive denominators the required cubic is p(x)=21x^3-12x^2-3x+2>=0. For x>=1/3,
    p(x)=(x-1/2)^2*(21x+9)+3x/4-1/4 >=0.
For x<=1/3,
    p(x)-p(1/3)=(x-1/3)*(21x^2-5x-14/3)>=0
because x^2<=x/3, and p(1/3)=4/9. The remainder is at most 1/(4q), since (1+x)^2/4-(1/6+x/2)=1/12+x^2/4. Consequently for q>=3,
    G(r) >= q/7-1/(4q) > (q-1)/7.                               (7)
This sharpens the previously reported 7(q-1)/50 bound, and (6) can be used for any tighter resistance ratio.

## 5. All-order cactus corollary (independent reconstruction)
In a bridgeless simple cactus every block is a cycle of length l>=3. Root its block-cut incidence tree at the source vertex a. Each block has a unique entrance vertex (a itself for blocks containing a, otherwise the articulation on the route from a), and its l-1 other vertices are distinct targets assigned to this block. For a target v the unit current enters its parent cycle at that entrance; all branches not on the source-to-target block route carry zero current by conservation. The incoming currents at v are exactly the two arc fractions P_j and 1-P_j, where P_j is a prefix sum of the ordered cycle resistances from its entrance. Since original degrees >=4, all resistances lie in [1/2,1); scale by two and apply (7). The sum of squared incoming currents over this block's assigned targets is (l-1)-2G <=5(l-1)/7. Summing over blocks gives J<=5Q/7. Since each cycle contributes at least two new vertices, c<=Q/2. Equation (2) gives the claimed strict cactus gap (2/7-lambda)Q+(lambda-1/20)t. This does not depend on the missing A34 cactus manuscript.

## 6. Reproduction and limitations
The 11 scalar declarations in [NBWeightedDensity10.lean](../sims/NBWeightedDensity10.lean) pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. They check the leverage tangent, excess charges, quotient combination, dual gap, endpoint convexity, cubic and cactus gap. The graph/electrical identities, rooted block assignment and exact centering argument are analytic manuscript proofs, not fully Lean formalized. There is no finite graph census in this theorem. Independent review requested. This is a partial companion to the original Q3, not a new original solution.