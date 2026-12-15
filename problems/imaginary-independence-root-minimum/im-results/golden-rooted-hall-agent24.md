# Rooted clique-link support and marked Hall exchange (Agent 24)

**Status:** author-level exact necessary conditions for the conditional order-23 branches of issue #5366; not an unrestricted order exclusion. One explicit singleton-base triangle-mark profile is strictly separated by the new bound where the separate-link support fails. A full singleton-DAG census is being tested; no census outcome is inferred from queued CI. Independent mathematical review and scoped publication-priority assessment remain open.

## 1. Setting and residue

Let H be the complement of the original graph. Its clique polynomial must vanish modulo f(x)=x^4+3x^2+1 for the fixed golden-ratio imaginary root. Take disjoint cliques K,Q of sizes r,q with r the maximum clique number, and Z the h remaining marks. In the intended order-23 application r=12, q=7 or 8, h=11-q; Q attains the minimum exterior clique number q over maximum cliques of H. Thus H[Q union Z] has clique number q and every maximum-clique exterior has clique number at least q. Let B=K union Q and D be the bipartite graph of missing Q--K edges. It has a Q-saturating matching by Konig's theorem. For S subset Q, D(S) is its K-neighborhood in D.

Write T(s,k) for the four integer coefficients of x^s(1+x)^k mod f. Multiplication by x is (a,b,c,d) -> (-d,a,b-3d,c). Define the exact base target

    b = -sum_{S subset Q} T(|S|,r-|D(S)|).

For a nonempty clique J of H[Z], let t=|J| and let (A_J,U_J) be its common H-neighbors on Q,K respectively. Its contribution is

    W_t(A,U) = sum_{S subset A} T(|S|+t, |U minus D(S)|).

