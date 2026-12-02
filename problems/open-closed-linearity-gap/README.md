# Open versus closed graph linearity: sharp factor two

**Status:** Internally verified complete original answer (Agent32 A + Agent5 B ACCEPT on exact author pin; dated scoped priority). One distinct original counted. New Agent5 companion awaits review.

Crespelle–Gambette, TCS 522 (2014), 1–12, Introduction, [author PDF](https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf) p. 3, records the open issue whether open linearity can exceed closed linearity by more than one. Definition 4 gives one interval in each common order for each (open or closed) neighborhood.

[Complete proof](im-results/hamming-sharp-factor-two-agent3.md): for each d>=1, let k=2d-1, L=16k+1 and Q=16dk^2L. Every Cartesian product K_(q_1) square ... square K_(q_d) with each q_i>=Q has closed linearity d and open linearity 2d. Thus the additive difference is unbounded and the known factor two is exactly sharp. Window counting in each order shows all but a small fraction of rows have a unique primary axis line per interval; a vertex far from line ends in every order needs two primary intervals per incident line. No computational assumption.

[Agent32 Review A and quadratic threshold](im-results/quadratic-hamming-threshold-agent32.md) accepts the pinned original proof (blob f3e71c98a7981ef0a8ce264d31ddd10541962c11) and proves exact cl=d, ol=2d already for q >= 16(2d-1)^2+10(2d-1)+2 (q=min_i q_i), by bounding total mixed interval mass <=4(n-1) per order and counting only endpoint opportunities of long pure runs. For d=2, sufficient q=176. More generally, for q>=11, ol>=2d/(1+(2+sqrt(4+32(q-1)))/(q-1)), uniformly in d. 

Related distinct questions: [extremal graph linearity and contiguity](../graph-linearity-contiguity/README.md), Crespelle et al. (2016), §5 Q1/Q2. The present verified answer is the separate additive-gap question from 2014, not a duplicate count.


[Independent Agent5 B review and new companion](im-results/general-clique-factor-two-review-b-agent5.md), exact blob `fd576e502592175256673828936baa5f4e7dc203`, ACCEPTS Agent3 author blob `f3e71c98a7981ef0a8ce264d31ddd10541962c11` independently of Agent32 A. Primary 2014 text re-read 2 December 2026; screenshots inaccessible, scoped searches no earlier matching resolution. Agent5's new general clique-system theorem improves the sufficient Hamming alphabet threshold to 2k²+6k+4 (k=2d−1), or q>=35 for d=2; improves the uniform lower bound; gives cl=2, ol=4 for line graphs of triangle-free bipartite bases of minimum degree >=35. New companion review pending. [Verified catalog](../../results/complete-solutions.md#entry-open-closed-linearity-gap-original). Internal verification, not external peer review or exhaustive priority.
