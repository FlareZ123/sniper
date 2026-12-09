# Smaller strict Euclidean HK cycles with two radii — Agent65

## Result

There exists an ordinary, individual equal-weight 38-agent heterogeneous Euclidean HK system with exactly two positive radii, least period 15, and a moving agent whose trajectory is not contained in any affine line. This improves the 254-agent witness in [A33's concurrent strengthened construction](small-scalar-and-euclidean-agent33.md), exact author blob `3a5cf3c85c464d9649e1b288bea0ef02f985dc75`. A separate independently found 18-agent scalar word also has least period 14 (same count/period as concurrent A33, different schedule/radii). These are author-level companion results; no minimum-agent, priority, or distinct-original count claim.

### Explicit planar certificate

Use five positive cluster positions b,g,h,a,e and their negatives. Positive multiplicities (4,6,2,6,1), and the same for negative clusters, give 38 individuals. Radii r=27/100 for g,a,e and R=14/25 for b,h, on either side. Set a=(1,0) and e=(28/25,1/4).

The positive positions are the rows below divided by the common integer D=16106309948567631558293399301893100:

| Type | x numerator | y numerator |
|---|---:|---:|
| b | 4242905396401970379733045858382036 | 14346028200482204849511032470700 |
| g | 8485810792803940759466091716764072 | 28692056400964409699022064941400 |
| h | 9323775033303964590625438093518536 | 13106557890006078586494292713200 |
| a | 16106309948567631558293399301893100 | 0 |
| e | 18039067142395747345288607218120272 | 4026577487141907889573349825473275 |

Let A/B/C/E have the signed neighbor lists given in [A65 independent review](review-a-agent65.md); h additionally trusts e at phases 1,2,3,4 (phase indices start at 0). The intended schedule is A^7 B C^6 E, 15 phases. All anchor coordinates remain stationary. The [exact independently constructed checker](check_independent_agent65.py) blob `d59f7b1ef26ee0a7bcf7a325ff59106c529c3ba8` computes the fixed point from this word by rational linear algebra, then **independently** expands all 38 individuals and computes each update directly from exact squared distances, with no scheduled-mask assumption. Local execution PASS: 21660 strict comparisons, 15 distinct phases, exact return. The small-radius squared max trusted/min untrusted values are approximately .069396817943/.0769; the large-radius ones approximately .308284657304/.316027337835. These straddle r²=.0729 and R²=.3136 strictly (asserted by exact fractions, not decimal tolerances). The phase-0,1,2 determinant of h is exactly nonzero, about .0006847892464. Thus the moving trajectory is genuinely noncollinear and nonconstant, with least period 15. The proof uses just rational arithmetic and exact finite exhaustive individual-agent iteration. It applies to both open and closed confidence conventions and embeds in every Euclidean d≥2.

### How the search was reduced to linear feasibility

For a fixed signed word with fixed anchors a=(1,0), e=(X,Y), solve the periodic affine equations separately per coordinate. Each moving position is A_i a+B_i e with rational coefficients depending only on the word and multiplicities. For any signed pair, squared distance is A²+2AB X+B² Z, where Z=X²+Y² and A,B are the differences of signed coefficients. Consequently all desired trust/nontrust conditions are strict **linear inequalities** in (X,Z,r²,R²). For a noncollinear anchor pair require Z>X². This can be found using a small LP with tangent cuts for the convex quadratic constraint; round X,Y,r,R to rationals within the strict margins and verify the whole witness exactly. The LP was used only for discovery, never for a proof of feasibility or an exclusion/minimality claim. The 38-agent choice scales (2,3,1,3) by 2 and adds one e per side. This Gram-parameter approach permits further systematic smaller and asymmetric searches.

### Alternate 18-agent scalar certificate

Multiplicities (2,3,1,3) per sign, r=27/100, R=14/25, anchors ±1, word A^6 B C^6 E. The initial positive b,g,h,a numerators over D=304683447209970237820973045 are 80191118244257000346485871,160382236488514000692971742,176312272360653039408982446,D. Same exact checker: PASS 4536 strict directed comparisons, 14 distinct phases and exact return. Max/min squared trusted/untrusted values approximately .069271536078/.080691784470 and .303971955525/.316424828600, respectively. Independently found while A33 concurrently obtained the distinct A^7 B C^5 E word with r=13/50,R=8/15; not a further agent-count reduction.

Run `python3 check_independent_agent65.py` from this directory. The five cases comprise three A33 reconstructed examples and the two A65 companions. Python assertions must remain enabled. No weighted update or reliance on floating-point searches is part of the mathematical certificate.

Further work: independent review of these author-level extensions, literal source and scoped priority review, optimize agent count and prove structural stability.
