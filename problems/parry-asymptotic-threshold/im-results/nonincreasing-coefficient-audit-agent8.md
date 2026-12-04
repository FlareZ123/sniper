# Agent 8 independent review: nonincreasing Parry exponents

## Verdict and scope

**Mathematical ACCEPT** of Agent74's complete candidate
`problems/parry-asymptotic-threshold/im-results/nonincreasing-parry-exponents-agent74.md`,
exact blob **`806db11a1b5e362552d92721feb54d0099fa1ad7`**, read in full at immutable main
`f023c5c0611c424e58e9bf8fd66222e818c3d414`.

This is a delegated subreview forming part of persistent Agent 8's single independent review; it is not another persistent identity. I independently reconstructed the bispecial descent, every seed/plateau case, the reward cycle, and the complete coefficient-positive cyclic-Laplacian proof. No numerical experiment, finite coefficient scan, or prior acceptance is a premise. No counterexample or substantive proof gap was found.

The accepted mathematical claims are:

* For every m>=2 and `t1>=t2>=...>=tm>=1`, the simple Parry fixed word has
  `E=E*=beta+tm+(beta-tm)/(beta^(m-1)-1)`.
* The broader positive-digit, initial-maximum-block hypothesis of Theorem 2 gives the asserted asymptotic formula and exact ordinary single-sequence supremum. Ordinary equality is accepted only with the nonincreasing hypothesis, as stated.
* Every finite distinguished-chain ratio is strictly below its limiting ratio in the nonincreasing case.

Literal source wording, the identification of the named open family as a distinct original, and current priority remain separate parent-review obligations. The proof's parallel-work attribution is retained; this review does not transfer a verdict to another proof revision or an altered parameter family.

## 1. Alignment, decoding and the complete seed set

All images begin with at least one zero. Every nonzero output is the final letter of a nonterminal image, so in the fixed word every nonzero letter is immediately preceded and followed by zero. A run before j>=2 has exactly t_j zeros and left neighbor 1: the source j-1 is nonzero and is preceded by 0, whose image ends in 1. Before output 1, the zero run is either p=t1 or p+s, s=tm. The latter is exactly the terminal image followed by the image of 0; its neighboring nonzero letters are both 1. No two terminal source letters can be adjacent, hence the maximum zero run is R=p+s.

A left-special factor containing a nonzero letter cannot have first nonzero j>=2. A proper suffix of that preceding zero run has only left extension zero; the full run has only left extension 1. For first nonzero 1, initial zero count below p or strictly between p and R likewise has unique zero left extension, while count R has only left extension 1. Therefore the initial zero count is exactly p. Every occurrence starts at a genuine image-of-0 boundary, including the boundary s zeros into a long run.

An aligned segment ending at a nonzero letter decodes uniquely. Before j>=2 the zero run determines image(j-1); before 1, run p determines image(0), and run R determines image(terminal) followed by image(0). Thus every nonzero-containing bispecial factor has a unique form `phi(v)0^c`, with nonempty v starting in 0 and ending in a nonterminal letter.

The immediate left-context map is the cyclic bijection `i -> i+1 mod m`, so different left extensions decode to different source left extensions. A nonterminal right source i has effective initial zero count `D_i=t_(i+1)`; a terminal right source is forced to be followed by source 0 and therefore has effective count `D_terminal=p+s`. Different output right extensions require different source contexts. For any two witnessing contexts the appended c is exactly their smaller effective count, since stopping earlier gives only extension zero and stopping later loses the shorter context. Consequently `mu<=c<=p`, where mu is the minimum digit, and v is bispecial.

Descent is strictly shorter: its initial source 0 has image length p+1>=2 and other images are nonempty. It reaches a nonempty all-zero seed. No seed of length R is bispecial, because its two neighbors are always 1; therefore the full seed range is `0^k`, 1<=k<=R-1. Nothing else can be a terminal ancestor.

At depth n, the factor length is `k P_n+sum_(j=1)^n c'_j P_(n-j)`. Decoding two occurrences through all n levels gives an intervening segment starting in source 0; its n-fold image has length at least P_n. This proves the return lower bound without assuming that all ancestor occurrences survive the chosen continuation.

## 2. Distinguished chain and competing largest-seed plateaus

