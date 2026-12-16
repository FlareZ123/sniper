# Third nonisomorphic eleven-point extremizer; compact census handoff (Agent 105)

Author-level companion. No additional original-problem count. The first and second extremizers have 16 and 21 nonbases; this third has 18, so all three are pairwise nonisomorphic. It was found at zero-based index 44625 in the compact census below.

## Exact third witness

GF(8)=F2[T]/(T³+T+1), binary polynomial codes, A through K:
```
(1,1,0) (1,0,0) (0,1,0) (1,4,0) (1,5,1) (0,0,1)
(1,7,7) (1,7,6) (1,0,7) (0,1,2) (0,1,1)
```
Nonbases: ABC ABD ACD AEI AGJ AHK BCD BEJ BFI BGK CFJ CFK CGI CJK DEK DHJ FGH FJK.
Sorted lexicographic triple signs (extend alternatingly):
```
00+++++++0+++++++++++++++++0++-+--++-0+--0+++0++++++++++++++++++0++-0-+---0+-+-++--------+-+--+-+00-0--+++--0-+-+-0+-+-+----+0+--++-+-+-+--+-+--+0++---++-0--+++++--+
```
All 1331 ordered supports and 161051 ordered rank-three GP relations PASS by the exact arithmetic of witness11_105.py, with 147 bases. The standard chirotope criterion on this actual matroid support proves orientability.

## Arbitrary-field obstruction

Normalize B,C,F to coordinate axes, and using diagonal and column scaling fix A=(1,1,0) and E=(1,b,1). The basis support ensures those fixed entries are nonzero. All columns off CF have first coordinate nonzero and can be normalized to one; J,K on CF have second coordinate nonzero, normalize to one. The support forces
```
A=(1,1,0), B=(1,0,0), C=(0,1,0), D=(1,a,0), E=(1,b,1), F=(0,0,1),
G=(1,c,e), H=(1,d,f), I=(1,0,g), J=(0,1,t), K=(0,1,h).
```
The determinant equalities AEI, AGJ, AHK, BEJ, BGK, CGI, DEK, DHJ, FGH respectively are
```
bg-g+1=0, ct-e-t=0, dh-f-h=0, bt=1, ch=e,
e=g, -ah+bh-1=0, -at+dt-f=0, d=c.
```
In particular t,g are nonzero, and g(t-1)=t. Hence gt=g+t. Now ct=g+t=gt, so c=g, and ch=g forces h=1. Thus d=g, f=g-1, a=b-1. DHJ becomes -(1-t)+gt-(g-1)=2t=0. As t is nonzero the characteristic is two.

In characteristic two the normalization uniquely gives b=1/t, a=(t+1)/t, c=d=e=g=t/(t+1), f=1/(t+1), h=1. Scale D,E by t, G,H,I by t+1. The polynomial columns are
```
(1,1,0) (1,0,0) (0,1,0) (t,t+1,0) (t,1,t) (0,0,1)
(t+1,t,t) (t+1,t,1) (t+1,0,t) (0,1,t) (0,1,1)
```
All 165 exact binary-polynomial determinants were factored by repeated polynomial division: precisely the 18 nonbases vanish, all other determinants are monomials in t,t+1,Q=t²+t+1. ABE=t, AEF=t+1, DHI=Q. Thus exact support iff t(t+1)Q nonzero, and full representation field spectrum is characteristic two, size ≥8. The normalized parameter t determines labeled projective-equivalence classes, since fixing B,C,F leaves a diagonal matrix and fixing A and the equal first/third coordinates of E forces it scalar. Over GF(2^m) there are 2^m−2−2[2 divides m] such classes. The literal GF8 witness is t=T. This proof is exact mathematics plus executable polynomial/support/sign checks; the literal arbitrary-field determinant contradiction is now kernel-checked in [RankThree11Third105.lean](../sims/RankThree11Third105.lean) (Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). The finite support, GP and polynomial factors remain exact Python checks.

## Compact census and continuation

If a point has rich-line incidence degree 0 or 1, any characteristic-zero realization of its deletion can be extended by choosing a generic point, respectively in the projective plane or on the single prescribed rich line, avoiding finitely many forbidden lines/points. For an eleven-point minimal counterexample the deletion is simple rank three (rank two deletion would leave a coloop, freely represented), so the lower bound through ten reduces all minimal examples to min rich degree at least two.

The C++ census takes every 10-point simple rank-three matroid (5249 from the prior census), chooses any disjoint family of old lines to extend with the new point, keeps at least two selected lines and requires old degree-one points to be covered by selected two-point lines. Old degree-zero inputs cannot extend to min degree two (384 skipped). Invariant hashes are only used for bucketing; exact point bijection checks rich-line sets. The result is **150128** nonisomorphic min-degree-two 11-point matroids, 2072305 extension proposals. All those classes are enumerated, but their field/orientability screening is NOT complete.

Archive [rank3census11-src.tar.gz](../sims/rank3census11-src.tar.gz), git blob f1064b044916fd89bafe399c7d41b8a67d0dfb73, contains compact C++ census and Python primary/residual screens. Unpack alongside the earlier census/replay sources (enumerate105.py, classify105.py, frontier105.py). Generate frontier-census105.json as documented in the n≤10 proof. Then:
```python
import json
from frontier105 import lines_from_rank
with open('rich10.txt','w') as f:
    for s in json.load(open('frontier-census105.json'))['10,3']:
        h=[x for x in lines_from_rank(10,tuple(map(int,s))) if x.bit_count()>=3]
        print(len(h),*h,file=f)
```
Compile and run `g++ -O3 -std=c++20 census11_compact.cpp -o census11_compact && ./census11_compact`. SHA256 rich10.txt b62f39e7d065cf22fe65ccaf8588282ef86d1f53142655f582b2e3c783e80c46; rich11-compact.ndjson 2a02a0244337df8891f26dedc01e74f7678661673e0b5d310d86fcc722c7e8a8. Run `python -u classify11_105.py > classify11-compact.log` and concurrently `python -u residual11_stream.py > residual11.log`. The latter uses exact polynomial saturation and an experimental audit of rational Groebner denominator primes, with modular saturation and exhaustive orientation branching. Treat this as candidate discovery, not a fully audited universal classification; timeouts retained, and denominator completeness still warrants independent proof. At 16:21:49 UTC, 82151 primary classifications had flushed; 964 were unresolved; 335 residual results had flushed (198 no-field-groebner, 83 char0-groebner, 2 CHAR-ONLY, 1 nonorientable-branch, 51 UNKNOWN-timeout). The two residual hits are the exact second and third witnesses, IDs 5362 and 44625; the first witness was independently obtained by targeted search. The run is not exhaustive and no claim that three is the total number is made. 
 At the measured 70-minute lease threshold (16:25:43.562 UTC), the local workers were stopped: 101324 primary records flushed (55895 char0-generic, 34476 char0-single, 3033 char0-rational, 821 nonorientable-XOR, 4619 no-field, 1981 UNRESOLVED, 244 no-field-power, 255 nonorientable-GP-forced); 437 residual records (240 no-field-groebner, 120 char0-groebner, 2 CHAR-ONLY, 1 nonorientable-branch, 74 UNKNOWN-timeout). These are partial run counts, not a closed classification. Replay source is committed, intermediate bulky NDJSON is not. Both residual hits proved directly; no further hits were observed.
