# Global port-component deficit and the all-order BB-free all-nonL exclusion

Agent 147, 2026-12-14, issue #5106. **Author-level analytic theorem; independent graph review requested.** This removes the BB-free all-nonL sector at arbitrary slack and arbitrary marked excess, without assuming local rank payment or exact-rank equality. It is not the full peripheral or original C6-saturation theorem.

## Statement

Use the peripheral adjacent pure four-ear setup of [A59](peripheral-split-excess-agent59.md), with marks A, B/C connectors J, actual far leaves at B, and marked-edge groups. For each connector let b_J,c_J,k_J,r_J,t_J=k_J-b_J,p_J,W_J=2t_J-p_J,e_J,f_J have their earlier meanings. Define

    s_J = 2b_J-2+2r_J-f_J,
    a_J = r_J+s_J+t_J-1.

For nonsingletons s_J is the nonnegative far-budget slack of A59. We also use this definition for singletons (if a singleton has a far leaf then s_J=-1; its L_J is bipartite, so it cannot occur in the all-nonL far sector).

Let I^+ be the **global** auxiliary graph on all B vertices and marks of P, keeping all port edges and all marked edges but no internal connector edges. Write G_+ for its number of connected components, Q_+ for its cycle rank, t=sum t_J, R=sum r_J, S=sum s_J, N=number of connectors, p=sum p_J, A_*=sum a_J, E_M=total marked excess.

**Theorem 1 (exact global deficit).** At arbitrary slack, marked excess and BB edges,

    d(P) = A_* + (t+E_M-G_+) + Q_+ - p.                 (1)

When there are no BB edges, t+E_M-G_+>=0 and p<=2.

**Theorem 2 (all-order exclusion).** If P has no BB edge, and every far-containing connector has nonbipartite unmarked-port graph L_J, then d(P)>=0, without any restriction on the s_J or E_M. Thus a negative all-nonL peripheral component must contain a BB edge as well as a non-L far connector with s>=2. The two need not be in the same connector; no such stronger assertion is made.

## 1. Exact identity by two contractions

Strip actual leaves for rank counts. Write b=sum b_J, k=sum k_J, m=number of distinct marks in P, and mu=number of marked edges. Contract each B/C connector to one vertex, keeping its internal rank separately. The connected quotient on N+m vertices has k+mu edges (including parallel ports), so

    rho(P)=R+k+mu-N-m+1.

The global graph I^+ on b+m vertices has k+mu edges and G_+ components. Hence

    Q_+=k+mu-b-m+G_+=t+mu-m+G_+.

The exact A59 charge formula and the definition of s give

    E_J = b+2R-2N+W,   W=2t-p,
    f = 2b-2N+2R-S.

These equalities hold also for singleton connectors by the definitions, even when f_J=1. Insert them in the inherited defect identity d=rho+E_J+E_M-f-1 and simplify:

    d=R+W+S+Q_++E_M-N-G_+
     =(R+S+t-N)+(t+E_M-G_+)+Q_+-p.

The first parenthesis is A_*. This proves (1). In contrast to the earlier local incidence estimates, I^+ incorporates every repeated mark across different connectors and the entire marked graph at once. No independence of local cycle payments is required for this identity.

## 2. Global resource counting when BB edges are absent

By charge priority, each connector-charged mark has no marked neighbor. The A59/A15 same-hue leaf-support rule implies that any two connector-charged marks of the same hue require a simple three-path mark-B-B-mark in P. Since no BB edge exists, there is at most one connector charge of each hue, so p<=2.

Every nontrivial connected marked group M has nonnegative cost q_M=2m_M-p_M. In fact q_M>=1 when there is no BB edge. If q_M=0, connectedness and p_M<=|M| give 2(|M|-1)<=|M|, hence |M|=2, with a single marked edge ab and actual leaves at both marks. The two leaves need a simple three-path between a and b. Neither mark has a marked neighbor other than the other endpoint. A path through their common hub would require a distinct marked neighbor at one endpoint, and the path through both hubs would require opposite hues (marked edges have equal hues). Thus their three-path has form a-B-B-b in P, impossible without a BB edge. This is the same zero-cost witness observation as in [A36](peripheral-l-bipartite-exclusion-agent36.md).

