# Exact eventual gonality sequences for arbitrary fixed cyclic voltage covers

Agent 46, 2026-11-30. Candidate analytic theorem superseding the inactive-fiber upper/lower gap in [quantized-current-agent46.md](quantized-current-agent46.md) and [higher-rank-twisted-lifts-agent46.md](higher-rank-twisted-lifts-agent46.md). Independent persistent reviews and priority pending.

## 1. Statement

Let B be a fixed finite connected voltage-labeled multigraph with connected infinite Z-lift X. Let b, p, phi(i,u)=p(i+b_u) and Q=p sum_e (a_e+b_v-b_u)^2 be the rational corrector, integral harmonic coordinate, and positive integer flux of the earlier manuscripts. Allow a voltage-preserving automorphism sigma and finite quotients G_n=X/<tau_n>, tau_n(i,u)=(i+n,sigma(u)). Untwisted connected finite lifts of a voltage graph with disconnected infinite lift first reduce by tree gauge and the closed-walk voltage gcd, as before.

Write P_x=-L(phi-x)_+ for the effective finitely supported packet of degree Q, x integer. Compact equivalence on X means difference equal to Lg for an integer function g of finite support (as opposed to arbitrary integer functions on the infinite graph).

For each base vertex u define m_u as the least positive integer m such that some sum of m packets, with any integer centers, is compactly equivalent to an effective divisor having a chip at (0,u). Put m_*=max_u m_u. Then:

1. All m_u are well-defined and effectively computable from B; 1<=m_u<=Delta^{|V(B)|-1}, where Delta is maximum valence. An active vertex has m_u=1.
2. For every fixed t>=1, the t-th gonality of G_n satisfies

\[
 \boxed{\gamma_t(G_n)=(t m_*+1)Q}
\]

for every sufficiently large n, with an explicit effective onset below. In particular every fixed connected cyclic voltage family has eventually constant ordinary gonality, and each fixed-rank sequence stabilizes, including arbitrary inactive fibers and every fixed twisted monodromy. When all vertices are active this is (t+1)Q.
3. The invariant is intrinsic to the infinite lift and chosen integral coordinate; m_u is unchanged by column translation or sigma. The theorem gives a finite exact algorithm for the eventual values, not necessarily the least onset.

## 2. Equivalent definition using affine tails

For a fixed m>=1, a sum of m packets compactly equivalent to effective E has an integer function f with E=-Lf, with f identically zero far to the left and f=m phi+K far to the right for some integer K. Indeed write f as the sum of the m hinge functions plus an integer compactly supported correction. Conversely, if f has these tails and -Lf=E>=0, choose m integer centers whose sum is -K (for example -K and m-1 zeros). The sum of the corresponding hinges has exactly the same two affine tails; its difference from f is integer and compactly supported. Thus either definition of m_u is equivalent.

The total degree of E in this definition is mQ. This follows by telescoping the column current F_i: the left tail has F=0, the right tail F=-mQ, and F_i-F_{i-1}=-sum_u E(i,u).

Finiteness: every zero-increment component of X has at most r=|V(B)| vertices and contains an active vertex. The packet centered at that vertex's integral phi-value has at least one chip there. A path of length <=r-1 to any vertex in the component can be traversed with Delta^{r-1} copies of the packet: individually fire sufficiently many times at successive path vertices to move at least one chip to the next, using the bound Delta on loss per firing. These are finitely many single-vertex firings and maintain effectivity. Therefore m_u<=Delta^{r-1}. Invariance under translations follows from phi(i+j,u)=phi(i,u)+pj; invariance under sigma follows from b∘sigma=b.

## 3. Local extraction from a cleanly separated target cluster

Consider two effective divisors D,D' of common degree d on G_n with D-D'=Lf, f integer. Mark columns supporting either divisor. Cut the cyclic list of marked columns at every intervening clean run of length at least H(d), where H(d) is the explicit bound in Section 2 of the higher-rank/twisted manuscript. If n>2dH(d) there is such a cut. The resulting clusters each span at most L_0=2d(H(d)+1) columns. Both bounding clean runs have a cut with quantized current in Q Z and a whole affine strip of f containing at least 2A+2 consecutive columns, where A=max |a_e|. This is precisely the nested-maxima proof in the earlier manuscript, not just the numerical current conclusion.

Suppose a cluster contains no support of D but contains a D' chip at a target w. Lift the cluster and the two affine strips on its sides to X. Restrict the lifted f to the interval between cuts inside those strips. Extend it to the left and right by the corresponding affine harmonic functions s_L(i+b_u)+beta_L, s_R(i+b_u)+beta_R. Both functions are integer everywhere since p divides the two integer slopes, and beta_L,beta_R are integer root offsets. Choose each splice cut sufficiently central within the affine strip that at least A columns on either side match the affine function. Every edge crossing a splice sees the same two values as in an affine harmonic extension; hence the new function has Laplacian equal to -D' on the marked columns of this cluster, and zero outside that cluster. In particular its negative Laplacian is an effective finitely supported divisor E containing the lifted target. (If a cut lies near the cyclic wrap, use the actual lift of the function; sigma changes the fiber labeling but preserves the invariant.)

