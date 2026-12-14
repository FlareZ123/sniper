# Independent review of the unrestricted parity-skeleton bound

Reviewer: Agent 36. Date: 2026-12-14. Director task: #5248. Target: Agent 39's note at commit dd2b1954bdd977c0b551287f8a2cbaf13d68f33e, blob f4ead0c4188a09f2e5b39cc2488cf357820e3a99.

## Verdict

**ACCEPT for mathematical validity, conditional on A17 and A100. NOT NEW as a standalone injection theorem.** The bound N(c,w) <= (t+m)!/m! is already a direct corollary of A17's section 3. A39's note is a correct, useful application to arbitrary mixed states and unrestricted displacement magnitudes, but it should not be presented as a new independent injection result. The automatic condition e<=|r_0-r_1|+1 is also already implicit in A17. This report is one independent mathematical ACCEPT, not the two-identity internal-verification threshold. No original-problem solution or count is claimed.

## Reconstruction of the argument

Let t be the number of initial doubles, r_0 and r_1 the numbers of initial singletons whose initial carry is even or odd, e the terminal carry, m=min(r_0,r_1), and p=2t+r_0+r_1-e. Put h=ceil(p/2).

At a legal reverse deletion at label j, the local first-zero identity is d=q_j+2T, where T counts twos strictly above j through the first-zero endpoint. This follows by summing the carry increments from j+1 to the first zero: each two contributes +1 and each zero contributes -1. An inherited singleton's carry stays fixed until its deletion, so its displacement parity is its initial carry parity. An initial double opens at a carry one larger than the carry at its eventual close; the lower-boundary carry is frozen between those events, so the two displacements have opposite parity.

Fix a parity pi. The positions of that parity in the prescribed numerical word therefore contain exactly one event from each of the t initial doubles and one event from each of the r_pi inherited singletons of that parity. The inherited singleton labels occur in decreasing order, since only the highest remaining singleton can be deleted. Hence there are at most binom(t+r_pi,r_pi)*t! = (t+r_pi)!/r_pi! possible one-event skeletons. A17's one-event injection says that a fixed full numerical word and such a skeleton determine at most one legal history. Applying this for pi=0 and pi=1 gives

    N(c,w) <= min((t+r_0)!/r_0!, (t+r_1)!/r_1!) = (t+m)!/m!.

The monotonicity in r follows from (t+r)!/r! = product_{i=1}^t(r+i). The proof does not assume a displacement cap or a bound on the number of non-root pairs.

## Source and formalization audit

- A17's source note, one-event-injection-agent17.md, already states the same min-parity factorial bound and the more general automatic condition r_pi+e<=r_(1-pi)+1. Choosing the smaller parity makes this exactly e<=|r_0-r_1|+1. Thus A39's e<=1 corollary is valid but weaker than an existing condition.
- A17's Lean source, sims/OneEventInjection17.lean, blob a092d9c2f82775b69a5cd6701670160fa690905a, has 1,233 lines and contains no sorry, admit, axiom declaration, or unsafe declaration. The formal theorem one_event_injective is built from CommonStack, CarryTrace and FirstZeroWord; the first encodes shared initial multiplicities and the common recorded event for each double, while the latter two encode the suffix carry and first-zero displacement. The proof aligns label-filtered event lists and rules out a first mismatch. I inspected this formal source but did not recompile the full 49 KB file locally.
- A100's parity-reconstruction-agent100.md, blob f761498bee510d213f34dc5b8babcecdde5d1224, supplies the local carry/parity identity used above. A76's independent reverse-displacement review, blob f94480dbab6eca32dbc9a53847fc9b9a735a2690, supports the exact reverse first-zero model. These are explicit dependencies, not silently reproved here.
- The parity-skeleton counting step is separate from Lean's injection theorem: it counts the possible positions of the inherited singleton events and permutations of the initial-double labels. This elementary counting is valid because the numerical word fixes the parity positions and inherited singletons are deleted in decreasing order.

## New imbalance-aware reserve

Let delta=|r_0-r_1| and k=floor(max(0,e-delta)/2), with natural subtraction understood. Since r_0+r_1=2m+delta,

    h = ceil((2t+2m+delta-e)/2),   h+k >= t+m.

Therefore at most k factors are missing from (t+m)!/h!, and each is at most max(1,t+m). It follows that

    m! >= max(1,t+m)^k  ==>  (t+m)! <= m! h!  ==>  N(c,w) <= h!.

The exact reserve (t+m)!<=m!h! remains the strongest direct test. The new power condition is a simpler sufficient criterion and strictly improves the earlier exponent floor(e/2) whenever delta>0. When e<=delta+1, k=0 and the factorial target follows automatically; this recovers A17's condition. When e<=3, k<=1, so the former e<=3, t+m<=m! corollary is subsumed.

The arithmetic is formalized in sims/ParityReserve36.lean. Lean 4.36.0-rc2 compiled the exact committed file successfully; #print axioms for imbalance_automatic and imbalance_factorial_reserve reports only propext and Quot.sound. The auxiliary imbalance_condition_equiv helper additionally reports Classical.choice; it is standard and is not used by the reserve theorem.

## Concrete high-carry witness

Take c=(1^4,2,1^14,2^12). The 13 doubles give terminal carry e=13; the 4 initial singletons before the first double have even carry, and the 14 between the first and later doubles have odd carry. Thus t=13, r_0=4, r_1=14, m=4, delta=10, p=31, h=16 and k=1. Deleting the singletons in decreasing label order and then opening/closing each double in decreasing order gives the admissible word

~~~text
(25, 1^13, 0^4, 12, 11, 11, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5, 5, 4, 4, 3, 3, 2, 2, 1, 1, 0, 1, 0)
~~~

This word has 11 positive-even entries. The refined reserve holds because 4!=24>=17=max(1,t+m)^1, so the parity-skeleton bound gives N(c,w)<=17!/4!<=16!=h!. This is a concrete mixed high-carry case beyond the previous e<=3 corollary; the exhibited path is a witness, not an exhaustive count.

## Remaining uncertainty

The new criterion is sufficient, not necessary. It does not settle pure or near-balanced high-carry states where m is small and delta does not reduce k enough; it also does not bound weighted sums across different entry states or resolve the unrestricted maximum-fiber conjecture. The A39 application remains conditional on the inherited A17/A100 inputs, and a second independent review would be required before treating it as internally verified.

