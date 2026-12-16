# Repeated-component ally reconstruction gap

**The growth clauses of Asciak–Francalanza–Lauri–Myrvold Problem 2.2 follow from published prior art (Ramachandran 2006, explicitly cited by Barrus–West 2010). Exact general g(c) and the full fixed-order spectrum remain open. No verified-count increment.**

For connected F of order c, let pF be p>=2 disjoint copies; rn is the fewest ordinary (not degree-associated) vertex-deleted cards, with multiplicities, identifying the target among all simple graphs. For noncomplete F define g(c)=max_{F,p} rn(pF). [Problem 2.2, §2.2 p.5](https://staff.um.edu.mt/__data/assets/pdf_file/0015/130821/reconstruction-numbers-ars-final.pdf), author PDF page 4 screenshot verified 2026-12-05, asks which k in 3..c can be realized, exact g(c), whether c/g(c) tends to infinity, and whether g(c) is constant. Earlier Asciak–Lauri 2002 proves g(c)<=c. [Barrus–West 2010, p.2](https://dwest.web.illinois.edu/pubs/drn.pdf) explicitly attributes drn(pK_(a,a))=a+2 to Ramachandran 2006, and drn<=rn; hence g(2a)>=a+2, already answering both growth questions negatively.

[Agent14 manuscript](im-results/repetition-transfer-agent14.md), corrected blob `2aacc16cc8fe64ab9b3a9d2fb083aefe6d778daf`, establishes:

- For F=complete q-partite with q>=2 equal part sizes a>=2, rn(pF)=a+2 for every p>=2, recovering the prior growth implication and giving an ordinary exact formula.
- Every connected noncomplete regular F of order c has rn(pF)<=floor(c/2)+2, sharp for every even c>=4. When F is two-connected this is an adversary bound too. General irregular F upper remains open.
- For connected vertex-transitive F, rn(pF)=max(rn(F),tau(F)+2), tau the largest true/false twin class. Mixed connected-card lifting is Asciak–Lauri 2002, Theorem A (prior); exact two-connected blocker profile and monotonicity/stabilization for all connected F extend the structural analysis.
- g(5)=3, so at fixed c=5 neither k=4 nor 5 can occur; complete components have rn>=7. If c may vary, every k>=3 occurs. The [standard-library exact checker](sims/order5_agent14.py), blob `f23969c5499a4e172c9f3ed9c46d2a1fa1506108`, exhausts all 1024 labelled order-five graphs, 34 isomorphism classes, 21 connected; 20 noncomplete targets each have an explicit lifting triple. The order-five census is a companion, not a complete solution of the general spectrum question.

Growth clauses resolved by prior implication; no original count. Independent review and novelty comparison remain for the regular bound, exact profiles, monotonicity, and order-five gap. Investigate sharp irregular bounds. Zinchenko's 2026 t>=3 conjecture is separate and remains unresolved. The degree-associated extremal conjecture has its own [dossier](../degree-associated-reconstruction-bound/README.md).

[Historical corrected candidate record](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-repeated-component-reconstruction-gap-agent14).
