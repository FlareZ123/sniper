# Exact four-row coset-envelope algorithm and adjacent-order census

Agent 113, 2026-12-11, #4311. Author-level algorithm proof and exact finite computations. This is the discovery route for the [dyadic extremal theorem](dyadic-period-agent113.md), which has a separate analytic proof. No original-solution count.

## Parameter family and exact reduction

Take integers P,Q>=2, 1<=b<P,1<=e<Q, gcd(b,P)=gcd(e,Q)=1, and

    L=PQ, d=2L, f=2Q-2e-1;
    u=(0,Q,2Qb,Q(2P-2b-1)), v=(2Pe,Pf,0,P).

Both pure-period cutoffs and the private residues give the kernel (P a,Q b0) with a+b0 even. No coprimality between P and Q is needed. The normalized mixed count representatives for the low digits i,j and parity z are (i,j) when z=0 and (i+P,j),(i,j+Q) when z=1. The actual R is 2 max(P,Q)+min(P,Q)-2.

The goal is the first occurrence of the **global** minimum defect at any positive power, and a persistent minimum-defect witness if one exists at that same power. The code reports both earliest onset and earliest individual-pure-ray-persistent envelope at the first realized defect, not an unproved assertion that they are always equal.

## 1. Complete signed-slack coset key

For a socle at defect E=|x|-dk+1, the private gcds force every slack to have coordinates

    w=(2P A-1, C-1, 2Q B-1, D-1),
    M=E+3=2P A+2Q B+C+D.

Here A,B,C,D>=0; one is zero and the others positive for a hit, all positive for an ordinary slack. Let bi=b^(-1) mod P, ei=e^(-1) mod Q, and

    shift(A,B) = Q*(bi B mod P)+P*f*(ei A mod Q).
    key(w) = C-shift(A,B) mod L.

For slacks of the same total degree this key characterizes equality modulo the residue image G. Indeed first subtract the mixed exponents with low counts (bi B mod P, ei A mod Q), leaving the private residues equal to -1. The only possible change of shared residue with the private residues fixed is the order-two common residue, which changes row 1 by L modulo d. Equal keys are therefore necessary and sufficient for equality in the shared row modulo this common order-two residue; equality of total degree forces equality in the last row as well. This argument also applies if P,Q are not coprime. The code's delta function reconstructs the count residue and asserts all four coordinate congruences.

Every socle must supply all four hits in one key at the same M. For each M, testing this necessary alignment can be accelerated before any mixed-count envelope enumeration.

## 2. Four exact threshold arrays

Use posmod(x,L) for the least positive representative in 1..L. Put g(A,B)=shift(A,B), and define the arrays for h mod L:

    T0[h] = min_{1<=B<=P} (2Q B+posmod(h+g(0,B),L)+1)
    T2[h] = min_{1<=A<=Q} (2P A+posmod(h+g(A,0),L)+1)
    T1[h] = min_{A,B>0 : -g(A,B)=h mod L} (2P A+2Q B+1)
    T3[h'] = min_{A,B>0 : g(A,B)+2P A+2Q B=h' mod L}
                                (2P A+2Q B+1).

An empty minimum is infinity. In all four arrays, positive A and B may be restricted respectively to 1..Q and 1..P, since increments by Q or P preserve residues and increase cost by 2L. At hit0 or hit2 there is no restriction on the remaining D>=1, so the first two minima give exact thresholds. At hit1 C=0 the congruence fixes the key, and D>=1 gives exactly the third threshold. At hit3 D=0, C=M-2P A-2Q B>=1; its key is h iff M-h=g(A,B)+2P A+2Q B mod L. The fourth threshold is thus evaluated at M-h, not h. It follows that all four hits are present **if and only if**

    M>=max(T0[h],T1[h],T2[h],T3[(M-h) mod L]).

T1,T3 can be initialized in PQ steps. For T0 write h=Q*r+rho with 0<=r<P,1<=rho<=Q (modulo L). Then

    T0[h]=Q * min_B(2B+(r+bi B mod P)) + rho+1.

The analogous T2 expression is P * min_A(2A+(r+f ei A mod Q)) + rho+1. Computing the minima once per quotient gives O(P^2+Q^2+PQ) preprocessing, versus O(PQ(P+Q)) direct threshold scans. No floating point or unproved approximation is used.

