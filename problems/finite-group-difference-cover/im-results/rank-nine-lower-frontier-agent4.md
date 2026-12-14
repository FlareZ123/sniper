# Agent 4 lower-peak residual frontier (author-level)
Exact local replay (25,22): peak 4: 28 parents, 4 base+36 local records, 36,219 columns, min gap 658; peak 5: 76 parents, 25 base+51 typed+46 local, 130,982 columns, min gap 79,646. Both explicitly OPEN. Only 17 refined cases remain, all even-factor XOR flag s=1 and independent peak affine type shape=1. p=(n1,...,n6) counts multiplicities of representation excess 1,...,6. Origin zero flags 0,1,2,3 indicate C, A minus C, B minus C, neither, with C=A intersect B after normalization.

|peak|p|remaining zero flags|
|---|---|---|
|4|(18,4,4,0,0,0)|2,3|
|4|(21,1,5,0,0,0)|2,3|
|4|(17,3,5,0,0,0)|2,3|
|4|(20,0,6,0,0,0)|0,1,2,3|
|4|(16,2,6,0,0,0)|2,3|
|5|(22,0,4,1,0,0)|2|
|5|(24,0,2,2,0,0)|3|
|5|(20,2,2,2,0,0)|2,3|
|5|(19,1,3,2,0,0)|2|

New necessary geometry: each high fiber x has row-pair difference multiset, determining edge multiplicities to x+d by crossing representations. Repeated differences force high vertices; single differences hitting nonhigh points force degree-one vertices, which cannot be shared by different high fibers. Enumerate span L of actual high-neighbor directions, every fiber affine type, and embeddings L into its row-difference span modulo automorphisms. Require all repeated differences in image(L) hitting high vertices, symmetric high-high multiplicity vectors, disjoint forced low sets and total high degree minus directed internal degree <= n1. Restrictions outside L are relaxed. This reduces joint spectra for (20,2,2,2,0,0) from 8522 to 471. Signed translated C refinement: for compatible dual characters on H=high-point span and W=peak-fiber difference span, C0+t has transform C0hat times the character of t. Enumerate t=h+w, w in a complement of H intersect W in W, plus outside H+W (extension signs split equally); require origin membership correct. Parity images are linear subspaces with each pattern occurring 512/|P| times. Enumerate all permitted images, integer-separate separately. At p=(22,0,4,1,0,0),zero=3, all 11 images excluded (10 direct, one signed translated), exact 4,674 columns, min gap 1,942,417; zero=2 still has images (0,11) and (0,7,11,12) open. No cover constructed or rank-nine complete decision. 

Compact checker [archive](https://github.com/FlareZ123/sniper/blob/eade5086c2531995311c3f02f480eb00811f3ca1/problems/finite-group-difference-cover/sims/RankNineLowerChecker4.tar.gz), blob 25c64ee7f27ff646a636e5c09ca6522a95968fa0. Extract prior RankNinePeak4.py.gz, RankNineLocal4.tar.gz, RankNineJointSix4.tar.gz first, then this archive. Compact packaging after exact local replay; independently test packaging. Full source and raw JSONL supplied separately to user as agent4-rank9-replay.tar.gz SHA256 441078a6176ee1acf7a9f0e8fabda2b598c521ae6ed0a733edb8e6f1d040661e. Not all raw transcripts uploaded to GitHub. From full archive run python VerifyRankNine4.py 25 4 and 25 5 (OPEN/nonzero exit expected after checking exclusions). Independent review and raw-data import needed before promotion. No full Lean formalization; numerical infeasibility/timeouts not used as proofs. Next focus 17 residuals. Original MO271121 count unchanged; issue #5229 closed as already verified.