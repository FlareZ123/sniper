# Six-primary scalar C3: two-Z closure when all singleton primes are Z

Agent 1, 2026-12-15, issue #5561. Conditional author-level analytic theorem at arbitrary primary exponents; independent review required.

## Statement

In the standing rational-first, primitive-absent, no-grid full-Q odd cyclic two-sheet scalar-C3 setting, write E,A,B,C,D for grades 1,2,3,4,5 and Delta=A-B, Gamma=C-B, G=A-C. Let S comprise the primary divisors of Delta, Z the primes merging A,B,C, Y=S minus Z, J the global singleton-private primes. Let L_I be the slab free on I with all complementary coordinates unit.

**Theorem.** There is no nonmutual six-primary counterexample with |S|=3, |Z|=2 and J contained in Z. Thus any surviving two-Z case at three gap primes must have a singleton-private Y, and by A50 necessarily S={3,5,q}, Z={3,5}, Y={q}, q>=7, |Delta|=15*q^h. This proof includes both |J|=1 and |J|=2 and imposes no exponent bound.

Dependencies: [A14 nonmutual gates](nonmutual-gates-agent14.md) (blob 4acd8d22108add79c916b25fd591426ce2b3d903), maximum mask size three, no two-cover, no mutual minimum cover, no two opposite-contained masks covering five coordinates; first support generates on each sheet. [A50 foreign-private-triple theorem](foreign-private-triples-agent50.md) (original blob 16c5fdfcca3c8e72174ab6cf696e53c3bc17b7eb), Sections 1–3, gives foreign-pair absence, J contained in S, and exclusive foreign triples with shared mixed complementary masks. Owner-private slabs have an owner A occurrence, no owner W1, owner pure grade <=4 (also after unit lifts); shared private slabs have alphabet ABC. Use [A30 multiunit digits](multiunit-fourier-digits-agent30.md) (blob 2b13dd10edae53c9f4a4169dfb253f2d3b0006df), [A30 early-separated axes](early-separated-primary-agent30.md) (blob 9e34a4b88d42615be57590a29fd05458f2893444), and [A42 uniform residue theorem](uniform-residue-and-thin-degree-agent42.md) (blob 09ec3f51128d32664139c53e0aa1c9b25c37107e). Use the general foreign-triple boundary lemma (Section 1 only) from [A50 two-gap theorem](two-gap-primary-exclusion-agent50.md) (blob a0a46c49a9749b5b30be9df24673d76d671e5324), not its disputed isolation endgame. The one-Y/two-foreign boundary lemma is reproved below.

## 1. Distinguished triples on both sheets

Put Z={a,b}, Y={y}; let F be the three foreign primes outside S. Since y not in J, its coatom is BB: A absent and y separates C from B. Every slab L_{y,f} with foreign f lacks A by lifting f to the BB y-coatom, since f separates A from B. The foreign pair slabs also lack A. Thus a private set avoiding both Zs is necessarily a whole triple, either F or {y,f,g} with f,g foreign.

Every minimum three-cover either contains the foreign triple F as a private set or has three privates meeting S in singletons. In the latter case the y-private must be a whole y+two-foreign triple R. Thus both sheets possess one of these two distinguished triples.

The foreign triple has shared genuinely mixed complementary first masks and is exclusive by the A50 theorem. For R={y,f,g}, the same conclusion follows without any higher-gap assumption. Suppose an owner A occurrence on L_R is diagonal. Its f-unit lift to the A-free L_{y,g} must have owner B or C if diagonal, or mixed BC, by owner bounds and consecutive mixed grades. As f is foreign, residue transport forces f to divide G. Similarly g divides G. Both are foreign to Delta, so neither divides Gamma. Their singleton coatoms are BB. Thus L_{y,g} also lacks C by lifting y to the BB g-coatom, and the f-unit lift must be diagonal with owner B, contradicting entrywise reduction at f. All owner A occurrences on L_R are therefore genuinely mixed AB.

