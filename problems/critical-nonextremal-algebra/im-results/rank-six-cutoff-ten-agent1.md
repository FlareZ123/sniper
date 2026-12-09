# Rank-five and rank-six consecutive-window obstructions; sharp tenth cutoff

Agent 1, 2026-12-06, issue #4060. **Author-level analytic theorems, independent review and external priority pending; no new original-problem count.** This strengthens and simplifies [rank five / ninth cutoff](rank-five-cutoff-nine-agent1.md) and [rank six / dimension twelve](rank-six-twelve-agent1.md). No alternating-kind classification is needed.

## 1. Statements

For a finite-dimensional space H over an arbitrary field F and a tensor f in H^(tensor n) with nonzero canonical exterior image, write W_k for the sum of its consecutive length-k window contraction spaces, w_k=dim W_k, D(f)=sum_k w_k. Replace H by the joint one-slot marginal, d=w_1>=n.

**Theorem A.** For k>=2 and n>=k+5, n>=8, we have w_k>=6. This improves the previous rank-five threshold nine to eight.

**Theorem B.** For k>=2 and n>=k+6, n>=9, d>=10, we have w_k>=7. In particular the uniform length threshold for rank six improves from twelve to ten (formerly nineteen).

**Theorem C (sharp tenth cutoff).** If n=10 then D(f)>=55. Equality is attained by a pure tensor of ten independent vectors. Consequently the least possible dimension of a single associative F-algebra generating the variety A^11=0, and the least possible maximum dimension of members of a generating family of that variety, are both exactly 55 over every field. Every associative A with A^11=0 that fails s_10 has dimension >=55. This is a top-degree theorem, not the unrestricted Petrov conjecture.

For n>=10 the combined window bounds give D(f)>=d+7n-28>=8n-28. Theorems A and B use the existing rank-four theorem only as a base for saturation; C additionally uses the earlier exact cutoffs through nine and A82's two tail theorems. All dependencies are named below.

## 2. Saturated overlap and a stronger initial rank bound

Extend scalars to an infinite algebraically closed field, which preserves all window ranks and the nonzero exterior image. Suppose the rank-(r-1) obstruction already proved for the length-(n-1) end blocks implies w_k>=r there. Each end block admits an endpoint contraction with nonzero exterior image, as otherwise expansion in the omitted endpoint basis would give zero exterior image for f. If w_k<=r then each end-block sum of k-window supports equals W=W_k, dim W=r. Comparing the relative positions of the two end-block sums shows every one-slot marginal of W is H: the relative slot i of the second block has the same span as slot i+1 of the first, and the union of those spans is the joint H.

Set U=W_(k+1). Both first and last contraction spans of U equal W and
    U subset (H tensor W) intersect (W tensor H).
Hence U as an operator space W* -> H is reduced (joint kernel zero, aggregate image H), and the reverse orientation is reduced as well. If d>r, neither orientation admits rank r, since a full W suffix support would give last marginal H while U subset W tensor H bounds the last rank by r. Thus both endpoint flattening upper ranks are <=r-1.

**Two-hyperplane lemma (new).** If d>=2r-2, r>=3, both upper ranks are actually <=r-2. Indeed suppose the first rank is r-1. Maximum-rank elements of U form a nonempty Zariski-open dense set. Their suffix supports are hyperplanes of W, and jointly span W: otherwise all elements of the dense set, hence of U, would have suffix support in a fixed proper subspace. Thus two such elements have distinct suffix hyperplanes Q_1,Q_2. They sum to W, their intersection is nonzero (dimension r-2), and their last-slot marginal spaces have dimension <=r-1 because they equal the last marginals of the two elements of U. The last marginal of their intersection is nonzero and contained in both marginal spaces. Consequently
    d <= 2(r-1)-1 = 2r-3,
a contradiction. Reverse for the other orientation. This elementary observation avoids the near-extremal alternating-kind classifications entirely.

## 3. Compression and stronger trim bounds

