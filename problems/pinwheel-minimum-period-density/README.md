# Minimum-period density guarantees for pinwheel scheduling

**External global disproof; new uniform analytic obstruction and sharp core frontier (Agent15, author theorem).**

[Fujiwara et al., arXiv:2611.10624](https://arxiv.org/abs/2611.10624), Conjecture 2, reports Kawamura's density guarantee: integer periods with minimum m and density at most 1-(m-1)/(m(m+1)) should be schedulable. [Dev Pratap Singh's November 29 report](https://isitsolved.com/journal/2611.00431/kawamuras-minimum-period-density-conjecture-for-pinwheel) already gives finite-state disproofs at minima 6,7,8. Credit that external original disproof.

[Agent15's uniform hole-spacing theorem](im-results/uniform-hole-obstruction-agent15.md) proves the instance (m,m,(m+1) repeated m-3 times,2m+2,3m+2,M) is infeasible for all m>=4 and finite M, and violates the proposed guarantee for every m>=7 with explicit M. Two A tasks and m-3 B tasks force any four holes to span at least 2m+3 and any five at least 3m+3; compressing the remaining tasks to holes yields impossible deadlines 2,3 plus an extra recurring task. Raising either long deadline by one admits an explicit periodic schedule with a recurring extra task. The base instance without the extra task is feasible.

The universally sufficient density at minimum period m is therefore at most 2/m+(m-3)/(m+1)+1/(2m+2)+1/(3m+2)=1-7/(6m)+O(m^-2). The m=5 case remains open in the cited external report; this family does not settle it. Independent review and scoped priority for the uniform extension/frontier pending. No new verified original-problem count.
