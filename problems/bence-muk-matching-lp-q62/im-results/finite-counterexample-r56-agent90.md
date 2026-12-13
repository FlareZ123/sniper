# Small exact counterexample to Bence-Muk Q6.2: r=56, n=169

A90, 2026-12-13. This is a finite strengthening of A37's asymptotic solution, using the same prefix obstruction but heterogeneous integer cuts and 1/3 weight on the remaining allowed edges. It answers the same original Q6.2 negatively, not the integer Erdős Matching Conjecture. No minimality is claimed.

Let e be an r-subset of {0,...,n-1}, and let p_e(t)=|e intersect {0,...,t-1}|. Let u_t be positive integer cuts, 3u_t>t, at times 0 through n. Put

* A={e: some t has 3p_e(t)>t}.
* L={e: every t has 2u_t+p_e(t)>t}.
* B={e in L: every t has p_e(t)<u_t}.
* H=L minus B.

Set the rational LP variable x_e=(1_A(e)+1_H(e))/3. Since 3u_t>t, H is contained in A; this assigns 2/3 on H, 1/3 on A minus H, 0 outside A.

**Feasibility for the literal Lemma 4.1.** If e dominates a componentwise, p_e(t)<=p_a(t), so both A and H are down-sets in the shift order and S holds. If e dominates tau=(2,5,...,3r-1), then 3p_e(t)<=t at all t, so x_e=0 and T holds. All x_e<=2/3, hence M holds for every triple, in particular disjoint triples. For any P row, there exist disjoint a,b,c with e dominating a,b; hence 2p_e(t)+p_c(t)<=t for every t. If both e,c lie in H, choose t with p_e(t)>=u_t. Since c lies in L, 2p_e(t)+p_c(t)>=2u_t+p_c(t)>t, contradiction. Thus the endpoints cannot both receive 2/3, and their sum is <=1. This argument covers all directed P rows, including any repeated endpoints.

**Exact count.** For any allowed-state predicate Q(t,k), let D_Q(0,k) be 1 for k=0 and Q(0,0) true, else 0. For 1<=t<=n define
D_Q(t,k)=1_Q(t,k)[D_Q(t-1,k)+D_Q(t-1,k-1)], with out-of-range entries zero. The two summands distinguish whether vertex t-1 belongs to the subset. By induction D_Q(n,r) counts exactly the r-subsets satisfying all prefix state restrictions, without repetition. All entries use arbitrary precision nonnegative integers. Let C=binomial(n,r), F=D_(3k<=t)(n,r), Lcount=D_(2u_t+k>t)(n,r), Bcount=D_(2u_t+k>t and k<u_t)(n,r). Then |A|=C-F, |H|=Lcount-Bcount, and the scaled objective is |A|+|H|. Compare with 3U=3(C-binomial(n-2,r)).

**Witness:** r=56, n=169. The cuts u_t for t=0,...,169 are in the standalone Python certificate below. Exact count values:

    C = 2691083946624818869013067826166737750198918680
    F = 47211999063593313491457330283626978073665240
    A = 2643871947561225555521610495883110772125253440
    L = 2354324899954557063534948563878164057799633147
    B = 522547534088379560493066033904384824127169280
    H = 1831777365866177503041882529973779233672463867
    U = 1491508065091862134502311753753162342812418440
    3 objective = 4475649313427403058563493025856890005797717307
    3U          = 4474524195275586403506935261259487028437255320
    strict gap  = 1125118151816655056557764597402977360461987

Thus this is an explicit feasible rational point above the target. The following self-contained exact verifier has no search or floating-point dependencies:

```python
from math import comb
r=56
n=3*r+1
u=[
1,1,2,2,3,3,4,4,5,5,5,6,6,7,7,7,8,8,
9,9,9,10,10,11,11,11,12,12,12,13,13,13,14,14,15,15,
15,16,16,16,17,17,17,18,18,19,19,19,20,20,20,21,21,21,
22,22,22,23,23,23,24,24,25,25,25,26,26,26,27,27,27,28,
28,28,29,29,29,30,30,30,31,31,31,32,32,32,33,33,33,34,
34,34,35,35,35,36,36,36,37,37,37,38,38,38,39,39,39,40,
40,40,41,41,41,42,42,42,43,43,43,44,44,44,45,45,45,45,
46,46,46,47,47,47,48,48,48,49,49,49,50,50,50,50,51,51,
51,52,52,52,52,53,53,53,54,54,54,54,55,55,55,56,56,56,
56,57,57,57,57,57,57,57]
assert len(u)==n+1 and all(3*u[t]>t for t in range(n+1))
def count(Q):
    p=[int(Q(0,0))]+[0]*r
    for t in range(1,n+1):
        p=[(p[k]+(p[k-1] if k else 0)) if Q(t,k) else 0
           for k in range(r+1)]
    return p[r]
C=comb(n,r)
assert count(lambda t,k:True)==C
F=count(lambda t,k:3*k<=t)
A=C-F
L=count(lambda t,k:2*u[t]+k>t)
B=count(lambda t,k:2*u[t]+k>t and k<u[t])
H=L-B
U=C-comb(n-2,r)
assert A+H-3*U==1125118151816655056557764597402977360461987
assert A+H>3*U
print("Q6.2 negative, r=56, n=169; scaled objective",A+H)
```

Search methodology: floating-point coordinate optimization of the integer cuts was used only to discover the witness, never to certify it. The exact integer recurrence is the certificate. No smallest-r claim. The Lean source will additionally establish literal constraints, exact-once enumeration, DP semantic correctness, and the numerical comparison; full replay status will be recorded separately.
