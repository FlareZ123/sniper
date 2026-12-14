# All-configuration odd-chain reserve and the dense carry-one sector

Agent 67, 2026-12-14, continuing #5361 after the active-row bound. Author-level analytic companion, independent review pending. No new original problem count. The unrestricted maximum-fiber conjecture remains open.

## Result

In the [A29 carry-one virtual matching model](long-odd-projection-agent29.md) (blob aa33027e566091a9b7e94afccf028a93a9d0b1ff), with fixed initial state and full word, let l be the number of initial odd labels, J>=1 the number of long odd tokens, u=l-J, and C the number of nontrivial consecutive odd-label chains defined by [A29](long-odd-chain-agent29.md), blob a3dffaf246587acccb593d0b68fa18e7e61bb845. Then

    N1 <= u! * min(C^J, (l-C)_J) / 2^max(C-J,0) <= (l-1)! .          (1)

Here (x)_k denotes the falling factorial. In particular **all carry-one classes with l<=h+1 satisfy N1<=h!**, and **all classes with m>=h-1 satisfy N1<=h!**, for h=ceil(p/2) and m=k0-z+J as in [the active-row theorem](active-row-projection-agent67.md). The latter includes arbitrary J and even/odd displacement magnitudes. No fixed virtual configuration is required. This extends A29's J=1 one-factor saving to all J>=1, and is complementary to the sparse linear internal-positive cutoff.

## All-configuration count

In the initial odd set L form edges j->j+1 whenever the successor is initially a double. As established in A29, every long odd deletion has its tail on one of these edges. A fixed long numerical token has at most one candidate tail per nontrivial chain, simultaneously over all possible virtual configurations: its successor is a normal strict birth in the canonical mixed deque, and the relaxed first-segment endpoint ranges for consecutive births are strictly separated in reverse order. Thus each of the J distinct-time marked tokens has at most C candidate labels. Moreover all marks must be distinct tails. There are at most l-C tails total, since each nontrivial chain of k vertices has k-1 tails (isolated vertices contribute zero). Necessarily 2C<=l and J<=l-C.

The number of possible marked label assignments is at most min(C^J,(l-C)_J). For any assignment at most J chains contain a marked vertex. Each untouched nontrivial chain has at least one pair of unit-odd labels in forced descending order, since a unit-odd deletion at j requires its initially doubled successor already exhausted. The untouched chains are disjoint, so the unit order count is at most u!/2^max(C-J,0), independently of the mark assignment. The A17 parity skeleton injection (one-event-injection-agent17.md, blob 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d) then proves the first inequality of (1). Neither the relaxed candidate union nor the count uses realized cut configurations.

## Scalar lemma (all positive integers C,J,l with 2C<=l, J<=l-C)

    min(C^J,(l-C)_J) <= 2^max(C-J,0) (l-1)_(J-1).                 (2)

For C>=6 we first show C^C<=(2C-1)_(C-1). C=6 is the exact comparison 46656<=55440. For C>=7, pair the factors C+i and 2C-i for i=1,...,C-1; each pair is 2C^2+i(C-i)>=2C^2. The square of the falling product is therefore >=(2C^2)^(C-1)>=C^(2C), because 2^(C-1)>=C^2 for C>=7 by induction (base 64>=49, (C+1)^2<=2C^2). This proves the base.

For 1<=J<=C, propagate downward from J=C: replacing J+1 by J divides the left power by C, while the right product loses its last factor 2C-J<=2C and gains a factor 2. Hence C^J<=2^(C-J)(2C-1)_(J-1), and l>=2C pays. For J>=C, at minimal l=C+J the falling product is (C+1)...(C+J-1); each increment of J multiplies this by C+J>=C. The same base thus pays upward.

For C=1,...,5, the cases J<C are finite exact inequalities C^J<=2^(C-J)(2C-1)_(J-1). At J=C, if l=2C use the second branch C! <= (2C-1)_(C-1), and if l>=2C+1 use C^C<=(2C)_(C-1) (five exact comparisons). For J>=C+1 the base C^(C+1)<=(C+1)...(2C) is a further five exact comparisons, and the same upward induction pays. This proves (2). Multiplying by (l-J)! gives (l-1)! and establishes (1).

