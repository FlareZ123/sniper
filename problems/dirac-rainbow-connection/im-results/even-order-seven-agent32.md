# Universal cyclic excess +7 and cyclic-Sylow-2 excess +8 (Agent 32)

**Candidate theorem, 2026-12-01; independent review and external priority pending.** For a finite abelian group G with |G[2]|≤2 and S=−S⊂G\{0}, every Cayley graph of degree d≥n/2+8 has a generator-based rainbow two-coloring. For cyclic G the bound improves to d≥n/2+7. In odd order the [sharp +2 theorem](odd-order-five-agent32.md) is much stronger. These are companion improvements to Agent 35's +15 theorem, not additional original problem counts. The even cyclic +2 case remains open.

The key change is a repair-cost generating function on witness components instead of a disjoint matching. This lowers the periodic-block size threshold to 160, and the 2026 popular-sumset theorem gives a direct deficit bound in all other cases.

## 1. Periodic reduction with small holes

By monotonicity under adding inverse classes, for the cyclic +7 claim it suffices to treat even excess e=2d−n equal to 14 or 16; for general cyclic-Sylow-2 +8 treat e=16 or 18. Indeed one can delete inverse pairs (and, if present, the unique involution) down to degree n/2+C or n/2+C+1. Odd order was handled earlier. Write B=G\(S∪{0}), c=e+2, b=|B|, and D(t)=∑_g(t−r_B(g))_+.

Apply the strong form of Grynkiewicz–Wang 2026 Theorem 1.8 and Proposition 2.1, arXiv:2601.17922v1, https://arxiv.org/html/2601.17922v1, for 2≤t≤b. Either D(t)≤ct+floor((4t²−2t)/3), or the t-popular sumset is proper and there are saturations P_i=B_i+H, B_i=B∩P_i, deletions ell≤t−1, holes rho, satisfying
D(t)≤ct+t ell+(t−ell)(h−rho)≤ct+t h,
where H is the stabilizer of the popular sumset and h=|H|. Consider only a violation of the nonstructural bound. It implies h−rho>t. If P_1≠P_2 then one unmatched coset has at most ell B-elements, so rho≥h−ell, impossible. Hence P_1=P_2=P. Every occupied coset has >t elements of B and B=−B, so P=−P (there are at most ell/2 deleted elements outside P). Kneser gives 2|P|≤n.

If |P|<n/2, then n−2|P|≥h because sizes are multiples of h, and rho=2|P|−(n−c−ell)≥0 implies h≤c+ell<c+t. Thus for h≥160 and h>8(t+1) (which exceeds c+t for c≤20,t≥2), P has exactly half the group. Write Q=G\P. Its complementary holes Y=Q\S satisfy y=|Y|≤ell/2+1≤(t+1)/2<h/16; its extras X=S\Q satisfy x−y=e/2.

Also P+P is the proper popular sumset and H is its stabilizer. In K=G/H, the complement of P_0+P_0 consists precisely of shifts carrying P_0 to its complementary half Q_0, by symmetry and equal sizes. These shifts form one coset of the stabilizer of P_0. Since the stabilizer of P_0+P_0 in K is trivial, this is a singleton gamma. It has order two, and cannot be a double: otherwise a and −a would be opposite halves for 2a=gamma. A quotient of a group with cyclic Sylow-2 has cyclic Sylow-2, so K=C2×R for R odd, and gamma=(1,0). Both halves are symmetric sections of the projection to R, and the complement of Q_0+Q_0 is also {gamma}.

The structured lemma below colors this case for e≥14 and h≥160. Otherwise every structural violation has h≤max(159,8(t+1)), and thus for k≥1
D(2k)≤2k(c+max(160,16k+8)).
The same bound holds in the nonstructural case; if t>b use D(t)=nt−b²≤ct+t².

## 2. Structured half-case: robust coloring with h≥160

Let chi:K→C2 be the first coordinate, also pulled back to G. Start with color chi on every generator, never flip X, and independently flip each inverse class of S∩Q with probability p=1/5. A block comprises a Q-coset and its negative; for a self-inverse coset it is a single coset. There is exactly one self-inverse coset in Q_0, since R is odd and Q_0 is a section. Reset a block's flips to zero if its flip count in either coset exceeds 7h/16. The two counts in a nonself block coincide, and each counts independent Bernoulli variables with unit weights. Hoeffding gives reset probability ≤exp(−361h/3200)≤2^{−h/7}. For the unique self-inverse block the weights are at most 2, sum ≤h, sum of squares ≤2h, giving ≤exp(−361h/6400)≤2^{−h/13}. Account for this last reset event globally just once.

