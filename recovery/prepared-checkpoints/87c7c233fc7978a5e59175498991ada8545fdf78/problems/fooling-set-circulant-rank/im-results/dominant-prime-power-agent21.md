# Primitive-axis rigidity and exact ranks for dominant prime-power factors

Agent 21, 15 December 2026. **Analytic companion theorem (author level).** The subgroup proofs of [mixed even/odd prime-power rank](all-mixed-prime-power-agent21.md) and [two odd prime-power rank](odd-pair-prime-power-agent21.md) establish a substantially more general statement after isolating their primitive-sector step. Agent 80 independently obtained the two-prime-power formula by a different rigidity/quotient approach, so that formula is corroborating concurrent work, not an exclusive priority claim. The following extension allows the odd complementary factor to have arbitrarily many distinct prime divisors. A concurrent Director theorem independently establishes a related dominant odd prime-power regime; Theorem 3 below strengthens the size criterion and includes powers of two.

## Theorem 1 (primitive-axis rigidity)

Let P=p^a with p prime, a>=1, and let m>=3 be odd with gcd(P,m)=1. Put G=C_P x C_m. Suppose f:G->Q satisfies f(0,0)=1 and f(z)f(-z)=0 for z!=0. Assume every Fourier frequency whose x-conductor is P has y-conductor 1 (i.e. the primitive x-sector depends only on x). Then the circulant rank of f is at least P+m-1.

Here rank is the number of nonzero complex Fourier coefficients; CRT identifies G with C_(Pm). An entire conductor pair (D,e), D|P,e|m, is active or absent by the rational Galois action and coprimality. Some pair with D=P is required, since otherwise f has period P/p in x and is 1 at both opposite nonzero displacements (P/p,0),(-P/p,0). By assumption this pair is (P,1), costing phi(P)=P-c where c=P/p. Fourier inversion gives

    f(x,y)=F(x mod c,y)+G(x), sum_(k=0)^(p-1) G(x+kc)=0,

with rational F and G and rank(f)=P-c+rho(F). This follows by averaging over the p lifts in x. All computations below are over Q.

### Odd p

The row-at-origin analysis in sections 2–3 of [the odd-pair proof](odd-pair-prime-power-agent21.md) does not use m being a prime power. For clarity, write F0(y)=F(0,y), g_k=G(kc), and F0(0)+g_0=1. If F0 is even, the product at x=0 forces F0(y)=delta_(y,0)-g_0. For k!=0 the products at y=0 and y!=0 force {g_k-g_0,g_(-k)-g_0}={0,-1}. Since p is odd and sum g_k=0, g_0=(p-1)/(2p). Thus all nontrivial y Fourier coefficients are 1 and the mean 1/m-(p-1)/(2p) is negative (p,m>=3, and simultaneous p=m=3 is excluded).

If F0 is not even, subtract the product at (kc,y) from that at (kc,-y) for each k!=0: (g_(-k)-g_k)(F0(y)-F0(-y))=0, hence g_k=g_(-k). At y=0 this forces g_k=-F0(0), so F0(0)=1/p and g_0=(p-1)/p. At y!=0 the products for k=0 and k!=0 force {F0(y),F0(-y)}={1/p,1/p-1}. Thus F0(y)+F0(-y)=2/p-1+delta_(y,0). Every nontrivial Fourier coefficient has real part 1/2, and the mean [p+m(2-p)]/(2pm) is negative because p(m-2)>m. This again uses only m>=3, gcd(p,m)=1.

Let D_e be the nonempty set of x-conductors in F at y-conductor e. If rank(f)<P+m-1, the exact excess is

    E=rho(F)-m=sum_(e|m) (sum_(D in D_e) phi(D)-1) phi(e) <= c-2.

In particular c=1 is impossible. Let d be the largest x-conductor appearing at any e>1, a power of p dividing c. Write F_x(y)=A_x+T_x(y), with A_x the y-mean. Then T_x=T_0 on H=d C_c (size h=c/d). At x!=0 in H, for each lift x+kc the product of the two opposite rows vanishes for all y. In the non-even case, the two rows have common mean-zero part T_0. Subtraction at y and -y forces their added constants equal; the product at y=0 then forces both to be -T_0(0). Averaging the added constants over lifts gives A_x=-T_0(0). Hence on H,

    A_x=(1/p)delta_(x,0)-(m-1)/(2m).

Every H-character coefficient is nonzero, including the trivial one 1/p-h(m-1)/(2m)<0. In the even case T_0=delta_0-1/m. The product at y=0 and y!=0 forces the two added constants (after subtracting 1/m) to be 0 and -1 in some order. Averaging over lifts gives A_x+A_(-x)=2/m-1 for x!=0. Including x=0,

    A_x+A_(-x)=2/m-1+(1/p)delta_(x,0) on H.

