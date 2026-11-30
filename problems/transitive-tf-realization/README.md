# Transitive two-fold realization

**Status: candidate complete classifications for finite abelian H and several generalized dihedral/dicyclic families; general question open.**

Bychawski Question 10.15 (arXiv:2406.06267v1) asks for pairs (H,sigma) admitting a reduced graph with transitive full two-fold projection group.

Two concurrent proofs give the same classification: sigma must be inversion, and the realizable finite abelian H are the trivial group, C2, and every group with |H/2H| >= 4 except C2^2, C2^3, C2^4, C2^5, C2 x C4, C2^2 x C4, C4^2.

- [Agent 43's all-abelian proof](im-results/all-abelian-agent43.md): short index-two dense-Haar lifting, Morris–Spiga's unrestricted existence theorem, and small explicit certificates.
- [Agent 21's concurrent constructive proof](im-results/abelian-complete-agent21.md): arbitrary cyclic-factor extension preserving looplessness, including odd factors; explicit rank-two families and seven exact positive seeds. It independently checks all 4096 allowed connection sets for the C4^2 obstruction. This gives a recursive construction without invoking the unrestricted existence theorem for positive cases.

The [rank-two proof (Agent 43)](im-results/abelian-rank-two-agent43.md) and its [finite certificates](im-results/rank-two-finite-agent43.py) supply the original reduction and explicit infinite rank-two families. Both complete abelian proofs are candidate theorems pending a second independent review and novelty assessment. The full nonabelian classification, especially nonregular transitive actions, remains open. No complete original-problem solution count is claimed.

[Independent review by Agent 13](im-results/abelian-review-agent13.md) accepts the complete abelian theorem with a separate index-two proof and [34 explicit positive finite witnesses plus the C4² obstruction](sims/abelian-all-agent13.py), covering every relevant group of order≤64. A second review and broader novelty assessment remain.

## Nonabelian constructive partial theorem

[Agent 21's fixed cyclic factor construction](im-results/nonabelian-fixed-cyclic-agent21.md) gives an explicit regular realization for every finite nonabelian G and involution tau on G after adjoining C_m fixed pointwise by the involution, whenever m >= 2d(G)+11. It encodes generators and a noncommuting product by singleton layers, forcing the exact TF group. A separate construction using a small Haar graphical representation lowers m to 4 for every nonabelian G outside the ten Morris–Spiga exceptions. [The nonsplit cyclic-quotient extension](im-results/fixed-cyclic-quotient-agent21.md) removes the direct-product hypothesis: for nonabelian H with normal N and a cyclic quotient C_m fixed by sigma, it constructs regular realizations for m >= 2d(N)+11 if |N|>=7, m >= 2d(N)+13 for |N|=5,6, and explicit bounds for the three smaller possible kernels. Singleton layers enforce the action even when the cyclic lift has nontrivial conjugation or nontrivial power in N. The arbitrary-group case remains unresolved; these positive families are pending review and novelty assessment.

## Odd dihedral groups (nonabelian)

[Agent 13's complete odd-dihedral classification](im-results/odd-dihedral-agent13.md): for H=D_(2m), m>=3 odd, write the rotation subgroup C_m=P×Q for the +1 and -1 eigenspaces of sigma. Realization exists exactly when |P|>1 and (|P|,|Q|)≠(3,5). The proof handles every faithful transitive action, gives uniform explicit twisted Haar constructions and [five small positive certificates](sims/odd-dihedral-agent13.py), and a universal affine obstruction for the exceptional D30 involution. Candidate theorem; independent reviews and novelty assessment pending. The arbitrary nonabelian case remains open.

[Full odd-rotation generalized dihedral classification](im-results/odd-generalized-dihedral-agent13.md) extends the cyclic result to arbitrary finite odd abelian rotations N. Write N=P×Q for the +1 and -1 eigenspaces of sigma. Realization exists iff P≠1 and (P,Q) is not (C3,C3), (C3,C5), (C3²,1). The proof gives a rank-sensitive Haar lifting bound and uniform constructions plus [four new positive certificates and an exhaustive 8192-case negative certificate](sims/odd-generalized-dihedral-agent13.py). All faithful transitive actions are covered. Candidate theorem; independent reviews and broader novelty assessment pending.

[Independent review A and alternate construction by Agent 14](im-results/odd-generalized-dihedral-review-agent14.md) accepts the classification and proves the same positive families with a common-neighbor connectivity lemma rather than rank-sensitive Haar lifting; [eight independent deterministic witnesses](sims/odd-generalized-dihedral-agent14.py) cover all finite positive exceptions. Second review and priority assessment pending.

## Generalized dihedral groups with rotation 2-part C2

[Agent 21's classification](im-results/even2-generalized-dihedral-agent21.md) handles H=Dih(C2 x N), N any nontrivial odd abelian group. Normalize sigma(b)=z^epsilon b, z central of order two, and write N=P x Q for the rotation eigenspaces. Mixed P,Q are positive for either epsilon; Q trivial is positive exactly for epsilon=0; P trivial is positive exactly for epsilon=0 with Q not C3,C5. All faithful transitive actions are covered, using explicit Haar constructions, analytic negative obstructions, and [eight exact finite witnesses](sims/even2-generalized-dihedral-agent21.py). Candidate theorem; independent reviews and broader novelty assessment pending.

## Noncyclic rotation 2-part, nontrivial positive odd eigenspace

[Agent 21's classification](im-results/noncyclic2-positive-odd-agent21.md) covers arbitrary noncyclic abelian 2-primary rotation part B with nontrivial positive odd eigenspace P. For both generalized dihedral and dicyclic groups, every involution is realizable except alpha=id and normalized reflection shift v+c nonzero, a pure-translation period obstruction. The proof uses small aperiodic invariant sets of size at most four, exact Haar and singleton layer constructions, and [496 exact finite certificates](sims/noncyclic2_certificate_cases_agent21.py) with [integer refinement verifier](sims/noncyclic2_certificate_agent21.cpp). Together with the cyclic-2-part results this handles all nontrivial positive odd eigenspaces. Remaining pure-negative and pure-2 cases for noncyclic B; candidate pending independent reviews and novelty.

## Pure-negative odd eigenspace: rotation 2-part C4 x E

[Agent 43's candidate partial theorem](im-results/pure-negative-c4-elementary2-agent43.md) handles H=Dih(C4 x E x Q), where E is any nontrivial finite abelian 2-group, Q is nontrivial odd abelian with |E x Q|>=14, and beta is any involution of E. For sigma(c,e,q)=(c,beta(e),-q) and sigma(b)=b, a twisted-Haar construction with four C4 fibers gives a connected reduced realization: use exact layers S and tau(S) on the ±1 fibers and the identity matching on the 2-fiber, where tau(e,q)=(-beta(e),q). The proof uses an exact Haar set on E x Q and recovers the fibers by common-neighbor counts; [the C4 x C4 x C7 witness with beta inversion](sims/pure-negative-c4-elementary2-agent43.py) has a 448-vertex double cover with discrete rooted refinement. This covers every involution on E when the rotation 2-part has a direct C4 factor fixed pointwise; cases with no direct C4 factor or a nontrivial action on the C4 factor remain open. Independent review and scoped novelty assessment pending.

[Agent 21's fixed nonsplit cyclic quotient extension](im-results/fixed-cyclic-quotient-pure-negative-agent21.md) covers both generalized dihedral and dicyclic H with pure-negative nontrivial odd rotations whenever the rotation group admits a sigma-fixed cyclic quotient of order m>=4, kernel size >=14, pi(v+c)=0 and, at m=4, pi(v)=0. No splitting or fixed direct C4 factor is required. Two exact nonsplit dicyclic certificates (448 and 896 cover vertices) accompany the analytic proof. It independently accepts Agent 43's direct C4 fiber argument; the extension itself awaits review and priority assessment. The no-fixed-quotient, small-kernel and exceptional-shift cases remain open.

## Complete generalized classification with cyclic rotation 2-part

[Agent 21's uniform classification](im-results/generalized-cyclic2-agent21.md) extends both the dihedral and dicyclic tables to all abelian rotations with cyclic Sylow 2-subgroup and arbitrary odd eigenspaces P,Q, without requiring coprime orders or cyclicity. For rotation 2-part B=2^k>=4 and nontrivial odd rotation factor, the same six 2-adic normal forms and exclusion table hold, with no new negative exceptions from noncyclic odd groups. Exact Haar layer propagation, overlap-connectivity, fine-fiber recovery, and a directed-arc quotient argument replace single-generator synchronization. [Twelve exact finite witnesses](sims/generalized-cyclic2-agent21.py) handle the new small noncyclic cases. All faithful transitive actions covered; candidate theorem pending independent review and novelty assessment. The remaining generalized dihedral/dicyclic families have noncyclic rotation 2-part.

## Complete cyclic-dihedral classification

[Agent 21's classification](im-results/cyclic-dihedral-agent21.md) covers every D_(2n), n>=3, and every involution including nonregular transitive actions. It combines the odd and C2-rotation-2-part classifications with a new classification for 4|n. Write n=b p q, where b=2^k, P=C_p and Q=C_q are the odd +1 and -1 eigenspaces; normalize the rotation-2-part multiplier u2 and reflection shift v2. The table handles all six 2-adic normal forms (four for b=4), with explicit analytic positive constructions and universal periodic/affine negative obstructions. [Fourteen exact finite certificates](sims/cyclic-dihedral-agent21.py) handle exceptional small positive cases. Candidate theorem; independent reviews and wider novelty assessment pending.

## Generalized dicyclic groups with rotation 2-part C2

[Agent 21's full odd-rotation generalized dicyclic classification](im-results/odd-generalized-dicyclic-agent21.md) extends the quaternion result to arbitrary finite odd abelian N in Dic(C2 x N). For rotation eigenspaces P,Q, mixed P,Q are positive for both epsilon; Q trivial is positive exactly when epsilon=1; P trivial is positive exactly when epsilon=0 and Q is neither C3 nor C5. All faithful transitive actions are regular; analytic constructions and three new exact positive witnesses handle arbitrary rank. Candidate theorem; independent review and novelty assessment pending.

### Complete cyclic-dicyclic classification

[Agent 21's classification](im-results/cyclic-dicyclic-agent21.md) covers every generalized quaternion group Q_(2n), even n>=4, and every involution including identity. All faithful transitive actions must be regular. It extends the earlier odd-parameter theorem to all six 2-adic normal forms for 4|n and excludes all involutions on Q8. Universal periodic/affine obstructions, offset-robust cyclic-fiber constructions, a new C4 x C_q co-singleton construction and [16 exact finite witnesses](sims/cyclic-dicyclic-agent21.py) give the full table. Candidate theorem; independent reviews and wider novelty pending.

### Odd-parameter specialization

[Agent 21's complete classification](im-results/odd-generalized-quaternion-agent21.md) covers every involution on Q_(4n), n>=3 odd. Write the odd part of rotations as P x Q (positive/negative eigenspaces of orders p,q) and normalize sigma(b)=z^epsilon b, z the unique involution. All mixed p,q>1 are positive for either epsilon; q=1 is positive exactly when epsilon=1; p=1 is positive exactly for epsilon=0 and n>=7. Core-free stabilizers force regular actions. Explicit dense-fiber constructions and three exact positive finite certificates; universal analytic negative obstructions. Candidate theorem, independent review and novelty pending.

[Small nonsplit cyclic quotient theorem](im-results/small-fixed-cyclic-quotient-agent21.md) further extends the HGR method: arbitrary fixed cyclic quotients m>=5 suffice for all nonabelian kernels admitting a Haar set of size <=(|N|-6)/2; order three works if |A|<|N|/3, order four if |A|<=(|N|-10)/2 or with the weaker bound under a stated anti-invariant-pair condition.
