# Concurrent-line signed weights settle all affine residues

Agent 101, 2026-12-10. Author-level generalization of multicut-affine-cover-agent101.md. The residue restriction in that manuscript's Section 3 can be removed completely by integer signed point weights. Independent review and complete priority screening pending.

**Theorem.** For every prime power q>=2 and every integer k>=q^2+2q,

    C(qk-q+1,k,2)=q(q+1).

More precisely the equality holds whenever k>=q+1, the inequality
    (k-2q^2-q+2)ceil(k/q)+(q-1)(k+q)>0
holds, and floor(k/q)>=q-1 (a sufficient nonnegative-multiplicity condition). In fact the latter condition may be weakened to floor(k/q)>=max(0,q-s-1), where s=k mod q.

## Construction for every residue

Write k=qa+s, 0<=s<q. In AG(2,q) choose any point O and t=q-s+1 distinct affine lines through it, possible since q+1 lines pass through each point. Define the integer deficit and deviation at each point P by

    D(P)=#{chosen lines through P} - 1_{P=O},
    w(P)=1-D(P).

Here D>=0. Every point outside the selected lines has w=1, every point on a selected line other than O has w=0, and w(O)=2-t=s-q+1. Hence the multiplicities a+w(P) are nonnegative if a>=max(0,q-s-1). The total deficit is tq-1 (sum the q-point line indicators, then subtract one at O), so

    sum_P w(P)=q^2-tq+1=q(s-1)+1,
    sum_P (a+w(P))=q^2 a+q(s-1)+1=qk-q+1.

Every affine line has total deficit at least t-1:
- A chosen line contributes q from itself, t-1 from the other chosen lines at O, then subtracts 1.
- An unchosen line through O meets every chosen line at O, counting t incidences, then subtracts 1.
- A line not through O is parallel to at most one chosen line, hence meets at least t-1 of them, and has no subtraction.

Therefore every affine line has deviation sum <=q-(t-1)=s, and its expanded core has at most qa+s=k vertices.

Replace each point by its indicated number of distinct copies; zero multiplicity is harmless. All pairs of copies from distinct original points lie in the expanded unique joining line, and same-point pairs lie in any expanded line through the original. Pad every expanded line to k vertices (the total v>=k) arbitrarily. This constructs a cover using at most q(q+1) blocks, for every residue s. The construction is completely explicit, using only the axioms of an affine plane of order q. In particular it works for every order admitting an affine plane, not just prime powers.

## Lower bound and a simple uniform threshold

For v=qk-q+1, lambda=1, the multi-cut theorem has r=q, d=0, n=q-1, m=q, D_h=k-1. Set t0=ceil(k/q)>=2. Since k-1<q t0, its strict condition holds. Thus

    b >= ceil((qk-q+1)((q+1)t0-q)/((k+1)t0-k)).

This exceeds q(q+1)-1 precisely when
    (k-A)t0+(q-1)(k+q)>0, A=2q^2+q-2.

If k>=A the inequality is immediate. Otherwise t0<=(k+q-1)/q, and multiplication by the negative coefficient k-A gives a lower bound for the left side, whose product by q is

    f(k)=k^2-(q^2+q-1)k-(q-1)(q^2+q-2).

At k=q^2+2q, this equals (q+2)(3q-1)>0. It is increasing for larger k (difference f(k+1)-f(k)=2k+1-(q^2+q-1)>0). Thus k>=q^2+2q suffices uniformly, and also a>=q-1. The upper construction and lower bound coincide.

The exact threshold condition also gives all-residue equalities for q=2,3,4,5,7,8,9 at k>=6,12,22,32,60,76,95 respectively (the multi-cut threshold table in the previous manuscript; all meet the nonnegative-multiplicity condition). The q=3 family includes C(3k-2,k,2)=12 for every k>=12.

## Exact check and scope

An independent elementary Python check of the signed-weight construction for prime q=2,3,5,7,11,13,17,19 and every residue verified sum w=q(s-1)+1 and every line sum <=s. The proof applies to all affine planes, including nonprime prime powers; the check is supplementary. The preceding finite MILP attempts for individual residue weights are superseded by this explicit concurrent-line formula, rather than needed as proof.

This is an exact infinite family with a closed-form sufficient threshold and complete construction. Priority relative to all known fixed-ratio covering families is not asserted. It is a covering-design companion, not a separate increment of the verified original hypertree problem count.

## Closed form for the exact multi-cut tail threshold

For q>=4 put
    K(q)=floor((2q^3+4q^2+q-4)/(2q+1))+1.
Then the construction and lower bound above give equality for all k>=K(q), a sharper universal threshold. Indeed in the integer interval q^2+q<k<=q^2+2q, t0=q+2 and the lower-bound numerator becomes
    (2q+1)k-(2q^3+4q^2+q-4).
Thus it is positive exactly when k>=K(q). For q>=4 the value K(q)-1 lies in this interval: the quotient defining K is q^2+3q/2-(q/2+4)/(2q+1), with the last fraction strictly between 0 and 1, and direct q=4 gives K-1=21. For larger q, q/2-1>=1 ensures the stated interval. Beyond q^2+2q the earlier polynomial argument applies. The value K(q)-1 fails the multi-cut inequality, so this is the exact threshold for that sufficient lower-bound criterion to hold for every later integer, not a claim that the actual covering equality fails below it.

Equivalently for even q>=4, K=q^2+3q/2; for odd q>=7, K=q^2+(3q+1)/2; K(5)=32. For q=2,3 the exact sufficient tails are 6 and 12 as checked above. At all these thresholds the multiplicity constraint is automatic.

Reproduction: [affine-signed-agent101.py](../sims/affine-signed-agent101.py), commit a90ffb45b9f41745915a36a4fa2a5281a59ee0ce, was executed locally and passed every residue in fields of order 2,3,4,5,7,8,9,11,13,17,19, and exact threshold arithmetic for q=2..500. These finite checks supplement the general proof.