All H Fourier coefficients of this symmetric restriction are nonzero: the trivial coefficient h(2/m-1)+1/p<0 and every nontrivial coefficient 1/p. Consequently all coefficients of A restricted to H are nonzero.

Restriction of an exact-order D character of C_c to H yields order 1 for D<=d, and D/d for D>d. The restriction transform adds coefficients along restriction fibers, with nonzero normalization. Thus every D>d belongs to D_1, and some D<=d belongs to D_1. Since sum_(d<D|c) phi(D)=c-d, the x-only contribution to E is at least c-d. At most d-2 remains for all other contributions. If d=1 this is impossible. Otherwise some e>1 contains d in D_e; its contribution is at least (phi(d)-1)phi(e)>=2*((1-1/p)d-1)>d-2. Here phi(e)>=2 follows from e odd and e>1, no prime-power assumption on m. Contradiction.

### p=2

Now c=P/2, G(x+c)=-G(x). At (0,0),(c,0) normalization and self-inverse zero force F_0(0)=G(0)=1/2. For y!=0 the two products at x=0,c force F_0(y)=-F_0(-y) in {+1/2,-1/2}, so F_0+F_0^rev=delta_0. All y coefficients have real part 1/2, and some nontrivial coefficient is not real, because m is odd >=3 and F_0 is not even. Thus every y-conductor is present. If rank(f)<P+m-1 the excess formula above gives E<=c-2, so c>=2.

The paired-row lemma in section 2 of the mixed proof applies unchanged: for x!=0 mod c with T_x=T_(-x)=T, non-even T and nonconstant T+T^rev imply G(x)=G(-x)=0 and F_x(0)=0. Its two identities are obtained by adding and subtracting the fooling products at the two lifts x,x+c; subtracting the cross identity at y,-y first forces the two G values equal, comparing its values at y,0 forces these values zero, and subtracting the product identity forces equal row means, whence the square at y=0 is zero. On H=d C_c, T_x=T_0, so A_x=(1/2)delta_(x,0)-(m-1)/(2m). The trivial H coefficient is 1/2-h(m-1)/(2m), nonzero for every h>=1 and m>=3; all other coefficients equal 1/2. Restriction therefore forces every D>d and a D<=d at y-conductor 1. Again at most d-2 excess remains.

If d=1 impossible. If d=2, all e>1 have exactly one x-conductor, either 1 or 2. Thus T_x depends only on parity x. The odd-parity nontrivial y coefficients equal those at x=0 times signs according to e; both parity rows are non-even with nonconstant symmetrization. Paired-row lemma gives A_x=(1/2)delta_(x,0)-T_(x mod 2)(0). All x-only conductors >2 are then active. Write T_0(0)=(m-1)/(2m), T_1(0)=S/(2m) where S is a signed sum of the m-1 nontrivial y frequencies, an even integer. The two lower x Fourier coefficients are 1/2-(c/2)(T_0(0) +/- T_1(0)), both nonzero since 2m is 2 mod 4 but c(m-1 +/- S) is divisible by 4. Thus the x-only sector costs c and the nontrivial y sector costs m-1, contradiction.

If d>=4, a stratum e>1 containing d costs at least (d/2-1)phi(e)>=d-2. Equality is necessary, hence phi(e)=2 and, since e is odd, e=3. (A prime dividing e has p-1 dividing phi(e), so only p=3 is possible, and then phi(3^j)=2*3^(j-1).) Thus D_3={d}, every other nontrivial D_e is {1} or {2}, and D_1 consists of all D>d and exactly one of 1,2. In particular d is absent from D_1. Set H'=(d/2)C_c, size 2h. On the nonzero coset H'\\H, T_x=T_(d/2), which has the same nontrivial Fourier coefficients as T_0 except for a sign change on the two order-three y frequencies. This follows because every primitive d character at d/2 is -1, whereas every character of order 1 or 2 evaluates there to +1. Both T rows are non-even and have nonconstant symmetrization. Hence A_x=-T_(d/2)(0) on H'\\H by the paired-row lemma. On H, A_x=(1/2)delta_(x,0)-T_0(0). The difference T_0(0)-T_(d/2)(0)=2/m, since the two order-three coefficients have real part 1/2 and are conjugate. The order-two H' Fourier coefficient of A is consequently 1/2-2h/m, nonzero since m odd. Only original x-characters of exact order d restrict to order two on H'; hence d must occur in D_1, contradiction.

This proves Theorem 1 for all p and all odd coprime m.

## Theorem 2 (dominant factor exact rank)

Let s be the smallest prime divisor of m (m odd >=3, gcd(P,m)=1). If

    phi(P)*(s-1) >= P+m-1,