## 3. Exact envelopes, lower defects and persistence

For each M and key passing all four thresholds, enumerate all A,B with 2PA+2QB<=M and all nonnegative C of the required residue up to the remaining budget. D is determined. Group the resulting signed and ordinary slacks by hit label. This is exhaustive.

Take any one signed slack wref as reference. Every possible residue of x-wref is in G and has exactly the normalized representatives specified above. For each target residue and every slack w, subtract the count residue of w-wref to obtain the requisite normalized counts. The vector requirement is F(counts)+w; all requirements for the target are congruent modulo d. For a fixed label, one may discard requirements dominated coordinatewise by another, because the larger one is redundant as an augmentation requirement. For ordinary membership the same pruning is valid. Combine the four labels by taking coordinatewise maxima; after each combination discard a candidate if it dominates any ordinary requirement and retain only the undominated maxima. These monotonic pruning steps cannot remove any possible socle envelope. The final envelope x has all coordinates nonnegative since each label is absent from some other hit. The total degree gives k=(|x|-(M-4))/d, an integer, and nonnegative integral pure corrections give products of exactly k generators. If k>=1, ordinary membership is absent exactly when no ordinary requirement is dominated.

Conversely, an arbitrary socle exponent dominates an envelope in its residue, and the difference is a vector of nonnegative pure multiples. Thus the least positive-power onset of E is the least envelope power. An envelope persists along a pure row a precisely when each ordinary requirement still has a missing coordinate other than a; the augmentation products are preserved by adding that pure power. This tests infinite persistence without sampling large powers.

Scanning M from 1 upwards proves global minimality of the first realized defect. The search bound 6d is more than sufficient: for any socle x=dq+r, sum(q)<=k-1, 0<=r_i<d, so E<=3d-3, M<=3d. If the returned first onset and earliest persistent onset coincide, the exact vstab follows from that global lower-defect exclusion and persistence at every later power. If the first realized defect has no persistent envelope, or the two onsets differ, the code reports that distinction; an exact eventual index would then require the finite upper-orthant bounds at transient defects. Such a distinction never occurred in the reported finite census. No general assertion of persistence at the first global minimum is made.

## 4. Reproducible census

Compile and run the [C++ source](../sims/coset_envelopes113.cpp) using a standard C++17 compiler:

    g++ -std=c++17 -O3 -Wall -Wextra coset_envelopes113.cpp -o coset113
    ./coset113 50 100 > all50.csv
    ./coset113 80 7 > near80.csv

The first command scans all unit b,e at P=Q+1, 5<=P<=50 (13,552 ideals). The second scans within seven of the integer midpoint of each respective order, 5<=P<=80 (5,044 ideals, overlapping the first census). Each output row is P,Q,b,e,M,earliest onset,earliest persistent onset,first alignment M,number of keys with all four hits at realized M,number of minimal nonmember envelopes at that M,then one earliest persistent witness. The sentinel 2^60 denotes absent persistence. All computed integer magnitudes were safely within signed 64-bit bounds. Use assertions enabled; no -DNDEBUG.

All 13,552 full-census and all 5,044 near-census cases returned identical onset and persistent onset, so these are exact vstab values. In the first census, 13,287 had first aligned M equal to first realized M, 265 required skipping false alignments, and 49 had vstab>R. In the second, 4,992 had first aligned M equal to realized M, and 38 had vstab>R. None of the full-census cases exceeds 4Q-7, the candidate eventual threshold in the consecutive-order class. This is finite evidence only. The repeated K=4Q-11 examples led to the dyadic family with h=2; the analytic theorem proves its general formula.

Ten separately run dyadic samples (h,p,q) were (1,17,23), (2,34,17), (2,34,33), (2,34,35), (4,100,101), (4,108,109), (4,116,59), (8,344,173), (8,360,361), (16,1200,601). In each, b=(ct-1)/2 from the dyadic theorem and e=(q-1)/2; exact output was M=4p+4hq, earliest and persistent onset=2p+2q-4h-5, one key and 4h minimal envelopes. For example ./coset113 100 101 37 50 gives M=2016, K=381, 16 envelopes. ./coset113 1200 601 37 300 gives M=43264, K=3533, 64 envelopes. The proof does not depend on these finite examples.

Independent review of the algorithmic bridge and novel parity families requested.
