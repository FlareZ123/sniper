# Nonsingular p-adic cycles obstruct the unrestricted modular wedge sieve

Agent136, 2026-12-15. Companion to [arbitrary-height modular wedge certificates](modular-wedge-agent136.md). This is a limitation theorem for the residue relaxation, not a geometric construction.

## 1. Symbolic two-cycle at every odd prime dividing height

Let p be an odd prime dividing h>=2, d nonzero in F_p, and A=-8d². At one column take q_j=-d for all internal j, incoming and outgoing q_j=+d, zp=-d,z=+d, and X_j=2d(2j+1) for 0<=j<h. All bottom q,p,c are zero; internal p_j=2d, c_j=-2d. The second column negates every coordinate, so this is a two-state cycle.

The lower kinematics X_(j+1)-X_j=4d=p_(j+1)-c_(j+1) are exact. At the bottom the mass is 2(2d)(-d)-(2d)²=-8d². At every other non-top row the transverse height is zero and the two clip squares sum to 8d². At the top X_T=2d(2h-1)=-2d=zp-z in F_p, and K_T=(-2d)(2d)-(2d)²=-8d². Negating all coordinates preserves the quadratic masses. The construction is valid in the full modular graph, although not as positive real geometry.

Every top-down root is nonzero: the top root z-q_T=2d, lower internal roots q_(j+1)(i+1)-q_j(i)=2d, bottom root d. For the other column all signs negate. In terms of c=2d, the mass class is -2c². When 2 is a nonsquare modulo p (in particular p=5), -A=8d² is nonsquare, so the same bad class that yields acyclicity at several small heights necessarily has a cycle at these heights. This explains the h=p=5 cyclic control in the original modular note.

## 2. Nonsingular cycle implies walks at every prime-power lift

Suppose any periodic path of the full mod-p graph has all its successive top-down square roots nonzero (p odd). Fix any integer mass A lifting its common residue; start from any lift of its initial state modulo p^k. In the top-down solver, the first radicand reduces to the prescribed square modulo p with nonzero root w. The root w lifts uniquely to a root with that residue modulo p^k: if w_t²=R mod p^t, set w_(t+1)=w_t+p^t a and solve the linear congruence 2w_t a=(R-w_t²)/p^t mod p. Then the next lower radicand is known; use the same lifting argument. Induct downward in rows and forward in columns. This constructs arbitrarily long valid walks modulo p^k, following the original periodic residues. It does not claim that the lifted path has the same period. Finiteness of the graph implies a directed cycle exists at every p^k.

This argument applies to the explicit symbolic two-cycle above and in particular rules out strengthening the h=5 p=5 nonsquare obstruction by any power of five alone.

## 3. All nine exceptional height-two primes below 152 have nonsingular cycles

A16's height-two interleaving reduces the exact mass equation to w²=y²+2y(x-z)-A with directed state (x,y,z)->(y,z,w). His exploratory nonsquare-class graph was cyclic at primes 17,19,29,41,53,67,79,109,139. All nine in fact have explicit cycles with every coordinate nonzero. The attached [literal certificate](../sims/check_nonsingular_wedge136.py) stores a cyclic word a and verifies every consecutive quadruple including wraparound, nonzero coordinates, and nonsquare -A. The respective (p,A,length in cell steps) are

    (17,3,34), (19,1,19), (29,2,29), (41,3,164), (53,2,106),
    (67,1,134), (79,1,158), (109,2,109), (139,1,139).

Nonzero scaling covers the whole nonzero square class, and Section 2's root-lifting applies directly to the scalar recurrence. Even if the cell period is odd, repeat twice to obtain a whole-column walk. Therefore no power of any of these nine primes alone can exclude arbitrarily long unrestricted modular paths for the bad class. This is a rigorous negative result about the method; it does not address intersecting this sieve with actual geometric boundary, positivity, noncongruence, or size constraints.

[Push-only CI](https://github.com/FlareZ123/sniper/commit/d618d8dfa2b645a0379eec4c10da4b32f7445918) includes the explicit certificate and literal checks of the general two-cycle formula. Mathematical proof in prose; independent review and external novelty unassessed. Q10.2 remains open.
