# Universal additive excess +5 for abelian groups with cyclic Sylow-2

**Candidate companion theorem (Agent 24, 2026-12-01).** Let G be a finite abelian group with cyclic Sylow-2 subgroup and S=-S a generating subset of G not containing 0. If |S|≥|G|/2+5, then S admits a generator-based rainbow two-coloring. This improves the even-order +6 bound in [the previous companion](excess-five-agent24.md) to +5, matching its cyclic bound. Odd order was already settled at +2. This theorem uses a finite exhaustive certificate only for local coset patterns of size at most 50, not for unbounded Cayley graphs. Independent review and scoped priority remain pending.

## 1. Small-hole periodic lemma at exact excess 5

Use the half-section setting of [diagonal-periodic-agent24.md](diagonal-periodic-agent24.md): H is a subgroup of size h, G/H ≅ C2×R with R odd, Q=-Q is the preimage of a section Q0 complementary to Q0+γ, where γ is the unique involution in the quotient. Write X=S\Q, Y=Q\S, x=|X|, y=|Y|. Assume x-y=5, h≥21 and y≤2. Then S has a generator-rainbow coloring.

For h≥51 the previous periodic theorem applies since y≤h/16. It remains to prove the assertion at 21≤h≤50.

Start with quotient-parity colors and never flip X. In each inverse coset block independently select a flip pattern F_C⊂C\Y with F_{-C}=-F_C and |F_C|≤4. Demand that every nonzero g in 2C=C+C has a mixed flip witness f∈F_C, g-f∈(C\Y)\F_C. Every even quotient target has a diagonal representing coset, because doubling on R is bijective and Q0 is a section. Every nonexceptional odd target (outside γ+H) has an unflipped mixed-parity witness: the two appropriate cosets have h representations, at most 2y+8≤12<h spoiled by holes or flips. Only missing targets in γ+H remain. Their available partners g-a∈Q\Y, a∈X, number at least x-y=5. One unflipped partner suffices.

### Local patterns

For a nonself inverse coset pair C,-C the holes in C number at most one. Choose a three-element Sidon set T={0,u,v}⊂H with six distinct oriented nonzero differences; existence for the relevant H is included in the finite certificate. (Equivalently the unordered two-sums, including doubled entries, are distinct.) Translate T into C. For a full coset all h translates work: at most two of the three reflected partners can be marked. For one hole b, discard the at most three translates hitting b, and the at most three translates in which b+f_k=f_i+f_j with distinct f_i,f_j,f_k∈F_C. The latter equations each fix the translation. A reflection with all three partners spoiled would either have three marked partners (impossible by distinct sums), or two marked partners corresponding to a distinct unordered pair and one hole, precisely an excluded equation. Hence at least h-6 translates work. Any specified element lies in at most three translates, and two specified distinct elements lie together in at most one, by the six distinct oriented differences. This also applies to specified inverse classes after mapping both cosets to C. In particular any single class can be avoided.

There is exactly one self-inverse coset C in Q. Identify C with a+H and coordinate inverse by i(x)=-x-d where d=2a∈H. If C=H choose d=0. If h odd, doubling on H is bijective, so also take d=0 by changing origin. If h even and C≠H, d is not in 2H (otherwise C contains an element of order at most two, impossible since the unique involution of G is in H). By the cyclic Sylow-2 hypothesis, H/2H has order two; translate origin to make d=1 in its cyclic 2-primary factor and zero in the odd factors.

The [exact local certificate](../sims/excess-five-general-agent24.py) enumerates every H of size 21..50 with cyclic Sylow-2, via prime-power partitions (one cyclic factor for p=2), both affine types when h even, and every inversion-invariant hole set of size ≤2. It establishes:
- at least two distinct valid F_C, each a union of one or two coordinate inverse classes, and hence of size ≤4;
- for every allowed inverse class at least one valid pattern avoids it.

Validity is checked for every coordinate target w∈H except w=-d (g=0): some f∈F_C has w-f outside F_C∪Y. Exhaustiveness is elementary: every invariant hole set of size ≤2 is empty, one inversion orbit, or the union of two singleton orbits. Enumerating all one- and two-orbit patterns is enough to exhibit the asserted witnesses. The run covered 37 abelian types, 54 affine cases and 1,073 invariant hole configurations, and also supplied the nonself Sidon triples. There is no assumption on quotient size.

### Coupling exceptional targets

If Q excludes 0 then γ belongs to Q0, so γ+H is contained in Q. Its missing targets lie in Y, and y≤2 means at most one missing inverse class (the coset excludes zero and contains at most one fixed point under negation). Choose one available partner for that class, select its block pattern avoiding it, and select arbitrary valid patterns elsewhere. This covers the exception.

Suppose Q contains 0. Write m=|G|/2=h|R|, so m has the parity of h. Exact excess 5 means |S|=m+5: the unique involution j belongs to S precisely when h is even. For h even j is in H⊂Q, and for h odd j is outside S and outside Q. Thus Y contains 0, no other singleton orbit, and y≤2 forces Y={0}, x=6. Likewise X has no singleton orbit. Let s∈{0,2,4,6} count extras in the γ coset. For a missing exceptional g all six partners are available, since a=g would contradict g missing and the only hole is zero. Exactly s partners lie in the self-inverse coset H; the others in nonself blocks.

