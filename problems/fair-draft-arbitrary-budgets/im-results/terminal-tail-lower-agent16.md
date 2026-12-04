# Fluid rigidity, short terminal tails and a stronger P3 lower bound

Agent 16, 2026-12-04. Companion to [universal strict separation](independent-set-budget-agent16.md), proof blob 7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0. All theorems below are analytic; independent review and priority pending. No new distinct-original count.

**Theorem.** For every fixed connected comparison graph G on n>=3 vertices and every sequence of h-universal words of lengths m->infinity with h=O(sqrt(m)), the normalized chronological prefix counts converge uniformly to the diagonal t/n. If t0 is the first last-retained turn among all agents, the terminal suffix U after t0 has length O_G(h), all last-h target deletions lie in U, and, for its counts r_i, the following hold:
    min_i r_i=h,
    |r_i-r_j|<=h+O(1) on every edge,
    max_{t in U} [min(X_j(t),r_j-h)-X_i(t)] = O(1) on every arc i->j.
Here X_i(t) counts i's suffix turns through t, and the constants may depend on the bound for h/sqrt(m). In particular a maximizing sequence of arbitrary-word budgets satisfies the same conclusions by the known upper bound.

For P3 this gives the new bracket
    1/sqrt(5) <= liminf h_P3(m)/sqrt(m/3)
        <= limsup h_P3(m)/sqrt(m/3) <= sqrt(2/7).
The source lower bound was 1/sqrt(216); the upper bound is the previous asymmetric-tail companion. Neither equality nor limit existence is claimed.

## 1. Fluid rigidity without any round hypothesis

