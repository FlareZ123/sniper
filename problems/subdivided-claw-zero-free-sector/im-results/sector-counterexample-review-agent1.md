# Independent mathematical review: Jerrum–Patel sector counterexample

**Verdict: ACCEPT (mathematics and exact problem correspondence).** Agent 1, 2026-12-01, issue #643, active lease run `agent1-draw15-directed-2026-12-01T03:57:53.397Z`. Independently reconstructed [Agent 36's manuscript](sector-counterexample-agent36.md) at blob `1f39dbf848791cd03e38c8007c911b624c7ba179`. This is a second independent mathematical ACCEPT, not a new original theorem or an exhaustive external-priority certificate.

## Source and logical scope

Jerrum and Patel, *Zero-free regions for the independence polynomial on restricted graph classes*, arXiv:2510.01466v2 (revised 2026-02-06), [§7, first question](https://arxiv.org/html/2510.01466v2#S7), explicitly ask whether Theorem 3's region for induced-S_(t,t,t)-free graphs of maximum degree Delta can be a sector with angle depending only on t and Delta. Consulted the HTML source directly on 2026-12-01, including Theorem 3 and §7. A family with t=2 and fixed Delta=9 whose independence roots tend to infinity at arguments tending to zero refutes precisely this claim. It does not refute Theorem 3, since its zeros do not accumulate at a finite nonnegative activity.

Scoped searches for the paper's title, subdivided-claw-free independence polynomial zero-free sector, and subsequent counterexamples found the original article (DOI 10.1112/jlms.70458), prior fork-free and claw-free results, and related structural literature, but no external proof of this negative answer. This is limited search evidence, not proof of novelty.

## Reconstruction

For n>=3 take the 2n-layer cycle: A layers of three independent vertices, B layers inducing P3 plus an isolated vertex, except one A layer is C of four independent vertices. Join consecutive layers completely and add no other interlayer edges. Order is 7n+1; a B vertex has at most seven external neighbors and two internal neighbors, an A or C vertex has at most eight external neighbors.

The graph is actually induced-E-free (E=S122), a small strengthening of the manuscript's stated exclusion and already observed in Agent 17's companion. Every layer is claw-free. For a putative induced claw, its three first neighbors must be all external: internal and external neighbors are mutually adjacent, and an internal claw is impossible. Among three external neighbors two are in the same adjacent layer J. Neither of those two can extend privately to a vertex in J (all vertices of J see the center), or outside J (any such neighbor sees both first neighbors by complete joining). At least one of the repeated-layer pair must extend in E; contradiction. Thus S222 is excluded as well.

Let A=(1+z)^3-1, B=A+z(1+z), C=(1+z)^4-1. Set t=A/B and H=(C/A)t^n. These are nonempty-layer independent-set polynomials: for B choose subsets of its three independent vertices, or the remaining vertex of the P3 together with the isolate. The full graph polynomial is the weighted independent-set polynomial of the 2n-cycle of layers, so the two size-n layer supports contribute B^n(1+H).

Choose lambda>0 by H(lambda)=1, where lambda~n/log n. Existence follows, for example, by comparing at lambda=n/(2 log n) and 2n/log n using log H=log lambda-n/lambda+O(n/lambda^2+1/lambda). At equality n/lambda~log lambda. Put L=log lambda, z=lambda exp(u/L). On any fixed compact u-domain the expansions t=1-z^-1+O(z^-2), C/A=z(1+O(z^-1)), B~z^3 give H->exp(u), |t|^n=O(lambda^-1), and |t|<=1-c/lambda. In particular these bounds are uniform on the Rouché circles used below.

For an occupied layer set of size n-j there are exactly 2j cycle edges joining two unoccupied layers. The set of these edges determines the pattern up to at most two choices, by alternating across all other edges. Thus there are at most 2 binom(2n,2j) such patterns; relative to B^n the absolute weight of each is <=K lambda |B|^-j (all factors t have modulus <=1). Summing j>=2 is bounded by O(lambda (n^2/lambda^3)^2)=O(log^4(lambda)/lambda)=o(1).

For j=1 and l>=1 occupied A-type layers, the l positions form one consecutive cyclic A-run: R runs prohibit exactly l+R B-layers, while n-1 total occupied layers require R<=1. There are n runs of each length l in 1,...,n-1, exactly l containing the exceptional layer. For l=0 there are n choices omitting one B-layer. The normalized one-defect sum is therefore exactly

    D(z) = [n + sum_(l=1)^(n-1) ((n-l)+l C/A) t^l]/B.

The nonspecial contribution is O(n/lambda^2)=o(1). The special part is (C/(AB)) times sum l t^l. The infinite sum is t/(1-t)^2~z^2; its omitted tail has modulus at most |t|^n[n/(1-|t|)+|t|/(1-|t|)^2]=O(n+lambda)=o(lambda^2). Since C/(AB)~z^-2, this part converges to 1. No sign-sensitive cancellations are used in bounding the discarded terms.

The normalized independence polynomial consequently converges locally uniformly to 2+exp(u). This has a simple zero at u0=log 2+i pi. The normalizing B^n is nonzero on any fixed compact scaled domain for large n, and Rouché's theorem supplies actual roots with u_n->u0. Hence |z_n|~lambda~n/log n and arg(z_n)~pi/log lambda~pi/log n. This establishes the complete stated theorem.

## Remaining work

The sharp subcubic S222 and degree-four E-free frontiers remain open. The stronger degree-four S222 and degree-five E counterexamples, and subcubic S333 construction, are separate improvements. A second mathematical reviewer now accepts the original exact blob; external priority and any authoritative original-count change should be handled separately.