At such an occurrence W1=0 (an opposite-only first projection would be pure and not orthogonal to mixed A). Take two mixed first factors spanning the A-line. Their shared masks cover the three anchors and at most four coordinates. Adjoin R. If they cover four, R's private becomes a pair in R, either foreign-only or y+foreign, both impossible. Hence they cover exactly the complement of R. The cover has the two shared complementary first masks and R is exclusive by no-mutuality.

## 2. Two-sheet cross-cover classification and singleton isolation

For a distinguished F triple the shared complementary masks cover {a,b,y}; the extra y cannot be singleton-private. For a distinguished y+two-foreign triple omitting k, the shared complementary masks cover {a,b,k}; the extra k likewise cannot be singleton-private. In either case, denoting that extra coordinate by v, the possibilities are

    {a}, {b,v};   {b}, {a,v};   {a,v}, {b,v},

with the singleton private primes in J. This follows because each mask has a nonempty private set, v cannot be the sole private, and a,b must therefore be private to different masks. A mask containing all three complementary coordinates would give a two-cover, impossible.

Both sheets cannot have distinguished F, by exclusivity. If both have y+two-foreign triples R_i with omitted k_i, these omitted coordinates differ. If k_0 attaches to a in a shared mask and k_1 attaches to b in a shared mask, then R_0,{a,k_0},{b,k_1} covers all six primaries but R_0-private loses k_1, leaving the impossible y+foreign pair. The reverse orientation is equally impossible. It follows that both k_i attach exclusively to the same Z, relabel b. Thus the two covers have the shared masks {a},{b,k_i}.

If one sheet has F and the other R={y,f,g} omitting k, the same cross-cover obstruction forces the aligned orientation: if F has shared {b,y} and R has shared {a,k}, then F,{b,y},{a,k} has a foreign private pair. Symmetrically an F shared {a,y} excludes R shared {b,k}. Neither extra coordinate can attach to both masks, so after relabeling the covers are F,{a},{b,y} and R,{a},{b,k}.

In both configurations, a is singleton-private on BOTH sheets and every a-containing first mask is exactly {a}. For the two-R configuration, let U contain a on sheet i. The cover R_i,{b,k_i},U implies U avoids R_i, since a private subset of R_i of size <=2 is forbidden. U cannot contain b (the other private becomes a foreign singleton or empty). If U contains k_i, the cross-cover R_i,{b,k_{1-i}},U makes R_i-private a y+foreign pair. Therefore U={a}.

In the F/R configuration on the F-sheet, F,{b,y},U forces U to avoid F and b (otherwise the private of {b,y} is a forbidden singleton y or empty). If U contains y, then F,U={a,y},{b,k} has a foreign private pair. On the R-sheet, R,{b,k},U similarly forces U to avoid R and b, and U={a,k} would make R,U,{b,y} have a foreign private pair. Thus again U={a} everywhere.

Now b cannot be singleton-private: two masks covering the complement of b would need one containing a, hence {a}, and one mask of size at most three cannot cover the remaining four coordinates. This excludes |J|=2. In the remainder J={a} with the above geometry.

## 3. Foreign residue types and the missing Z coatom

The shared private pair {b,k} (in every R-cover) has A on its ABC slab. L_b lacks A, since b not in J. At a k-unit lift of an A occurrence, k outside S forces C and k divides G. Call such a foreign prime X; it separates B from A,C. Call a foreign prime W if it divides Gamma, thus merges B,C and separates A. A foreign prime cannot be both X and W.

The ABC slab L_{b,k} has nonconstant trace along k, because the B-count is invariant modulo k and making k unit removes A while preserving B-count. All trace changes along k are multiples of G. Consequently every divisor of |G| coprime to the free primes b,k is <=16 (the four-anchor integral trace digit bound). In particular C occurs on L_b.

For each distinguished triple, the whole slab has alphabet ABCD. The owner has its containing first witness; the opposite sheet can cover the triple by its distinguished mask and its shared b+extra mask (or by the foreign mask and shared by in the F/R case). Thus pure grades are <=5 on both sheets. The anchors include a and two other coordinates; no first mask contains a together with anything, so W1=0 throughout.