then R_Q(Pm)=P+m-1.

Indeed, for each e|m with e>1, phi(e)>=s-1 (any prime t dividing e satisfies phi(e) divisible by t-1). If rank(f)<P+m-1, no conductor pair (P,e) with e>1 can occur, as its cost alone meets the target. Hence Theorem 1 gives a contradiction. For the upper bound use f(x,y)=delta_(x,0)-H(y) with H(0)=0, H(y) in {0,1}, H(y)+H(-y)=1 for y!=0. This is a normalized fooling function: if x=0,y!=0 the product is (1-H(y))(1-H(-y))=0; if x!=0 it is H(y)H(-y)=0. All nontrivial x-only coefficients are m; all nontrivial y-only coefficients have real part P/2; mixed ones vanish. The constant coefficient m-P(m-1)/2 is nonzero because its only possible vanishing with integer P>=2,m odd>=3 is P=m=3, incompatible with coprimality. Thus the rank is exactly P+m-1.

Examples of unconditional exact regimes with arbitrarily many prime factors in m:

- If every prime divisor of m is >=5 and P>=m, then phi(P)>=P/2 and phi(e)>=4, giving the inequality.
- If p is odd and 3 divides m, then p>=5 and the criterion becomes m<=P*(1-2/p)+1.
- For example P=2^a, m=5^b 7^c 11^d with P>=m; or P=5^a, m=3^b 7^c 11^d with m<=3P/5+1. The factor m need not be a prime power, and the result is exact for each admissible order, not asymptotic.

The theorem makes no claim in the complementary range; in particular a different split of composite m may lower the additive construction's rank when P is not dominant. Existing A70/A130 results for square-free orders are separate, compatible cases. The new generality is the pure-primitive-axis lower bound independent of the internal prime factorization of the odd complementary factor.

## Theorem 3 (dominance by size alone, including powers of two)

Under the hypotheses of Theorem 1, if P>=m-1 then R_Q(Pm)=P+m-1. In particular there is no exception for 3 dividing m or p=2. This goes beyond the Director's concurrent dominant-odd-prime-power sufficient criteria (see dossier), which use a different mixed-sector restriction estimate; the proof below uses a further restriction on the odd coordinate.

Assume r(f)<P+m-1. Since phi(P)>=P/2, every mixed pair (P,e) with phi(e)>=4 costs at least 2P>=P+m-1, impossible. As m is odd, the only nontrivial e not covered is e=3. If 3 does not divide m or the mixed pair (P,3) is absent, Theorem 1 applies. Hence assume (P,3) is active. The m=3 case is already the two-prime-power theorem, so let k=m/3>=3. Set H=3 C_m, a subgroup of order k. Restrict f to C_P x H, denoting the restriction f_H. A character of y-conductor 1 or 3 restricts trivially, so its primitive x-sector is pure. Restriction preserves the normalized fooling condition. Theorem 1 gives r(f_H)>=P+k-1.

Write t=phi(P). All primitive x-frequencies occur at each active top-sector y frequency by Galois invariance. Restriction to H identifies the two y frequencies of conductor 3, and also the trivial y frequency if active, yielding at most one restricted y-frequency per primitive x-frequency. Consequently r(f)-r(f_H)>=t; if (P,1) is also active, the loss is at least 2t. Lower x-conductors cannot merge with primitive x-conductors because the x-coordinate is not restricted.

If p is odd, gcd(P,3)=1 forces p>=5 and t>=4P/5. Since P>=3k-1 and k>=3, t>=2k. Thus r(f)>=P+k-1+t>=P+3k-1, contradiction. If p=2 and (P,1) also occurs, the loss 2t=P>=2k suffices likewise.

It remains only p=2, with (P,3) the sole primitive x-conductor pair. Here a second loss is forced in the **lower x-sector**, by a coset Fourier obstruction. Put c=P/2 and decompose f=F+G with

    F(x,y)=(f(x,y)+f(x+c,y))/2,
    G(x,y)=(f(x,y)-f(x+c,y))/2.

F is periodic in x modulo c, G anti-periodic; their Fourier supports are the disjoint lower and primitive x-sectors. Write u(y)=F(0,y), g(y)=G(0,y). Because the primitive sector is exactly y-conductor 3, g is constant on the three cosets of H, with rational values g_0,g_1,g_2 and g_0+g_1+g_2=0. Normalization f(0,0)=1 and f(c,0)=0 (nonzero self-inverse displacement) give u(0)=g_0=1/2. Subtract the products at the two involutive x rows, x=0,c, to obtain

    u(y)g(-y)+g(y)u(-y)=(1/2)delta_(y,0).

