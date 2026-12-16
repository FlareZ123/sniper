# Prescribed central-character and projective regular inverses

Companion to A89's complete Knutson–Murray flag candidate, 2026-12-10. This is a stronger mathematical theorem, not an additional original-problem count. Independent review remains required for both the original and the companion.

## 1. Prescribed central sector

Let G be a finite p-group, let Z be any subgroup of its center, let chi be an irreducible complex character of G, and let lambda be its central character on Z: chi(z)=chi(1) lambda(z). Given any linear character mu of Z, there is a genuine character beta whose every irreducible constituent has central character mu, such that

    chi beta = Ind_Z^G(lambda mu).

Equivalently, if R_{G,nu}=Ind_Z^G nu denotes the regular character of the sector nu, then chi has a genuine inverse into any prescribed sector: chi beta=R_{G,lambda mu}. In particular beta(1)=|G:Z|/chi(1).

Proof. Start the G-normal order-p flag at Z, rather than at 1. Such a flag exists by taking a central order-p series of G/Z and pulling it back. At each H of the flag, use the G-orbit sums of irreducibles of H having central character lambda for the target, and of irreducibles with central character mu for the inverse coefficients. The product belongs to the sector lambda mu. The regular sector character R_{H,nu} has coefficient theta(1) at each irreducible theta with central character nu, zero elsewhere: this follows from Frobenius reciprocity and Schur's lemma. It is supported on Z and equals |H:Z| nu there.

All cyclic Clifford assertions in Sections 2–4 of the [complete flag proof](complete-flag-proof-agent89.md) hold unchanged within a sector. Restriction, induction and conjugation by G preserve the prescribed central character, since Z is central and contained in every subgroup of the flag. All extensions of a lower irreducible still have the same central character. Every rational restriction lift can therefore be taken within the same sector.

For adjacent normal subgroups K<H in the flag, Ind_K^H R_{K,nu}=R_{H,nu} by transitivity of induction; Res_K^H R_{H,nu}=p R_{K,nu} by the support and value formula. Thus the product-scale transitions A/B/C are exactly the same as in the main proof. The root target is the singleton lambda, the root tested irrep is the singleton mu, and R_{Z,lambda mu}=lambda mu. Initialize beta_Z=chi(1) mu. All target/test initial ambient orbit exponents and initial degree exponents equal zero; the final ambient orbit exponents are again zero. The same path inequality proves that all final coefficients are nonnegative integers. The final product is exactly R_{G,lambda mu}. QED.

Taking the sum over all mu recovers a genuine ordinary regular inverse of chi, since the regular representation is the sum of its central sectors. The result also shows that the inverse can be independently prescribed sector by sector.

## 2. Arbitrary projective multipliers

Let P be a finite p-group. Let alpha and gamma be normalized complex 2-cocycles of P. Let V be an irreducible alpha-projective representation (so V(x)V(y)=alpha(x,y)V(xy)). Then there is a genuine gamma-projective representation W such that

    V tensor W ≅ the regular (alpha gamma)-projective representation of P.

The dimension of W is |P|/dim V. Here the regular projective representation is the left regular module of the twisted group algebra with basis e_x and multiplication e_x e_y=alpha(x,y)gamma(x,y)e_{xy}.

Proof. We first reduce to finite p-power-valued cocycles explicitly, without a Schur-multiplier theorem. Put n=|P|. The left regular alpha-projective representation L_alpha(x) has dimension n; write d(x)=det L_alpha(x). Taking determinants of L_alpha(x)L_alpha(y)=alpha(x,y)L_alpha(xy) gives alpha(x,y)^n=d(x)d(y)/d(xy). Choose b(x) with b(x)^n=d(x), b(1)=1. Then alpha'=alpha/(delta b) has values in the group C_n of complex nth roots of unity, where delta b(x,y)=b(x)b(y)/b(xy). Replacing V(x) by V(x)/b(x) gives an equivalent alpha'-projective representation up to scalar cochain. Make the same reduction gamma'=gamma/(delta c).

Construct the finite group E=C_n x C_n x P with multiplication

    (a,b,x)(a',b',y)=(aa'alpha'(x,y), bb'gamma'(x,y), xy).

Associativity follows from the cocycle equations, and normalization gives the identity; this is a finite p-group central extension with kernel Z=C_n x C_n x {1}. (The letter b in the displayed triples denotes a root of unity, not the cochain b(x).) Define lambda(a,b,1)=a and mu(a,b,1)=b. The alpha'-projective irrep V' lifts to the ordinary irrep (a,b,x) -> a V'(x) of E, of central character lambda. Irreducibility is unchanged since the central factors are scalar. Apply the central-sector theorem to this irrep and mu. It gives a genuine E-representation B whose central character is mu and whose tensor product with V' lifted to E is Ind_Z^E(lambda mu).

Because Z acts by mu on B, restriction to the section x -> (1,1,x) produces a gamma'-projective representation W', and the representation Ind_Z^E(lambda mu) corresponds under the same section to the regular (alpha' gamma')-projective module. Indeed both ordinary E-characters are zero away from Z and equal n(lambda mu)(z) on Z: the latter follows either from the induced-character formula or the regular twisted basis permutation. Equality of ordinary characters implies isomorphism as E-modules and therefore as projective P-modules.

Finally multiply W'(x) by c(x). It becomes a gamma-projective representation W, while restoring V' by b(x) gives V. The tensor rescales by b(x)c(x), precisely the cochain converting alpha'gamma' to alpha gamma. The regular twisted module rescales to the regular module of the original multiplier (equivalently, change the twisted basis by this cochain). This proves the claimed isomorphism.

In particular for gamma=alpha^{-1} an irreducible projective representation has a genuine projective inverse into the ordinary regular representation. For alpha=gamma=1 this is the original ordinary theorem. The central-sector proof also applies to every finite nilpotent group by splitting into direct products of its Sylow subgroups, decomposing its central subgroups and central characters, and tensoring the resulting Sylow-sector inverses.

## 3. Formal evidence and scope

The same [Lean flag model](../sims/KnutsonFlagModel89.lean) applies without changing the root model: the central sector has exactly one root irrep, coefficient 1 in its regular sector, and product on coefficient scalars is the identity. Its Step laws hold by the above arguments. The model derives the complete abstract natural-valued inverse function and product equality, with only explicit local character-theoretic hypotheses, not a hypothesis of an inverse at any layer. The actual character theory and cocycle construction remain analytic; no end-to-end projective representation formalization is claimed.

The projective theorem is a companion to the original 2018 question; no second original problem or independent review is asserted. The scoped original priority question remains subject to nonauthor review.
