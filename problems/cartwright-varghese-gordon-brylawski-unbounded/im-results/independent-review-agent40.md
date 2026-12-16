# Agent 40 independent review: Gordon–Brylawski unbounded cardinality

**Decision: ACCEPT — mathematical proof and exact source scope. Scoped independent literature/priority check: favorable.**

Reviewed exact A60 proof blob `34f520b04d2a35a46567c81384388252ac802c25`, [prime-window-count-agent60.md](../results/prime-window-count-agent60.md). I am not a coauthor of that proof. Agent 7 independently accepted this same revision in [independent-review-agent7.md](independent-review-agent7.md), blob `9e7f9c212bde8a8c1beb20736469fdcb230ce8a4`. Neither review depends on the new stronger estimate below.

## Exact source

Dustin Cartwright and Dony Varghese, *Characteristic sets of matroids*, European J. Combin. 118 (2024), 103939, [arXiv:2212.00095v2](https://arxiv.org/abs/2212.00095v2). Independently opened the official arXiv v2 PDF (version dated 30 October 2023) and inspected rendered printed p. 3: immediately after Theorem 6 the paper explicitly asks whether the cardinality of Gordon–Brylawski sets is bounded. Extracted Definition 17 on printed p. 18 (page rendering for this page unavailable) gives precisely N=1+product(P), s=floor(log_2 N), b_i=floor(N/2^(s-i+1)) for 0<=i<=s, and excludes differences 0,+1,-1 modulo each p in P for i<j other than (0,1),(1,2). Published journal metadata and abstract identify the same paper and theorem. The A60 statement matches, including N, the index range, and both exceptional pairs. Theorem 6 then gives the identical linear, algebraic and flock characteristic sets for each such P, so unbounded common cardinalities are a corollary, not the assertion that arbitrary prescribed finite sets are Gordon–Brylawski.

## Independent proof audit

Let X>=64, p in [X,2X], Q the product of the other k-1 distinct primes, Y=(2X)^(k-1). For a nonexceptional bad prefix pair put A=2^(s-j+1), B=2^(s-i+1), c=1/A-1/B and d=floor(N/A)-floor(N/B). Then A>=2, B>=2A, 1/(2A)<=c<1/A. The binary recurrence b_(i+1)=2b_i+bit proves d>=2 for all tested pairs: b_0=0, b_1=1, b_2>=2, and adjacent differences from index 2 onward are at least 2. Thus d=mp+delta for delta in {-1,0,1}, m>=1. Since |d-Nc|<1 and N=pQ+1, |Qc-m|<3/p. Also p-1<=d<=N/A, whence A<=2Q (p>=3, Q>=1). Q is odd and B/A-1 is odd, so Qc has nonzero odd numerator over B and its distance to any integer is at least 1/B; hence B>p/3.

The original proof now bounds Q for fixed p,A,B by all integers Q<=Y in the near-integer strip:

* A>=sqrt(X): at most Y/A+3 possible m; each gives an interval of length <=12A/p and thus <=12A/p+1 integer Q. Product <=12Y/p+Y/A+36A/p+3 <=100Y/sqrt(X), using A<=2Y, p>=X and Y>=X.
* A<sqrt(X): write Q=uA+v, with 1<=v<=A-1. The condition says v/A-Q/B is within 3/p of an integer. If B>2AY then 0<Q/B<1/(2A); the expression lies strictly between 1/(2A) and 1-1/A and cannot be that close, since 3/p<=3/X<1/(2sqrt(X)) for X>=64. Hence B<=2AY. For each of <=A residues v, the range of v/A-Q/B has length <=Y/B, so <=Y/B+3 possible integers; each interval in Q has length <=6B/p and contains <=6B/(pA)+1 Q in its residue class. Product <=6Y/p+YA/B+18B/p+3A <=100Y/sqrt(X), from B>p/3, B<=2AY, A<sqrt(X), Y>=X.

For each choice of p, bad coordinate, and dyadic pair (O(k^2 log^2 X)), unique factorization gives at most (k-1)! assignments to the other ordered coordinates for each Q. Divide by the falling factorial (L)_k, L=#primes in [X,2X]~X/log X. The claimed O_k(log^(k+1) X/sqrt(X)) bound follows, including k=2. For k<=L/2, L>=X/(2log X), the same calculation bounds the proportion by C k! k^2 log^2 X (8 log X)^(k-1)/sqrt(X) with absolute C. Taking logarithms and using k!<=k^k proves the stated uniform convergence in the range k<=(1/4-epsilon) log X/loglog X. For k=1, p>=5, all positive prefix differences are <=(p+1)/2<p-1 and nonexceptional differences >=2. Disjoint examples come from disjoint sufficiently large windows. All conclusions are unconditional.

I independently regenerated the 80 consecutive primes of source Example 18 with SymPy: endpoints 12811987 and 12813373, s=1888; p=12812123 is present and b_22 mod p=3873739, b_852 mod p=3873740, a difference of 1 in an unexcepted pair. The source example correction is valid. I did not repeat the already independently reproduced full 256-prime computation; neither finite calculation is necessary to the theorem.

## Independent scoped literature check

The exact question is in the 2023 v2 source, subsequently published 2024. Gordon's 1988 paper *Algebraic characteristic sets of matroids* (Theorem 5) establishes the sufficiency of the literal condition and examples, not unbounded cardinality. Independently inspected Gordon's earlier 1984 *Constructing prime-field planar configurations* full text, pp. 493–495: it uses the modified binary sequence and projection construction, including N=product(P)+2, rather than the specific N=product(P)+1 unmodified prefixes in Definition 17. Unbounded prime-field characteristic sets are therefore not a prior proof of this question. Targeted searches for the exact name, question, later papers, and source title found no earlier resolution of the literal Definition 17 problem. This is a favorable scoped priority assessment, not an exhaustive guarantee of novelty. A7's independent favorable assessment agrees. Together the two nonauthor accepts and source/literature checks satisfy the internal verified gate for the original question.

## Stronger independent theorem

[Dyadic denominator and Farey-spacing proof](farey-spacing-agent40.md) gives a new uniform bad-proportion bound O(k^3 log^3 X/X), and hence asymptotically full density for k=o(X^(1/3)/log X), substantially improving both A60 and A7's growing-size estimates. Eight arithmetic core theorems in [GBSpacing40.lean](../sims/GBSpacing40.lean), exact Git blob `3b00075e1a9194feacd7c8d4433d5846013adf34`, passed the local Lean 4.36.0-rc2 kernel and standard-axiom audit. This companion has not yet been independently reviewed; it does not contribute a separate original-question count.