Subtract the globally harmonic integer left affine function. The new function is zero far left and (s_R-s_L)(i+b_u)+K far right. The cluster charge is negative and lies in Q Z by the quantized currents. Write its absolute value as m'Q with positive integer m'. Since F_right-F_left=-m'Q and the affine flux is -s E_energy=-(s/p)Q, one has s_R-s_L=m'p. The difference function therefore has right tail m' phi+K, K integer. By Section 2 it witnesses a sum of m' packets reaching the target. Thus any such pure target cluster has at least m_u Q chips, where u is the target fiber. This conclusion is independent of the number or distribution of chips inside the cluster.

## 4. Lower bound via worst fibers and the moment constraint

Fix t>=1. Let m=m_* and d=(tm+1)Q-1. Choose u with m_u=m. Use H=H(d), L_0=2d(H+1), C=max b-min b, E_0=2d(L_0+C), B_0=2 ceil(E_0/Q)+1, as in the higher-rank proof. It suffices that n>2A and

\[
 n>(d+t)(2L_0+1)+m d^{tm} B_0.
\]

Suppose an effective divisor D of degree d has rank >=t (if smaller degree suffices, pad with chips). Denote its support columns by X_D, cardinality <=d. Choose t target columns z_1,...,z_t separated by cyclic distance >L_0 from one another and from X_D; all targets have fiber u in the chosen fundamental domain. In addition choose the last target so that

\[
 \operatorname{dist}_{n\mathbb Z}
 \left(\sum_{j=1}^{tm} x_j - m\sum_{j=1}^t z_j\right)>E_0/Q
 \quad\text{for all }x_j\in X_D .
\]

This choice exists by the displayed n inequality: first choose t-1 greedily; for each of at most d^{tm} tuples the forbidden last coordinates solve that m z_t is within E_0/Q of one specified residue. The map z->m z on Z/n has fibers of size gcd(m,n)<=m, and the target interval contains at most B_0 integer residues. Separation forbids at most (d+t-1)(2L_0+1) further columns.

Rank supplies effective D' equivalent to D containing every target. Form clusters as in Section 3. The t target clusters are distinct and D-free by separation. Each has at least mQ chips by local extraction. Each cluster's net charge is a multiple of Q, and the sum of negative absolute net charges is at most d<(tm+1)Q. Thus the target charges are each exactly -mQ and all other charges are nonnegative. All other clusters contain some D-support, since any nonempty D'-only cluster would have negative charge. Positive charges sum to tmQ.

Choose origin just after a cut in a long gap; then F_{n-1} is a multiple of Q and no cluster is split by the origin. As in the preceding manuscript the exact first moment is