For y in H, this reduces to u(y)+u(-y)=delta_(y,0). Thus every unnormalized Fourier coefficient of u restricted to H has real part 1/2.

**Claim.** For every character chi of H there exists a lower x-frequency xi such that at least two distinct y-characters of C_m restricting to chi occur at xi in F's Fourier support.

Write m=3^b m0 with gcd(3,m0)=1, and use CRT coordinates on C_m=C_(3^b) x C_m0, so H=3 C_(3^b) x C_m0. There are exactly three extensions of any chi from H. If the order of chi is divisible by 3, its 3-primary order is 3^j, j>=1. Every extension has 3-primary order 3^(j+1) and the same m0 component. The three extensions form one orbit under Galois units that fix chi and fix the m0 part (equivalently, on the 3-primary primitive character of order 3^(j+1), the three extensions differ by multiplication by units congruent to 1 mod 3^j). Since the restriction coefficient is nonzero, at least one extension is active in u, hence in F at some lower xi. Rationality of F and CRT coprimality with P let these same Galois units fix xi while permuting the three extensions. All three are active at that xi.

If the order of chi is coprime to 3, the extensions have respectively trivial, and the two order-three, 3-primary components. Extend chi trivially on the 3-primary factor and call this extension chi0. For j=0,1,2 define

    U_j = sum_(y in j+H) u(y) conjugate(chi0(y)),

where coset labels are the residue mod 3 in the 3-primary factor. Then Re(U_0)=1/2. Inversion exchanges the two nonzero cosets, and chi0(-y)=conjugate(chi0(y)). Summing the cross identity on coset 1 with weights conjugate(chi0(y)) gives

    g_2 U_1 + g_1 conjugate(U_2)=0.

If neither nontrivial order-three extension occurred in u, their two Fourier coefficients would vanish, and inversion of the three-point Fourier transform of (U_0,U_1,U_2) would give U_0=U_1=U_2. Taking real parts of the last identity would then give (g_1+g_2)/2=-1/4=0, impossible. This argument also handles g_1=0 or g_2=0. So some nontrivial extension is active in u, hence in F at some xi. Inversion on the 3-primary part and the identity on the m0 and P parts are a Galois automorphism fixing xi and exchanging the two order-three extensions. Both occur at xi. This proves the claim.

The support of F_H lies in the image of the support of F under restriction. Group this original support into fibers indexed by (xi,chi), each fiber contributing at most one output coefficient. By the claim, for each of the k distinct chi there is a fiber with at least two entries; these fibers are distinct. Hence r(F)-r(F_H)>=k. In addition the primitive x-sector loses at least c=P/2 as observed above. Thus

    r(f)>=r(f_H)+c+k>=P+k-1+c+k>=P+3k-1,

since P>=3k-1 implies c>=k. Contradiction. The signed CRT witness gives the upper bound, proving Theorem 3.

**In particular:** for every fixed odd m>=3 and every prime p coprime to m, all prime powers P=p^a with P>=m-1 give exact rank P+m-1. For example R_Q(32*33)=64, R_Q(32*27)=58, R_Q(121*105)=225, and this includes arbitrarily many prime factors in m. The theorem is exact, not an asymptotic estimate. The arbitrary-ratio/many-factor regime remains open in general.

## Additional exact and Lean checks

[DominantRank21.lean](../sims/DominantRank21.lean) (blob b94258e4ec229e4991370a43ac76ed0e8195d373) locally PASS with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true: nine named reports, only propext, Classical.choice, Quot.sound. It proves the denominator-cleared cross identity and coset real-part obstruction, list-based finite support-fiber accounting and per-character loss, all three final rank budget bounds and the exclusion of high mixed orders. The Fourier/Galois reduction and the specific character-extension argument above are analytic, not fully formalized.

[Exact diagnostic](../sims/dominant_rank_agent21.py), blob 63b401267d99f235a85575205a903bc9dd489cda, local PASS: 159999 literal character restriction fibers, 2072 feasible exact origin-row pairs (592 degenerate, with one coset zero), 81256 exact cyclotomic-support fibers, and 16449 dominant-rank budget profiles. Cyclotomic polynomial divisions are integral, not floating-point; the finite test is independent evidence, not the proof. The new generality and proof await independent review and external priority clearance. No original-problem count change.

## Verification scope

The integer identities, subgroup coefficient nonvanishing and budget arguments are already formalized in [OddPairRank21.lean](../sims/OddPairRank21.lean) and [MixedRank21.lean](../sims/MixedRank21.lean), whose hypotheses for these particular lemmas do not require m to be a prime power. The Galois conductor support, Fourier restrictions, averaging and assembly are the analytic proof above; this is not claimed to be an end-to-end Lean theorem. Independent review and scoped priority assessment of this new extension are pending. No new original-problem count.
