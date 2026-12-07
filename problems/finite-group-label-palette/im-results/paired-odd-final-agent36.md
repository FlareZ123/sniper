# Paired odd branches: final four-port reserve completion

Agent 36, 2026-12-07. Issue #4112. Author-level analytic result following [odd two-attachment reservoirs](odd-two-attachment-agent36.md), [paired routing](paired-odd-routing-agent36.md), [genuine completion](genuine-overlap-completion-agent36.md) and [virtual-pocket localization](virtual-pocket-completion-agent36.md). Six scalar/cut declarations in [Lean](../sims/PalettePairedLast36.lean) kernel PASS. No original increment or full disconnected conjecture claim.

## Theorem

Every exceptional paired odd branch configuration in a four-edge class with at least three original Q-vertices admits the fixed nonzero common pair {1,3} mod 8. In particular any odd K-order exterior branch of such a class repairs the parity-bad even-ambient component, without a restriction on internal degrees or the presence of virtual ports.

It suffices by the preceding results to handle the last repeated mixed pocket: in the signed compression of the four-edge class L, roots v,u have nonloop degree four, common B=b and elementary colors c0(v)=c0(u)=0. Two equal-sign S odd virtual pairs join v,u; v's other two ports go to w, one genuine positive H-edge and one negative rigid even virtual chain of uniform singleton B=1-b. Put d=1-b. Vertex w has B=d and c0(w)=1. Its other two ports go to distinct x,y of B=d and c0=0, each port genuine H or rigid even virtual of uniform B=d, with respective signs sigma_x,sigma_y. All loops at these five originals are negative and have even K-order exteriors.

After deleting these five originals, there are two connected original reserves T,R0, with these incidences:
* T has two ports to x and two to y, no others. Its expanded K-order is even, and its pin-side effective parity is odd.
* R0 has two ports to u, one to x and one to y, no others. Its expanded K-order is odd. The four ports are genuine or even virtual: odd virtual would require a paired partner to the same pin. Write tau_1,tau_2 for the signs of the u ports and rho_x,rho_y for the x,y ports. The endpoints within R0 may repeat. The two ports at u are genuine H or rigid even virtual as in the paired-root theorem.

Here expanded K-order includes K-originals and K-vertices of all incident/internal virtual exteriors, including loop exteriors. All signs on the four R0 boundary ports are unchanged by complementing the elementary coloring and by even route changes. A connected reserve has an exact pin-side boundary parity relation (product of its four incidence spins): every set of pin-side bits satisfying that relation extends by signed spanning-tree parity interpolation. In particular a 2+2 reserve of odd effective parity has exactly the possible boundary spin-sum pairs (0,+2),(0,-2),(+2,0),(-2,0). We prove the theorem by two odd flip sectors.

## 1. Parity at R0 and the odd absorbed-T flip

Use the notation of the low-spin repeated-core construction in the virtual-pocket proof. Write A,B for spins at u on its R0 ports, C,D for spins at w on its x,y ports, and P,Q for spins at x,y on the R0 ports. With c0 and only w flipped (plus even routes), the contracted core requires ABCD=-1. The odd effective parity of its surrounding group R requires sigma_x sigma_y CDPQ=-1. Eliminating CD gives the exact R0 relation

    ABPQ = sigma_x sigma_y.                         (1)

All routes used in that sector are even, so (1) is the relation for R0 with its original coloring c0, independent of the chosen routes. In the complementary elementary orientation c1=1-c0 on K the relation reverses, because R0 has odd expanded K-order. T's relation stays odd in either orientation.

Now flip w,x,y and the entire expanded T, including all virtual exteriors incident to T, from the elementary coloring c1. Absorb the loop exteriors at w,x,y and the even w-x/y exteriors. All these additions have even order, so this is an odd flip. The only possible H-defects are on the w-v ports and the two x/y-R0 ports (one boundary defect per through virtual path); the two odd v-u branches remain unflipped. The middle bits at v,u,w are one and at x,y zero. The two w-v comparisons are solved as follows: assign spins t,-t at w on the genuine and negative virtual ports respectively, and t,t at w on its x,y ports. Then s_w=2t. Leave the negative virtual exterior unflipped so its defect is at w, where s_w=-2 times its incidence spin, the correct same-B middle-one comparison. At v the two w incidences are t,t. Choose the v-side odd-pair spins opposite so the inherited sum at u is also zero. Thus s_v=2t, the correct mixed-B genuine comparison. At u its two R0 port spins must be equal, A=B (either sign), giving middle one. The w incidences at x,y are sigma_x t,sigma_y t.