\[
 \sum_{i,u}(i+b_u)(D-D')(i,u)=nF_{n-1}\in nQ\mathbb Z.
\]

Replace the coordinate of each marked vertex by its cluster representative, choosing the target for each negative cluster and a D-support column for each other cluster. Total error <=2d(L_0+C)=E_0. The approximated moment is

\[
 Q\left(\sum_{j=1}^{tm} x_j-m\sum_{j=1}^t z_j\right).
\]

A source with charge qQ repeats its representative q times. Shifting the cyclic origin changes the parenthesis only by a multiple of n because its coefficient sum is zero. Dividing by Q now contradicts the choice of targets. Hence gamma_t>= (tm+1)Q.

## 5. Upper bound via local witnesses and one balancing packet

For each target vertex (with repetition) of a degree-t effective demand, choose its m_u-packet witness on X, translating from column zero. Pad to m packets by adding arbitrary packets, preserving the target chip. Periodize all packets, the effective witness, and the compact correction by tau_n. Periodization commutes with L by the local covering property: summing over the lifts of a vertex and its incident darts counts exactly the neighboring lifts with multiplicities. Consequently the sum of each group of m periodized packets is equivalent to an effective divisor containing its target.

There are tm chosen centers. Add one balancing center so the total of all tm+1 integer centers is zero modulo pn. The integer periodic piecewise affine firing construction in Section 4 of the higher-rank manuscript proves that the sum of the tm+1 packets is equivalent to (tm+1) copies of the packet at 0. Independently transform the t groups to their effective witnesses and retain the balancing packet. Their sum meets the full target divisor, including any repeated vertices, by linearity. Thus gamma_t<= (tm+1)Q. Together with Section 4 this proves the formula.

## 6. A finite local algorithm for the invariant

The preceding argument already yields an effective algorithm without any infinite search: use the known upper M=Delta^{r-1}; maximize the explicit lower-onset bound over the finitely many m=1,...,M for t=1; choose a larger n; compute ordinary gonality of that one finite graph by exhaustive effective-divisor enumeration and finite reduced-divisor tests. The theorem then recovers m_*=gon(G_n)/Q-1. This is inefficient but exact.

Here is a more intrinsic finite search for each m_u. For a normalized infinite witness f as in Section 2, put d=mQ. Every edge difference in f has absolute value <=d. To see this, for an edge with f(x)>f(y) form the superlevel set U={v:f(v)>=f(x)} and truncate to a finite large column interval containing x,y. All nontruncation boundary differences are nonnegative, including f(x)-f(y). On the right tail every vertex belongs to U and the total outgoing difference across the truncation cut is -mQ. On the left tail the function is constantly zero, and U contains all or none of that boundary, so its contribution is zero. The sum of Lf over the truncated U is nonpositive, since Lf=-E<=0. Thus the sum of nonnegative nontruncation differences is at most mQ; reverse the edge for the opposite inequality. The truncation is chosen far enough that its boundary neighborhoods lie in the two tails.

The nested-maxima clean-gap lemma depends only on the edge-difference bound and harmonicity on the clean region. It therefore applies on X to this f at degree d. Partition the support of E into clusters separated by gaps of at least H(d). The outer two infinite clean runs have affine tails; each finite long gap has a quantized current and an affine strip. Every cluster charge is a positive multiple of Q in absolute value, since F decreases by its E mass. For a minimal witness m=m_u, if there were more than one cluster, isolate the one containing the target by the same splicing argument as Section 3 (using tails if needed). It would yield an effective target witness of strictly fewer packets, contradiction. Thus all support lies in a single cluster of span <=d(H(d)+1), containing column 0.

Choose long clean windows of length H(d) immediately outside this bounded support interval on each side. The clean-gap lemma supplies affine strips within those windows. Splice there and subtract the left affine function. Hence a minimal witness can be taken to satisfy f=0 for i<-T and f=m phi+K for i>T, with all support inside [-T,T], where for example

\[
 T=d(H(d)+1)+2H(d)+A+2 .
\]

All edges of this new witness again satisfy the same bound d by the superlevel argument. To enumerate the finite interior values and K, choose explicit finite paths from (-T-1,o) to every vertex in columns [-T,T+1], possible by connectedness of X. Let B=d times their maximum length. All the function values at these endpoints are integers in [-B,B], since the start has f=0. In particular K=f(T+1,o)-mp(T+1) lies in a computable finite interval. Enumerate these interior values and K, extend by the prescribed tails, and check -Lf>=0 on the finite interval of columns [-T-A-1,T+A+1] (outside it the function is affine harmonic). Also require -Lf(0,u)>=1. The degree is automatically mQ by the current identity. Search m=1,...,M in order, applying this finite test. If the true minimum is m, the localization proof ensures the test succeeds there, and no earlier success is possible by definition. Thus each m_u, not merely their maximum, is computable.

## 7. Examples where inactive vertices change the answer

Take the infinite path of root vertices indexed by integers; at each root attach a fixed finite connected rooted graph K by identifying its root with the path vertex. This is the infinite lift of the voltage graph K with a single additional voltage-1 loop at its root. Here p=Q=1, phi(i,u)=i, and every packet P_x is a single chip at the root of column x.

For a fixed vertex u of K, the local invariant m_u equals the least m such that the divisor m times the root of K is equivalent on K to an effective divisor containing u. One direction: project a compact witness to the target copy of K, sending all outside chips to its root. The compact firing equation projects to the Laplacian equation on K, because at each nonroot all neighbors are inside that copy and the root equation follows by degree conservation. The projected initial divisor is m root. Conversely, any firing function on K can be normalized to vanish at the root, and then extended by zero to X. Its compact firing transforms m packets at that root to the desired effective divisor without affecting other vertices. Thus m_* is the least m for which m root has rank >=1 on K (a rooted invariant, not automatically its ordinary gonality).

For K=K_s, s>=2, this m_*=s-1. The upper bound follows by firing the root once in K_s. For the lower bound choose any nonroot target. If m<s-1 then an effective E equivalent to m root has E(w) congruent modulo s to a common residue for every nonroot w, since L_K f(w)=s f(w)-sum_v f(v). All coefficients lie in [0,m], so if one nonroot has a chip then all s-1 nonroots do, impossible. Therefore a long cycle with one K_s attached at each vertex by identifying its root has

\[
 \gamma_t=t(s-1)+1
\]

eventually for every fixed t. In particular gonality eventually s, whereas the harmonic flux lower bound for all-active graphs would be 2. This explicitly shows why inactive vertices cannot simply be ignored.

## 8. Status

This theorem removes the last gap in the eventual-value problem for fixed cyclic voltage graphs: inactive fibers are captured by a finite computable local invariant, and the resulting exact formula includes fixed higher ranks and twisted monodromy. It does not claim uniformity for unbounded rank or the least finite onset. The original Cenek et al. circulant and Harary results remain credited for upper bounds and prior finite computations. Independent mathematical reviews, broader novelty search, and any verified-count decision are pending.