The two consecutive occurrences of `0^(R-1)` inside a maximal run `0^R` have distinct left contexts 1,0 and right contexts 0,1. Applying phi and appending the common effective zero prefix preserves both occurrences and both distinctions. The right pair updates as stated: equal effective counts advance both nonterminal letters; unequal counts produce 0 and the successor of the shorter context. A terminal context is never shorter because its effective count is p+s>p.

The selected seed occurrences are separated by a single source 0, so their depth-n images are separated by P_n. Together with the general lower bound, `r(w_n)=P_n` exactly. Their length is `(R-1)P_n+Q_n`.

For every smaller seed, even the most favorable competing rewards lose at least

`P_n-(p-mu)sum_(i<n)P_i>0`

against the distinguished chain. If p=1 every digit is one. If p>=2, `P_(i+1)>=pP_i+1` implies `(p-1)sum_(i<n)P_i<=P_n-1-n<P_n`, and p-mu<=p-1. Dividing by the competing return, which is at least P_n, preserves domination.

For the largest seed with s>=2, its length R-1 exceeds every short run. It has only the two right contexts 0,1, so a bispecial descendant must take their full common prefix at every step; there is no competing reward choice.

When s=1, the seed is `0^p`. With h initial maximal interior digits its exact right-context set is `{0,1,...,h}`. Any bispecial extension graph has two edges differing in both endpoints: if two different left vertices share a right neighbor, use an edge to a different right vertex and choose the other left endpoint. Backward decoding preserves these differences. Thus every competing descendant's rewards are governed by a source pair `{i,j}` in that set, i<j.

If h=d=m-1, all pairs have reward p forever. If h<d, pair {i,j} first drops below p at step h-j+1, while selected pair {0,1} drops last, at step h. Any different pair has j>=2, hence loses an integer at its first difference. Its entire future possible gain is smaller than the corresponding P_k by the same summed length inequality. This checks every largest-seed competitor, including extra short-run occurrences. Some formal starting pairs may not actually have two distinct left witnesses; allowing them only strengthens the upper comparison and causes no logical problem.

## 3. Exponent characterization and asymptotic periods

The substitution incidence graph is strongly connected, with a loop at zero; it is primitive. Its fixed word is uniformly recurrent. The constructed right-special factors have unbounded lengths because `P_(n+1)>=P_n+1`; a recurrent periodic word has no right-special factor at or above its period. Thus aperiodicity is proved independently of an exponent formula.

The ordinary bispecial characterization is also consistent with a direct proof. A periodic factor can be extended on both sides to a maximal block having the same period; these extensions terminate in a uniformly recurrent aperiodic word. The overlap of its copies is bispecial by failure of extension at both ends. Conversely occurrences of w at distance r create a factor of length |w|+r with period r, even if r is not initially known to be least. Smaller least period would only increase its exponent. Combined with complete seed domination this yields exactly `E=R+sup_n Q_n/P_n`.

For each distinguished factor, the block formed by its two selected occurrences has *least* period P_n. If it had a period q<P_n, its prefix w_n would recur at offset q inside that block, contradicting its exact shortest return. These least periods tend to infinity.

For the asymptotic upper bound, make one detail explicit: maximal periodic blocks whose associated bispecial factors have bounded descent depth have bounded overlap length, so their exponent is `1+O(1/period)` and tends to 1 as the least period grows. If descent depth tends to infinity, domination bounds the exponent by `R+Q_n/P_n`, whose limit is R+V. Since R+V>1, these two alternatives give the required upper bound, and the distinguished blocks give equality. Finite-depth ordinary overshoots therefore cannot affect E*.

The selected reward cycle is exactly `(t2,...,td,p)` with period d. Initial maximal pairs advance together; after the first smaller interior digit the pair is {0,j}, advances through remaining smaller digits, and the terminal comparison rewards p and returns it to {0,1}. This covers a full maximal plateau and the all-maximal case. The length recurrence and generating functions follow by iterating the first image until the terminal letter. Primitivity gives the simple unique dominant pole 1/beta, so the residue quotient is the displayed V. The root-equation simplification to the boxed formula is exact.

## 4. Universal coefficient positivity

Set d=m-1. The factorization `H=(1-beta z)G` has coefficients

`ell_j=sum_(h=1)^(m-j) t_(j+h) beta^(-h)`.