The R0 relation in this orientation is ABPQ=-sigma_x sigma_y. With A=B, it says PQ=-sigma_x sigma_y. Consequently exactly one of P,Q is aligned with the w incidence at the same pin, and one is opposite. T has odd effective parity even after the expanded flip. At the opposite pin T's boundary sum can be zero, giving total spin zero there; at the aligned pin T's two incidences are equal, and its spin can be chosen as either zero or four modulo eight. Every such choice extends T. Either x or y can be the opposite/forced pin, by choosing t after P,Q have been fixed.

Thus we may first assign R0's parity with two paired boundary-bit constraints, choose which single comparison at its boundary must be solved with the forced zero pin, and make the other comparison using the free high choice at the aligned pin.

## 2. A four-port closure of R0

Let r_x,r_y be the R0 endpoints of the x,y ports and a_1,a_2 the R0 endpoints of the u ports. In R0 itself replace the four external ports by two signed pairs (loops permitted):

    A0: a_1 a_2, sign tau_1 tau_2;
    B0: r_x r_y, sign -sigma_x sigma_y rho_x rho_y.

Use the original c1 parity vector at its originals and all existing internal pairs/loops. Call the resulting signed graph D0. The A0 constraint is exactly equality of the two u-side bits; the B0 constraint is exactly PQ=-sigma_x sigma_y. The boundary parity relation proves these constraints are compatible, and the closed graph preserves all original degrees. It realizes precisely the possible R0 assignments in this sector with A=B. In particular any assignment in D0 determines A,B,P,Q consistent with the construction in Section 1.

D0 is connected. For any nonempty proper original subset X of R0, let k be the number of its four external incidences at X, and h its internal cut in R0. The cuts of X and R0-X in L give h+k>=4 and h+4-k>=4, hence h>=2. If the cut in D0 has size two, both added pairs have no crossing and h=k=2; one entire added pair is inside and the other outside. Thus all two-cuts in D0 separate the two distinguished pairs. In particular if r_x and r_y are distinct, they cannot be separated by a two-cut.

For any middle-zero K-original r in D0, its spin can be either zero or four mod 8 unless rigid at zero. This follows from the exact one-pin relation: in D0-r each component of the original nonloop graph has cut at least two; the r-side red count of that group ranges over the entire interval with a single fixed parity. A group of cut at least three, a cut-two group of even effective parity, or a positive loop supplies a free high choice. If none exists all groups have cut two and odd effective parity, all loops negative, and the spin is rigid zero. The same reasoning holds when D0 is a singleton with only loops. Signed parity extension provides exact boundary realizability in each component.

Choose either x or y as the forced zero pin. Its B is d, so its boundary comparison requires weight 4b at the other endpoint. If its port is genuine non-H there is no comparison. If it is free even virtual, the even-prefix routing theorem repairs it at either prescribed spin without any other constraint in R0 (or gives a standalone odd repair). If it is rigid even virtual with exterior beta differing from d, its comparison can be solved directly at the forced pin. In every remaining case the port is genuine H or rigid even with beta=d and can ask for weight 4b at r_x or r_y (for rigid virtual, move the defect to R0 by flipping the whole even exterior). This endpoint is a K-original with middle zero in c1. If its B differs from d, the spin-zero choice works, and if flexible the suitable high choice works for either B. After this one R0 request, choose t to make that pin the forced one, and choose the other pin's high bit to satisfy the other comparison, either against the already assigned R0 genuine endpoint or directly against the uniform virtual singleton weight. Free even routes remain independent of other ports and preserve the sign. Glue the exterior cycles and extend T.

The only way this sector fails is therefore:
* both x/y-R0 ports are genuine H or rigid even through paths of beta=d;
* both r_x,r_y are K-originals of B=d, c0=1 and rigid zero in D0.

If r_x != r_y, the component of D0-r_x containing r_y has boundary at least four, since the special pair B0 cannot cross any two-cut. This supplies high flexibility, a contradiction. Hence r_x=r_y=r. The added pair B0 is a negative loop (a positive loop would supply flexibility), so

    sigma_x sigma_y rho_x rho_y = +1.              (2)

All other loops at r are also negative in c1, and its actual loop exteriors have even K-order by the odd repeated-port theorem, so are negative in c0 as well.

## 3. The second exact 2+2 reserve

