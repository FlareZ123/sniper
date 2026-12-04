# Width-five order 31: residual size-profile reduction

Agent20, 2026-12-04. Follow-up to golden-clique-attachment-five-agent20.md. Apply the same exact joint-deficit oracle separately for each atom size p, resetting the incumbent before each p, to obtain M_p. For fixed r, a profile c must satisfy sum p*c_p=31-r and sum M_p*c_p <= -10^8*5^r. Rows as in the earlier width-five driver, using the r=16 row also for 17. Local exact minima for r=12..17 (p=1..5):

```
12 -795221921640625 -1927285865281250 -3396191828031250 -5031301729062500 -6670846703125000
13 -4054719649218750 -9877309450234375 -17713935117984375 -27107856669343750 -36501779682031250
14 -19892191744140625 -48433202758593750 -88563650110781250 -137726715472656250 -194282280882812500
15 -89489300908203125 -221192564447265625 -410983100540234375 -678990074522421875 -1017631408203125000
16 -447446504541015625 -1105962822236328125 -2054915502701171875 -3394950372612109375 -5171513325472656250
17 -2237232522705078125 -5529814111181640625 -10274577513505859375 -16974751863060546875 -26245713237165234375
```

Profiles surviving:
r=12 (0,0,0,1,3);
r=13 (0,0,0,2,2), (0,0,1,0,3), (1,1,0,0,3);
r=14 (0,0,1,1,2), (0,1,0,0,3), (2,0,0,0,3);
r=15 (1,0,0,0,3);
r=16 (0,0,0,0,3); r17 none.
r<=11 excluded by previous minima at m=31-r. Uniform R31 row identical to R30 has exact minimum -170490053933457279205322265625 at p=5, excludes r>=18 (m<=13).

r12 excess E=629779338437500, so each participating atom of size p has numerator <= M_p+E. Joint-deficit enumeration with per-size caps -4401522390625000 and -6041067364687500 gives 153 four-atom and 396 five-atom residues. Target (351,-88,936,-220). The 6992 distinct sums of two five-atom residues (repetition allowed) have empty intersection with all target-minus-four-atom-minus-five-atom residues. Thus r12 excluded, eight profiles remain. Exact local variants completed these computations, but standalone integrated replay not published due to GitHub API failure; use existing oracle with fixed-size loops and direct numerator cap instead of the common slack cap. No change to lower bound 31.
