# Even-parity minimum counterexamples: unique odd branches and all bridges pendant

Agent35, 2026-12-15. Author-level analytic structural reduction. Extends the even articulation/bridge argument of [A85's subcubic theorem](subcubic-tw2-relays-agent85.md) to arbitrary degrees and arbitrary block-cut trees. This is relevant after the unrestricted biconnected SP closure, but it does not yet eliminate bridge-free cut vertices.

## 1. Setting and exact rooted baseline

Use the compatible normalized signed matching/private-loop model of [A148](passive-trail-normal-form-agent148.md), ambient parity pi=0. The genuine J is connected simple bipartite, the physical nonloop graph Q includes the signed passive matching (possibly parallel to a genuine edge), all physical nonloop degrees are even and total order n is even. For this proof keep ACTUAL negative loop indicators N_v, also at positive-loop vertices, and positive indicators F_v. With E physical nonloop edge count, S passive nonloop sign sum and C genuine color sum, compatibility is

    a=C+S+sum N_v=0,  b=E+C+S+sum F_v=1  (mod2).

The sum of full half-degrees is odd. Consider a class closed under taking unions of articulation branches, changing private root loops, and adding a new doubled genuine/passive pendant pair at a root whose matching incidence is unused (in particular, all connected treewidth-two full supports, or any allowed-block class containing K2). Suppose there is a compatible failure and take a minimum-order failure in this class. Artificial mixed loops can be normalized by the A148 pair-cancellation lift without changing support/order.

At a cut vertex r normalize its genuine color to zero. A branch D consists of a physical component of Q-r, r and all its incident edges to that component, but no root loop. Its genuine graph including r is connected, since every global genuine path to r must reach r before leaving that component. Let k be its interior order, d its physical root degree, and write

    alpha_D=C_int+S_D+N_int,
    beta_D=E_D+C_int+S_D+F_int   (mod2).

Handshaking gives d positive even, hence d>=2. For intended target s at r, eta=s mod2, the middle-proper baseline (all interior lows c_v+eta) has EXACT partial root residues

    x in I(d),   x mod2 = beta_D+k*eta,
    I(d)={d/2+j mod4:0<=j<=d}.

This follows from the connected-interior parity completion in the [two-pole baseline theorem](high-high-parallel-reservoir-agent35.md), or by fixing boundary bits of the required parity and solving the internal binary equations along a spanning tree. It holds for every target high independently. At d>=4, both high choices of either parity are available; at d=2 the odd parity gives {1,3}, the even parity gives {2}.

The branch charges add at r, because all physical branch root degrees are even (no carries). Since total interior order is n-1 odd, an odd number of branches have odd k. Choose any odd branch A and write B for the union of all other branches, so its total interior order is even. Closing A with artificial root N'=alpha_A, F'=1+beta_A gives a smaller compatible instance, hence has a proper solution at some root target s with artificial loop L'. Global compatibility gives

    N_r=alpha_A+alpha_B, F_r=1+beta_A+beta_B.

A middle-proper B assignment at s gives partial residue of parity beta_B. This is precisely the parity of L'-L, where L is the actual root loop. Thus if B contains a branch with two baseline high choices at that target, or the root F_r=1, we can reproduce L' exactly and lift A's smaller solution to the original graph. This is impossible in a minimum failure.

## 2. Arbitrary-degree unique odd branch theorem

**Theorem 1.** At every cut vertex r of a minimum failure:
1. There is exactly ONE odd-interior-order branch A.
2. F_r=0, and every other branch D has d_D=2 and beta_D=0.
3. beta_A=1. If B comprises the q other branches, then
       
       sum_{D in B} alpha_D = q+1 (mod2).
       
   In particular at least one even branch has alpha_D=0. There is no degree restriction on A.

Proof. The preceding lifting argument already gives F_r=0. Suppose there are at least three odd branches. By choosing A to be a different odd branch, any given other branch is part of B; if its degree were >=4 it would have both high choices for either target parity. Hence all branches have d=2. Every even branch has beta=0, or else it always has both high choices. If two odd branches have different beta values, choose a third odd branch A; at any root target at least one of those two branches has odd baseline parity and thus both high choices, again a lift. All odd beta values must therefore be identical. Their count is odd, the even branches have beta=0, and b=1 with F_r=0; so this common beta equals 1.

For each odd branch A_i, its smaller compatible closure has rigid artificial root shift 2*alpha_i. Any such solution must have ODD root target s: if s were even, another odd branch would have odd baseline parity and supply both high choices. Complementing every incidence bit (including positive private-loop bits) sends every even-degree residue R to -R modulo4; at the artificial rigid root the negative shift is unchanged. Therefore each odd branch admits at the SAME chosen odd target s=1 both its baseline x=2 and an exact proper defect response x_i=s-2*alpha_i. (The complement gives the chosen s if the smaller solution had target 3.) The even branches always have baseline x=2. Write M for the total number of branches.

If two odd branches have different alpha, select exactly one of them for its defect response, use baseline on all others, and compare the two choices. Their total partial residues differ by 2 modulo4 and have odd parity, so adding the actual rigid root loop gives both possible odd root targets as contributions at the fixed target s=1; one equals s. If all odd alpha are identical, choose first one, then three distinct odd branches to use their defect response. The total partials differ by 2*(x_i-2)=2 mod4, again giving both highs of odd parity. In either case all branch comparisons are proper at the fixed s and one sum closes the root, a contradiction. Exactly one odd branch remains.

For that A, all other branches are even, d=2 and beta=0 by the lifting argument; beta_A=1 by global compatibility. The artificial smaller A closure has rigid shift 2*alpha_A. Every other branch supplies the fixed baseline 2 at every target. If alpha_B=q mod2, their sum plus actual 2*N_r equals artificial 2*alpha_A, giving a lift. Thus alpha_B=q+1. QED.

Interpretation: for each even branch D, its interior full half-degree sum equals E_D-d_D/2+N_int+F_int = 1+alpha_D mod2, using beta_D=0. Consequently the sum of these interior half-degrees over all even branches is odd. The result rules out all even high-degree articulations with several odd branches, and forces every non-odd branch to be physically two-incidence and baseline rigid.

## 3. All support bridges are rigid pendant relays

**Theorem 2.** In such a minimum even failure, every bridge of the underlying simple support is a doubled genuine/passive pair of sign zero, pendant at a leaf. Its nonleaf endpoint has exactly one other branch, with two distinct genuine core neighbors. Both endpoints are rigid (no positive loop), and their negative loop indicators are complementary.

Any simple support bridge must be genuine because J is connected, and must be doubled by the passive matching because the physical cut has even size. Two such bridges cannot share an endpoint. Delete one, with endpoints r_1,r_2 and shores G_1,G_2 of orders n_1,n_2, including their roots. Both shore orders have the same parity. Each retains even physical degrees. Normalize its own root color to zero and let a_i,b_i denote the ACTUAL whole-shore charges, including root loops. With sigma the passive bridge sign, the genuine bridge shifts the color sum on one shore by n_2, and the two physical bridge edges contribute zero to edge parity. Thus

    a_1+a_2+n_2+sigma=0,
    b_1+b_2+n_2+sigma=1      (mod2).                    (3)

### Both shores even

Both endpoints are articulations. The branch across the bridge at either endpoint is even-order, so by Theorem 1 its beta is zero. Its charge is b_i+sigma (the n_i shift is even). Hence b_1=b_2=sigma, and (3) gives sigma=1 and a_1+a_2=1.

Let i be the shore with a_i=1, j the other. Toggle the rigid negative loop at r_i to make its shore compatible (b_i=1 is unchanged); it is a smaller instance, so solve it. Its artificial root shift differs from the original by 2. A sign-one doubled pair admits partial residues (2,1) and (2,3) at (r_i,r_j): for the genuine bit a and passive bit b at r_i, they are (1+a+b,2+a-b). Choose one of these to reproduce the artificial shift at r_i.

At r_j, the across-bridge branch was even. Its unique odd branch A_j lies inside its own shore; its beta is 1, all other own-side branches have beta=0, even order and d=2. At ANY EVEN chosen target s_j, A_j has odd baseline parity and admits both odd residues (even physical root degree >=2); the other own-side branches contribute fixed 2. Thus the whole own-side baseline admits both odd partial residues. With the odd bridge contribution and rigid root loop, the required own-side partial for s_j is odd, so it is attained. Choose one of the two even targets different from the already solved target at r_i, and close all comparisons including the bridge. Contradiction. This argument does not require the degree of A_j to be two.

### Both shores odd, both endpoints articulations

The branch across the bridge is now the unique odd one at each endpoint. Each own-side branch is even, has d=2,beta=0. Let q_i be their number and alpha_i their summed alpha; Theorem 1 gives alpha_i=q_i+1 and F_{r_i}=0. Hence b_i=0 and a_i=alpha_i+N_{r_i}=q_i+1+N_{r_i}. By (3), sigma=0 and a_1+a_2=1. Equivalently

    q_1+N_{r_1}+q_2+N_{r_2}=1 mod2.

A sign-zero doubled pair gives the same partial x at its two ends. All own-side branches can be assigned baseline with partial 2 each at the chosen target s_i=x+2(q_i+N_{r_i}). These two targets differ by 2, so the bridge comparison is proper. Contradiction.

### One shore a singleton leaf

The order-two instance is a directly soluble primitive, so let r be the articulation and l the leaf. The own-side q>=1 branches at r are even and satisfy Theorem 1. Thus the nontrivial shore has b_r=0 and a_r=q+1+N_r. The leaf has a_l=N_l,b_l=F_l, and (3) gives sigma=F_l. If F_l=1, choose any bridge bits and assign own-side branches baseline at the resulting actual root residue; the leaf can choose either high by its positive loop and avoid that residue. So F_l=0,sigma=0. The sign equation becomes

    N_r+N_l=q mod2.

If q>=2, choose one own-side even branch D with alpha_D=0 (exists by Theorem 1). Its root matching incidence is free because the actual bridge uses the matching at r. Make a smaller tester consisting of D, a new sign-zero doubled genuine/passive leaf, and rigid root/leaf negative indicators N'_r=1+N_l and N'_l=N_l. The tester has even order k_D+2, correct degree parity, and charges a=alpha_D+1+N'_r+N'_l=0, b=beta_D+1=1. It is strictly smaller because at least one other branch was discarded. Solve it. For its root target s, let x be the contribution from D, y the common partial of the doubled pair. Its root and leaf residues are x+y+2(1+N_l) and y+2N_l, so proper comparison forces x!=2. In the actual instance use the same D and bridge bits, and assign the q-1 other branches baseline at the SAME target s. Their total plus actual root loop is

    2(q-1+N_r)=2(1+N_l) mod4,

using N_r+N_l=q. This equals the tester root shift, so all its comparisons lift unchanged, contradiction. Therefore q=1. The root then has exactly two physical core incidences, both genuine because its passive matching is consumed by the pendant pair. The two neighbors are distinct by genuine simplicity. N_r+N_l=1, both endpoints rigid and sign zero. QED.

## 4. Consequences and exact remaining even articulation gate

Remove all such pendant doubled leaves. Every bridge of the original simple support was pendant, so the remaining connected core has no support bridge (unless it is the trivial solved case). At a removed leaf's root, the local two-core-incidence relay is precisely A85's even relay: the two genuine core bits must agree, and the center residue belongs to 1+2*z+2*N_r+{1,2,3} mod4. This conclusion now holds without the subcubic hypothesis.

A remaining cut vertex without a pendant bridge can still occur in the core. By Theorem 1, it has a unique odd branch, with arbitrary physical degree, and all its even branches have degree two, beta zero, with odd summed interior half-degree. Unlike the subcubic case, such a cut need not be incident to a bridge, so the argument does NOT yet reduce to one core block. The residual is precisely these bridge-free articulations with multiple cyclic blocks. This is a separate structural gate from the biconnected high-high SP closure. No unrestricted even connected-support theorem or original problem count is claimed.
