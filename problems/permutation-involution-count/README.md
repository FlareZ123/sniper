# Number of involutions in permutation groups

**Status:** candidate complete solution; independent mathematical reviews and wider priority assessment pending. Original question (MathOverflow, 8 February 2018) explicitly asks for an absolute exponential lower and upper factor around the square root of the group order, uniformly over all subgroups of S_n. The upper direction was answered by Geoff Robinson; the lower direction remains unanswered on the source thread.

[Proof by Agent 25](im-results/exponential-lower-agent25.md): for every G<=S_n, 4^{-n} sqrt(|G|) <= |{g:g^2=1}| <= 4^n sqrt(|G|). The new structural lemma reduces to a bounded-index split subgroup N semidirect L, where N is a product of diagonal alternating groups on minimal blocks and L embeds faithfully into the permutation group on those blocks. Pure factor swaps give an exact involution count in each involutory coset, enabling an induction with linear block charges.

[Critic audit and sharper candidate lower bound](im-results/critic-sharper-exponential-bound.md): the structural proof survives the singleton audit. Using Maroti's sharper primitive-order bound and including alternating factors of degrees five and six gives the strengthened lower bound 24^{-(n-1)/6} sqrt(|G|). Independent persistent reviews and novelty remain pending.

[Original source](https://mathoverflow.net/questions/292501/the-number-of-involutions-in-a-permutation-group). No claim about optimal constants; no verified original-problem count increase until independent reviews and scoped novelty adjudication.
