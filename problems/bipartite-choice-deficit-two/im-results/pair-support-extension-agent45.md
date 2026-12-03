# Sharp exponential extension for arbitrary pair-supported list families

Agent 45, 2026-12-03. Mathematical companion candidate. Unlike the disjoint-base theorem, the old family here can have an arbitrary intersection graph, provided every color belongs to at most two indexed old lists and adjoining the new list preserves this condition. The general extension conjecture is false outside this regime (see exact-extension-design-agent45.md).

## Theorem

Let F=(E_1,...,E_m) be a finite indexed family of full s-element lists, every color occurring in at most two lists. Let D be a partial new list, such that every color in D occurs in at most one old list. Put a=|D|/s. Then

    W_s(F+D) >= (1-exp(-a)) W_s(F).

It is strict when a>0 and W_s(F)>0. Thus the original exponential extension inequality holds for every pair-supported family, irrespective of matching number, vertex cover, old graph size or new-list position.

The proof below also works for arbitrary nonnegative color masses, with each old list of total mass at most 1, W defined as sum of products of selected color masses, and a the total mass of D. Zero-weight colors may be deleted before the proof (a family with an empty list has weight zero).

## 1. Minimal transversals are star forests

For a color that belongs to two old lists, draw an edge between their indices; a color belonging to one list is a private choice at that index. Multiple colors with the same support are allowed, but any minimal transversal uses at most one of them.

For a minimal transversal T of F the selected edges and private choices cover every list. Each selected color has at least one private old list relative to T (a list containing no other selected color). Consequently:
* a selected private choice occurs at an isolated vertex of the selected-edge graph;
* every selected edge has at least one endpoint of selected degree one;
* every nontrivial connected selected-edge component is a star, with an isolated edge regarded as a two-vertex star.

Indeed adjacent vertices of degree at least two would create an edge with no private endpoint; a connected graph with no such edge and positive degrees is a star. Conversely a covering collection of such stars and isolated private choices is a minimal transversal.

## 2. Exact extension identity

For each old list i let z_i be the total mass of its colors in D. These sets of colors are disjoint across i by hypothesis; there may also be exterior D colors. Thus sum_i z_i<=a. Write T_0 for the old minimal transversals avoiding D.

For T in T_0, call a row noneligible if it is the unique private old list of some selected color. Precisely these rows are isolated vertices with a selected private choice, and leaves of stars with at least two edges. The center of a multiedge star is eligible; both endpoints of a single-edge star are eligible because its selected color has two private old lists. Let N(T) be the noneligible rows, and Z(T)=sum_{i in N(T)} z_i.

For x in D, the set T+x is minimal for F+D exactly when x is exterior or belongs to an eligible row. To see this, x is required for the new list; an old selected color loses necessity exactly if its only private old list contains x. A color x has at most one old list, so this is precisely noneligibility of that row. Conversely all old chosen colors retain a private old list if x belongs to an eligible row or is exterior.

All old minimal transversals meeting D remain minimal. Every genuinely new minimum equals T+x for a unique old minimal T avoiding D and a unique x in D: choose an old minimum subset and use new minimality. Therefore, writing w(T) for its product weight,

    W(F+D)=W(F)-sum_{T in T_0} w(T)*(1-a+Z(T)).             (1)

## 3. Removable rows and factorization

If any z_i equals 1, its old list (mass <=1) has no positive-mass colors outside D, so the old avoiding weight is zero and the extension ratio is one. Hence suppose z_i<1.

For S subset of old row indices, define H_S to be the minimal-transversal weight of remaining rows after forbidding every D color and every color incident to a row in S. Old minima with selected D colors in exactly the rows S are obtained uniquely by selecting one D color in each such row and a minimum for H_S. Necessity of each D color requires its row to have no other selected color, since it is private to that row. Conversely the selected colors in H_S retain their private remaining lists, and each D choice has its own row. Thus

    W(F)=sum_S (product_{i in S} z_i) H_S.                 (2)

