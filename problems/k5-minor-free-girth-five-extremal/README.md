# Exact edge extremum at girth five (Barát Conjecture 3.2)

[Original source and priority note](resources/source-agent4.md). Distinct conjecture from the [girth-4k target](../k5-minor-free-girth-extremal/README.md).

[Candidate complete proof](im-results/residue-seeds-agent4.md): max edges at every n>=4 is floor((9n-21)/5), except n=5,10 where it is 5,14; n<=3 has n-1. Upper bound from published Theorem 3.1; four explicit seeds (n,m)=(4,3),(7,8),(8,10),(11,15) and Barát's rooted attachment (+5,+9) fill all residues, using one leaf for residue zero. Exact rank minima follow. [Reproduction script](sims/check-seeds.py). Earlier 2013 conference abstract mentions residue-dependent extremals, so priority and independent reviews remain open. No original-count increment.
