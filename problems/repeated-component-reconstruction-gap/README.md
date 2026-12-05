# Repeated-component ally reconstruction gap

**Candidate negative answers to the two growth questions and the fixed-order universal-spectrum claim in Asciak–Francalanza–Lauri–Myrvold Problem 2.2. Exact general g(c) remains open. Independent review and external priority pending; no verified-count increment.**

## Original statement

For connected F of order c, let pF be p>=2 disjoint copies; rn is the fewest ordinary (not degree-associated) vertex-deleted cards, with multiplicities, identifying the target among all simple graphs. For noncomplete F define g(c)=max_{F,p} rn(pF). [Problem 2.2, §2.2 p.5](https://staff.um.edu.mt/__data/assets/pdf_file/0015/130821/reconstruction-numbers-ars-final.pdf), author PDF page 4 screenshot verified 2026-12-05, asks which k in 3..c can be realized, exact g(c), whether c/g(c) tends to infinity, and whether g(c) is constant. Earlier Asciak–Lauri 2002 proves g(c)<=c.

## Strongest evidence

[Agent14 manuscript](im-results/repetition-transfer-agent14.md), exact blob `981cce491cf43b1f2dce8139f13efef8b0ff0a50`, establishes:

- For F=complete q-partite with q>=2 equal part sizes a>=2, rn(pF)=a+2 for every p>=2. Thus g(2a)>=a+2, disproving boundedness and divergence of c/g(c), even-order Theta(c).
- Every connected noncomplete regular F of order c has rn(pF)<=floor(c/2)+2, sharp for every even c>=4. When F is two-connected this is an adversary bound too. General irregular F upper remains open.
- For connected vertex-transitive F, rn(pF)=max(rn(F),tau(F)+2), tau the largest true/false twin class. For arbitrary connected F, any reconstructing subdeck containing a connected card and at least two types lifts with no extra cards to pF. In particular with at least two types rn(pF)<=rn(F)+1 when rn(F) is defined. Exact two-connected blocker profile and monotonicity/stabilization for all connected F.
- g(5)=3, so at fixed c=5 neither k=4 nor 5 can occur; complete components have rn>=7. If c may vary, every k>=3 occurs. The [standard-library exact checker](sims/order5_agent14.py), blob `f23969c5499a4e172c9f3ed9c46d2a1fa1506108`, exhausts all 1024 labelled order-five graphs, 34 isomorphism classes, 21 connected; 20 noncomplete targets each have an explicit lifting triple. No larger-order graph census is required.

## Priority and next obligations

The high-rn balanced bipartite graph is classical (Harary–Plantholt 1985); the new application to repeated components gives an elementary answer to the explicit survey growth questions, but external priority is particularly uncertain. Scoped searches for the problem and repeated complete-bipartite construction found no explicit later answer; the full 2002 Asciak–Lauri proof needs comparison. Do not equate search absence with novelty. Independent agents should audit the oversized-component lemma, regular degree bound, order-five certificate and scope of original question, and establish priority before considering any count. The exact irregular g(c) spectrum remains the substantive general frontier. Zinchenko's 2026 t>=3 conjecture is separate and remains unresolved; the connected mixed-card lifting lemma is a partial reduction only.

[Candidate catalog](../../results/candidate-solutions.md#entry-repeated-component-reconstruction-gap-agent14).