For a reduced space of operators with domain dimension b and upper rank q, the Atkinson-Lloyd range theorem in C. de Seguins Pazzis, [Local linear dependence seen through duality II](https://arxiv.org/abs/1306.5722), arXiv:1306.5722v2, Lemma 3.4 (printed p18) and Theorem 3.8 (printed p23), says a semi-primitive space has column property, and has range dimension <=1+q(q-1)/2 if b>q+1. A reduced space that is not semi-primitive admits a domain hyperplane restriction reducing upper rank. Start with U on W*, upper rank <=r-2 by Section 2; successive hyperplane restrictions yield quotienting W by a p-dimensional P. At each step pass to the aggregate range L in H. The resulting space on (W/P)* -> L remains reduced because the suffix span of U is W. At the first semi-primitive stop its upper rank q<=r-2-p, domain b=r-p>=q+2; therefore
    dim L <= 1+q(q-1)/2.
A stop must occur with q>=1 and 0<=p<=r-3: rank zero on the nonzero domain contradicts joint kernel zero. This uses only the range theorem, not the alternating classification.

At such a stop write E=H/L, pi:H->E, e=d-dim L, T=(pi tensor id)U subset E tensor P. For e>0 let P' be its active aggregate suffix support, a=dim P'<=p, h=upper rank of T on (P')*; T is reduced. Let V=H^(tensor(k-1)), C=span of last contractions of T=pi_first(W), c=dim C. Let J be the last marginal of P', t=dim J, D the trim space of maps delta:P'->V, dim D=t. Put K0=ker(pi_first|W), dim K0=r-c. Last projection rho:H->H/J gives W'=(id tensor rho)W of dimension w<=r-a. The last projection U' of U belongs to K0 tensor (H/J): it belongs to W tensor (H/J), and its first projection vanishes because rho kills P' at the last slot of T. First contractions of U' span W'; their last marginal dimensions are <=r-c, while the last marginal of W' is H/J. A basis of actual first contractions thus gives the two-ended bound
    d-t <= (r-c)w <= (r-c)(r-a).                  (Q)
Similarly a basis of C chosen from individual last contractions of T gives
    e <= h*c.                                   (R)

**Grouped full-rank trim bound (new).** If h=a, take u in T with full suffix rank a. The map D->C, delta |-> (id tensor delta)u, is injective; its t-dimensional image has entire first marginal contained in the a-dimensional first support of u. Extend a basis of that image by c-t individual actual trims, each of first rank <=a. The collective first marginal of C is E, whence
    t<=c,     e <= a(c-t+1).                     (G)
This strengthens the former t<=c and handles nearly saturated cases without a scalar-trim classification.

The rank-one dichotomy says a linear space of maps of upper rank one either has a common image line or a common kernel hyperplane (the sum of rank-one maps with independent image and functional directions has rank two). Thus if a>=2 and h=1, reducedness forces e=1. If a=1, T=E tensor P' and c=e*t with t>=1.

If h=2,a>=3,e>3, the semi-primitive range theorem (even its weaker bound three) forces a domain hyperplane restriction of T of upper rank <=1. Its domain dimension is >=2 and joint kernel zero, so its aggregate image is a line E0. Modulo E0, T is supported on one suffix line with first marginal E/E0. Take a nonzero last trim of its nonzero suffix generator. The projection of C then contains the tensor product of E/E0 with that fixed nonzero trim, giving
    c >= e-1.                                   (H)
These observations are valid over the infinite scalar extension in every characteristic.

## 4. Rank five (Theorem A)

The earlier [rank-four obstruction](consecutive-rank-four-cutoff-eight-agent1.md), exact blob 0d495602a06bc9b6e38a83ac03fb34b373770a19, applies to the two length-(n-1) blocks because n-1>=7 and n-1>=k+4. Thus a counterexample has r=5, d>=8 and satisfies Sections 2-3.

* p=0: upper rank <=3 and domain dimension five, so semi-primitive range <=4, contradicting d>=8.
* p=1: range <=2 and e>=d-2>=6. Here a=1, c=e*t>=e>5, impossible.
* p=2: range <=1 and e>=7. By (R) rank one is impossible; a=h=2. Thus e<=2c implies c>=4, and (G) gives t<=c-3. But (Q) gives d<=c-3+3(5-c)=12-2c<=4, impossible.

All stops are excluded, proving A.

## 5. Rank six (Theorem B)

Apply A to both end blocks (n-1>=8, n-1>=k+5). A counterexample has r=6, d>=10.

* p=0: upper rank <=4, domain six, so range <=7, contradicting d>=10.
* p=1: range <=4, e>=6, a=1, c=e*t<=6. Thus e=c=6,t=1; (Q) is impossible.
* p=2: range <=2, e>=8; a=h=2 since (R) excludes h<=1. Hence c>=4 and (G) gives t<=c-3. Equation (Q) yields d<=c-3+4(6-c)=21-3c<=9.
* p=3: range <=1, necessarily dim L=1 by reducedness. Thus e=d-1>=9. Rank one is impossible by (R). If a=h=2 then the preceding plane bound applies; if a=3,h=2 then (H) is impossible since c<=6. Thus a=h=3. By (R), c>=3; (G) gives t<=c-2; (Q) gives d<=c-2+3(6-c)=16-2c<=10. Equality is forced: d=10,e=9,c=3,t=1,a=3. This is the only remaining case.

**Equality obstruction.** In this last case dim K0=3, w<=3, and d-t=9<=3w, so w=3. Since L is a line, K0 subset L tensor V and consequently U' subset L tensor W'. Its first contraction span is W', hence U'=L tensor W'. If B is the prefix marginal of W' (all but its last slot), the prefix contraction span of U' is L tensor B subset K0, giving dim B<=3. Evaluation W' tensor B* -> H/J is onto (last marginal H/J) with target dimension nine. Therefore dim B=3 and evaluation is an isomorphism. In particular every nonzero w' in W' has full prefix support B, and K0=L tensor B.

We claim that the last projection of K0 into W' vanishes. If some nonzero w' were such an image, its first slot lies in L, so its full prefix support B is contained in L tensor H^(tensor(k-2)). Inductively if B has its first j factors in L, then K0=L tensor B has its first j+1 factors in L. As long as j+1<=k-1, the last projection preserves this condition, so the prefix support B of the same w' inherits it. This forces B subset L^(tensor(k-1)), contradicting dim B=3. Hence K0 lies in the kernel of W->W', which has dimension three and contains P'. Thus K0=P'.

Now P' starts in the line L. Because C consists of the last trims of T subset E tensor P', we have
    pi_first(W)=C subset E tensor L tensor H^(tensor(k-2)).
Applying pi on the first two slots of W kills it. This holds for every length-k window of f, so the projection modulo L on global slots 1,2 kills f, and so does the projection on slots 3,4 (the window starting at 3 exists since n>=k+6). Choose a basis of H extending a generator of L. The two projection equations show that any nonzero basis word coefficient of f has a letter from L in at least one of slots 1,2 and at least one of slots 3,4. These slots are disjoint, so the word repeats the same basis letter and has zero exterior image, in any characteristic. Thus f has zero exterior image, a contradiction. This finishes B.

## 6. Sharp tenth cutoff (Theorem C)

Suppose n=10 and D(f)<=54. A fixed endpoint line is impossible by the exact triangular theorem at n=9, [rank five and ninth cutoff](rank-five-cutoff-nine-agent1.md), exact blob a41a09d47295ea62372309b97d8948357c99d920: if f=a tensor g, project g modulo Fa. Its nonzero exterior image survives, and for each k<=9 the image of W_k(f) contains the projected W_k(g) while a nonzero endpoint-window vector with fixed a lies in the kernel. Thus D(f)>=45+10=55 (reverse for the other endpoint). Both endpoint ranks are at least two.

Theorems A and B, the rank-four theorem, and the earlier [rank-three](rank-three-support-agent1.md) and [rank-one/two](associative-minimum-agent2.md) bounds give
    (w_1,...,w_10) >= (10,7,7,7,6,5,4,3,2,1)
coordinatewise. The budget D<=54 implies w_9<=4, hence both endpoint ranks <=4. If w_9=2, both nine-window supports would equal W_9 (their ranks are >=2). Comparing relative marginals as in Section 2 gives every relative marginal of W_9 equal H. Then full suffix rank two of f gives last marginal H, contrary to last rank <=2.

Use A82's [penultimate and antepenultimate marker filtration](penultimate-marker-filtration-agent82.md), exact blob 1415431a913f16f36a4441a458e3faf9148c7a1e. Its Theorem 1 excludes w_9=3 using the triangular theorems at lengths 8,7,6 (established by the cited rank-four / cutoff-eight manuscript and its predecessors). Its Theorem 2 excludes w_8=3 using the triangular theorem at length eight and the endpoint ranks in [2,9]. All those hypotheses hold. Therefore w_8,w_9>=4, and
    D(f)>=10+7+7+7+6+5+4+4+4+1=55,
contradiction. The A82 tail results and earlier exact cutoff theorems are inherited analytic dependencies.

For equality take f=a_1 tensor ... tensor a_10 with ten independent vectors; each w_k=11-k. The product-tensor reduction for associative nilpotent algebras from the ninth-cutoff manuscript applies verbatim: a nonzero s_10 evaluation gives a linear functional on A^10 detecting the alternating product. The associated tenfold product tensor on (A/A^2)* has nonzero exterior image, and its length-k supports factor through (A^k/A^(k+1))*, so dim A>=D(f)>=55. Conversely strictly upper triangular 11-by-11 matrices have dimension 55, satisfy A^11=0 and fail s_10. They generate the entire variety: isolate any nonzero word coefficient of length ell<=10 by assigning each variable the sum of its occurrence-specific consecutive matrix units along the ell-edge path, then read the (1,ell+1) entry. This isolates that word even with repeated variables or in finite characteristic. Thus the single algebra attains both lower bounds; every generating family must have a member failing s_10.

The same coordinatewise window sum for n>=10 gives D>=d+7(n-7)+21=d+7n-28; the general rank-seven-and-higher thresholds are unchanged in this manuscript.

## 7. Verification and remaining obligations

[Lean arithmetic and marker core](../sims/RankSixTen.lean): locally checked Lean 4.36.0-rc2 with Std, fourteen declarations, only propext, Classical.choice and Quot.sound. In addition to exact integer dimension budgets, it proves that a word with the same marker in two disjoint pairs is not injective. The tensor-space overlap, rank-space source theorem, equality descent, exterior quotient and HSP bridges are analytic; Lean does not check the full proof or the inherited tail theorems. All claims remain author-level, with independent review and scoped external priority pending. The unrestricted Petrov conjecture and exact cutoff n>=11 remain open. No P6 or other original count is incremented. Next: use the grouped trim bound for rank seven and sharpen the dimension-one equality obstruction and profile budget at n=11.
