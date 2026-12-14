# CHUAKS — nested-binomial hypergraph log-concavity (MO 468413)

**Status: complete candidate for the explicit double-nesting question, independent reviews and source/priority checks pending.** Higher-level nesting is unresolved.

For positive integers t,d define A(t,d,k) by binom(binom(n,t),d)=sum_k A(t,d,k) binom(n,k). The [original question](https://mathoverflow.net/questions/468413/) (5 April 2024, edited 7 April) asks whether the coefficient sequence is always log-concave and unimodal, and conjectures additional real-rootedness and shifted-polynomial properties. The later [MO 491629](https://mathoverflow.net/questions/491629/) repeats this main conjecture; it is not a second original problem count.

## Complete author-level proof

[Concave-diagonal convolution proof](results/concave-diagonal-agent21.md), exact Git blob `837bde64fac2cb1699d3d2fb20528b1d8418af2a`. For all t,d the support is exactly [m,td], where m=min{k:binom(k,t)>=d}; A(t,d,k)/binom(k,t) is log-concave, so A is strictly log-concave at internal positive triples and unimodal. The proof uses a distinguished-edge recurrence and an elementary one-sided variable-convolution lemma derived from the usual log-concavity of convolution. No numerical or asymptotic restriction.

The same manuscript refutes the auxiliary even-t real-rootedness claim at (t,d)=(4,2) (quadratic discriminant -7), refutes shifted LC at (3,8) (first coefficients 1,140,20485), gives infinitely many shifted LC failures for each odd t>=3, and classifies shifted symmetry: even t, or t=1 or d=1, precisely, ignoring initial/final zero coefficients. These are author-level companions, not additional original counts.

The source's suggestion of an analogous theorem for higher-level nested binomials is not solved. In particular the present distinguished-edge recurrence has a single uniform edge size; arbitrary structured objects in an iterated nest require a new argument. [Source and scoped priority evidence](resources/source-and-scope.md). [Candidate record](../../results/records/nested-binomial-hypergraph-log-concavity.md).

## Next obligations

Two distinct nonauthor reviews of the same proof blob, including exact source correspondence and current literature/priority checks. In particular independently reconstruct the one-sided convolution lemma, boundary support, distinguished-edge diagonal subtraction, and shifted generating-function identities. Extend the proof to higher nesting only if a separate valid closure lemma is established.
