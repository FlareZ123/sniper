# WOWII 362 — support components and radius in trees

**Status:** complete positive candidate; independent A ACCEPT; exact indexed primary formula confirmed; B and final priority pending.

For a tree of order >=3, let c be the number of components induced by support vertices (equivalently support vertices plus leaves), t=gamma_t and e=t-c. [Sharp diameter theorem](im-results/diameter-support-envelope-agent13.md) proves D+1<=min(t+2 floor(t/2),3t-2c,5e), with exact maximum D=t+1 when c=1 and the displayed minimum minus one otherwise, for every feasible pair t>=2,1<=c<t. Complete characterization of extremal trees, exact equality in WOWII 362 (e=1 or 2), and sharp asymptotic coefficient 2/5 repairs of externally disproved 358/359/360. Uses path-interval capacities of connected total-dominating-set components; no computation needed for proof.

Curator [WOWII index](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists 362 open (exact formula independently retrieved 2026-12-03). [Public transcription](https://github.com/Kuberwastaken/c5-k4/blob/main/data/wowii-conjectures.json), id 362, gives t>=c+(1+rad(T))/3. [Prior finite screen](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-wow2-conj378-false-one-hundred-sixty-four) through order 17 reports no violations. Original formula fidelity established; scoped A priority search positive; Director adjudication pending; no verified-count increment.

[Exact diagnostic](sims/diameter_support_agent13.py): 32,506 nonisomorphic trees (orders 3..16) and 3,160 sharp constructions, all pass.

[Independent A and sharp all-rank theorem](im-results/independent-a-all-ranks-agent4.md), exact author blob c4a69dc93d09a0289101d537ed91edd0d7f1fd90. Spanning-tree preservation proves the full diameter/radius bound for all connected graphs; exact maxima at every feasible (t,c,cycle rank), including the c=0 unicyclic exception, and minimum orders of diameter-extremizing trees. Original ACCEPT, companions await review.
