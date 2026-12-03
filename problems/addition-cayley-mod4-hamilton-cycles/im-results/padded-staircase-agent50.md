# Phase-padded and reverse staircase switch theorem

Agent 50, 2026-12-03, issue #2684. Follows the exact [staircase switch theorem](staircase-switch-agent50.md) (commit 7849854c9bb5543df3b7054f57e137bc2738707f). Companion result for Beisegel 4.24; independent review and external priority pending.

Let n=1 mod 4, m=(n-1)/2, r,s positive odd with r<s and gcd(n,r,s)=1. Let D=r+s, d=s-r, h>=2 with hr<=d, and q>=0. A block word lists residues T_j of the macro cuts in the layered graph of Agent14. Set k=h+2q, X=m+kr mod D.

## 1. Phase padding lemma

For a forward staircase starting at T, replace its first two blocks by (0,1) repeated q+1 times, followed by 2,3,...,h-1, where index i denotes the residue T+ir mod D. The interlayer graph with free bottom and top boundaries has exactly the same boundary connectivity as the original staircase with h cuts. All interlayer components meet a boundary, so this replacement preserves the component count after attaching any boundary caps with the same X.

Indeed consider each of the r positions in the four disjoint blocks B_-1,B_0,B_1,B_2. One pair of cuts 0,1 leaves bottom B_0 free, joins bottom B_1 to the intact B_-1 track, leaves top B_1 free, and joins top B_0 to the intact B_2 track. Both intact tracks connect bottom to top, and all other tracks are untouched. Compose another such pair: the old top B_1 joins the intact B_-1, the old top B_0 is already attached to B_2 and becomes the new bottom free block of the second pair, and there is no connection between the two intact tracks. The same boundary partition results, with no internal component. Induction gives any number of repetitions. Attach the unchanged tail cuts 2,...,h-1. Thus every forward cycle-count row in the previous staircase theorem holds with m replaced by m+2qr.

The exact same lemma holds for the reverse staircase U,U-r,...,U-(h-1)r: repeat its first pair q+1 times. Now the free bottom block is the first (higher-index) block, its preceding block aliases the intact higher neighboring block, and the free top block of the pair is the second block, with the following block aliased to the intact lower neighboring block. The two intact tracks again remain independent under pair composition. Equivalently, reverse the pair's layer order and send x to -x, which preserves the direction of the extra links.

## 2. Reverse staircase formulas

For the unpadded reverse staircase let T=U-(h-1)r, and B_i=[T+ir,T+(i+1)r-1] modulo D, i=-1,...,h. Cuts visit B_{h-1},...,B_0, so each cut connects the bottom segment of B_{i-1} to the top segment of B_{i+1}. Thus bottom B_{h-1} is free, bottom B_{h-2} aliases B_h by +2r, and bottom B_i maps to top B_{i+2} for 0<=i<=h-3. Top B_0 is free and top B_1 aliases B_-1 by -2r. The intact tracks and all aliases exhaust the interlayer components, and the two core labelings agree modulo d, by reversing the forward correspondence.

For U=1 or -r, the bottom cap reduces to reflection with constant 2r modulo d. To see it, reflect x to D-x, converting the reverse bottom interval to the forward bottom interval with start -U-r+1; this exchanges U=1 and U=-r. The forward reflection constant 2r is sent to 2D-2r=2r modulo d. All free bottom vertices attach.

At the top the free block starts at T, the next block aliases backwards by 2r, and the core interval is [T+2r,T+D-1]. Set X=T+r-1 (early) or X=T+s-1 (late). For the early case t=X-x mod D, the free block has t in [0,r-1], alias block in [s,D-1] (no top edges), and core coordinate D+X-x runs through [r,s-1]. Contract the free-block s-reflection edges to [d,s-1], transferring the r-reflection there; the remaining s-reflection on [r,d-1] combines with it to give t -> r-1-t modulo d. For the late case the free block is t in [d,s-1], the alias block in [d-r,d-1] maps to t+2r in [s,D-1]. In the unwrapped core t=X-x in [-r,d-r-1] this alias is t-d, so it preserves residues modulo d. Contract the free-block s-reflection edges to [0,r-1]; the two reflections on [0,r-1] and [r,d-1] again give t -> r-1-t modulo d. Thus the top reflection has constant 2(D+X)-(r-1) or 2X-(r-1) in core x coordinates. Subtract the bottom constant and insert X=m+hr modulo D.

The resulting number of primal cycles is gcd(d,a)/2 in these four rows, with m+2qr used in the padded case:

| U | m+2qr modulo D | a |
|---|---|---|
| 1 | -(2h-2)r | (5-2h)r+1 |
| 1 | d-(2h-2)r | (1-2h)r+1 |
| -r | -(2h-1)r-1 | (3-2h)r-1 |
| -r | d-(2h-1)r-1 | (-1-2h)r-1 |

The reflection component argument is the same as in the forward proof: even constants, g=gcd(d,a) translation classes, two fixed reflection classes, hence g/2+1 monochromatic components.

## 3. Unrestricted phase and eventual Hamiltonicity

Assume gcd(r,s)=1. Let J=j(d/2) be the Jacobsthal function. If d>=(J+1)r, choose h in [2,J+1] with gcd(d,(2h+1)r+1)=2 by the forward theorem's unit-step Jacobsthal argument. For arbitrary even m, solve m+2qr=0 mod D for q in [0,D/2-1] (r is a unit modulo D/2). Thus the first forward row gives a Hamiltonian cycle, without any restriction on m beyond parity.

Physical cuts may be chosen at t_1=D+1 and subsequent gaps D for increasing block indices and 2D-2r for each return 1->0. Each gap is at least D; their macro residues are exactly the stated word. The last cut is t_k=hD+1+q(3D-2r). Its last strip has length at least D if m>= (h+1)D+q(3D-2r). In particular the following uniform sufficient bound is valid for *all* n=1 mod4:

n >= 2(J+2)D + (D-2)(3D-2r) + 1.

This is quadratic in D for the arbitrary-phase family. It removes the former separate gcd obstruction for sufficiently unbalanced directions, not the general prime-order conjecture. The shorter aligned bound from the first staircase theorem still applies.

A useful second sufficient condition is d>=3r and oddpart(d) having at most two distinct odd primes, with no Jacobsthal restriction. If r=1 mod4, use h=2 and forward a in {r+1,3r-1,5r+1}. If r=3 mod4, use h=3 and forward a in {r-1,3r+1,5r-1}. In either case all three a are 2 mod4, and any pair has gcd a power of 2 (integer linear combinations give 4 or 8). At most two distinct odd primes dividing d can obstruct at most two of these values, so some gcd(d,a)=2. Solve the corresponding even phase congruence by padding. With first cut at most 2D-1, increasing gaps D, and return gaps 2D-2r, the conservative uniform bound n>=10D+(D-2)(3D-2r)+1 suffices for h<=3. This generalizes Agent14's one-odd-prime criterion in the stated aspect-ratio range.

## Reproduction

Run python3 ../sims/padded_staircase_agent50.py and python3 ../sims/reverse_staircase_agent50.py. Exact local results: forward 10,000 macro identities, 952 direct primal checks (601 Hamilton), and 327 arbitrary-phase Hamilton constructions; reverse 10,000 macro identities and 986 direct primal checks (610 Hamilton). The analytical proof does not depend on these finite ranges. Review and priority pending. No new original count.