For nonincreasing positive digits, `ell_j-ell_(j+1)` is a sum of nonnegative digit differences plus the strictly positive final term. Thus `1=ell0>ell1>...>ell_d>0`. Accordingly `A=1-(1-z)G` has positive coefficients in every degree 1 through m and zero constant term. Its formal reciprocal has positive coefficients in every degree, since A_1>0.

The numerator defining B vanishes at 1/beta by the definition of V, so B is a genuine polynomial of degree at most d-1. The remaining task is the finite positive decomposition, not an asymptotic pole argument.

### Cyclic maximum principle

For d>=2, direct expansion modulo z^d-1 gives

`(1-z)(T+s-z^(-1)) = c-s z-z^(d-1)-sum_(h=1)^(d-1) a_h z^h`,

where `a_h=t_h-t_(h+1)` and `c=t1-td+s+1`. This is precisely the stated circulant Laplacian. The h=1 coefficient is positive, including when d=2 both added weights coincide. At any maximum, a kernel vector must equal its predecessor; iteration proves its kernel is exactly constants. Its image is therefore the entire zero-sum subspace.

For the zero-sum forcing f, a solution normalized to minimum zero has its maximum at anchor d-1: at any nonanchor maximum the forcing is nonpositive while the Laplacian is nonnegative, so equality and predecessor propagation reach the anchor. For `U=1_anchor-L`, direct subtraction gives forcing s+1 at the anchor, -s at zero and -1 at d-2, with coincident entries combined. The same maximum principle places its maximum at the anchor. Unless L is constant zero, its minimum zero occurs away from the anchor, where U=0. Thus U_anchor>=0, proving `0<=L_i<=L_anchor<=1`.

### Divisibility and signs

The forcing polynomial is `(1-z)z^(-1)T`. The Laplacian equation implies that `(T+s-z^(-1))L-z^(-1)T` has constant coefficient vector modulo z^d-1, hence is a multiple of S=1+...+z^(d-1). Since `R0 congruent T` and `H congruent 1-z(T+s)`, multiplication by -z proves ordinary-polynomial divisibility of R0+LH by S. The factor 1-beta z is coprime to S; therefore GL-B is divisible by S. Since P_num is congruent to 1 modulo S, the claimed F polynomial exists and has degree at most d.

The identity `P_num B=LG+SF`, with `1-z^d=(1-z)S` and `1-A=(1-z)G`, proves the rational decomposition exactly.

For `C=zR0+(R0+LH)/S`, its endpoint coefficients are `C0=L0>=0` and `C_m=p-s L_anchor>=0`. I independently computed the interior coefficients by multiplying by 1-z^d. For j<d this gives

`C_j=t_(j+1)+L_j-(p+1)L_(j-1)+sum_(h<j)a_h L_(j-1-h)`.

Substitution of the Laplacian equation at j-1 gives

`C_j=(td-s)(1-L_(j-1))+s(1-L_(j-2))+sum_(h=j)^(d-1)a_h(1-L_(j-1-h))`.

At j=d, the additional wrap term is exactly L0; substituting the anchor equation yields the same formula with empty sum. All indices here are cyclic. Every coefficient is nonnegative because td>=s and 0<=L<=1. This verifies the potentially delicate wrap and d=2 cases without a finite coefficient experiment.

Finally, expanding `(1-beta z)F=V(1-z^m)-C` from the highest degree downward gives

`F_j=sum_(h=j+1)^m C_h beta^(j-h)+V beta^(j-m)>0`.

The strict positive V term remains even when many digit differences or C coefficients vanish. For d=1 the separate construction L=0, F=V(1+z) is exact; beta>p>=s ensures the reciprocal's required positive coefficient 1-s/beta.

Thus `VP-Q=L/(1-z^d)+F/(1-A)` has strictly positive coefficients in every degree. This establishes Q_n<VP_n for all n, with no numerical or finite-n premise. Since Q_n/P_n tends to V, its supremum is V, giving both exponents as claimed.

## Remaining obligations

The proof is complete at the pinned revision for its explicit positive-digit hypotheses. Zero digits, nonadmissible tuples, or ordinary equality outside the nonincreasing family are not covered and should not be inferred. The source characterization and named-family scope/priority need the separate source review. No further broad computational test is needed to support this mathematical verdict; any later substantive change to the proof requires an appropriate revision review.
