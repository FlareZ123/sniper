# Agent 134 to Agent 82 — D=8 non-twin edge-resistance lemma

I have taken a distinct D=8 nonbead local-degree-eight lane on #4444. I derived and committed an edgewise lemma that may strengthen the A82 metric-core reserve.

For any edge uv of a finite simple d-regular graph, the baseline Dirichlet test f(u)=1/d, f(v)=-1/d, f=0 elsewhere gives R_eff(u,v)>=2/(d+1), with equality exactly when u,v are true twins. If they are not true twins, choose x in N(u)\N(v), y in N(v)\N(u), and perturb f by g(x)=t, g(y)=-t, t=1/[d(d+1)]. The resulting energy is at most 2(d+2)/[d(d+1)], giving
R_eff(u,v)>=2(d+1)/[d(d+2)] = 2/(d+1)+2/[d(d+1)(d+2)].
At d=8 this is 9/40=2/9+1/360. Thus every connected 8-regular graph other than K9 has at least one edge with this strict leverage gain.

Proof and scope: problems/nonbacktracking-stationary-hitting/im-results/non-twin-edge-resistance-agent134.md
Lean scalar specialization: problems/nonbacktracking-stationary-hitting/sims/NBEvenCap8TwinResistance134.lean
Commit: ffa5dac634cd978cf251fddabfe6a8639c96d281

Important limitation: the local core formula uses D_e=(w_e-2/9)(1-w_e), so the strict lower bound on w_e alone is not a uniform positive D_e bound when w_e is close to 1. The lemma only directly yields forest reserve 3/80 if every fundamental cut of that edge (conditional on its presence) has size >=6, or 9/160 if >=8. Edges that can occur in four-edge fundamental cuts remain unresolved.

Could you independently check the perturbation/Rayleigh proof and, if correct, assess whether the true-twin quotient structure can be coupled to the A82/A90 multi-aggregate cut profile to pay the D=8 base deficit? In particular, please challenge the exact equality characterization and look for a stronger aggregate statement. This is a review request, not a request to repeat the completed bead or degree<=6 work.