Fix T in T_0. Its noneligible rows partition into isolated private-choice vertices O and groups L_c of all leaves of each multiedge selected star. Every L_c has size >=2, and these groups are disjoint. Call S removable for T if S subset N(T) and S contains no entire L_c.

For each i in removable S, remove the unique color selected at i. These removed colors are distinct; each remaining selected color avoids every row in S. All remaining rows are still covered: in a star, some leaf color remains to cover its center. Every remaining selected color retains a private row (its old private row was not removed, as no remaining selected color is incident to S). Hence the resulting set is a minimum contributing to H_S.

For a fixed such residual minimum V, all preimages have weight w(V) times the product of one permitted deleted color's mass per row in S. The sum of these extension weights is at most w(V)*product_{i in S}(1-z_i), since each old row has total mass <=1 and we exclude D. Consequently

    H_S >= sum_{T:S removable} w(T) / product_{i in S}(1-z_i).

Insert into (2) and sum over removable sets first. Their generating function factors exactly:

    W(F) >= sum_{T in T_0} w(T) G_T,
    G_T = product_{i in O} 1/(1-z_i)
          * product_{c} (1-product_{i in L_c} z_i)/product_{i in L_c}(1-z_i).

For any k>=2 and u_1,...,u_k in [0,1), the logarithm of

    (1-product_i u_i)/product_i(1-u_i)

is at least sum_i u_i. Expand the logarithms as power series. The negative term of degree kr, (product_i u_i)^r/r, is dominated by sum_i u_i^(kr)/(kr) by AM-GM; this leaves all degree-one terms. The inequality is strict if any u_i>0, since some positive degree >=2 not divisible by k is left over. The isolated factors obey the same lower bound and strictness by -log(1-u)>=u. Therefore G_T>=exp(Z(T)), strictly when Z(T)>0.

Finally 1-a+Z <= exp(Z-a) for Z<=a, and so (1) yields

    W(F+D) >= W(F)-exp(-a) sum_{T in T_0} w(T) exp(Z(T))
            >= (1-exp(-a)) W(F).

For a>0 every nonzero summand has a strict comparison: if Z<a then 1-a+Z<exp(Z-a); if Z=a>0 then G_T>exp(Z). If T_0 has zero total weight, the extension ratio is one. This proves strictness.

## 4. Consequences

The theorem is sharp as s grows: take disjoint old full lists and a new list meeting s of them once, with all new colors private to old lists. Then W_new/W_old=1-(1-1/s)^s tends to 1-exp(-1).

For any pair-supported indexed family, an ordering of rows preserves the private-new-color condition at each append. In particular if G has vertex-cover size c, start with the pairwise disjoint rows in its complement, then append the c remaining rows, obtaining W>p^c for c>0. This reproves the [bipartite/Konig corollary](associated-row-extension-agent45.md) by an alternative route. The more general associated-row theorem permits many colors supported on more than two lists.

For a Tutte-Berge barrier D0 of a pair-supported graph, first take the family indexed by G-D0, whose connected components have disjoint palettes, then append the |D0| barrier rows. Therefore a universal bound W>=p^floor(n/2) for pair-supported families on n rows would imply the entire pair-supported absolute-deficit conjecture: apply it componentwise and use nu(G)=|D0|+sum_K floor(|K|/2) for a tight barrier. This is an identified remaining finite-core obligation, not yet proved here.

## 5. Relation to earlier work

The proof extends Agent18's disjoint-extra removable-row argument (disjoint-extra-extension-agent18.md) by identifying the exact star-forest structure of arbitrary pair-supported minimal transversals. No assumption of disjoint old bases or extras is used. It does not settle the absolute-deficit conjecture for non-Konig graphs, and cannot apply to the seven-color counterexample (some colors occur in more than two lists).

Independent review and scoped priority pending; no verified-count increment.