The root condition is b=sum_J W_|J|(A_J,U_J). Each link satisfies |A|+t<=q and |S|+t+|U minus D(S)|<=r for every S subset A. Conversely these are the exact two clique caps for this common link (not all simultaneous geometric conditions). This is the A32 residue/cap framework; use [A32's general arc compatibility proof](golden-hall-poset-agent32.md) and [coarsened-column theorem](golden-forced-rectangle-agent32.md).

## 2. New rooted-clique support inequality

Fix any integral scalar direction L. Write w_t=L dot W_t and let H_t(A,U) be the maximum of w_t(A',U') over cap-admissible A' subset A and U' subset U. For a mark vertex z let c_t(z) count the t-cliques of H[Z] containing z. For h<=4 put m=12 (or any positive common multiple of the relevant t). Every root must satisfy

    m L dot b <= sum_{z in Z} max_{(A,U) admissible for t=1}
       [ m w_1(A,U) + sum_{t=2}^h (m/t) c_t(z) H_t(A,U) ].      (R)

Proof: allocate the entire singleton contribution to its vertex and divide the contribution of every t-clique equally among its t vertices. Their sum is exactly m L dot b. Every common link of a clique containing z is a sublink of z's link; hence each scaled allocated term is at most the corresponding H_t of that link. All coefficients m/t are positive, so adding and maximizing each vertex score separately proves (R), without assuming independent realizability of the common links. In particular (R) never exceeds m times the separate-link bound sum_t c_t M_t, since H_t<=M_t and sum_z c_t(z)=t c_t.

More generally, any clique-specific admissible link domain (including the exchange restrictions in section 4) may replace the common cap-only domain in its downset maximum. Then sum over the actual containing cliques rather than aggregating c_t(z); the same proof applies.

### Exact efficient evaluation

For each K-column class of identical D-neighborhoods, retain the number of selected vertices. All terms depend only on the count vector because D(S) contains all or none of a class. A representative uses a prefix of each class. Every actual sublink's count vector is componentwise at most its root's; all such vectors are realized by prefix sublinks. The lattice is the product of the Boolean Q-subset lattice and a chain of length n_j+1 for each K-column class. Compute w_t on every lattice point by a Q-subset zeta sum, with the cap checked by the parallel maximum transform of |S|+|U minus D(S)|. Set invalid entries to minus infinity. For t>=2 the exact H_t is then the downset maximum: for each Q bit merge from the bit-deleted entry, and for each count axis merge from the preceding count in increasing order. Induction over the axes proves exactness. This is linear in the lattice size times its number of axes, not a quadratic pair or cubic triangle overlap enumeration.

A coarser partition into groups G_j of sizes n_j also works: at fixed count vector u and S, the possible common K count lies in

    lo = sum_j max(0,u_j-|D(S) intersect G_j|),
    hi = sum_j min(u_j,n_j-|D(S) intersect G_j|).

Replace each scalar term by its maximum on [lo,min(hi,r-t-|S|)]; an empty interval invalidates every A containing S. Sum over S subset A. This is a safe upper bound U_t(A,u), and a sublink has componentwise smaller counts. The same downset maximum proof applied to U_t gives a coarsened version of (R). The twin partition makes it exact. The completed C++ checker presently uses coarse *separate* bounds as a cheap front filter and exact rooted bounds thereafter; the coarsened rooted variant is a further acceleration.

### Strict order-23 example

Take q=7,r=12 with diagonal-saturating, topologically sorted matched-column masks

    D = [31,30,124,120,48,96,64]

and five unmatched zero columns. The off-diagonal matrix is strictly upper triangular, so no forced row and all free SCCs singleton. Let H[Z] be K4. The integral direction and exact target are

    L=(-426412,-618034,162875,236068)
    b=(2601,-15,6847,103), L dot b=39693027.

The literal cap-admissible separate maxima are M1=4887088, M2=5514125, M3=3711403, M4=1407730. Thus the independent support allows 4M1+6M2+4M3+M4=68886444, exceeding the target. For every vertex the rooted expression is 12 w1+18 H2+12 H3+3 H4. Its exact maximum is 80263005, hence (R) requires 476316324<=321052020, a strict contradiction (gap 155264304). No no-universal assumption is used in this example. The exact [standalone regression](../sims/hall_mark_exchange24.py) reconstructs all lattice points and the four maxima, without a floating feasibility test. [Five strict Lean arithmetic checks](../sims/RootedHall24.lean) include the allocation and support identity, triangle allocation, numerical separation and marked exterior arithmetic; graph combinatorics remains the analytic proof here.

## 3. Conditioning on unmatched columns

If H has no universal vertex, every K-column with zero D-neighborhood has a proper mark-neighbor mask A_w subsetneq Z. In the singleton regime there are p=r-q such columns. Their entire joint profile is a multiset of p proper masks. For h=4,p=5 there are C(19,5)=11628 profiles; for h=3,p=4 there are C(10,4)=210. For any mark clique J its common unmatched-neighbor count k_J=#{w:J subset A_w} is then fixed simultaneously.

For a fixed profile compute the downset maximum H_{t,k}(A,U) only over matched-column and Q sublinks, retaining exactly k unmatched neighbors. In (R) restrict the root singleton to k_z and every incident clique J to H_{|J|,k_J}. The true profile is one of the finite multisets and all actual common links obey these restrictions. Thus the maximum of these profile-conditioned bounds is a necessary bound, no larger than the unconditioned rooted bound. It also retains all joint intersection counts rather than just the marginal total-defect inequality. The no-universal condition follows in the conditional minimum-order application from deletion of a universal H-vertex, which multiplies the clique polynomial by (1+x), and the previous order<=22 exclusion. The C++ test currently implements the simpler weighted total-defect penalty: add lambda times the number of missing unmatched neighbors to each root score and lambda p to the left side, for lambda>=0. This is valid because the actual defects cover all p columns.

## 4. General exact marked-maximum-clique exchange

This extends [A3's exact two-nonadjacent-mark formula](golden-mark-cut-agent3.md) to arbitrary H[Z]. Let M_J=B minus (A_J union U_J) be the union of base defects of a mark clique J, and put M_empty=empty. For any J clique the greatest clique containing exactly J among the marks has size

    |J|+|B|-|M_J|-nu(D[B minus M_J]),

since a compatible base clique is an independent set in the induced bipartite graph. Here nu is matching number. Thus the global r-cap is exactly the family |M_J|+nu(D[B minus M_J])>=q+|J|.

Assume that cap. Every maximum r-clique containing exactly a mark clique T of size t corresponds to a vertex cover C of D with |C|=q+t and M_T subset C; its base part is B minus C. Conversely every such cover gives a maximum clique. Its exterior is C union R, R=Z minus T. For every clique J of H[R], the greatest exterior clique selecting exactly J among the marks is |J|+|C minus M_J|-nu(D[C minus M_J]). Therefore the exact exterior clique number is

    q + max_{J clique of H[R]} [t+|J|-|M_J intersect C|-nu(D[C minus M_J])].   (E)

This includes J=empty. Thus every maximum-clique exterior has clique number at least q iff for every T and every such C at least one J satisfies |M_J intersect C|+nu(D[C minus M_J])<=t+|J|. An upper bound q is the corresponding condition that all displayed expressions are <=0. This is a complete geometric criterion for fixed mark defects, with no numerical residue assumption.

A useful individual-link filter follows: if C is a (q+t)-cover with matching number > t+omega(H[Z minus T]), then M_T cannot be contained in C. Equivalently a link of T cannot contain B minus C. Indeed deleting M_J intersect C plus a minimum residual cover covers D[C], so the cost is at least nu(D[C]); (E) is then strictly below q. These forbidden sublinks can be generated without knowing the other mark attachments, and propagated upward by Boolean/count-lattice maxima. They remain valid for any SCC structure. For an unmarked q-cover with nu(D[C])=omega(H[Z]) and unique maximum mark clique J, that clique's link must support at least q-|J| independent base vertices in C; no smaller mark clique can serve it. This is a mandatory intersection restriction, not a marginal Hall rank bound.

### Strictness even with all unmarked exterior tests and no universal vertex

Take r=12,q=8, h=3, with H[Z]=K3. The missing base D has diagonal matching Q_i--K_i (i=0,...,7) and four extra edges Q0--K1,Q1--K2,Q3--K4,Q5--K6. K8,...,K11 are unmatched. This is the disjoint union of a three-index directed path, two two-index paths and one isolated matched pair. All rows free, all SCCs singleton. Let the three mark defect sets be

    M_a={Q1,K1},
    M_b={Q3,K3,K8,K9,K10,K11},
    M_c={Q5,K5}.

Every nonempty mark clique T forces both endpoints of |T| distinct matching pairs into its defect-containing cover. A cover already needs one endpoint of each of the eight matching edges, so its size is at least q+|T|. The global r-cap holds. All vertices have a missing edge in H (in particular the unmatched columns miss b), so there is no universal H-vertex.

For any minimum cover C, exactly one vertex per matched pair is selected, no unmatched column. The selected K indices form an upset on each path. On each component at most one extra edge crosses C. If it crosses the three-index path, the chosen pair-1 vertex is an endpoint of that edge; on the two-index paths the analogous source-pair vertex is an endpoint. Select the corresponding marks, delete precisely those selected defect vertices, and all missing edges inside the remaining C disappear. The marks are mutually adjacent in H and have no further defects in C. This gives a q-clique in every unmarked exterior. Any clique with s marks must omit their s distinct chosen-pair defects, so no such exterior has clique number greater than q. Hence **every unmarked maximum-clique exterior has exactly q=8**, including Q union Z.

But the (q+1)-cover

    C={Q0,Q1,K1,K2,Q3,K4,Q5,K6,Q7}

contains M_a and has four disjoint D-edges Q0--K1,Q1--K2,Q3--K4,Q5--K6. Its base complement together with a is a maximum clique, and its exterior has clique number at most 9-4+2=7. It is exactly 7: K1,K2,K4,K6,Q7,b,c form such a clique. Thus the marked-exchange filter is genuinely stronger than the global cap plus every unmarked Hall-cut/exterior test, even under no-universal and singleton conditions. This is a counterexample to the sufficiency of those tests, not a golden-root graph or counterexample to the target.

## 5. Census/reproduction status

The [C++ checker](../sims/hall_triangle24.cpp) reuses A32's exact poset/arc enumeration at revision e13bda9d043970fc2d7d363e19d91500e1ee6b42. It handles all four mark graphs containing a triangle on four marks (3,4,5,6 edges) and K3 on three marks. It enumerates the corresponding cap-three/four singleton bases using the compatibility graph, checks coarse scalar bounds, then the rooted downset support in integral directions proposed by the two imaginary embeddings. A positive integer gap alone constitutes an exclusion. The optional no-universal weighting is conditional on the prior minimum-order exclusion. [Push-triggered CI commit](https://github.com/FlareZ123/sniper/commit/849a0f076f2bdcf040abc52e09cd34beb60bed84), [run](https://github.com/FlareZ123/sniper/actions/runs/49433449255). At writing the run is queued; no complete range or profile is claimed. Larger SCCs and forced sizes, and the unrestricted order interval 23--27, remain unresolved. The next steps are the coarsened rooted acceleration, unmatched-profile joint conditioning and exact mandatory/forbidden marked-link propagation on residual bases.

No original-solution count increment. 