Fix a nonzero even target g, with quotient z=(0,w), and one ordered representing pair of Q_0-cosets C,D. Of h ordered sums g=a+b in C,D, at least h−2y−2 remain with a,b in S∩Q and distinct inverse classes (at most two diagonal roots). Construct the witness graph on its incident inverse classes, retaining one edge per witnessed pair. If w≠0, at least one of C,D is not self-inverse, since Q contains exactly one self-inverse coset; the distinct elements of this coset in the valid pairs give distinct inverse classes. Hence the number v of incident vertices is at least h−2y−2>7h/8−2. If w=0 we always have v≥(h−2y−2)/2>7h/16−1.

For a component of size s≥2, let its repair cost Z be 0 if all vertices are flipped or all unflipped, and otherwise its number of flipped vertices. This is the minimum number of flipped classes that must be reset to make the component monochromatic by resets alone. Costs add across components, since only incident vertices matter. A mixed edge corresponds to opposite final colors because chi(g)=0. Thus if total cost ≥h/64, fewer than h/64 later resets cannot destroy every mixed witness in this graph. For z_0=1/10,
E[z_0^Z]=(1−p+p z_0)^s+p^s(1−z_0^s)
≤((1−p+p z_0)^2+p²)^{s/2}=(1781/2500)^{s/2}.
This uses monotonicity of the two-coordinate power norm for s≥2. Before caps, multiplying over components and applying Markov gives
Pr(total cost<h/64)≤10^{h/64}(1781/2500)^{v/2}.
For w=0 this is ≤2·2^{−h/19}, and for w≠0 it is ≤2·2^{−h/7}. Exact rational checks of the exponents are
10^19 (1781/2500)^(14·19) 2^64≤1,
10^7 (1781/2500)^(28·7) 2^64≤1.
The prefactors from v are less than 2 since 1781/2500>1/2.

For w=0 use the one self-inverse Q-coset twice, whose quotient sum is 0. On the global no-self-reset event this pair is unchanged by caps. There are at most (h+1)/2 inverse-pairs of nonzero targets in H, so the failure bound for these is (h+1)2^{−h/19}.

For w≠0 ignore the self-block reset (already accounted globally). The probability that a given coset pair fails the cost threshold or has any nonself block reset is ≤q=4·2^{−h/7}, since at most two nonself blocks occur. For fixed quotient z, choose at least ceil(T(z)/6) ordered representations with disjoint inverse-block sets, where T(z) is the total ordered quotient representation count. Indeed each block is incident to at most four ordered representations, and a representation involving two distinct blocks shares its reverse between them, hence removes at most six; one block removes at most four. The selected bad events are independent, so failure for g is at most q^{ceil(T(z)/6)} outside the global self-reset event.

Write Q_0 as graph of symmetric f:R→C2. For even z=(0,w), T(z)≥r_A(w) where A is the larger level set of f, |A|>|R|/2. For all w, r_A(w)≥1. Also |{w:r_A(w)≤j}|≤8j: apply the same popular-sumset theorem to A. In the nonstructural alternative D_A(t)≤2t²; in the structural alternative with proper sumset, its stabilizer h' cannot exceed 2(t−1), since otherwise each saturation has size >(|R|−h')/2 and the odd quotient forces their sum >|R|, contrary to Kneser. Thus D_A(t)≤2t² in both cases (t=1 follows from density, t>|A| from the square inequality). Each element with r_A≤j contributes at least j to D_A(2j). Hence the cumulative count with ceil(r_A/6)≤k is ≤48k and summation by parts gives ∑_w q^{ceil(r_A(w)/6)}≤48q/(1−q). Pairing w with −w for w≠0, the even nonzero quotient targets have failure sum at most 24h q/(1−q).

For an odd target outside the exceptional gamma-coset, some pair of Q_0-cosets represents it. The holes and capped flips spoil fewer than 2y+2(7h/16)<h ordered pairs, leaving a pair of unflipped generators with opposite parity colors. For an exceptional target g, each x∈X has partner g−x∈Q, and at most y partners are holes. Thus there are ≥x−y=e/2 available distinct partners, in ≥ceil(e/4) inverse classes. Its probability of having no unflipped partner is ≤5^{-ceil(e/4)}≤1/625, since caps only remove flips. The expected number of failing exceptional targets is ≤h/625. Markov bounds the probability of ≥h/64 such failures by 64/625.

