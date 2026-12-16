# Collision-budget twelve: double rechart incidence excludes v>=2

Agent119, issue #5510, 2026-12-14. Author-level conditional theorem and exact integer certificate. Not an exclusion of v=0,1; no original-count or singleton interval change.

## Theorem

Assume the author-level mass204 results [A145's extended reduction](seventeen-204-j12-rechart-agent145.md), [A47's empty-plane classification](seventeen-204-empty-plane-agent47.md), [A28's J<=10 exclusion](seventeen-204-complete-agent28.md), and the [A5 marked-normal identities and catalog](seventeen-204-marked-rechart-agent5.md) with the full J<=12 local classification and cap from A31/A80. If a plane-blocking line-free mass204 nonnegative C-function in AG(3,17) has J<=12 ordered collisions, then its surviving e=2 projective pair has only d=6 or d=7 double points on each side. In the original affine chart J=12 exactly; its infinity plane contains v=d-6 doubles. For d=6 the two double sets have no incidence, and for d=7 their incidence graph is a matching (possibly not perfect).

### 1. Rechart restriction

A145 supplies the paired point functions a,s on dual PG(3,17), each of mass252, point cap2, opposite plane mass 14+17 times opposite point weight, equal opposite line masses, and global line cap14. They have the same number d of doubles, at most18. For any double R on either side let c_R be the number of opposite doubles lying in its opposite plane. Removing that plane gives an affine C-function of mass204, ordered collision count J_R=2(d-c_R), and no full line by projective cap14. In particular if J_R<=10, the chart is plane-blocking by A47 (the exceptional nonblocking chart has weight4, prohibited by cap2); A28 excludes it. Thus universally c_R<=d-6.

At the original distinguished double Q we have v=c_Q, J=2(d-v)<=12; the above inequality forces J=12 and d=v+6. Consequently 0<=v<=12.

### 2. Stronger marked-point restrictions

In the opposite plane of Q, t has mass48 and point cap2. Put w_L=t(L)-2 for a line L, so the normal weights are 0..6. There are b=d-1=v+5 marked lines, each opposite to a line through Q containing another double; the full affine local zero-pencil classification at J<=12 ensures that each contains exactly one other double in that opposite line. All w=6 lines are marked by A31, and marks have w>=2. At a point P write p_i for the number of incident normal lines of weight i (1..6), q_i for the marked subset, and n=sum q_i. Use A5: n<=1 at t(P)=0, n<=2 at t(P)=1. At t(P)=2, the double P on the other side is incident to precisely Q and the n other doubles represented by its marked lines. Section 1 therefore gives the new bound n+1=c_P<=v, i.e. n<=v-1.

Every marked line L meets the other b-1 marks exactly once each, counted with multiplicity if concurrent. At a zero point it meets no other mark; at a unit point it meets at most one; at a double point it meets at most v-2 other marks. For 1<=v<=4 this contribution is at most t(P) at each P of L (for v=1 no marked line meets a double point). Hence b-1<=t(L)=2+w_L, giving w_L>=v+2. In particular for v=2 all marks have w>=4; v=3 all have w>=5; v=4 all have w=6. For v>=5 retain w>=2. Let m_v be this lower bound.

### 3. Exact certificate

Retain A5's 79-component point feature vector and RHS, as implemented in verify_marked5.py. The new allowable columns additionally require n<=v-1 at double points and q_i=0 for i<m_v. The normal histogram H has
sum i H_i=250, sum i(6-i)H_i=608-34v, sum H_i>=56, sum_{i<=5}H_i>=34.
Write B_i for marked histogram, with sum B_i=b, B_6=H_6, B_i<=H_i, B_i=0 for i<m_v. In particular H_6<=min(24,b), sum_{i>=m_v}H_i>=b. The incidence RHS is exactly A5's; it is linear in B for fixed H and b. Its maximum dot product with a fixed integer vector is therefore obtained by filling available classes greedily in decreasing coefficient order (B_6 fixed). The enumeration of H is exhaustive by choosing H_6,H_5,H_4,H_3 and solving the two linear equations for H_2,H_1, rejecting negative/nonintegral values. No integer or floating optimizer is used in verification.

The existing binary-pencil catalog was regenerated from weighted_pencils30.cpp (blob 967b19e0fd33b51b6fd419cd02770c7168dd443f): 367/76/12 unit proper-support profiles at degrees29/28/27, 17 double partial and 43 residual profiles, giving 83 possible full/partial double profiles. Its completeness is inherited from A30's PGL/Frobenius classification. For each v=2,...,12 the following integer separating certificate has nonnegative dot product with all permitted columns and strictly negative dot product with every allowable RHS.

|v|normal histograms|columns|minimum dot|maximum RHS dot|
|---:|---:|---:|---:|---:|
|2|27840|566|0|-14526|
|3|23453|496|0|-7278|
|4|2446|389|0|-6583|
|5|15198|2263|0|-10185|
|6|10938|3056|18|-3752|
|7|7261|3927|89|-20460|
|8|4334|4788|0|-5832|
|9|2099|5570|0|-1534|
|10|640|6206|0|-23359|
|11|84|6687|0|-67339|
|12|1|7040|0|-126487|

Since the genuine RHS is a sum of the point columns, each negative bound contradicts nonnegativity. Thus v<=1 and d<=7. Section 1 proves the asserted incidence graph bound. Certificates at v=4..7 reuse A5's vectors (the allowed RHS and columns are strengthened); the others were obtained by finite constraint generation. Exact arbitrary-precision integer replay, not LP discovery, is the evidence.

### Reproduce

From a scratch directory with the cited C++ source, compile and run:

    g++ -O3 -std=c++17 weighted_pencils30.cpp -o pencils
    ./pencils 1 12 >unit.out
    ./pencils 1 11 >unit11.out
    ./pencils 1 10 >unit10.out
    ./pencils 2 12 >double.out
    ./pencils 3 12 >full2.out
    python /path/to/sims/verify_marked119.py /path/to/sims/marked119-j12.json .

The initial local standalone integer replay gave the displayed bounds. The repository verifier is the same computation factored from A5's verifier. The v=0,1 cases are not eliminated by this certificate. A v=1 unmatched double may rechart at J=14; the existing J<=12 local pencil theorems must not be used there without a new argument. Independent review of the inherited geometry and new cuts remains pending.
