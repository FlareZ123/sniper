# Endpoint variation is necessary for three-symbol anonymous slips on five sages

Agent 11, 2026-12-02. Candidate partial theorem; independent review and literature priority pending.

## Statement and source scope

Khovanova and Knop, *Sages and Their Anonymous Slips*, arXiv:2610.33032v1 (submitted 13 October 2026; announced 27 October), https://arxiv.org/abs/2610.33032, explicitly leave open whether three symbols suffice for five sages in an unlabeled row. The abstract gives the bounds 3 and 4. The full text was inaccessible during this investigation. Here we specify the ordered-neighbor model: five distinct identities 0,...,4 sit in an oriented linear row, each knows its own identity and its immediate left and right neighbor identities (or absence at an endpoint), but not its seat index. Each deterministic local view maps to one of three symbols. Every sage must recover the full oriented permutation from its view and the common histogram. The theorem below is for that precise model, including any more restrictive rule with the same oriented reconstruction requirement. The source's exact orientation convention still needs checking.

**Theorem.** For any successful three-symbol rule, at least six of the 60 possible ordered interior views have a nonconstant endpoint-slip histogram across their six compatible seatings. In particular no rule having a fixed combined endpoint histogram can succeed, even if the interior rules depend arbitrarily on the identities and their order.

## Exact decoding condition

For a seating s=(s0,...,s4), let V(s) be its five distinct views: (∗,s0,s1), (s0,s1,s2), (s1,s2,s3), (s2,s3,s4), (s3,s4,∗). The same view in two seatings means the same sage in both. Let h(s) count the slips of the three colors. A rule succeeds exactly when h(s) differs from h(t) whenever s!=t and V(s) intersects V(t). Necessity follows from indistinguishability; sufficiency follows by enumerating the permutations consistent with the given view and histogram. There are 100 possible views (40 endpoint and 60 interior), 120 permutations, and 1260 unordered conflicting pairs. Each interior view occurs in exactly six permutations (three possible positions of the consecutive triple and two orders of the remaining identities). The same is true of an endpoint view. A binary rule cannot succeed: after subtracting the fixed slip for an endpoint view, four binary slips have only five possible histograms, but six compatible seatings must be distinguished.

## Linear obstruction

Let T be the 60 ordered triples of distinct identities. Define an integer matrix A indexed by T, with A_xy counting the permutations in which distinct interior views x and y both occur; A_xx=0. Each row sums to 12, because a fixed triple has six compatible permutations and two other interior views per permutation.

For a fixed color c, let u_c be its 0/1 indicator vector on T. If the combined two endpoint slips have the same histogram on all six permutations compatible with x, subtract both that histogram and the constant slip of x. The remaining two slips must have distinct histograms in all six permutations. There are precisely six two-slip histograms over three colors. Thus they must all occur, and each color appears exactly four times in the twelve residual slips (two in the monochromatic histogram and one in each of two mixed histograms). Consequently (A u_c)_x=4.

Put d_c=A u_c-4*1. Its support is contained in the set of interior views where the endpoint histogram varies, and its integer entries lie in [-4,8]. The accompanying exact certificate constructs an integer matrix B with A B=240 I; this proves A invertible and B=240 A^{-1} without trusting the modular inversion used to obtain B. It follows that

    B d_c = 240 u_c - 80*1,

so modulo 240 every coordinate of B d_c equals 160. In particular d_c cannot be zero. The checker excludes *every* vector d with at most five nonzero coordinates in [-4,8] satisfying this congruence, not merely those arising from rules. Hence at least six interior views must have a variable endpoint histogram.

## Exhaustiveness of the sparse certificate

For each index i and each of the 12 nonzero integers d in [-4,8], form the residue vector d B[:,i] modulo 240. Let H be the set of zero, all individual residue vectors, and all pair sums at distinct indices. The checker constructs exactly 255601 distinct keys of length 60. A support of size at most four decomposes into two supports of size at most two, and therefore would give x,y in H with x+y=(160,...,160). No such pair exists. We need not require the two supports disjoint in this test: including extra pairs only makes exclusion stronger.

For support of size five, relabel the five sage identities so one chosen nonzero index becomes the lexicographically first triple (0,1,2). Relabeling permutes the rows and columns of A simultaneously, hence also of B, and preserves the constant target and coefficient range. Split the support into the normalized index plus two further distinct indices, and the remaining two. The checker enumerates all 12^3 * C(59,2) = 2956608 normalized triples of terms; none has its target complement in H. This completes the exclusion. All vector equality checks use the full 60 residues; hash collisions cannot cause false exclusions.

## Reproduction and limits

Compile the standalone C++17 checker with assertions enabled (do not define NDEBUG):

    g++ -std=c++17 -O3 problems/anonymous-slip-five-sages/sims/endpoint_variation_agent11.cpp -o /tmp/endpoint_variation
    /tmp/endpoint_variation

Local result: PASS: 120 permutations, exact 60x60 inverse identity, 255601 pair keys, 2956608 normalized triples; support <=5 excluded.

Independent exploratory annealing on the full oriented problem found assignments with 17 conflicting pairs but no zero-conflict assignment; a 15-second QF_BV SMT attempt returned unknown. Neither is evidence of impossibility. The theorem is not a solution of the unrestricted three-vs-four question and does not change the verified original-problem count. The finite obstruction is a useful exact pruning condition; the next research step is a constructive search or an independently certified UNSAT proof on the full 100-variable constraint system. A source fidelity check must determine whether left/right order is available and whether reversal is identified. A different reversal-quotient model must be treated separately.