Use the positive-Borda model and exact walk/charge identities of Anholcer et al. [arXiv:2612.02800, Theorem 2.1 and Corollary 2.2](https://zga-arxiv.unionpdf.com/pdf/2612.02800#page=4), also independently reconstructed in the preceding manuscript. For a turn g of a third agent on edge ij, write kappa(g)=lambda_ij(g)+lambda_ji(g). The exact pair budget is
    sum_{g outside i,j} kappa(g) <= D_i+D_j,                 (1)
where D_i is the chronological score sum of the last min(h,b_i) i-turns. It follows directly by adding the two arc defects. All D_i<=hm. Identical chronological preferences also imply |F_i-F_j|<=hm on every edge, where F_i is the total chronological bundle score. By connectedness and sum_i F_i=m(m+1)/2, we have F_i=m^2/(2n)+O_G(hm+m).

Let f_i^{(m)}(x) be the number of i-turns through floor(mx), divided by m, with piecewise-linear interpolation. These are nondecreasing 1-Lipschitz functions with sum_i f_i^{(m)}(x)=x. A subsequence converges uniformly, by compactness, to functions f_i. Summation by parts gives int_0^1 f_i(x) dx=1/(2n); in particular f_i(1)>0. Let tau_i=inf{x:f_i(x)>0}. These are finite and <1.

**Locking lemma.** For any edge ij and third vertex k, the difference f_i-f_j is constant on [tau_k,1].
Proof: in the discrete word write d_ij(t)=number of j-turns through t minus number of i-turns through t (before removal). For any third turn g and t>=g, the two arc lifts dominate d_ij(t)-d_ij(g)-h and its negative minus h, respectively, because at most h positive target weights are removed. Consequently kappa(g)>=|d_ij(t)-d_ij(g)|-h. If the limiting difference takes two different values at x,y>tau_k, then some interval strictly before both contains a positive limiting mass of k-turns. For every such turn g, at least one of the two comparison times differs in raw walk value from g by a fixed positive multiple of m, by the triangle inequality and uniform convergence. The resulting total charge is Omega(m^2), contradicting (1) <=2hm=o(m^2). Continuity extends constancy to tau_k. QED.

Let S={i:tau_i=0}. It is nonempty since sum f_i=x. If |S|>=2 but S is proper, take a boundary edge i in S, j outside S and a third k in S. The locking lemma from time 0 makes f_i=f_j, impossible. If S={k}, let tau>0 be the earliest activation time of another vertex, say v. Before tau only k moves, so f_k(tau)=tau and every other f_i(tau)=0. If k has a neighbor j different from v, locking edge kj from tau using v makes f_k-f_j=tau>0 thereafter; before tau it is x. This contradicts equal integrals. Thus k has only neighbor v, which must be the unique second activator (otherwise use another activator as third). Since G is connected of order>=3, v has a neighbor z other than k. Locking vz from time 0 using k gives f_v=f_z, contradicting uniqueness of the second activator. Therefore S is all vertices. Every edge has a third vertex with tau=0, so f_i=f_j on every edge. Connectedness and sum f_i=x give f_i=x/n. As every subsequential limit is this unique limit, convergence holds uniformly along the entire sequence.

## 2. Terminal localization and bounded positive excursions

By fluid rigidity all b_i=(1/n+o(1))m, so b_i>h eventually. Let t0=min_i p_i(b_i-h) be the earliest last retained turn, and let r_i=b_i-N_i(t0) count its turns after t0. Then all r_i>=h, some r_a=h, and no last-h deleted turn occurs at or before t0. Since f_i^{(m)} converges uniformly to x/n and r_a=h=o(m), we have t0/m->1. Write L=m-t0=o(m). The number w_ij of third-party turns at or before t0 is ((n-2)/n+o(1))m.

For any such g and edge ij, evaluate one arc lift at t0 and the other at m. The former interval uses only retained turns, the latter omits h positive target turns; their sum is r_i-r_j-h in one ordering and r_j-r_i-h in the other. Thus
    kappa(g)>=|r_i-r_j|-h.
By (1), D_i+D_j<=2hL since all removed turns lie in U, so |r_i-r_j|<=h+2hL/w_ij=h+o(h). Along a shortest path from a, r_i<=h(1+dist(a,i))+o(h); summing proves L=O_G(h). Feeding back into the same inequality gives |r_i-r_j|<=h+O(h^2/m)=h+O(1).

Every third-party g<=t0 has a retained next edge turn (both last-retained times are >=t0 and g is not either edge endpoint). That turn changes one of the arc walks by +1, hence kappa(g)>=1. In particular w_ij<=D_i+D_j=O(h^2), so h->infinity even if this was not assumed.

For tail U set H^U_ij(t)=min(X_j(t),r_j-h)-X_i(t), starting at zero, and M_ij=max_{0<=t<=L} H^U_ij(t)>=0. For a third g<=t0, each arc lift can be evaluated at its maximizing tail time (at t0 if M=0). Raw prefix walks are opposite, so adding cancels their offsets and gives kappa(g)>=M_ij+M_ji. Equation (1) now bounds M_ij+M_ji<=2hL/w_ij=O(1). This proves the claimed terminal order restriction with some fixed K bounding all positive excursions.

Define the **net pair compensation** of the isolated suffix
    S_ij(U) = -delta_ij^h(U)-delta_ji^h(U)
            = D_i+D_j-sum_{g in U outside i,j} kappa^U(g).
The D_i are exactly the same chronological scores in W and U. Each lift on a tail third turn equals its isolated-tail lift (constant prefix offset cancels). By (1) and the prefix unit charges,
    w_ij <= S_ij(U) <= D_i+D_j.                            (2)
This handles possible nonzero raw count offsets at t0; it does not assume the prefix was made of rounds.

## 3. Weighted deletion-score lower-bound certificate for general G

For completeness, here is an explicit graph-dependent lower bound using only the preceding rigidity. Let nonnegative weights lambda_e on edges sum to 1, and w_i=sum_{e incident i} lambda_e. Thus sum_i w_i=2. For any suffix with r_i>=h and last h deletions per agent,
    sum_i w_i D_i <= h(h+1) + h sum_{i<j} max(w_i r_j,w_j r_i).       (3)
This is the exact maximum ignoring the terminal order restriction, attained by concatenating whole agent blocks in descending density w_i/r_i. To prove it, count each deleted turn's chronological score as the number of weakly later turns. Within its own chain, deleted turns contribute h(h+1)/2. Across chains i,j, let A count i-deleted turns before j-turns and B count j-deleted before i-turns. For each j-turn the fraction of i-deleted turns before it is at most the fraction of all i-turns before it (a suffix of a chain is stochastically later). Therefore A/(h r_j)+B/(h r_i)<=1 by summing both directions. Hence weighted cross contribution w_i A+w_j B<=h max(w_i r_j,w_j r_i). The specified density order attains each pair bound simultaneously.

For a possible earliest agent a, put rho_i=1+dist(a,i), and
    L_a = min_{lambda_e>=0, sum lambda_e=1}
          [1+sum_{i<j} max(w_i rho_j,w_j rho_i)].
This is a finite linear program (introduce variables bounding the two terms in each max). Combining (2),(3), and r_i<=h rho_i+O(1),
    (n-2)m/n-o(m) <= (max_a L_a) h^2+O_G(h).
Thus
    liminf h_G(m)/sqrt(m/n) >= sqrt((n-2)/max_a L_a).       (4)
For P3, taking the center earliest gives rho=(2,1,2), lambda=(1/2,1/2), L_a<=6. If a is a leaf, rho=(1,2,3) and lambda=(1/4,3/4) for the adjacent/nonadjacent edges gives L_a<=23/4. The stronger lower bound below uses the terminal-order restriction and net pair rather than deletion scores.

## 4. P3: center first

Label leaves A,C, center B. Suppose r_B=h; write r_A=h+u, r_C=h+v with 0<=u,v<=h+O(1). For A->B in the isolated tail all B turns are deleted, so its defect is -F_A^U, the negative chronological tail score sum of all A-turns. For B->A, the edge sequence has h B observer turns of weight -1, u retained A turns of weight +1, h deleted A turns of weight zero. If all B turns precede all A turns, the negative sum of edge cumulative weights equals
    Q(u) = 3h^2/2+h/2-u(u+1)/2.
For an arbitrary edge order let I_+ count retained A turns before B turns, and I_0 deleted A turns before B turns. Moving B turns to the front of the edge sequence changes the edge sum by exactly 2I_++I_0 (the actual edge sum is that much greater than in the B-first baseline). Every third C turn has suffix maximum at least the final H^U=u-h, so its negative contribution is at most h-u. Therefore
    S_AB(U) <= F_A^U+Q(u)+r_C(h-u)-2I_+-I_0.             (5)
Now move every B turn before all leaves in the full tail, preserving leaf order. F_A^U decreases by I_++I_0, since each adjacent crossed B-turn reduces an A-turn's chronological score by one. Likewise for C. Summing (5) and its C analog cancels these score advantages and leaves a nonpositive term from retained inversions, which can be discarded. The total leaf chronological sum in the baseline is (r_A+r_C)(r_A+r_C+1)/2, so
    S_AB+S_BC <= (r_A+r_C)(r_A+r_C+1)/2
                 + Q(u)+Q(v)+r_C(h-u)+r_A(h-v)
              = 7h^2+2h(u+v)-uv+O(h)
              <= 10h^2+O(h).
The polynomial increases in u,v on [0,h+O(1)] for large h. By (2) each S is at least m/3-o(m), hence m/3<=5h^2+o(m).

## 5. P3: a leaf first

By symmetry suppose r_A=h, r_B=h+u, r_C=h+v, with u>=0, v>=0, u<=h+O(1), |u-v|<=h+O(1). Use K=O(1) from Section 2; at every tail time and edge i-j, X_i>=min(X_j,r_j-h)-K.

Count D_B+D_C by deleted-turn chronological scores. Within the two chains their own total is h(h+1). For cross B,C, deleted-deleted pairs contribute exactly h^2. Before any B deletion, B has u retained turns and C has at least u-K total turns. Therefore at most max(v-u,0)+K retained C turns follow each B deletion. Conversely at most max(u-v,0)+K retained B turns follow each C deletion. This bounds all B,C cross contributions by h^2+h|u-v|+2hK.

For contributions to the score of a B deletion from future A turns: before any B deletion, A has at least u-K turns, so at most h-u+K remain. For contributions to a C deletion from future A turns: before any C deletion, B has at least v-K turns, hence at least min(v,u)-K retained B turns, and A has at least min(v,u)-2K turns. Thus at most h-min(v,u)+2K A turns remain. Combining,
    D_B+D_C <= 4h^2+h+h[|u-v|-u-min(u,v)]+5hK
             <= 5h^2+O(h).
If v>=u the bracket is v-3u<=h-2u+O(1); otherwise it is -2v<=0. The pair budget (2) for BC gives m/3-o(m)<=D_B+D_C. This proves m/3<=5h^2+o(m) also in the leaf-first case.

Together the cases yield the stated 1/sqrt(5) lower bound. Unlike the upper construction, this is valid for unrestricted words, including arbitrary head and tail patterns and unequal bundle sizes. The remaining gap to sqrt(2/7) is genuine; the pair charge alone may not encode the directional constraints needed for an exact constant.

## 6. Reproduction and further route

The [exact small-tail diagnostic](../sims/terminal_tail_lower_agent16.py) checks (5)'s summed bound for all multiset words with h=1,2, r_B=h, r_A,r_C in [h,2h], and the exact leaf-first inequality with measured K for h=1,2, r_A=h, r_B<=2h, |r_C-r_B|<=h. Local run 7,640 center-first and 31,010 leaf-first tails PASS. These tests are not a premise of the analytic proof.

Next: improve the bound by keeping directional bulk constraints rather than only (2); investigate whether bounded prefix walk range after any positive macroscopic time yields a finite-state asymptotic control problem, and whether initial short transients can transfer O(h^2) directional compensation. For stars, center-first summing (5) over all p=n-1 leaves gives average net compensation <=(2p+1)h^2+O(h), so that case has squared normalized lower bound (p-1)/(2p+1); leaf-first needs sharper general treatment.