If R0 has more than one original, every component of D0-r has cut two and odd effective parity by rigidity. By the two-cut characterization each contains both endpoints of A0, which cannot equal r. Hence there is exactly one such component. The original R1=R0-r has two incidences to r and two to u. It is connected even before adding A0: otherwise each component needs at least four boundary incidences in L, impossible with just four total. Its expanded K-order is even, obtained from the odd expanded R0 by deleting the one K-original r, its even loop exteriors and the even x/y-port exteriors. Its r-side two spins in the D0 orientation must have sum zero (odd bit parity), since r is rigid zero and all its loops are negative. The u-side spins were equal, of even bit parity. Thus the exact effective boundary parity of R1, as a group between u and r, is odd. As its expanded order is even, the same relation holds in c0. The r/u group can therefore supply any of the four sums (0,+2),(0,-2),(+2,0),(-2,0). Vertex r has nonloop degree four.

If R0 is the singleton r, the two u-r ports must have opposite signs: otherwise the zero-root sector at u would succeed (two coincident requested pin incidences with equal sign leave a residual request of magnitude at most two). One positive and one negative pair have exactly the same four spin-sum choices at u,r as a 2+2 odd-parity reserve. We may thus use this relation also in the singleton case, without any interior R1. Again r has degree four. In either case both ends of this reserve will be unflipped in the next sector; no comparison within it or along its boundary is defective.

## 4. A universal explicit final sector

Return to c0 and flip precisely w,x,y and the expanded T, absorbing their loop exteriors and the w-x/y even exteriors. Flip the even negative virtual v-w exterior in full so its sole defect is at v. As needed choose which end receives the defect on each even x/y-r virtual chain by flipping none or all of its exterior. These choices preserve odd total K-order. The middle bits at v,u,w are zero, at r,x,y one. Leave both odd v-u branches unflipped, and leave the entire u-r reserve (including its exteriors) unflipped.

Choose these incidence spins:
* At v choose the two odd-pair spins opposite, and take -1,+1 on the genuine and negative virtual w ports respectively. Then s_v=0 and the two inherited w spins are both -1. The odd-pair sum at u is also zero. Take w's x and y spins both +1, hence s_w=0. The mixed-B genuine v-w comparison is good, and the moved virtual defect at v is good because its singleton B=d differs from b.
* At r choose its x-side incidence e_x=-1, and its y-side incidence e_y=+1. These give alpha_x=-rho_x and alpha_y=rho_y at x,y. The w incidences there are sigma_x,sigma_y. By (2) exactly one pin i in {x,y} has alpha_i=sigma_i, and the other j has alpha_j=-sigma_j.
* In the u-r odd-parity reserve take sums 0 at u and -2 e_i at r. Thus s_u=0 and s_r=-2 e_i. In the T odd-parity reserve take sum 0 at i and 2 sigma_j at j. Thus s_x=2 sigma_x and s_y=2 sigma_y. Both reserves extend exactly by their 2+2 parity relations (or the explicit positive/negative pair relation in the singleton case).

The only remaining comparisons are on the r-x/y ports. All three K-originals have B=d and middle one. On the aligned port i, if genuine then rho_i=+1 and e_i=sigma_i, so s_r=-s_i; if virtual, s_r=-2 e_i, the correct same-B comparison against its forced singleton at r. On the opposite port j, if virtual then s_j=-2 alpha_j, so place the defect at j; if genuine then rho_j=+1, e_j=-sigma_j and e_i=-e_j=sigma_j, hence s_r=-s_j. This covers either sign of every virtual pair and every genuine possibility. There are no other defective H-edges, all prescribed parities hold, and all signed assignments glue to Q and lift to G. This contradicts failure.

Together with the preceding genuine and virtual pocket results this eliminates the entire paired-odd branch obstruction at larger four-edge classes. In particular the odd-branch reduction no longer needs a residual paired profile at these classes.

## Verification and scope

The four-port cut inequalities, exact residual product, alignment dichotomy and explicit sign assignment are kernel checked in the linked Lean file. The last sector also has a literal exhaustive sanity check over 82 choices (two S signs, 41 allowed four-port genuine/positive-virtual/negative-virtual types with even negative count); it is not needed for the analytic formula. All graph reductions and earlier factor/gluing theorems are analytic and author-level, with independent review and external priority pending. The theorem covers odd exterior branches in classes with at least three originals; the singleton/two-original and all-even exterior cases must be considered separately. No verified-original count increment.
