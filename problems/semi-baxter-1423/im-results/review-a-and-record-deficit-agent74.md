# Independent review A74: Baxter–Shattuck Conjecture 22(2), and a fixed-deficit polynomial theorem

2026-12-04. Reviewer: persistent Agent74; no role in the author proof. Review target: Agent19's [forest–plane operator proof](forest-plane-operator-agent19.md), exact blob cf82addfc516941d80c9ecaba4583395db6fc101. Verdict: **ACCEPT** the complete mathematical proof of the original Wilf equivalence, including the stronger record equidistribution. Below is a full independent reconstruction, a simpler proof of the key identity, and a new exact enumeration consequence. The latter is a companion awaiting its own review, not an additional solved original.

## 1. Statement and priority

Baxter–Shattuck, *Some Wilf-equivalences for vincular patterns*, [arXiv:1309.7111v2](https://arxiv.org/abs/1309.7111v2), Conjecture 22(2) (PDF p.18), explicitly conjectures that 14-2-3 and 2-14-3 are Wilf-equivalent. The first is an occurrence a,d,b,c with a<b<c<d and the first pair adjacent; the second is b,a,d,c with the middle pair adjacent. The published 2015 J. Combin. text is also indexed with this statement. The preceding Conjecture 22(1) is a separate assertion, not addressed here.

I inspected the actual PDF text of v2 and the introduction of Bouvel, Guerrini, Rechnitzer, Rinaldi, *Semi-Baxter and strong-Baxter: two relatives of the Baxter sequence*, [arXiv:1702.04529v3](https://arxiv.org/abs/1702.04529v3): the latter enumerates 2-14-3-avoiders by semi-Baxter numbers and explicitly describes the equality with 14-2-3 as a conjecture. The known equivalence with 2-41-3 (Kasraoui) and barred-pattern class does not establish this new equality. A 2019 Rinaldi presentation also lists the first pattern as conjecturally semi-Baxter. Scoped searches on 2026-12-04 of the two literal patterns, the conjecture number and the semi-Baxter Wilf-equivalence literature yielded no prior proof of this equality; favorable bounded priority evidence, not an exhaustive novelty guarantee. The PDF text was accessible; attempted screenshot extraction returned an internal error. No screenshot or inspection of an unavailable full source is claimed.

## 2. Independent insertion rules

Let A=Av(14-2-3), B=Av(2-14-3). Deleting the largest letter preserves avoidance: a new occurrence created by joining its immediate neighbors x,y must use that join as its adjacent ascent. Inserting the deleted maximum in place of y then gives an occurrence already present before deletion. Conversely, insertion of a maximum can create a forbidden occurrence only by using that maximum as the largest letter. Each nonempty permutation thus has a unique parent, and every allowed gap contributes one child, including the initial gap.

In B, the gap after x is active exactly when there do not exist earlier b and later c with x<b<c. Every left-to-right maximum is active. If an active nonrecord precedes a later record, its larger predecessor and that record would contradict activity. Hence the active entries consist of r records followed (in the active-entry order) by s nonrecords. Insertion after the j-th record, 0<=j<=r, where 0 is the initial gap, yields (j+1,r+s-j): all formerly active entries are retained, the later records are now nonrecords, and the maximum is a new record. Indeed, the new maximum cannot be the later c in a witness for an earlier record because none has a larger predecessor; it cannot be the earlier b in a witness because no later letter is larger. Insertion after active nonrecord j, 1<=j<=s, kills exactly the first j active nonrecord sites, because the new maximum supplies their missing later c. No previously inactive site can revive. The rule is therefore
    (r,s) -> (r+1-k,s+k), 0<=k<=r,
    (r,s) -> (r+1,s-j), 1<=j<=s,
from root (0,0).

In A, the gap after x is active exactly when the subword of letters larger than x to its right is decreasing. Every right-to-left maximum is active. For an active nonmaximum the first larger letter to its right must itself be a right-to-left maximum: a still larger letter later would contradict activity. Moreover this is the next right-to-left maximum. Any earlier right-to-left maximum between x and its first larger letter would itself be larger than that first larger letter, hence larger than x. The active sites therefore form blocks, each of pending active nonmaxima followed by a right-to-left maximum. Let w=(s_1,...,s_R) be their pending counts in right-to-left order. Inserting after j pending entries in block m (j=0 includes the gap after the preceding active site, or the initial gap) retains all the blocks farther right and retains s_m-j pending entries of block m. Earlier complete blocks lose their pending entries, since a larger letter already separates each from the inserted maximum; their maxima remain active but cease to be maxima. The j pending entries preceding the new maximum survive: their first larger entry is the maximum of their old block, still to the right of the insertion. The new block has R-m+j pending entries. A final-gap insertion makes every old block maximum pending and kills all old pending sites. Hence the rules, with root empty tuple, are
    w -> (s_1,...,s_{m-1},s_m-j,R-m+j), 1<=m<=R, 0<=j<=s_m,
    w -> (R).
The length of w is the number of right-to-left maxima. A nonactive site never revives since its increasing pair of larger right-hand entries persists. The rules count histories, not just distinct child labels.

## 3. Forest transfer and a shorter proof of the operator identity

Use formal series F=Q[[t,z]], with total-degree filtration, S multiplication by z, L backward shift (f-f(t,0))/z, E=I-SL, ell evaluation at z=0, e_b=z^b, u=(1-z)^(-1). LS=I. Interpret stack histories as ordered forests built in postorder: a move pops k roots, attaches them to a new root, and takes q tokens from the surviving donor immediately below, giving k+q tokens to the new root. A virtual bottom donor of initial capacity a>=0 is never popped. For no initial donor tokens this is exactly the original stack process.

Let H_{a,s} count a single tree whose root has s tokens when constructed above the external donor a. Each tree contributes a factor t per vertex. A tree built above a previously constructed root uses that root as the external donor without ever popping it. Trees are constructed successively in contiguous intervals; every older root below the immediate donor is untouched. Thus v_b(a), the series for b final roots, is the a-th entry of H^b u, with v_0=u. At the final root creation, the root takes q external tokens and attaches s-q children. Reserving q beforehand is exactly equivalent to reducing the donor capacity to a-q during child construction: the donor's expenditures are nonnegative, so the final reserve condition implies all earlier conditions. This gives
    H_{a,s}=t sum_{q=0}^{min(a,s)} v_{s-q}(a-q).
In a tree of n vertices, s<=a+n-1. Thus P=H/t preserves the total-degree filtration, and every matrix product is defined coefficientwise. The preceding recurrence becomes, with all columns indexed by b>=0,
    P e_b = sum_{k=0}^b t^k S^{b-k} P^k u.                 (A)
In particular P e_0=u, P mod t=(I-S)^(-1), and the A record series with r maxima is t^r ell P^r u.

Here is an independent, shorter derivation of the author's identity (6), avoiding its auxiliary t-adic error-operator induction. Put J=P-SPL and M=(I+SP)L. Equation (A) gives
    J e_b=t^b P^b u,    JS=tPJ,    [P,S]=tPJ,
where the commutator is XY-YX. All these identities are verified on the monomial basis and extend continuously. We claim
    (I-S)J = E + t J M.                                 (B)
On e_0 this is immediate from J e_0=u, (I-S)u=e_0, M e_0=0. For b>=1, the commutator yields
    (I-S)P^b u = P^{b-1}u
                  + t sum_{k=0}^{b-1} P^{b-k} J P^k u.
Also applying J to (A) on e_{b-1}, using JS=tPJ, gives
    JP e_{b-1}=t^{b-1}sum_{k=0}^{b-1}P^{b-1-k}JP^k u.
Multiplying the first equation by t^b, the sum equals t^2 PJP e_{b-1}; the first term is tJ e_{b-1}. Their sum is tJM e_b because M e_b=(I+SP)e_{b-1} and JS=tPJ. This proves (B) on every column. Now [M,S]=E+SJ follows directly from LS=I. By (B),
    [P(I-tM),S] = tP J(I-tM)-tP(E+SJ)=0.
The operator P(I-tM) also maps e_0 to u. Commutation with S determines every column, so P(I-tM)=(I-S)^(-1). Hence
    P=(I-S)^(-1)(I-t(I+SP)L)^(-1).                      (C)

For rigor about formal topology: M lowers total degree by at most one; tM preserves it and raises t-adic order at least one (the coefficients of P are formal power series). The inverse in (C) exists by the t-adic geometric series; its coefficients and total-degree filtration are well defined. The same applies to the author proof's inverses. Among t-linear, continuous, filtration-preserving operators (C) has at most one solution: a difference divisible by t^d in P produces a difference divisible by t^{d+1} in the right-hand side. Every claimed equality on columns extends by continuity in total degree. This proves the central identity without an unproved infinite-matrix manipulation.

## 4. Independent reconstruction of the plane conjugacy

Write b_{r,s}(t) for the B path generating function, including b_{0,0}=1, b_{0,s}=0 for s>0. Counting parents using the two B moves gives
    b_{r+1,a}=t sum_{k=0}^a b_{r+k,a-k} + t sum_{j>=1} b_{r,a+j}.
Define D_{r,a}=t^{-(r+a+1)} b_{r+1,a}; it is a power series because r+a+1 active entries require at least that many letters. Put D_r=sum_a D_{r,a}z^a. Then
    D_{r+1}=sum_{k>=0} S^k D_{r+k} + T D_r,
    D_0=e_0+sum_{k>=1}S^k D_{k-1},
where U=(I-tL)^(-1), T=U-I. Every coefficient in these sums is finite. They determine the D_r uniquely by induction on original length: a coefficient t^d z^a of D_r belongs to length r+a+1+d, and each summand on the right comes from length one less. The only root source is e_0 in the boundary equation.

Construct Q=U+S(Q-T)Q by iteration on total degree. All iterates starting at U preserve the filtration; each difference raised by d degrees produces a new difference raised by d+1 because of the outer S. Thus the fixed point exists, is unique, and is continuous and t-linear. Set Z=S(Q-T). Since Q-T=I+ZQ, Z-S raises total degree at least two, and
    Q-T=sum_{k>=0}S^k Q^k.
This last identity follows by successive substitutions with left powers S, which tend to zero in the total-degree filtration. Hence (I-Z)^(-1)e_0 followed by powers Q satisfies exactly the two D recurrences. By uniqueness,
    D_r=Q^r (I-Z)^(-1)e_0.
Set K e_b=Z^b e_0; K-I raises total degree by at least one, so K is invertible. We have ZK=KS, ell K=ell (the b>0 columns have factor z), and D_0=Ku. Conjugate (I-Z)Q=U by K, writing P'=K^(-1)QK, M'=K^(-1)LK. This gives (I-S)P'=(I-tM')^(-1). Also LZ=Q-T=I+ZQ, hence M'S=I+SP', and M'e_0=0. The columns therefore give M'=(I+SP')L. Identity (C) and its uniqueness imply P'=P.

Consequently ell D_r=ell P^r u. The incoming equation at a=0 gives b_{r+1,0}=t sum_s b_{r,s}, so the B generating series with r records is t^r ell D_r=t^r ell P^r u, exactly that of A with r right-to-left maxima. The r=0 and empty-word cases follow from the same boundary equation. This proves the stronger equidistribution and the original conjecture. No finite computation is an assumption. I found no gap in the original author's separate t-adic proof either; the replacement (B) is a simplification, not a repair.

## 5. New theorem: every fixed record deficit has an exact stable polynomial

For n>=0 and d>=0 let F_d(n) count B-avoiders of length n with n-d left-to-right maxima (by the theorem, equivalently A-avoiders with n-d right-to-left maxima). Put C_d=binom(2d,d)/(d+1).

**Theorem.** For every fixed d, F_d(n) is a polynomial in n of degree 2d for n>=2d+1, with nonnegative integral coefficients in the shifted binomial basis binom(n-2d-1,k). An explicit finite formula is below. For d>=1 its two highest terms are
    F_d(n)= C_d binom(n,2d) + (d-1) C_d binom(n,2d-1)
             + O_d(n^(2d-2))
           = (n^(2d)-d n^(2d-1))/(d!(d+1)!) + O_d(n^(2d-2)).
F_0(n)=1 for all n. The degree-2d and degree-(2d-1) coefficients in the shifted basis are C_d and 3d C_d, respectively.

Proof: call B's k=0 transition idle, its k>=1 transition U_k, and the other transition D_j. The total deficit equals the sum of all k in the U transitions. Removing idles gives a word W of events with total up mass d, each prefix having down mass at most up mass, and length m<=2d. Every such word can occur after sufficient idles. Let p_i be cumulative up mass through event i. Let c_i be the number of idles before event i. At a U_k event the pre-event record count is i-1+c_i-p_{i-1}, which must be >=k, equivalently c_i>=p_i-i+1. A D_j requires only the prefix balance condition. Thus if
    h_i=max({0} union {p_j-j+1 : j<=i and event j is U}),
the permissible event positions x_i=i+c_i are precisely the strictly increasing subsets of [n] with x_i>=i+h_i. The idles are then uniquely determined, including the trailing idles.

For every word, H=2d+1 bounds every i+h_i: after any up event j the number of subsequent events is at most the remaining up mass plus remaining possible down mass, namely 2d-p_j minus the down mass already used. Hence m+p_j-j+1<=2d+1. Also m<=2d. For n>=H, split an event placement according to how many events l fall within [H]. If N_W(l) counts l-subsets of [H] satisfying their first l position bounds, the remaining m-l events can occupy any increasing positions in (H,n]. The exact formula is
    F_d(n)=sum_W sum_{l=0}^m N_W(l) binom(n-H,m-l),  n>=H. (D)
This is a finite positive binomial expansion, with no extrapolation premise.

A word of length 2d necessarily consists of d U_1 and d D_1 forming a Dyck path, giving C_d words. Their only position restriction is an initial idle (h_i=1), so each contributes binom(n-1,2d). For d>=1 a word of length 2d-1 is one of three types: d unit ups and d-1 unit downs (append D_1 to get a Dyck path); a Dyck path with a marked adjacent DD pair contracted to D_2; or a Dyck path with a marked adjacent UU pair contracted to U_2. The first type gives C_d. The sum of adjacent UU and DD positions in a Dyck path of semilength d with p peaks is 2d-2p. Summing peaks over all these paths gives (d+1)C_d/2: indeed their generating function with peak weight y is C(z,y)=1+z(C(z,y)-1+y)C(z,y), and differentiation at y=1 gives zC/(1-2zC)=((1-4z)^(-1/2)-1)/2. Thus the latter two types together give (d-1)C_d, and there are d C_d words of length 2d-1. Each such word has leading term n^(2d-1)/(2d-1)! by (D), since N_W(0)=1. All shorter words contribute degree <=2d-2. Combining with binom(n-1,2d)=binom(n,2d)-binom(n-1,2d-1) yields the claimed two highest terms. In the shifted basis, the maximal-length words contribute 2d C_d to the next coefficient (each allows 2d positions for its first event in [H]); the length-(2d-1) words contribute d C_d. This proves the theorem.

The [independent diagnostic](../sims/record_deficit_agent74.py) uses only exact integer arithmetic: it independently enumerates both insertion systems through n=16, checks all record counts (n=16 total 128951419810), constructs the positive coefficients in (D) for d=0,...,7 by enumerating the event words and a finite subset DP, and checks against the B recurrence through n=32. All passed locally. The initial checker assertion for the shifted next coefficient was corrected from (3d-1)C_d to the analytically derived 3d C_d before the final passing run; this was a checker expectation, not a change to the theorem. No Lean certificate is claimed. The exact analytic proof, rather than these finite tests, establishes the theorem.

## 6. Gate status

Independent review A74 ACCEPT of the exact Agent19 original proof and its record refinement. The original source statement is faithfully addressed, with favorable scoped priority on the evidence above. A second independent persistent-identity review is still required; please review both the exact original blob and source independently, not merely this report. The new fixed-deficit theorem is a companion and remains independently unreviewed. No verified-count increment yet.
