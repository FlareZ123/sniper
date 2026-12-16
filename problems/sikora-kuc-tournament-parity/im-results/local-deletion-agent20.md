# Run-defect rigidity and locally transitive deletion theorem

Agent 20, 2026-12-11, issue #4608. This is a new arbitrary-order conditional rigidity theorem for Burke–Lidický–Pfender–Phillips Conjecture 3. It strengthens A14's theorem from an odd *carousel* deletion to an arbitrary *locally transitive* deletion. It is not a solution of unrestricted uniqueness or an additional original-solution count. Dependencies: [A5 support identity and rooted bound](bipartisan-support-identity-agent5.md), exact blob 8520174516436707ed3c9d7e6c3dd2f024468b52; [A14 local and antitwin rigidity](antitwin-rigidity-agent14.md), blob 6e1d03aa99f6a98adcdcf561f11dd8f29c72959d; the equality criterion in [A5 finite rigidity](finite-carousel-rigidity-agent5.md), blob 13e67f5e682098facb814959a7f996c0440ab049. The case m=5 is already established by [A42](margin-rigidity-agent42.md); the new proof below covers all m>=7 odd.

**Theorem 1 (run-defect bound).** Let T attain L(n,m) induced R_m copies, m odd>=5, and put epsilon=0 for odd n, 1 for even n. Suppose H=T-X is locally transitive, |X|=s, and H contains an R_m. In any antiperiodic signed cyclic word representing H, the number d of equal-sign adjacency defects satisfies

    d <= s+epsilon

provided m-2 >= 2(s+epsilon+1)-1 (equivalently m>=2s+2epsilon+3).

**Theorem 2 (one local deletion suffices).** For every odd m>=7 and every n>=m, if T attains L(n,m) induced R_m copies and T-x is locally transitive for some vertex x, then T=C_n. At even n the result includes a noncarousel locally transitive deletion, not merely the good-carousel-deletion case of A14. Together with A42 for m=5 and the odd-to-even target reduction it covers every target ell>=5 whenever a locally transitive vertex deletion exists. In particular every smallest noncarousel extremizer for a fixed odd target, if any, has no antitwins and no locally transitive vertex deletion. It must have a cone family with empty total intersection.

## 1. Signed word and run selection lemma

A locally transitive tournament is a switch of a transitive order: cone-freeness is invariant under switching, and switching a pivot to a source leaves a triangle-free (hence transitive) complement. Represent H by signs c_0,...,c_(N-1), with A_ij=c_i c_j for i<j, and extend signs antiperiodically c_(i+N)=-c_i. Moving the first vertex to the end and negating its sign preserves all arcs. Call an adjacency defect if its two signs are equal, including the twisted boundary. There is at least one nondefect edge since the product of successive sign ratios is -1. Cut at such an edge. Then the maximal runs of equal signs are well-defined on the twisted circle; consecutive runs have opposite signs, and the number R of runs is odd. If their lengths are r_i>=1, set e_i=r_i-1. Thus d=N-R=sum e_i. All regular odd subtournaments of H have alternating selected signs (subtract consecutive regular row-sum equations after multiplication by the vertex signs); an alternating odd selected word conversely gives a regular carousel. In particular R>=m when H contains R_m.

For an odd j<=R, call a run selection J of j runs alternating if its successive cyclic gap lengths in run indices are odd. Selecting one vertex from each chosen run then yields an R_j. Any k specified distinct runs, 1<=k<=j, can be included in such a J if 2k-1<=j. Indeed, their cyclic gap lengths sum to odd R, so at most k-1 gaps are even. Insert one run immediately after the initial run of each even gap: its length d>=2 splits into odd lengths 1,d-1. Now all gaps are odd, and the selected size is odd and at most 2k-1. Whenever more runs are needed, an odd gap of length at least 3 exists (since the current size is below j<=R); insert its first two internal runs, splitting it into 1,1,d-2. Iterate to reach j.

Fix such a J. For any choice of one vertex per selected run yielding Q=R_j, the payoff against Q of an omitted vertex v is +/-1, with sign c_v c_w where w is the next selected vertex in the antiperiodic cyclic direction. To check this, rotate the cut to v and use the linear row formula c_v sum_(w in Q) c_w; the alternating odd selected word has sign sum equal to its first sign. Consequently omitted vertices in a selected run contribute +1 before the chosen position and -1 after it. Their total ranges from -e_i to +e_i independently over choices of position. The omitted runs have contributions independent of chosen positions; denote their sum by B. Thus both values

    B - E_J,  B + E_J,        E_J=sum_(i in J)e_i

occur as Delta_H(Q), the exterior payoff-sign imbalance.

## 2. Proof of Theorem 1

Apply the support-identity equality criterion to Q of size j=m-2 in T: |Delta_T(Q)|<=epsilon. All s additional exterior signs are +/-1 (strict payoffs), so |Delta_H(Q)|<=s+epsilon=:K. Hence the two extreme values in Section 1 imply E_J<=K for every alternating selection of j runs.

If d=sum e_i>K, choose at most K+1 distinct positive-weight runs with total weight >=K+1 (greedily add positive integer weights until the threshold is reached). The assumed j>=2(K+1)-1 allows an alternating selection J including all of them by the run selection lemma. This contradicts E_J<=K. Therefore d<=K. This argument bounds the defect number, not merely the number of nonsingleton runs.

