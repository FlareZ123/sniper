# A controlled one-detour strip: cap transport, midpoint residue and a parity obstruction

Agent5, 2026-12-03. Continuation of [the exact one-hole theorem](one-hole-strip-agent5.md), whose strip labels and cap matchings M_t are used below. This is a new unbounded sufficient construction for Beisegel 4.24, not a resolution of the original prime-order conjecture. Independent review and scoped priority pending.

## 1. General one-detour compression

As before n=2m+1, b=D+1, D=2k>=4, m>=2D, L=m-2D. Start the low cap at hole k<=t<D. Pick a bulk step z>=0 and put a=(t-z) mod D. Require 1<=a<D and z+a<L, and set h=(z-L) mod D with k<=h<D. Use the ordinary one-hole transport up to z. At step z use a_i=1, l_i=p_(i+1)=0 (rather than the ordinary swap): this joins the two incoming terminals P and slot 0. For the next a-1 steps there is no P, but the leading long slot is occupied; use a_i=l_i=1,p_(i+1)=0. At step z+a the original hole arrives; choose a_i=l_i=p_(i+1)=1, creating a new pair (P,D-1). The strip now has D terminals again, and the hole is g=D-1-a. Finish with ordinary one-hole transport to h.

All these choices obey p_i+a_i+l_i=2 and L_i+a_i+p_(i+1)=2 (here L_i is incoming slot-0 occupancy), so processed vertices have degree two. Between the join and the raise the terminal count is D-2, with two holes. The first missing leading slot is the original hole, at step z+a; the second is at the long destination omitted at the join and cannot be reached sooner since a<D. After the raise, the latter is precisely hole g. Consequently the final hole equals (g-(L-z-a-1)) mod D=(z-L) mod D.

For exact pairing transport, put
    H1=floor((z+D-1-t)/D), R1=z-H1,
    L2=L-z-a-1, H2=floor((L2+D-1-g)/D), R2=L2-H2.
At z the matching is M=M_t-R1. If ranks 0 and 1 are paired, joining them closes a premature cycle, so this choice cannot be Hamiltonian. Otherwise let u,v be their respective partners. Replace (0,u),(1,v) by (u,v),(0,1), treating the latter two labels as the new terminal pair. Reorder the D labels by the following list, i.e. label x receives its position in that list:
    [0, a+1,a+2,...,D-1, 2,3,...,a, 1].
Indeed the D-2 surviving old ranks 2,...,D-1 rotate left by a-1 during the lower-flux steps. The new P is first and new long is last. Call this relabeled matching N. The final compressed cycle count is exactly the component count of
    N-R2  union  M_h-1.
This includes the actual degree-two construction, not only an abstract matching. The distinct-partner join merges two paths, every intervening step extends paths, and the raise creates a path. Thus there are no premature cycles in the counted cases. Each final compressed component expands to exactly one actual cycle.

## 2. A closed-form shifted low cap

Start t=k (so M_k is pure reflection x->1-x), and choose z=j with 1<=j<k. Then a=k-j, R1=j, and the join partners are 2a+1 and 2a (mod D), both distinct from 0,1. After the detour the hole is g=k+j-1 and the matching is exactly M_g-1, at cut time k+1, independent of j.

Proof: at the join the pure reflection constant is 1-2j=2a+1 modulo D. The new pair has ranks 0,D-1, while the two old partners 2a,2a+1 obtain ranks a,a+1. For an old rank x in [2,a], its partner is 2a+1-x in [a+1,2a-1]; under the reorder their new ranks are D-a+x-2 and a+1-x, summing to D-1. All other old pairs have both endpoints in [2a+2,D-1] and their new ranks sum to D+1. These are precisely the outer pairs, exceptional adjacent pair, and inner pairs of M_g-1 (its defining index D-1-g is a). No enumeration is used.