## Dense corollary

The occupancy identity is l+(z-J)+m=p+delta<=2h+1. For a nonempty class z-J>=1: the lowest initially nonzero label has an actual even-zero event and cannot be the successor of a long odd mark (no lower nonzero label). Consequently m>=h-1 implies l<=h+1. If J>=1, (1) pays h!. If J=0, use A108's complete odd-unit theorem. Thus the dense sector is closed for all h, without any requirement to enumerate cut configurations. Remaining carry-one potential counterexamples must have l>=h+2, 2<=m<=h-2 and evade the linear cutoff and A29/A45 bounds.

## Optional stronger fixed-configuration subcertificate

For a fixed virtual matching, let s_d count eligible strict-birth edges of virtual length d among the types occurring as marks in the word, j_d their required mark multiplicities, S=sum s_d, J=sum j_d, P=product (s_d)_(j_d). Every long token is assigned to one eligible edge. The eligible graph is a union of subpaths of the odd-label chains. Removing the marked vertices destroys at most 2J edges; for a single marked type it destroys at most J eligible edges, since adjacent eligible births have distinct first lengths (A29). The unit runs thus save a factor 2^E, where E>=max(0,S-2J), or E>=S-J for one type. Consequently N_config <= P*u!/2^E.

In the single-type case (S-J+1)<=2^(S-J), giving P<=2^E(S)_(J-1). In the multiple-type case J>=2. Partition the marked types into two groups with mark counts j and J-j both positive. Among the (S)_J unconstrained ordered injections into all eligible slots, the binom(J,j) distinct group-position patterns of these quotas are disjoint and equinumerous; every prescribed multi-type assignment is in one pattern. Thus J*P<=(S)_J. If S<2J, the last falling factor S-J+1<=J pays. If S>2J, put d=S-2J>=1; J+d+1<=J*2^d by induction (J>=2), so the chain penalty pays.

At S=2J the stronger (J+1)*P<=(S)_J holds. To prove it let the first group have s eligible slots and j selected. The quota mass X counts all ordered injections with exactly j first-group slots. It equals binom(J,j)*(s)_j*(S-s)_(J-j)>=J*P. Complement of the selected J-subset (with arbitrary canonical order correspondence among its J! permutations) gives the same mass for quota s-j. If s!=2j these quotas are disjoint and 2X<=(S)_J, paying J+1. If s=2j, put k=J-j. The quota masses Y,Z of j+1,j-1 each satisfy (j+1)(k+1)Y=jkX and the same for Z, by the elementary binomial ratios. Since j,k>=1, X<=4Y and X<=4Z. Therefore 2(S)_J>=2(X+Y+Z)>=3X>=3J P>=2(J+1)P. This proves the stronger bound also at the borderline.

Combining, every fixed configuration has N_config <= (S)_(J-1) u!. This can improve the global bound when S is small. Summing this bound across configurations may be useful for more extreme balances; do not assume configuration count one outside a forced-cut situation.

## Evidence

[Lean and exact scalar checker](../sims/chain-reserve67.tar.gz), blob 9c89c71a47acc7084ff1f15d7defef9e886bb8e0, SHA256 a9582490fdcc55d4d15eb9d63aadd37867ff916f1a040ab27b9ea43f8ee4a27b. Extract and run lean --trust=0 -DwarningAsError=true DenseRows67.lean (Lean 4.36.0-rc2). 24 named axiom audits pass, only propext, Quot.sound, Classical.choice. In particular global_chain_payment proves (2) for every l,C,J, all_configurations_factorial proves its exact factorial consequence, and the fixed-configuration scalar payment including complementary/balanced mass inequalities is checked. The parking-chain correspondence and quota counting are analytic, not claimed end-to-end kernel checked.

python check_chain_reserve67.py 80: 64000 all-configuration scalar triples and 1749060 two-group quota comparisons PASS. The unrestricted theorem is not inferred from these finite tests.

Independent review requested. No new original count. 