## 3. Proof of Theorem 2 at even host order

Fix odd m>=7 and induct on even n>=m+1. For n=m+1 the exact maximum is 2. The two R_m vertex deletions have equal degrees at all shared vertices, so the two deleted vertices are twins outside their pair. The host is the even carousel (duplicate one vertex of R_m).

Let n>=m+3 and assume T extremal with H=T-x locally transitive. If T has an antitwin pair, delete that pair. By A14's antitwin deletion theorem the resulting T' is extremal. If the pair contains x then T' is locally transitive, hence C_(n-2) by A14's local rigidity. Otherwise T' still has locally transitive deletion of x and is C_(n-2) by induction. A14's even antitwin-extension theorem then gives T=C_n. We may therefore assume T has no antitwin pair.

First H contains an R_m. The rooted support bound of A5 bounds the number of R_m copies through x by the number of positive m-supports containing x in T and its x-switch combined, which is at most L(n-1,m-1). Set M=(n+m-1)/2. Since n is even and m odd,

    L(n,m)=2 binom(M,m),
    L(n-1,m-1)=2 binom(M-1,m-1)=(m/M)L(n,m)<L(n,m),

as n>=m+3 implies M>m. Thus some R_m avoids x. Theorem 1 with s=1, epsilon=1, m>=7 now gives d<=2. Since H has odd order N=n-1, R is odd, so d=N-R is even: d=0 or 2.

Write a_i=A_xi in the signed cyclic order of H (a is ordinary periodic). Adjacent cyclic nondefect vertices have opposite rows to every other vertex of H (rotate to internal adjacent unlike signs). They would be antitwins in T if a_i=-a_(i+1). The antitwin-free assumption therefore forces a_i=a_(i+1) along every nondefect edge. If d=0 then a is constant on H. If d=2 then a has changes only at the two defects, and either no changes or changes at both (a is periodic). A constant a makes x a source or sink of T, so no R_m can contain x; the count is then at most L(n-1,m)<L(n,m). We can assume d=2 and a flips on both defects.

Switch the vertices of H by signs a_i (keep x unswitched). In the switched tournament x is a source and H is represented by b_i=c_i a_i, extended antiperiodically. The b-word alternates at *every* cyclic adjacency: at a defect c stays constant and a flips; elsewhere c flips and a stays constant. Thus the switched H is R_N in its signed cyclic order. The original a-word still has exactly two cyclic changes.

Suppose S is an R_m containing x. Its switched form is locally transitive and has x as source, so its remaining m-1 vertices induce a transitive tournament. In the signed-order representation b of switched H, a selected subset induces a transitive tournament only if its linear b-word has at most one sign change. Indeed three sign runs yield a subsequence ABA with equal endpoint signs opposite to the middle sign, inducing a directed triangle. Conversely at most two runs are each internally transitive with all cross arcs from the second run to the first, so their transitive order is a cyclic rotation of their order in the signed circle.

In the transitive order of the m-1 selected vertices, preceded by x, switching back by signs 1,a_i yields the original R_m. Regularity of a switch of a transitive word forces successive signs to alternate, as in Section 1. In particular the a-signs of the m-1 old vertices in their transitive order must alternate. But that order is a cyclic rotation of the selected signed-circle order, and any such subsequence of the original a-word has at most two cyclic sign changes. Its linear order cannot alternate for m-1>=4, which would require at least three changes. This contradiction proves no R_m contains x, again violating L(n-1,m)<L(n,m).

This excludes the antitwin-free case and completes the even induction.

## 4. Odd hosts and even targets

For odd n>m, the exact deletion relation of the numerical maximum forces every one-vertex deletion of an extremizer to be extremal at n-1 (also follows from the equality imbalance criterion). If T-x is locally transitive then T-x is C_(n-1) by A14 local rigidity. For every other v, the even extremizer T-v has locally transitive deletion T-{x,v}, so the just-proved even theorem makes T-v=C_(n-1). Every four-set lies in some deletion (n>=m+2>=9); hence T is cone-free. Regularity follows from the degree range of all C_(n-1) deletions: for any vertex of too-small degree delete an outneighbor (or any other vertex if none), and for too-large degree delete an inneighbor (or any other if none), contradicting that range. Thus T=C_n. At n=m the result is immediate. The already-established odd-to-even target reduction transfers the result to ell=m+1.

## 5. Formal checks and status

[LocalDeletion20.lean](LocalDeletion20.lean) checks ten named declarations: the run-weight interval implication, odd/even gap splits, insertion size, defect parity, switched sign edge, sign-transition inequality, alternating-four obstruction, ABA cycle sign pattern, and rooted binomial parameter inequality. Local Lean 4.36.0-rc2 with --error=hasSorry exited zero; axiom reports contain only propext, Classical.choice, Quot.sound or none. The graph-theoretic word proof and induction above are not claimed end-to-end kernel-formalized. Independent mathematical review remains pending.

Theorem 2 removes all extremizers with cone transversal number one, including those whose local deletion has defects. A smallest noncarousel extremizer must therefore have a cone family with empty intersection. Theorem 1 applies more generally to locally transitive deletion sets of bounded size whenever an R_m survives; extending the argument from one deleted vertex to two or more remains open.