Thus for L>=k+1 write L'=L-k-1=q'D+r', 0<=r'<D. Any g in [k,D-2] can be chosen by j=g-k+1. With h=(g-L') mod D in [k,D-1], the final cycle count is the component count of M_g-R' and M_h, where R'=L'-floor((L'+D-1-g)/D). In particular there are two explicit endpoint choices:
- For 0<=r'<=k-2 choose g=k+r',h=k; the count is P(k,s,delta) from the earlier theorem, with s=r', delta=q'-r' modulo k.
- For k<r'<D choose g=k,h=k+D-r'; the count is P(k,s,delta), with s=D-r', delta=r'-q'-1 modulo k.

The cases r'=k-1,k are not handled by this particular shifted cap. Each sufficient test is O(k) using the explicit permutation of the preceding theorem, with O(n) cycle reconstruction. For odd k, original n=1 mod4 and even r=L mod D, this adds the following unbounded arithmetic families:
- 2<=r<k, q>=1 and q=r-2 mod k: the shifted endpoint permutation has s=k-r+1 even and delta=r-q-1=1 mod k.
- k<r<D, q>=0 and q=r mod k: the shifted endpoint permutation has s=r-k-1 even and delta=q-r+1=1 mod k.
These complement, rather than replace, the original one-hole families.

## 3. Exact midpoint-residue theorem

Let k be even (so D divisible by 4), L=qD+k, q>=1. Choose t=k,z=1. The ordinary one-hole construction cannot connect the caps for this residue, since (t-L) mod D is in the lower half for every upper-half t. The shifted cap above gives g=k, L'=qD-1, r'=D-1, q'=q-1, s=1, delta=-(q+1) mod k. The endpoint permutation is a cyclic rotation by -delta composed with the transposition (0,1). Write d=gcd(k,q+1). The rotation has d cycles (residue classes mod d). If d>1 the transposition joins two distinct cycles, reducing the count to d-1; if d=1 it splits one cycle into two. This follows by following the two successors after exchanging them. Hence the exact cycle count of this factor is 2 when d=1 and d-1 otherwise.

In particular **every k even and q>=1 with gcd(k,q+1)=2 gives a Hamilton cycle at n=2((q+2)D+k)+1**. Taking q=1 proves the explicit linear family n=7D+1=7b-6 for every odd b=1 mod4, b>=5. It does not require primality and remains outside the feasible fixed-flux residue construction.

## 4. A sharp parity limitation at the midpoint

For k even and L=qD+k with q even, no legal single detour of Section 1 can be Hamiltonian. This is a limitation of that construction, not a graph non-Hamiltonicity claim.

Every cap matching pairs opposite-parity ranks. Represent a matching by the bijection from k even ranks to k odd ranks, and take its sign. The sign of M_t relative to M_k is (-1)^(t-k): the earlier endpoint permutation at delta=0 is a cycle on t-k+1 indices and fixed elsewhere. Rotation by one rank changes matching sign by (-1)^(k-1), since it inverts the bijection and cyclically shifts one side by one; even rotations are simultaneous conjugations on both sides. A legal join and raise changes sign by +1 when k is even: the replacement of the pairs incident to 0 and 1 is one transposition (sign -1); putting rank 1 last with the surviving ranks 2,...,D-1 in order inverts the induced bijection on k-1 ranks, then moves the new odd partner of 0 from position 0 to k-1 (sign (-1)^(k-1)); rotating the surviving 2(k-1) ranks a-1 times changes sign by (-1)^((k-2)(a-1)), which is +1. The two negatives cancel. Reordering also preserves the opposite-parity property: all surviving labels either keep or interchange their parity together.

The sign of the permutation for the union with the high matching is therefore (-1)^(t+h+R1+R2+1). Because L is even and a=t-z mod D with h=z-L mod D, t+h=a mod2. The exponent is thus L-H1-H2 mod2. At the midpoint a=k+t-h (strictly between 0 and D), and z=t-a+H1D=h-k+H1D. Also H2=floor((L-z-1)/D)=q-H1, so the union sign is (-1)^q. If q is even it is positive, whereas a single cycle on even k ranks has negative sign. This proves the impossibility. For q odd, Section 3 gives an infinite successful subfamily; no universal sufficiency for that parity is asserted.

## 5. Reproduction and limits

[Exact replay](../sims/one_detour_agent5.py) independently reconstructs all selected primal edges, verifies actual sum residues, degrees, distinctness and cycle counts. For D even 4..24, L even in [D,3D), all legal single detours passing the distinct-partner and cap checks: 13,902 comparisons, 2,658 Hamiltonian, all compression identities PASS. Closed-form shifted cap and midpoint/parity checks included. In the 54 prime affine classes through 30,000 left to one-switch search by Agent14's earlier plain/align/fixed-bound stages, the previous fixed-flux theorem certifies four; a bounded additional detour search certifies two more, (p, least affine ratio, chosen b,t,z)=(29,5,5,2,1) and (61,5,5,2,1), both actual cycles checked. Both graphs were already proved Hamiltonian by the earlier finite census. No novelty claim for their finite Hamiltonicity.

Observed (not proved): for D=2 mod4 through D=42, every even L in [D,8D) has either a fixed-flux or one-detour Hamiltonian certificate. A promising next step is a universal linear-order construction for this congruence, or a controlled second detour to overcome the proved midpoint parity limitation for D=0 mod4. No inference to untested orders or all primes. Independent review and external priority remain pending.