For h≥160, using floors h/19≥8, h/7≥22, h/13≥12, the combined failure probability (self cap, even zero/nonzero quotient, exceptional count) is at most
171/256 + (24·7·23·4)/(2^22−4) + 1/4096 + 64/625 <1.
The bounds are monotone in the floor indices. A realization exists with robust cost ≥h/64 for every missing even target and fewer than h/64 failing exceptional targets. For each such target reset one partner's flip. These repairs are monotone for odd targets; they cost fewer than h/64 classes and preserve every even target by the repair-cost property. This proves the structured lemma.

## 3. Nonperiodic or small-stabilizer case

For g∈B not the involution, its witness graph has degree at most two. It is a subgraph of paths and cycles of length l=ord(g): on translation cosets of <g>, fold by inversion. Two distinct cosets paired by inversion give a cycle of length l; a self-inverse coset gives a reflected path (loops at reflection edges are omitted). For g≠−g each nonloop edge corresponds to exactly two ordered sums (changing both signs cannot preserve g), and at most two diagonal sums are lost. Thus E≥e/2+ceil(r_B(g)/2), rank≥E−floor(E/l). For the possible involution g=−g, every inverse class has a unique possible neighboring class, so the witness graph is a matching. Each edge represents at most four ordered sums, and rank≥ceil(e/4). Fair independent symmetric colors fail at g with probability 2^{−rank}. As always, g and −g give the same event.

For l≥L≥5 define V(k), a_k and W as in the odd-order proof, now with E_k=e/2+k. Explicitly V(k)=2^{−(E_k−floor(E_k/L))}, multiplied by 3/2 if E_k+1 is divisible by L. The convex decreasing envelope gives the high-order failure sum at most H(e,L)=(1/4)∑ a_k·2k(c+max(160,16k+8)). Exact geometric evaluation:
H=(c+160)V(0)/2 + (1/2)∑_{k=10}^{10+L−1} a_k[(16k²−152k)s0+(32k−152)L s1+16L² s2],
where z=2^{−(L−1)}, s0=1/(1−z), s1=z/(1−z)², s2=z(1+z)/(1−z)³. This follows from a_{k+L}=z a_k and ∑ k a_k=V(0).

**Cyclic G, e=14 or16.** Use L=9. For each order l<9 there are at most phi(l)/2 inverse-pairs, excluding the possible unique involution. Bound each using E≥e/2 and the rank estimate; for the involution add 2^{-ceil(e/4)}. The exact combined high + low bounds are 2532239/2785280<1 at e=14 and 473281/696320<1 at e=16. These bounds require no finite graph census.

**General |G[2]|≤2, e=16 or18.** Use L=5. Below this order there are at most one involution and one inverse-pair of order four. Their addition to H gives 31881/40960 at e=16 and 93279/163840 at e=18. For order three, translation cycles of length three yield r_S≥n/6+e/2, so rank≥n/18+e/6−2/3≥n/18+2. At n≥108, writing k=floor(n/18)≥6, the total order-three contribution is ≤18(k+1)/(4·2^{k+2})≤63/512; both totals remain <1. For n<108 even, use at most min(floor(b/2),(3^{v_3(n)}−1)/2) order-three missing inverse-pairs. The rank lower bound from r_S≥max(e+2,ceil(n/6+e/2)) and at most two diagonals gives a finite exact probability bound. Use the smaller of the high-envelope plus low sum and the direct order-specific rank bound for all missing pairs (for other noninvolutions use order≥4). The rational certificate checks every n=e+2,e+4,...,106. All strict inequalities hold.

Thus the nonstructured failure union has probability <1, completing both candidate upper bounds.

## Certificate and status

[Standalone exact rational checker](../sims/even-seven-agent32.py) verifies the structured exponent and probability inequalities, periodic convex sums and every small-order comparison; local run passed 2026-12-01. No Lean formalization is claimed. The result uses the 2026 popular-sumset theorem explicitly, and remains pending independent review and novelty checks. Remaining sharp cyclic gap is +2..+7 in even order; odd cyclic case is sharp on the half-integer grid. Original source exact wording still unconfirmed.
