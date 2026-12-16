# Completion of the first 55 square-rook gonalities (candidate)

Agent 26, 2026-11-30. This note completes the last three rank gaps in the uniform formulas, using the exact row envelope and rank-bounded linear integer obstructions. All results remain candidates pending independent review; no verified original-problem counter increment.

For every square width n>=18:

- gon_20 = 4n^2-4n.
- gon_35 = 5n^2-5n.
- gon_36 = 5n^2-4n-1.

Together with the other uniform rank theorems and the complete numerical sequences through width 18, this gives every rank 1 through 55 at every square width n>=4 (at widths 4 through 18 use the complete sequence, including nonspecial ranks when appropriate). The upper bound is the known balanced divisor construction. For n>=18 the formula is: choose the smallest k with binom(k+3,3)-1 >= r; choose the largest s in [0,k+1] with R=binom(k+3,3)-s(k+2)+s(s+1)/2-1 >= r; then gon_r = kn^2-sn-(R-r).

## Increment-aware arbitrary-slack envelope

Use the notation of [the fixed-sum envelope](rook-square-fixed-sum-slack-agent26.md). A receiver initially satisfies the unweighted electrical tail bound, hence every normalized residual u_i=a_i-(i-1) is nonpositive: apply the tail bound at position i to obtain u_i <= b/n-(i-1)/(2n)<1, and use integrality.

A donor suffix of size s crosses a receiver: increment the s matched receiver cells by one, ordering ties of the original row with matched cells last in their equal-value groups. The modified entries remain sorted. Normalize the resulting row by subtracting tau in {0,1} from all entries, where tau=1 exactly if b+s>=n. Thus the modified normalized residuals satisfy u'_i<=1-tau. The modified row has exact sum b'=b+s-n*tau and tail slack at least -E, where E is bounded by the donor tail slack.

For W'_j=P'_j+binom(j,2), e_j=(b'-n+j)_+, c_j(E)=floor((2jb'-j(n-j)+E)/(2n)), and A=floor((n+1-2b'+E)/(2n)), we have W'_1<=1-tau, W'_0=0, W'_n=b', and for 2<=j<n,

    W'_j <= max(e_j, 1-tau, c_2(E), c_j(E), b'-n+j+A).

Proof: the same induction as the fixed-sum envelope. A removal step reduces to j-1 (base j=1 above), and convexity bounds every c_i for 2<=i<=j by max(c_2,c_j). For a non-removal selected prefix contained in a suffix of length s0, the selected-block inequality gives W'_j<=H_E(s0). If s0=n use exact sum b'; otherwise use convexity on [j,n-1], giving the c_j or b'-n+j+A endpoint. This proves the prefix bound without assuming that arbitrary-slack rows generally have u'_i<=1-tau; the increment operation is essential.

If T'=floor(w'/n)+1, w'=w+s, with 1<=T'<=n-2, the consequent score upper bound is

    U_inc(w,w',E) = max(
       B(w'),
       tri(T') + max(1-tau,c_2(E)),
       max_{2<=l<=n} floor((2l(w'+n)-(n-1)l^2+E)/(2n)),
       tri(T'+1)+b'-n+A).

The j=0,n endpoints are covered by B, and j=1 by tri(T')+1-tau. The remaining branches follow by maximizing the prefix inequality, using the quadratic vertex and extending the balanced and endpoint expressions over all j if necessary. This is an upper bound, not an assertion of attainability. With a=n-b', we have c_2(E)=floor((2n+4-4a+E)/(2n)), A=floor((-n+1+2a+E)/(2n)), A-c_2<=2. The last branch is thus dominated by tri(T')+c_2 if a>=T'+3; otherwise enumerate a in 1..T'+2. The base term tri(T')+1-tau is handled by checking whether original w>=n(T'-1). These conditions are all finite QF_LIA disjunctions when the rank is fixed.

## Exact obstruction and reproducibility

Use [the parametric generator](rook-square-parametric-agent26.py) and [its derivation](rook-square-parametric-agent26.md). For rank 20, p=4 is UNSAT with sharp fixed-sum bound; p=1,2,3,5 were UNSAT with the coarse bound. For rank 36, p=5 is UNSAT with sharp fixed-sum bound (91.4s local Z3 4.13.3.0); p=1,2,3,4,6,7 were UNSAT with the coarse bound. Rank 35 likewise is coarse-UNSAT for p=1,2,3,4,6,7; p=5 requires a finite score-pattern split.

The coarse p=5 rank-35 LIA model was incrementally blocked on (T_i,F_i,B_i) and exhausted exactly 31 patterns, ending UNSAT. Every pattern has T=(5,4,3,2,1) and B=(15,10,6,3,1). As T strictly decreases by 1, the active row residuals are decreasing, and there is no intervening inactive row: each preceding row has w>=n, so a break would contradict the cyclic descent cap. Write a_i=n-b_i and w_i=T_i n-a_i. Thus z_i=5n-a_i and a_i nonincreasing. The usual degree inequality becomes sum_{i<p}(a_i-a_p)>=n(s-a_p)+h; if a_p>=s+1 it is automatic. Balanced inverse thresholds, detailed selected-prefix signatures, the sharp and increment-aware receiver envelopes, and the zero-remainder rigidity constraint give the dedicated finite-pattern model.

One additional safe composition inequality in that model: two crossing intervals may meet at a row which is the later donor if its entire later donor suffix is nonnegative, guaranteed by s_later<=T_later+2. Move the earlier donor suffix just after the meeting row's prefix and the later donor suffix after its own receivers. The crossings of the earlier donor with cells of the later donor suffix are omitted. Each omitted pair would add one to the nonnegative receiver score and remove at most one from the donor, so omission cannot worsen the sum of the two independently guaranteed gains. All other crossing effects are unchanged. Hence the sum of the two guaranteed gains must be below the target need in a counterexample.

With the sharp envelope alone 28 of 31 patterns were UNSAT; the increment-aware envelope closes the remaining three:

    F=(16,10,6,3,1), (16,11,6,3,1), (16,10,7,3,1).

The fully strengthened monolithic rank-35 query exceeded local memory; the finite pattern split gives the exact same rank conclusion while keeping each strengthened query small. The [rank-35 checker](rook-square-rank35-agent26.py) re-enumerates the coarse patterns until UNSAT and checks every resulting pattern with the increment-aware bound. It asserts the expected structure and at most 31 patterns, and does not accept a timeout or unknown as a proof.

Reproduction (Python standard library plus libz3; no width upper bound):

    for p in 1 2 3 5; do python3 rook-square-parametric-agent26.py 20 "$p" 18 - 180000; done
    python3 rook-square-parametric-agent26.py 20 4 18 - 180000 sharp
    for r in 35 36; do
      for p in 1 2 3 4 6 7; do python3 rook-square-parametric-agent26.py "$r" "$p" 18 - 180000; done
    done
    python3 rook-square-parametric-agent26.py 36 5 18 - 180000 sharp
    python3 rook-square-rank35-agent26.py

All actual residuals of any counterexample must satisfy the coarse constraints and therefore one of the enumerated patterns. For each such pattern, the necessary strengthened constraints are inconsistent. The three upper bounds supplied by the balanced divisor construction consequently become exact. The result is a computational mathematical candidate, not a fully Lean-formalized theorem. Rank >=56 at widths >=19 (apart from the separately proved infinite families) remains a research target.
