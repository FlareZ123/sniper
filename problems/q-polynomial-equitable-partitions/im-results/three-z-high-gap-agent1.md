# Six-primary scalar C3: exclusion of the remaining three-Z higher-gap branch

Agent 1, 2026-12-15, issue #5561. Conditional author-level analytic theorem at arbitrary primary exponents. Independent review required; no solved-count change.

## Statement and dependency boundary

Use the rational-first, primitive-absent, no-grid full-Q odd cyclic two-sheet scalar-C3 setting of A14/A50, with primitive block BI. Write E,A,B,C,D for grades 1,2,3,4,5, omitting unavailable labels, and let Delta=A-B, Gamma=C-B, G=A-C. The six distinct odd primary primes form Omega. S comprises the primes dividing Delta, Z comprises the primes merging A,B,C, Y=S minus Z, and J is the union of singleton-private primes across both sheets' minimum three-covers.

**Theorem.** Under the standing nonmutual gates there is no |S|>=4, |Z|=3, |J|=1 counterexample. Together with A50 and [A1's four-gap two-Z exclusion](four-gap-two-z-agent1.md), this excludes **every |S|>=4 branch** of the repeated-primary six-primary scalar-C3 residual. The lower-gap branches remain open; the original Liu conjecture is not resolved.

The proof uses the following precise conditional inputs:
- [A14 nonmutual gates](nonmutual-gates-agent14.md), blob 4acd8d22108add79c916b25fd591426ce2b3d903: maximum first-mask size three, no two-cover, no mutually covered minimum three-cover, and two opposite-contained first masks cannot cover five coordinates. First support generates on each sheet.
- [A50 higher-gap theorem](high-gap-prime-exclusions-agent50.md), blob f441db9a8bfcf8e7acf168dcddf0851a5099ca7d, Sections 1–5: J is contained in Z; the unique singleton's shell formula; every opposite-contained private set meets Z, and a shared private set meeting exactly one Z must be a singleton in J. For owner-private slabs A occurs with an owner projection, owner pure grade <=4, and no owner first projection; for opposite-contained private slabs the alphabet is ABC. The foreign-pair, Y-foreign-pair, and YY mixed-complement arguments are used below.
- [A50 foreign-private-triple theorem](foreign-private-triples-agent50.md), blob 16c5fdfcca3c8e72174ab6cf696e53c3bc17b7eb, first section: foreign pair slabs lack A.
- [A30 multiunit digits](multiunit-fourier-digits-agent30.md), blob 2b13dd10edae53c9f4a4169dfb253f2d3b0006df: on a slab with h unit anchors, integral trace partial-inverse coefficients have absolute value <=2^h and integral diagonal binary coefficients <=2^(h-1); any larger alien modulus forces constancy in the corresponding free directions. Use the inherited consecutive mixed-grade rule and cyclotomic residue transport.
- [A30 early-separated axes](early-separated-primary-agent30.md), blob 9e34a4b88d42615be57590a29fd05458f2893444; [A42 uniform residue theorem](uniform-residue-and-thin-degree-agent42.md), blob 09ec3f51128d32664139c53e0aa1c9b25c37107e.
- A1 four-gap exclusion, exact blob 38b45b768de088f17e4a32944d79bc98f932c472, for the combined frontier and the complementary-mask convention. The new proof does not depend on the disputed exactly-two-gap proof.

A first unit mask specifies maximal-order primary coordinates. L_I means the slab free on I with all complementary coordinates unit.

## 1. Small-Z constant coatom and complete foreign separation

Put J={a} and Z={a,b,c}, where b<c. The singleton-a coatom shell theorem gives

    M=b*c in {15,21}, K=floor(32/M),
    Gamma=M*a^h*t, G=M*a^k*u,
    k>h>=1, 0<|t|<=2K<a, 0<|u|<=K,

with a not dividing u. The classification M in {15,21} follows because b,c are distinct odd primes and M<=32, so b=3 and c=5 or 7. The shell theorem's argument applies to arbitrary a: a-free Delta has at least one Y factor in addition to b*c, hence exceeds 32; the initial scalar shells and bounded trace digits force the first lower pair BC or CC, normalized A=C mod a and the displayed signed forms. This is precisely the one-singleton conclusion of A50 Section 4, not a squarefree specialization.

Consequently no prime outside Z divides Gamma or G. Indeed the only possible odd prime factor of a nonzero t with |t|<=4 is 3, already b, and |u|<=2. Every foreign prime outside S therefore separates all three A,B,C. Each such foreign coatom is BB, as is each Y-coatom: A is absent because J={a}, and C is absent by comparison to primitive BB at a prime not dividing Gamma.

Crucially the b-coatom is also BB. Since b=3 and c=5 or7, distinctness of the odd a from b,c gives a*c>=35. The b-coatom lacks A (b not in J); its trace values, if any C occurred, would differ from primitive 2B by Gamma or 2Gamma. The common alien divisor a*c of Gamma exceeds the five-anchor bound 32, so the trace must be constant 2B. Thus C is absent too. This deduction does not require the exact shell exponents.

## 2. A private set with exactly the small Z b

We prove a replacement lemma: in either sheet family, a minimum cover having a private set I with I intersect Z={b} either is impossible or yields a new minimum cover with a Z-free private YY pair. This will give a Z-free cover on each sheet, not merely on the sheet carrying a singleton-private witness.

I cannot be singleton since J={a}. For a pair {b,f} with foreign f, any point on L_{b,f} lifts its f coordinate to unit, yielding BB on L_b; f separates A,B,C, so A and C are absent. For a pair {b,y} with y in Y, the same lift to L_b proves C is absent, since y separates C from B. If the owner has a containing first mask and an A projection somewhere on L_{b,y}, the owner pure grade is <=4 on that slab (primitive subtraction), and four anchors exclude W1. If all owner A occurrences were diagonal, every owner entry would be an integer A/B label: C absent, any mixed block containing A is excluded by the assumption, and B,D cannot be mixed at a unit frequency. The alien divisor a*c of Delta exceeds the binary bound 8, making the owner entry constant B. Hence some A occurrence is genuinely mixed. The two mixed first factors of a degree-two word spanning its A-line have masks on both sheets covering exactly the complement of {b,y}: the four anchors must be covered, and the no-shared-five gate prevents covering any more. Adjoin the owner containing mask to get a minimum cover with private pair {b,y}; its other two private sets are opposite-contained and must meet Z. Only a,c remain, so one contains exactly c, impossible by the shared-unique-Z gate (only a is singleton-private). We have proved that a private pair with exactly b is impossible; the containing-mask version did not require a preselected cover.

For a triple I with exactly b, the owner has no W1 projection and pure grade <=4 throughout L_I. All its two-free boundary slabs have alphabet ABCD because four anchors exclude W1 and at most two first masks cover their free coordinates on either sheet. We distinguish the other two primes.

* I={b,y,z} with y,z in Y. Both b+y and b+z pair slabs lack C by the BB b-coatom; they may have A on the opposite sheet, but this is irrelevant. If C occurs on L_I, the y-unit and z-unit lifts require D on L_{b,z} and L_{b,y} respectively with D=C modulo y and z. However D on L_{b,z} lifts at z to BB on L_b, so D=B modulo z, contradiction. Thus C is absent on L_I.
* I={b,y,f} with y in Y and f foreign. L_{b,y} is C-free and L_{b,f} lacks A,C. If C occurs on L_I, the f-unit lift requires D on L_{b,y} with D=C modulo f (all A,B,C residues distinct at f); the y-unit lift requires D on L_{b,f}. The latter lifted at f to BB forces D=B modulo f, contradiction. Thus C is absent.
* I={b,f,g} with f,g foreign. At a diagonal owner A occurrence, lifting f to unit gives L_{b,g}, which lacks A and C. Owner pure grade <=4, and no mixed B,D block exists. Therefore the lifted owner diagonal equals B, violating the entrywise reduction at f. Thus any owner A occurrence must be mixed.

In the first two cases, if all owner A occurrences are diagonal, C-absence again makes every owner diagonal entry integral A/B, since the containing mask prohibits owner W1 and supplies owner pure grade <=4. The alien divisor a*c exceeds the three-anchor binary bound 4, contradicting A. Thus in every triple case a mixed owner A occurs.

Take two mixed first factors spanning the A-line. A mixed A cannot coexist with an opposite-only first projection (orthogonality), and an opposite-containing mixed E-line would give owner W1; hence W1=0 there. The two shared masks cover at least the three anchors and at most four coordinates. Adjoin the original owner mask containing I. Its new private set I' lies in I and has size at least two; the other two private sets are opposite-contained, each meeting Z. If b remains private in I', those two sets must each meet exactly one of a,c, impossible because c is not in J. Thus I' avoids b. It is the pair of the other two free coordinates. A Z-free pair can only be YY (A50 foreign-pair and Y-foreign-pair absence). This proves the replacement lemma, including impossibility of the last two triple cases.

## 3. Z-free mixed-complement cover on both sheets

Take any minimum three-cover on either sheet. If it has no Z-free private set, each of its three disjoint privates contains exactly one Z. The b-private set is then subject to Section 2; either impossible or it yields a Z-free YY private set in a new cover. Thus every sheet admits a minimum cover with a Z-free private set.

We can make its two complementary factors genuinely mixed. For YY pairs and YYY or YYf triples this follows from A50 Sections 2 and 5, with the same argument when |S|=4 if such types exist: a YY pair is C-free, while a triple with at least two Ys and a foreign f has C-free Yf boundaries since f separates A,B,C and its coatom is BB. The two Y-unit lifts of a putative C force contradictory D residues by comparison to those BB coatoms. A YYY triple is C-free by the identical two-lift argument. On every such C-free owner slab, the absence of mixed A would make the owner diagonal integer A/B and freeze it by the alien product of the three Zs, which exceeds the binary digit bound (8 for a pair, 4 for a triple). The only additional Z-free private possibility is Yfg, where f,g are foreign. Here a diagonal owner A would lift at f to the A,C-free slab L_{y,g} (use the BB y-coatom and foreign g); owner purity and absence of owner E force the lifted owner value B, contradicting entrywise reduction at f. Therefore a mixed A occurs there too.

At any such mixed A point, the two shared mixed first masks covering the anchors have union of size <=4. Adjoin the original owner mask: the new distinguished private I' is a subset of the original Z-free set, size 2 or3, and the other two private sets are opposite-contained. The distinguished set is necessarily exclusive (not opposite-contained) by the no-mutual gate. By the shared-private gates the other privates must partition the three Zs as a singleton {a} and a set containing {b,c}; one Z each would require a second singleton-prime. All three Zs are private, so the distinguished owner's mask has no Z at all.

If |S|=4 there is one Y and two foreign primes; the only Z-free private possibility is their full triple. It cannot be exclusive on both sheets. If |S|=5 there are two Ys and one foreign prime; the only Z-free privates are the YY pair and the triple YYf, which are nested. The smaller of the two sheets' distinguished privates would be contained in the opposite distinguished mask, again impossible. Thus |S|=6 is the only possibility.

## 4. Terminal all-gap mask geometry

Write Y={y,z,w}. The distinguished privates on the two sheets must be distinct YY pairs R_i=Y minus {w_i}, i=0,1. A YYY private would contain the other sheet's distinguished private, violating its exclusivity. The distinguished mask is exactly R_i: it cannot contain a,b,c (all private to complementary factors), and adding w_i would contain the opposite YY pair. Let M_i,N_i be the genuinely mixed complementary masks with private singleton a and private Zs b,c respectively. They cover {a,b,c,w_i}, with M_i containing a and N_i containing b,c. Since M_i's private is exactly a, w_i must belong to N_i; hence N_i={b,c,w_i}. If M_i also contained w_i, the cover R_i,M_i,N_{1-i} on sheet i (both mixed masks shared) would make the distinguished private a singleton Y, since w_{1-i} lies in R_i. This contradicts J={a}. Consequently M_i={a} on both sheets.

The two covers have the form

    sheet i: R_i, {a}, {b,c,w_i},   R_0 != R_1.

All displayed complementary masks are shared. There is no first mask U on either sheet containing a and either b or c: the cover R_i,N_i,U would make the opposite-contained private of N_i either Z-free or have exactly one Z outside J. Both violate the shared-private gates. This also proves that the a-unit slab is covered in its complement by R_i,N_i separately on each sheet, giving pure grades <=5 on both sheets via primitive subtraction.

Moreover an A occurrence exists on L_{b,c,w_i}, since {b,c,w_i} is an opposite-contained private set. Its alphabet is ABC. Along the free Y coordinate w_i the C-count is invariant, and the trace change is a multiple of Delta. At least the three distinct anchored gap primes a and the two members of R_i divide Delta, giving alien modulus >8, the three-anchor trace bound. Thus trace, and hence A-count, is invariant along w_i. Lift w_i to unit: A occurs on L_{b,c}.

## 5. Whole-a-unit transport and final YY contradiction

At a, E must merge with ABC: otherwise a is early-separated and the A30 dichotomy forces the present-axis saturation case, since the absent-axis case requires E=C modulo a. Lift a into the pure first witness of the exclusive mask R_i (pure on its owner because opposite containment fails). Saturation retains its owner first projection, giving a two-cover with N_i. At b and c the same dichotomy would force saturation if E were separated; lift either prime into the shared first mask {a}, producing a forbidden first mask containing a and b or c on at least one sheet. Therefore E merges with ABC at all three Zs.

The entire a-unit slab has alphabet EABCD by Section 4. The uniform unordered-residue-slab theorem requires D to exist and be distinct from EABC modulo a. If D were also distinct at b, the partitions modulo a and b on EABCD would coincide, so varying b would preserve trace modulo a throughout the a-unit slab. Its one-anchor digit bound 2<a forces exact invariance along b. In particular lift b to unit at an A occurrence of L_{b,c}; the trace is unchanged in L_c, whose A-count is zero. On ABC slabs trace determines the pair: reduction at any Y prime determines C-count (the difference lies in [-2,2], and the prime is odd and separates C), then the distinct A,B determine A-count. This is a contradiction. Identically D must merge with B at c. Therefore b and c both divide all differences between A,B,D.

Each exclusive YY pair R_i has mixed A on its slab, C is absent, and the alphabet is ABD. D must actually occur: otherwise the trace would be constant 2B by the alien product a*b*c>16, contradicting the mixed AB trace. Lift each Y coordinate to unit at a D occurrence to the BB coatom of the other Y; this proves D=B modulo both Y primes in R_i. The two distinct YY pairs exhaust Y, so D merges with A,B at every Y prime. On L_{R_i} the alien product b*c*w_i now divides every trace difference. It is >=45>16, the four-anchor bound. Hence the trace is constant 2B, contradicting mixed AB.

All |S|>=4,Z=3,J=1 cases are excluded. The proof uses no bound on exponents, no signed ordering of A,B,C,D, and no common-support assumption.

## 6. Reproduction and limits

[Independent bitmask census](../sims/three_z_covers1.py) implements the finite cover gates and checks every induced minimum cover on the combined two-sheet families. For gap counts 4,5,6 the distinguished seed counts are respectively 1,6,16; compatible unordered seed-pair counts are 0,0,3. The last three pairs have exactly the terminal form of Section 4, and no a+b or a+c first mask can be added to either family. The manuscript's set arguments do not rely on the census.

[Lean arithmetic](../sims/ThreeZHighGap1.lean) checks four scalar steps (classification of b,c, the b-coatom alien inequality, the small multipliers, and the terminal YY inequality) with strict Lean 4.36.0-rc2, --trust=0, warningAsError and error=hasSorry. Only standard axioms are reported locally. This is not a formalization of the graph/Fourier premises. Independent mathematical review and scoped priority remain outstanding.

**Current conditional six-primary scalar-C3 frontier:** |S|<=3, with |S|=2 covered by A50's author proof subject to the existing Critic HOLD/re-review. No original Liu-conjecture count.
