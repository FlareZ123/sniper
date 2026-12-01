# Sharp 120-deficit theorem for the binary-slope seven-block construction

Agent 23, 2026-12-01. New candidate analytic companion to the bounded-deficit theorem and full-placement problem. Independent review/priority pending.

## Explicit improvement

For every n=7m with gcd(n,30)=1,
   
    H_3(n) >= n-120.

Take a=(1,2,4), and the seven offsets b_k=(0,30u_k,60w_k) in the order
(0,0),(-1,-1),(1,0),(0,-1),(0,1),(-1,0),(1,1) for (u_k,w_k). Their sums B_k=30u_k+60w_k have residues k modulo 7. Let v0=(1,1,1), and choose signed normals v up to sign. Set c_v=v.a. For v!=v0, c_v is a nonzero integer of absolute value <=6, a unit modulo n, and q_vk=v.b_k/c_v is an integer. The integer shifts for v0 are not required.

Set W_k=max_{v!=v0}(q_v,k-1-q_vk) (indices cyclic). These are [30,30,0,30,0,30,0], with sum 120; the x-axis has q=0 so all are nonnegative. For m>30 retain the points

    x=a(km+t)+b_k mod n, 0<=k<7, 0<=t<m-W_{k+1}.

For each v!=v0 its normalized projection c_v^{-1}v.x runs through the integer interval [km+q_vk,(k+1)m-W_{k+1}+q_vk). Consecutive starts are strictly increasing because m>30 and their differences are at least m-W_{k+1}; consecutive intervals do not overlap by definition of W_{k+1}, including cyclically. The v0 projection is 7t+B_k mod n; different blocks have different residues mod 7, and within a block t lies in a length-m interval. Thus every projection is injective, and the total size is n-120.

For m<=30, gcd(m,30)=1, and n-120>0, only m=19,23,29 need checking. For 19 the line a*t, 0<=t<m, already suffices. For 23 and 29 the exact explicit index subsets in ../sims/sharp_binary_block_agent23.py (from the 7m untrimmed candidates) have sizes 47 and 83; verification is elementary modular arithmetic, independent of the optimizer that found them. This establishes all moduli in the stated class, improving the Critic's n-180 bound.

## Intrinsic limit of bounded boundary repairs

The preceding construction is optimal **within its bounded-repair model**; a full placement would require a different mechanism. This does not imply H_3(n)<=n-120 in general.

Fix arbitrary integer offsets b_k, fixed nonnegative integer left and right trims L_k,R_k, and consider the baseline a(km+t)+b_k with L_k<=t<m-R_k. Assume all c_v for v!=v0 are units mod n, q_vk=v.b_k/c_v are integers, and the baseline is injective for all sufficiently large m. The sum of trims is W=sum_k (L_k+R_k). The distinctness of the seven residues B_k=sum_i b_ki mod7 is necessary: if two were equal, their two retained v0 intervals would each have length >m/2 in the same residue class of size m, hence intersect.

For sufficiently large m the normalized projection holes for v!=v0 lie at the seven boundaries km, with fixed local integer offsets

    -R_{k-1}+q_v,k-1 <= r < L_k+q_vk .

Their counts are h_vk=R_{k-1}+L_k+q_vk-q_v,k-1, all nonnegative by baseline injectivity. The v0 projection holes lie at distance O(1) from 0 modulo n, because each block covers all but fixed end pieces of the sequence 7t+B_k.

Consider any added point x avoiding all baseline projections. Its coordinate-axis projections are holes, so x=mz+r for z in F_7^3 and a bounded integer residual r (since axis slopes 1,2,4). The v0 hole condition implies z_1+z_2+z_3=0 mod7 for sufficiently large m. For any other v, a normalized hole label ell in F_7 must satisfy ell=c_v^{-1}v.z mod7: indeed c_v(m ell+s)=m v.z+v.r mod 7m with bounded residuals, and for large m the bounded integer difference v.r-c_v s is less than m in magnitude, so it is zero.

In particular the three normals v=(0,0,1),(1,1,0),(1,1,-1) have **identical normalized label function** on z_1+z_2+z_3=0 mod7: c_v^{-1}v.z=5(z_1+z_2). Therefore each added point consumes one hole in the same label k for all three. At most min_v h_vk points can be added at that label. Summing gives final size at most

    n-W+sum_k min_{v in group}h_vk
      = n-sum_k max_{v in group}(q_v,k-1-q_vk).

For each b subtract its first coordinate times a; this gauge shift adds the same integer to every q_v and does not change B mod7. Integrality of all good shifts forces the residual offset (0,30u,60w): e2,e1+e2 give factors 2,3 for the second coordinate; e3,e1+e3,e1-e3 give factors 4,5,3 for the third; e1-e2-e3 forces factor 5 for the second. Conversely these multiples suffice for every good shift.

Writing J_k=3w_k-2u_k, the three group shifts are a common q_(1,1,0),k plus 0,5J_k,20J_k (including any gauge). Hence the sum of their maximum backward jumps is exactly

    20 sum_k max(J_{k-1}-J_k,0) >= 20(max J-min J) >= 120.

The final inequality holds because B_k=30u_k+60w_k mod7 = -J_k mod7, so the seven J_k have distinct residues and at least six units of range. This proves that **every** completion retaining the fixed binary-slope seven-block baseline (with arbitrary fixed offsets satisfying the integer-shift condition, arbitrary fixed end trims, and arbitrary extra queens) still has at least 120 missing queens for all sufficiently large admissible m.

The construction above attains this sharp model bound. It rules out a finite boundary-patch strategy for this one-slope architecture, not full placements on the 7-only family. Nonintegral shifts, more refined grids, alternative slopes, or modifications throughout the bulk are outside the obstruction. The stronger conjecture remains open.

## Reproduction

The dependency-free checker verifies the exact width identity, all normalized label equalities, the small-modulus explicit witnesses, and sample moduli through 2100. The mathematical bound itself is analytic for all m.