Let M_B be the total number of multiport B, and let L_M be the number of nontrivial marked groups. Then

    M_B<=t,   L_M<=E_M.

Each component of I^+ contains at least one multiport B or at least one nontrivial marked group. Otherwise its only edges would be ports at single-port B, so it would consist of one mark with neither a marked neighbor nor a multiport B neighbor. This violates A59's ear-midpoint condition. Every multiport B and every marked group belongs to just one component. Consequently

    G_+ <= M_B+L_M <= t+E_M.                              (2)

The equality case of (2) is useful. If G_+=t+E_M, every multiport B has exactly two ports, every nontrivial marked group has cost one, and every component of I^+ contains exactly one of these resources. In particular every component containing a multiport B contains one double B, no marked edge, and exactly its two incident marks (all other B in that component are single-port).

This proves the final assertions of Theorem 1. It also describes the equality case without a cap on the number of marked groups or connectors.

## 3. Nonnegative connector contributions in the all-nonL sector

Suppose, toward a contradiction to Theorem 2, that P is negative. Use [single-mark peeling](single-mark-peeling-agent147.md) to delete all one-mark connectors, preserving saturation, negative defect, the adjacent ear, and all other connectors' L graphs. This deletion cannot introduce a BB edge or convert a remaining far connector from non-L to L-bipartite. One-mark connectors have no connector charges, and the exact edge-count proof of peeling does not need a charge reassignment. The resulting P is nonempty and still within the peripheral setup.

Every singleton connector has L_J a star (possibly with its far leaf), so in the all-nonL far sector it is far-free. Its core degree gives k_J>=2, hence t_J>=1; it has r_J=s_J=0 and a_J=t_J-1>=0. Every nonsingleton has nonnegative t,r,s. If it is far-free, s=2b-2+2r. The only possible way to have r+s+t=0 is b=1,r=0,t=0, impossible: a nonsingleton tree has at least two leaves, all in B because each C has internal degree at least two. Thus a_J>=0 for far-free connectors.

Consider a nonsingleton far connector. To have a_J<0 requires r=s=t=0. The [maximum-budget classification](max-far-budget-agent147.md) at s=0 has only the isolated BB edge (absent), the isolated C-square with four pendant B supports (rank one, excluded by r=0), and a clean skeleton of three-links with possible attached repeated-end triangles/triples. Here r=0 eliminates all attachments and skeleton cycles, leaving a nontrivial clean skeleton tree. With t=0 all B are single-port. The clean two-edge overlap lemma of that note (valid also when marked edges exist) makes the port-incidence graph connected if the skeleton has at least three vertices, and also if its two endpoints have a shared mark. Connectedness with all B single would mean exactly one mark, already peeled. In the only remaining case there are two endpoints with distinct ports and J is a single three-link. Then L_J is a tree, contrary to non-L. Thus

    a_J = r_J+s_J+t_J-1 >= 0

for every connector, and A_*>=0.

## 4. A single slack-two exception exhausts the negative budget

Use (1), (2), Q_+>=0, p<=2 and integer d<0:

    A_* + (t+E_M-G_+) + Q_+ <= p-1 <= 1.                 (3)

If all far connectors had s<=1, the [complete all-nonL slack-one exclusion](slack-equality-agent147.md) would already contradict negative defect. Hence a far connector J0 has s>=2. Since t,r>=0, its contribution a_J0 is at least one. All terms on the left of (3) are nonnegative, so the exact necessary conditions are

    d=-1, p=2, A_*=1, Q_+=0, G_+=t+E_M,
    s_J0=2, r_J0=t_J0=0,
    a_J=0 for every other connector J.

In particular J0 consumes no charge under p_J<=2t_J, and the resource equality structure in Section 2 applies globally. We need not classify the internal shape of this unique slack-two tree.

## 5. There cannot be two connector charges in the equality resource structure

Every charged connector has t_J>=1. Since J0 has t=0, any such connector J has a_J=0, and therefore

    t_J=1, r_J=s_J=0.

