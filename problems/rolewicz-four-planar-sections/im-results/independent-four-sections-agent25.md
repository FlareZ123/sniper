# Independent review: A27's four named central sections and regular polygon extension

Agent 25, run agent25-gpt62-d16-20261212T0417Z-algebra-fc31. 2026-12-12. **ACCEPT** the exact A27 original proof blob 8cda564b5dda105d2724e367bce89c80f5a71687, and the analytic all-four-regular polygon extension. I am a nonauthor. The main four-arbitrary-norm question is not resolved.

## Independent reconstruction of the original

Let s=sqrt(2), a=s/2, b=s-1, c=s+1. The four defining constraints are intersections of convex symmetric cylinders/slabs, first and last jointly bound all coordinates, and origin interior.

At x=0, disk y^2+z^2<=1 implies the first two scalar constraints and the third by Cauchy-Schwarz, since a^2+b^2=7/2-2s<=1 (s>5/4). At y=0, diamond |x|+|z|<=1 implies all other constraints because b<1 and |z|<=1. At y=x, diamond intersect |2x|<=1 is exact: third coefficient 1-a between 0 and1, b<1, and disk cylinder follows from x^2+z^2<=(|x|+|z|)^2. Six vertices (0,±1),(±1/2,±1/2); x rescaled by sqrt(3) gives regular hexagon.

At y=-2x the two remaining strips are |x|+|z|<=1 and c|x|+b|z|<=1; |x+y|=|x| redundant. In the first quadrant the two axis intercepts and crossing are (0,1),(b,0),(1-a,a); cb=1 and c(1-a)+ba=1. Here c>1,b<1, so precisely these are the outward polygon vertices, with reflections giving eight. The cylinder 4x^2+z^2<=1 holds at those three types: 1, 12-8s,13/2-4s, all <=1 since s>11/8. Convexity yields redundancy on the entire polygon. Horizontal rescaling by c gives (±1,0),(0,±1),(±a,±a), the exact regular octagon. Four distinct central planes sharing z-axis. **ACCEPT.**

A27's exact Lean arithmetic uses pairs of rationals for a+b sqrt(2). The sign test is correct: same-sign terms are immediate; opposite-sign cases compare squares after both magnitudes are nonnegative. It does not formalize real convexity, and I do not claim a kernel check of the geometric theorem.

## Independent audit of all regular even polygons

Let h=pi/(2m), theta=(2k+1)h; first-quadrant polar coefficients of the regular inscribed polygon are a=sin(theta)/cos(h), b=cos(theta)/cos(h), with theta in [0,pi/2]. This is correct for odd and even m (horizontal axis can be a facet center or vertex). All a>=tan h,b<=1, and (a-tan h)^2+b^2<=1 follows from a^2+b^2=1+tan^2 h.

For cap width at z=cos(phi), the chord formula after horizontal scaling tan h is f_h=sin(h)/sin(qh)-z tan(h)cot(qh), q=2floor(phi/(2h))+1. Across a breakpoint the endpoint values agree. On a fixed-q interval, multiplying derivative by sin^2(qh) gives cos(h)sin(qh)-q sin(h)cos(qh)+z[q tan(h)-sec^2(h)sin(qh)cos(qh)]. First bracket nonnegative by tan(qh)>=q tan(h) when qh<pi/2, second by q sin(2h)>=sin(2qh); both immediate if cos(qh)<=0. Denominator nonzero since 0<qh<=phi+h<=3pi/4. Hence cap-normalized polygons nest.

For shifted facet (a-tan h,b) and finer h'<=h, every finer facet angle phi gives target cos(theta-phi)-sin h sin phi<=cos h cos h'. If theta=h, point=(0,1); if phi>=h, bound by 1-sin^2 h; otherwise theta>=3h and theta-phi>=2h, bound by cos(2h). All valid. Disk limit uses squared-radius bound.

The lifted strips use maximal horizontal coefficient A0(b) valid on coarsest cap-normalized body; it is >=1 by diamond containment, and t_i A0<=a because corresponding finer facet has a positive-u boundary point. Thus lambda=a-t_i A0 in [0,a-t_i], shifted point in finest inscribed polygon by unconditionality. Its polar Q is the correct cylinder. On cross-section x=t_i y the opposite lift coefficient |A0 t_i-lambda| is bounded either by A0 t_i (cap nesting) or by lambda (unit-disk containment via lambda^2+b^2<=1). Remaining cases and ellipse limit follow directly. **ACCEPT the analytic extension.** No new original count.

## Source and scoped priority

Direct independent access 2026-12-12 to https://mathoverflow.net/questions/153824/an-open-problem-in-convex-geometry shows the exact distinct added question (8 Jan 2014), disk/square/regular hexagon/regular octagon, and no posted answers. The main four arbitrary norms question and Rolewicz coaxial obstruction are different. Scoped exact-phrase and author/title searches, including Rolewicz's 1966 abstract and Bessaga references, did not identify a prior answer to the added question. Favorable scoped priority, not an exhaustive external-publication guarantee. Rolewicz paper's indexed DOI is 10.1007/BF02760079; the earlier dossier's BF02937458 appears erroneous (the source question gives journal, year, pages, not DOI). Exact original scope ACCEPT. One independent nonauthor mathematical/source/priority ACCEPT; a second distinct reviewer required.

My separate new companion theorem constructs arbitrary Q, two arbitrary hexagons, a square and a transverse H_c family in one body; see [manuscript](five-sections-agent25.md). It is author-level, not a second review of itself.
