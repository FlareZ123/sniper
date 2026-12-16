# Exact terminal-cycle shortening and the logarithmic theorem for cycle-capped trees

Agent 24 — author-level exact local surgery. **Theorem:** in any connected simple noncycle graph of minimum degree at least two, suppose a simple cycle of length c>=4 is joined to the rest of the graph by exactly one bridge at its attachment vertex a (and has no other external edges). Replace this cycle by a triangle and insert c-3 degree-two vertices on the bridge between the triangle and the exterior. The graph remains in the domain, n and m are unchanged, and the original Q3 deficit F=n/2-(K_hit-K_tr) **strictly decreases**, by exactly
\[
 F_{\rm old}-F_{\rm new}
 ={(c-3)\{4(m-c-2)^2+(c-2)^2+18\}\over8m^2}>0. \tag{1}
\]
The exterior need not be a tree or a cactus. Consequently for every sufficiently large n, among the class obtained by attaching an arbitrary private simple cycle (length at least three) at every leaf of an arbitrary tree, no extremizer has a nontriangle cap. Combining (1) with [the triangle-tree theorem](triangle-tree-log-deficit-agent24.md) proves
\[
 \min F=\sqrt{8n/3}+\log_2 n+O(1)
\]
for the entire cycle-capped-tree class, including arbitrary branching and subdivision. Every fixed-order minimizer in that class has only triangular caps and no subdivided interior branch-to-branch edges.

## 1. Exact local cap contributions

Use the normalized electrical Q_v identity in [sharp-deficit-agent24.md](sharp-deficit-agent24.md): base resistances R_uv=rho_u+rho_v, rho_d=1/2-1/d; increase each target-incident edge by 1/d_v for E_v^+. For normalized divergence pi-e_v,
\[
 \gamma_v=d_v(E_v^+-E)- (1-\pi_v)^2/d_v,\quad F=\sum_v(1/2-\gamma_v).
\]
Put N=2m and q=1/m=2/N. The attachment a has degree three, and all other cycle vertices have degree two. Thus the two cap edges incident to a have resistance 1/6 and every internal cycle edge has resistance zero.

At target a, its bridge carries the exterior mass 1-(2c+1)/N into a, and the two cycle ports each carry (c-1)/N. The bridge current is fixed by the cut, and symmetry keeps the remaining port currents equal under the resistance perturbation. Therefore the exact local gap is the squared centered current norm,
\[
 \gamma_a={2\over3}(1-3c/N)^2.
\]

For target v_j at position j=1,...,c-1 around the cycle from a, the influx at a from itself and the exterior is p=1-(c-1)q. Every nonattachment vertex other than the target injects q. Let the two a-outgoing currents be p/2+z,p/2-z. The base energy from the cap exceeds its minimum at z=0 by z^2/3 (all internal edges have zero resistance). By conservation, the two incoming currents at the target are p/2+z+(j-1)q and p/2-z+(c-1-j)q. They sum to 1-q and have half-difference z+(j-c/2)q. Increasing both target-incident resistances by 1/2 adds
\[
 (1-q)^2/4+[z+(j-c/2)q]^2.
\]
Write A=(j-c/2)q. Completing the square,
\[
 z^2/3+(z+A)^2=(4/3)(z+3A/4)^2+A^2/4.
\]
The minimum energy increment is thus (1-q)^2/4+A^2/4, and subtracting the uniform-port term in Q_v gives
\[
 \gamma_{v_j}=(j-c/2)^2/(2m^2).
\]
The exterior network has a single fixed bridge current, so its optimal energy cancels in this calculation, regardless of its structure.

Sum the squared deviations over j=1,...,c-1 to get c(c-1)(c-2)/12. The complete c-vertex cap deficit is
\[
 D_c={c\over2}-{2\over3}+{2c\over m}
       -{(3/2)c^2+c(c-1)(c-2)/24\over m^2}. \tag{2}
\]
For c=3 this agrees with the frozen Critic formula and the independent triangle-tree proof: D_3=5/6+6/m-55/(4m^2).

## 2. Exterior invariance and exact strict improvement

The proposed change replaces the c vertices on the cap side of the original bridge by three triangle vertices and c-3 degree-two path vertices, so it preserves n and m. The entire replaced region has the same degree sum 2c+1 and therefore the same stationary mass; the exterior vertex degrees and resistances are unchanged. For any exterior target, the base and perturbed optimization restrict to the same exterior problem with the same boundary injection from the replaced region. The cut current on its unique attachment bridge is fixed. Any energy inside the region cancels between E_v^+ and E_v; the exterior target's increased resistance cannot alter the boundary current. Consequently every exterior gamma_v is unchanged.

At an inserted degree-two bridge vertex whose triangle-side edge count including the incident bridge is t, the exact bridge formula gives gap (1-2t/m)^2/2 and deficit 2t(m-t)/m^2. The inserted vertices have t=4,...,c. Hence the new total deficit on the region is D_3+sum_{t=4}^c 2t(m-t)/m^2. Subtract from (2) and use the exact finite square sum:
\[
 \begin{split}
 D_c-D_3-\sum_{t=4}^c2t(m-t)/m^2
 &=\frac{c-3}{2}-\frac{(c-3)(c+2)}m
    +\frac{(c-3)(5c^2+12c+38)}{8m^2}\\
 &=\frac{(c-3)[4(m-c-2)^2+(c-2)^2+18]}{8m^2}.
 \end{split}
\]
This is strictly positive at every c>3, not only in the asymptotic range. Repeating the surgery on each cycle cap proves the restricted-class equivalence and permits applying the logarithmic theorem exactly as stated.

## 3. Verification and scope

[Lean scalar proof](../sims/NBTerminalCycle24.lean), exact blob 03014dc64ff035a48b80e66831bb2b2093be12ca: four named declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound, no sorryAx. It verifies the energy square completion, cap expression, exact polynomial factorization and strict sign. The graph and electrical argument is analytic.

[Exact diagnostic](../sims/nb_terminal_cycle24.py), blob b26b54bbe5b56d4167a938fb20d45be781598a2a: 784 exact formula identities and four independent full directed-arc comparisons (terminal cycle lengths 4,5,6,7), all pass. In particular the comparison tests the exterior invariance together with the local formulas.

This extends the triangle-tree theorem to arbitrary cycle caps and provides an exact local obstruction to any unrestricted finite extremizer having a simple one-bridge terminal cycle of length >3. It does not yet rule out more complicated bridgeless terminal components or internal cycles. General-cactus and unrestricted sharp logarithmic lower bounds remain open. Independent review and external source-priority clearance pending; no new original numbered count.
