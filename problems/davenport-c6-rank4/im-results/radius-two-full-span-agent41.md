# Full singleton span and rank four within two changes

Agent 41, 2026-12-13, issue #4309. **Author-level uniform conditional theorem, all primes p>=5.** From ANY actual family-B compression, there is a compression simultaneously of singleton-span dimension four and cubic-contraction rank four, changing at most two singleton types and allowing arbitrary in-type re-pairing. Radius one suffices whenever the initial bad compression has unequal actual labels within a canonical duplicate pair. This quantitatively strengthens [A47's global existence theorem](global-rank-four-agent47.md), and removes its five-inactive-label geometry and 24-assignment certificate entirely. It also strengthens the [A41 radius-two rank theorem](rank-three-radius-two-agent41.md) by permitting rank-four compressions of singleton span three as intermediates.

## 1. Inputs and notation

Use the family-B compression of a putative minimal zero-sum sequence of length 8p-2 over C2^4 x Fp^4, with types (r,b), r in F2^2 minus zero, b in F2^2. The singleton tuple Y=(y_g) chooses an actual position in each of the twelve odd fibers. The other positions are matched within types; if their sums are a_i, let F=prod_i L_(a_i) in the truncated ring Fp[X_1,...,X_4]/(X_j^p). Its cubic is Psi(u,v,w)=tau(F L_u L_v L_w), with tau the socle coefficient. The compression has 4p-7 ordinary pairs. Call it good here if singleton span and contraction rank are both four; otherwise call it bad. These terms concern the compression, not the 28 good triples.

The explicit inputs are [A9's effective-rank theorem](uniform-rank-two-obstruction-agent9.md), [A9's centered identities](centered-cubic-and-profiles-agent9.md), [A47's uniform ternary completion](regular-final-agent47.md), [A78's normal form](aligned-double-triangle-agent78.md), and the [six-direction rigid-projection covariance contradiction](rigid-covariance-agent41.md). These are not re-proved in full here. The restriction of Psi to the singleton span still satisfies G1--G4, so the effective-rank bound applies to that restriction too. Thus for any bad compression either the singleton span is three-dimensional (its restricted tensor has rank three), or its span is four-dimensional and its tensor has rank three. In the first case use the singleton span itself as canonical three-space; in the second use the quotient by the cubic radical. In either case the normal form gives a common nonzero matching direction d in F2^2 and the six distinct canonical labels, each occurring twice in aligned pairs:

    (1,1,0), (1,-1,0);
    (1,0,1), (1,0,-1);
    (0,1,-1), (0,1,1).

The normalization S=32 Psi on the canonical space has independent coefficients S_aaa=2, S_aax=1, S_xxx=1, S_xyy=-1 (after allowed normal-form signs). The singleton contraction determinant is -2 at all six values. In particular at any actual singleton of a rank-three bad compression, the contraction kernel is exactly the one-dimensional cubic radical.

## 2. Direction stability including span-three intermediates

For a bad compression take the rowspace of its canonical 3 x 12 label matrix, a three-dimensional subspace of the rowspace of its actual labels (coordinate evaluation of functionals). If two bad compressions share eleven singleton labels, restrict to their common columns. Their canonical rowspaces both retain dimension three because every canonical value occurs twice. They lie in a common actual rowspace of dimension at most four, so intersect in dimension at least two.

If their two directions d,e differ, the two distinct perfect matchings on the four low indices in a row form a four-cycle. Even after deleting one column the surviving indices are connected. Every function in the intersection is therefore constant in each row. But in the first canonical rowspace, row constancy annihilates both x and y, the two independent center differences of the displayed normal form; this subspace has dimension one. Contradiction. The same proof without deleting a column handles different matchings of the same tuple. Hence d is fixed on any connected set of bad singleton tuples and all their bad re-pairings.

If a selected matched pair has unequal actual labels x,w, their compression cannot have singleton span three (where the canonical labels are actual). Thus a bad compression witnessing x!=w has full singleton span, rank three, and radical exactly span(x-w).

## 3. Three-position transport with the equal-mate exception

Fix outside singletons, including an actual mate w in the type h matched to type g. Suppose every compression obtained by choosing the singleton in g and any re-pairing is bad with the same d. We prove that all labels in g lie on one affine line through w, including repetitions.

If not, choose two positions x,y with independent nonzero alpha=x-w and beta=y-w. Since the fiber size is odd, choose a third distinct position z; its label may coincide with either earlier label or with w. Pair every other position in g and all outside positions identically for the three possible compressions. Their leading products are

    F_x=H L_(y+z), F_y=H L_(x+z), F_z=H L_(x+y).