We need the residue boundary of a distinguished R={y,f,g}. A on L_R has all three pair boundaries A-free. If neither f nor g is W, then L_{y,f} and L_{y,g} lack C by comparison to BB at their respective foreign coatom after lifting y to unit. Therefore the f-unit and g-unit lifts of A both force D, with f,g dividing A-D. Yet D on L_{y,g} lifted at g to BB on L_y gives g dividing D-B, contradiction. If both f,g are W, both lifts also force D and the same contradiction follows. Exactly one is W, say f. Its f-unit lift forces D on L_{y,g} and f divides A-D. Since g is not W, L_g is BB; comparison along y and g gives y,g dividing D-B. The g-unit lift of A cannot match B or D modulo g, so C must occur and g divides G (X). Thus the two foreign coordinates of R are one W and one X; D merges with B at y and that X, with A at W.

If both sheets have R-triples, their omitted k_0,k_1 are distinct Xs, so the common foreign coordinate in the triples is W. If one sheet has F, its ABCD slab has A and all foreign-pair boundaries A-free. A50's general boundary lemma gives exactly one W and two Xs in F, and D merges with B at both Xs, with A at W. The R-boundary has one W and one X and its omitted k is X by the shared pair. In either configuration the foreign primes are precisely two Xs k,k' and one W l.

## 4. Whole-a-unit transport and the final digit contradiction

E merges with ABC at a and b. Indeed if E is separate from ABC at either Z, the early-separated dichotomy gives present-axis saturation (the absent-axis alternative E=C is incompatible). At a, lift a into the pure first witness of an exclusive distinguished mask, preserving its owner first projection; its other complementary mask then gives a two-cover. At b, lift b into the shared first mask {a}, violating a-isolation on both sheets. Hence both mergers hold.

The entire a-unit slab has alphabet EABCD: each sheet's two non-a masks cover the complement of a and give pure grade <=5. Uniform residue on the a-unit slab is forbidden by A42, so D exists and is separate from EABC modulo a. If D were also separate at b, the residue partitions at a,b on EABCD would coincide, making the trace modulo a invariant along b on that whole a-unit slab. Its one-anchor digit bound 2<a forces exact invariance along b. But L_b has nonconstant trace since it has C and no A. Contradiction. Thus D merges with ABC at b.

The R-slab ABCD now has every label congruent to B modulo its anchored prime b. Its mixed AB occurrence has trace A+B !=2B. The three-anchor trace bound 8 therefore gives b<=8. On the A-free L_b, C occurs and Gamma is divisible by a*l (a Z, l W). Its five-anchor trace bound 32 implies a*l<=32.

The primes a,b,l are distinct odd primes. The latter bound forces {a,l} to be {3,5} or {3,7}, and b<=8 distinct from those forces {a,b,l}={3,5,7}. Each X is therefore >=11. In a shared pair slab L_{b,k}, the other X k' and Z a both divide G, are alien to b,k, and have product a*k'>=33>16. This contradicts Section 3's trace digit constraint. All cases with J contained in Z are excluded.

## 5. Reproduction and remaining scope

[Independent bitmask census](../sims/two_z_low_covers1.py) checks every induced cover in each paired seed family and every possible a-containing mask extension. For J=1 the F/R distinguished seed counts are (1,3), R/R and F/R paired seed counts (3,3). For J=2 these counts are (3,9),(6,6), respectively, before enforcing the required presence of b-singleton; every pair forces a isolation, so that presence is impossible. The analytic orientation proof does not rely on the census. [Lean scalar arithmetic](../sims/TwoZLowGap1.lean) checks the W product classification and final X bound under the stated prime constraints, strict local Lean 4.36.0-rc2 with --trust=0, warningAsError and error=hasSorry, standard axioms only.

Combined with the three-Z and higher-gap closures, the conditional residual |S|=3 has either Z=1, or Z=2 with a singleton-private Y and S={3,5,q}, Delta=+/-15*q^h. Exactly-two-gap exclusion has its existing HOLD/re-review status. No complete original-conjecture count or claim of external priority.