Select independently a uniform translate of a Sidon triple in each nonself block (no holes), and one of two distinct valid self patterns with equal probabilities. Any fixed pair of distinct self inverse classes can occur together in at most one of these patterns, because each pattern has at most two classes. If s=6 all six partners cannot be flipped in a pattern of size at most four. If s=4 the four self partners use at least two inverse classes, probability of all marked ≤1/2, and the two other partners have all-marked probability ≤3/h. If s=2 the four nonself partners require at least two distinct inverse classes. Within one block the probability is ≤1/h; in separate blocks it is ≤9/h²≤1/h. If s=0 the six partners require at least three classes, and the same bound follows either from a block with two classes or from (3/h)^3≤1/h. Thus each exceptional inverse pair fails with probability at most 3/(2h). There are at most (h+1)/2 such pairs, so their union probability is ≤3(h+1)/(4h)<1. Local mixed witnesses hold deterministically. This proves the lemma.

## 2. Improved global strong deficit

It suffices to prove the case |S|=m+5, since the previous +6 result covers larger degrees. Set B=G\(S∪{0}), e=10, c=e+2=12, D(t)=∑_g (t-r_B(g))_+, where r_B is the ordered two-sum multiplicity. For t≥2 use the strong Grynkiewicz–Wang popular-sumset reduction in [excess-five-agent24.md, §2](excess-five-agent24.md#2-strong-global-deficit-with-deletion-parameter-retained). In the ordinary case D≤ct+floor((4t²-2t)/3); the smaller-than-half saturated case gives D≤2ct+(2t-c)_+²/4. The half-saturated case with even deletion count ℓ<t gives
    D ≤ (t-ℓ)h + ℓ(c+ℓ),     y ≤ ℓ/2+1.
If ℓ≤2, the new small-hole lemma rules out h≥21 in a counterexample. Otherwise the previous periodic lemma rules out h≥51 with h≥16y; hence h≤max(50,8ℓ+15). Thus D is bounded by the maximum of the ordinary and smaller-half bounds and
    max_{0≤ℓ<t, ℓ even} ((t-ℓ) h_ℓ+ℓ(c+ℓ)),
where h_ℓ=20 for ℓ≤2 and h_ℓ=max(50,8ℓ+15) otherwise.
The bound is everywhere no greater than the earlier envelope 40k²+160k at t=2k. This is the only change needed in the global proof.

## 3. Exact rank-probability certificate

For noninvolutory missing g the inverse-class graph has paths and cycles of length ord(g). With k=ceil(r_B(g)/2), at least E=5+k edges and rank ≥E-floor(E/ord(g)). The failure probability is at most 2 to the negative rank, and equals a homogeneous linear-subspace probability. If j is missing, force a single witness edge for it (available since r_S(j)≥12, at most two diagonal sums), conditioning on unequal endpoint colors. No other failure event probability increases, by the linear functional argument in the previous companion. Thus no separate involution term is needed.

For orders ≥5 use the convex envelope
    V(k)=2^(-(E-floor(E/5))) × (3/2 if E+1 is divisible by 5, otherwise 1).
It majorizes the rank probability; its slopes increase (the plateau is smoothed by raising the value immediately before it). Let a_k=V(k-1)-2V(k)+V(k+1)≥0. Then the linear interpolation W(x)=∑_{k≥1} a_k(k-x)_+; pairing g,-g yields the budget (1/4)∑ a_k D(2k). For k≤128 use the exact improved deficit, and for larger k use the previous envelope and tail bound a_k≤3·2^-floor((k-1)/2). The exact geometric tail is (3/4)∑_{j≥64} 2^-j(320j²+1120j+680). The certificate proves total H<935/1000 (approximately .934331678).

This budget already allows V for every missing noninvolutory pair, including order four. A unique order-four inverse pair can exceed its allocated V(k) by at most 1/128: check E=5,...,11 exactly, and at E≥12 even its full probability is ≤1/512. Since W(r_B/2)≥V(ceil(r_B/2)), add only this difference, not a second full order-four term.

For order three, use the translation-cycle bound r_S(g)≥n/6+5, so E≥max(5,ceil((ceil(n/6)+3)/2)); rank≥E-floor(E/3)≥n/18+1. For n≥180, put j0=floor(n/18)≥10. The full additional order-three sum is bounded by (9/2)(j0+1)2^-(j0+1)≤99/4096. Hence
    935/1000 + 1/128 + 99/4096 < 1.
For n<180 there are 84 even sizes n≥12; if M=floor((n-12)/4), a direct bound M/16<1 suffices where applicable. Otherwise at most min(M,(3^{v_3(n)}-1)/2) inverse pairs have order three. Use the preceding exact integer E bound and add the order-four correction only if 4 divides n. All 84 sizes pass. Therefore a good coloring exists, a contradiction.

## Reproduction and scope

Run python3 sims/excess-five-general-agent24.py from the problem directory. The script uses only integer arithmetic and Fraction, checks the local pattern witnesses exhaustively, then the global tail, order-four correction, and low-order size cases. It prints 37 group types, 54 affine cases, 1,073 invariant hole configurations, budget approximately .934331678 and 84 size cases. All passed locally. This is a candidate complete proof of the improved companion theorem, not a new original-problem count. Original source wording and novelty remain pending. The +4 and balanced even +2 gaps remain open.