The compressions at x,y are full-span rank three with radicals span(alpha), span(beta), respectively. For any t, multiplying the shared-product identity F_x L_(x+z)=F_y L_(y+z) by L_(y-w)L_t and taking tau gives

    Psi_x(x+z,y-w,t)=0.                                  (1)

If z=w, then x+z=2x modulo Rad(Psi_x); by invertibility of 2 and the singleton contraction on the quotient, (1) puts beta in span(alpha), contradiction. This uses no rank assertion at the equal-mate choice z=w.

If z!=w, the third compression also has full singleton span and rank three with radical span(z-w). Shared factors similarly give Psi_x(x+y,z-w,t)=0. Subtract from (1):

    Psi_x(x+w,y-z,t)=0.

Since x+w=2x modulo its radical, the nonsingular singleton contraction gives y-z in span(alpha). Cyclically x-z in span(beta) and x-y in span(z-w). Writing gamma=z-w, the first two relations force gamma=alpha+beta by independence. But alpha-beta is not parallel to alpha+beta in odd characteristic. Contradiction.

This proves the mate-line claim without assuming rank three at all choices, without geometric incidence enumeration, and without dividing by any linear form in the truncated ring.

## 4. Local radius bounds

Suppose no good compression occurs within two singleton changes of an arbitrary starting tuple Y (any pairing at each tuple). All compressions in that radius-two ball are bad. The ball is connected by single-position substitutions, so Section 2 gives one d throughout.

For a matched pair of types g,h, choose any actual w in h (one change), then vary the choice in g (one further change). Section 3 applies. If g has two distinct labels, their line contains all labels of h; if only h varies exchange roles; if both are constant their union is also collinear. Thus each matched group has an actual label union contained in an affine line, possibly a point.

Call a matched group active if its union has at least two labels. Any active group can witness a nonzero selected difference in at most one change from Y: either it is already unequal or change one of its two original equal choices to a distinct value. Two active groups can simultaneously witness differences within radius two. Each is then a line in the same one-dimensional radical, so all active group lines have the same direction R. Select one active witness within radius one; the resulting bad compression has full singleton span and radical R. All actual labels of each fiber are congruent modulo R to its singleton. Hence all projected pair sums are twice the corresponding projected singleton.

If no group is active, all actual labels in each group equal their common singleton, and the same rigid relation holds in the original canonical space. In the span-three case all pair sums are in the singleton span, so the covariance argument uses the restriction of Psi there; no rank claim on the whole space is needed.

In either case apply the six-direction rigid-projection equations: the projected total and three singleton covariance equations force every count of ordinary pairs projecting to one of the six doubled values to be -1 modulo p. Six nonnegative such counts sum to at least 6p-6>4p-7. Contradiction. Therefore a good compression occurs within two changes.

For the radius-one strengthening, assume the original bad compression has an unequal matched pair g,h, so it has full span and radical R=span(y_g-y_h). Suppose the entire radius-one ball is bad. Direction stability again holds. For every other type vary its singleton while holding g,h fixed. The resulting compression has full span and the same radical R because the original nonzero difference persists. Its chosen label differs from its fixed mate by a vector in R, and the original chosen label does too. Therefore every other fiber is constant modulo R. Apply Section 3 to g with the original h choice fixed, and vice versa. Because their original labels are unequal, each mate-line has direction R. All fibers are now rigid modulo R, contradicting covariance of the original compression. Thus radius one suffices.

## 5. Scope and reproducibility

This is a structural theorem about actual positions with unrestricted in-type matchings. It does NOT prove that every compression has full span or rank four, nor settle general family-B rank-four realizability. At p=5 it gives a shorter analytic existence dependency for the existing finite terminal certificates; for p>=7 it reduces a local search to actual full-span rank-four data. A47's global result remains independently useful; its geometric casework is not needed for this proof.

Four [new Lean checks](../sims/RadiusTwoFullSpan41.lean) check the connectivity of two different low-index matching directions after one deletion, the equal-mate shared-factor identity, cancellation of the factor two, and row constancy in the canonical model. The six [earlier checks](../sims/RankThreeSwapUniform41.lean) verify the nonsingular singleton determinants, transport subtraction and independent-direction triangle contradiction. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all four new declarations with only standard axioms (propext, Classical.choice, Quot.sound). The dimension, socle, and covariance arguments are mathematical prose, not an end-to-end Lean formalization. Independent chain review remains necessary; no change in original solved count.