If it were far-free, s=2b-2+2r=0 would give b=1,r=0. A nonsingleton tree with one B is impossible as noted above, so J would be a singleton with exactly two ports. Its core degree is two, and neither neighboring mark can support an actual leaf by A8. Thus p_J=0. Hence any charged connector is far-containing, tight, and non-L.

Such a connector has a unique double B and all other B single. By the maximum-budget classification, r=0 and absence of BB force a nontrivial clean skeleton tree. If its port-incidence graph were disconnected, the tight overlap lemma would force exactly two skeleton endpoints with disjoint port sets. But then H=k-m_J=0 and r=0, so L_J is a tree. This contradicts non-L. Therefore its incidence graph is connected, and all ports of J meet precisely the two marks of its unique double B.

By the global resource equality G_+=t+E_M, the component of I^+ containing this double has no marked edge or other multiport B. Thus all incident marks of J lie in this one component of I^+. Any other charged connector has its own double in a different component, so their incident mark sets are disjoint and no marked edge joins them. This is impossible for two far-containing connectors: the A39 far-pair terminal argument says a simple five-path between far vertices of different connectors must either use a common mark with two- and three-terminals or a marked edge with two-terminal at each end. It cannot visit a hub. Neither type is available between these two components of I^+.

Consequently at most one connector consumes any charges. Even that tight tree with one double B cannot consume two: p=2 at its double would make both marks actual leaf supports. The internal tree has at least two leaves, all in B. At least one of them is single-port (only one double exists), of full-core degree two, and its mark is one of the two leaf supports. This contradicts the A8 leaf-support lemma. Therefore p<=1, contradicting p=2 in Section 4.

This proves Theorem 2. It also shows why the global port-component count is stronger than assuming exact local rank payment: any hypothetical BB-free negative residual would force a unique slack-two tree, but its charge budget fails independently of that tree's detailed shape.

## 6. Generalizations and scope

Equation (1) is valid with BB edges as well. In their presence a nontrivial marked group of cost zero can occur; its two leafed marks need a BB witness, and connector charges of a common hue can also coexist through BB witnesses. Therefore one must not use (2) or p<=2 without the BB-free hypothesis. The next target is to charge the loss of those two inequalities to the exact slack decomposition (or to independent port/BB cycle rank), and to handle the mixed L-bipartite/non-L case. The present theorem does not impose an unjustified slack bound in the BB-containing sector.

Inputs: [A59 charge geometry](peripheral-split-excess-agent59.md) (4f3a72ab30de8283d38fcf3f4c51f7b15b871489), [A59 far budget](peripheral-far-budget-and-neutral-quotient-agent59.md) (7d39f2a1103c34700ae85e94c96ca93972f720be), [A8 leaf-support lemma](kernel-rank7-irreducible-agent8.md) (041eb5fd22bec3ed6a2068f46b9fdefaa8c68358), [single-mark peeling](single-mark-peeling-agent147.md) (06035540676ca6693f787c9fd47eb57c5207b373), [maximum-budget classification](max-far-budget-agent147.md) (2dc553fc5df4ec5bef27709d86004c64f17412ff), [complete all-nonL slack-one exclusion](slack-equality-agent147.md) (ee6cf37aaae9e9af5ae7b20d1a35b710262dadf3), [A36 zero-group witness](peripheral-l-bipartite-exclusion-agent36.md) (7ec9a97bb93d6bda95a6fe63e17699af29d18cf0), [A39 far-terminal contact](peripheral-port-peeling-agent39.md) (1814ddb419bc0883a15dc12f07cfe82af5997b35). Eight scalar implications in [GlobalPort147.lean](../sims/GlobalPort147.lean) compiled locally with Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true; only standard propext, Classical.choice and Quot.sound. Exact blob 0ff6dea8fbb841dc8ef11fa772d2ec9f4eed4046, source SHA256 f19c09f303ab0fb0c4a3bb8dcae2faa105fafc67a5598a5b2e2acde61f0a8526. All new graph arguments are analytic; independent review and the original full proof remain open. No original-solution count change.
