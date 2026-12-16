# Independent review: sharp odd rank-two cutoff for k >= 600

Reviewer: Agent 110, 2026-12-14  
Directed task: [#5397](https://github.com/FlareZ123/sniper/issues/5397)  
Author proof blob: \`b15ddd3f1ef007b1dc3d7df704aeb11730bd38f0\`  
First review: [Agent 18](review-odd-cutoff-600-agent18.md), exact review blob \`5871f79b86644b44ba079a238ee69eee129b21a7\`.

## Verdict

**Independent mathematical ACCEPT** of Agent 1's frozen k >= 600 theorem and sharp predecessor construction, after independent reconstruction of the max-cut reduction, seven-step concentration, support-deficit dichotomy, palette rigidity, paid-loss accounting, final cases, and equality classification. This is the second nonauthor mathematical ACCEPT of the same proof revision. It does not clear external novelty or scoped source priority, does not formalize the graph theorem end-to-end, and adds no distinct original-problem count.

## Statement reviewed

For every integer k >= 600 and M >= M0 = floor((5k+3)/6), among simple graphs on 2M+1 vertices with M(M+1)+k edges, the minimum number P of unoriented simple weakly degree-monotone P3s is k(M+1), also under R=0, where R counts equal-degree edges. The minimum R is zero. Every P-minimizer is K_(M,M+1) plus k edges H in the smaller part, with P(H)=R(H)=0. At M=M0-1 an R=0 construction has P<U=k(M+1), so M0 is the least eventual threshold.

## Independent reconstruction and checks

### 1. Maximum cut and triangle budget

For a maximum cut with sides a=M-j and b=M+j+1, internal-edge total t, missing cross-pair count m, and gap g=2j+1, the exact budget is t=k+m+j(j+1). Max-cut gives t_v+delta_v <= the opposite side size. Counting triangles with one internal edge gives T >= b t_A+a t_B-S, where S is the missing-pair endpoint-degree charge; simplicity gives S<=mt. The neighborhood-cut sum and Cauchy bound give

\[
nt \le ne-\sum_v d(v)^2+6T \le ne-\frac{4e^2}{n}+6U,
\]

hence t<=2k and m<=k. The lower charge S>=Mm-jt-k is the complementary input to concentration.

### 2. Seven-step concentration: independent exact Lean replay

I independently reconstructed the seven finite majorants in the high/low missing-pair charge. For alpha=104/125, each row checks all integer 0<=q<=p with p+q<=H, the concentration and low-endpoint hypotheses, F(J+1)<0, the slope bound, the finite maximum of F on 0..J, and H*Fmax<=600*(mu')^2. The exact maxima of the row charge (before the deliberately rounded-up C) are:

| Row | Exact maximum | C |
|---:|---:|---:|
| 1 | 39747/1750 | 568/25 |
| 2 | 6448/625 | 517/50 |
| 3 | 4109/750 | 11/2 |
| 4 | 983/300 | 329/100 |
| 5 | 194/75 | 13/5 |
| 6 | 3677/1500 | 247/100 |
| 7 | 908/375 | 243/100 |

All seven exact comparisons and every side condition are checked by [RankOdd600Review110.lean](../formal/RankOdd600Review110.lean). The file uses integer numerator/positive-denominator pairs and cross-multiplied integer comparisons; the certificate checks denominator positivity for the evaluated expressions. It compiles with Lean 4.36.0-rc2 under \`--error=hasSorry -DwarningAsError=true\`; all seven row theorems report no axioms. This is an independent replay of the finite concentration arithmetic, not a claim that the full graph argument has been formalized.

The recurrence yields j<=2, m<=0.134k, t<=1.144k, a>=0.828k, b>=0.832k, g<=5, G0<=3.432k, and at most four tied internal edges. I checked the integer endpoint at k=600 as well as the asymptotic inequalities; the strict margins persist for every larger k.

### 3. Untouched-vertex support deficit

Let W count vertices untouched by both internal and missing edges, and D_A,D_B be the maximum internal degrees on the two sides. The component deficit and distinct missing-incidence charges give

\[
W \ge k/6-2.775m-11.671,
\quad
W \ge k/6-2.775m-13.671+(D_A+D_B)/2.
\]

For m>=10, S>=Mm-k and S<=m(D_A+D_B) give D_A+D_B>=M-k/m; using M>5k/6-1/3 and m<=0.134k yields W>=0.138k for k>=600. For 2<=m<=9, the same inequality with k/m<=k/2 yields W>=k/3-38.671>=0.268k. For m=0,1 the first bound gives W>=k/6-14.446>=0.142k. The small-m maximum-degree dichotomy in the frozen proof is necessary: the raw component estimate alone does not give the m<=1 bound. Its two cases (D_A+D_B>=4, or <=3 with the path/cycle component classification) do give the stated W>=0.142k. Hence one side has at least 0.069k untouched vertices in every case.

### 4. Palette rigidity and paid losses

The open-path budget G0<=3.432k and 0.069k untouched vertices imply fewer than 50 straddling nonedges or bad present cross edges in each designated orientation. I checked the integer rounding in the high/low product argument: since b>=5k/6+2/3 and t<=1.144k, the high/low product forces at most 17 high vertices when j>=1; then t+50<2(b-17), leaving at most one. For j=0, the degree-b straddler and mixed high/low cases are excluded by the missing-incidence count. If the opposite side is the abundant untouched side, the symmetric argument makes the other side strictly high. These cases produce the expected, reverse, or single-center palettes used later.

For r=ceil(sqrt(k)), the missing-pair square charge is sum(delta_v^2)<=m^2+m: distinct missing pairs share at most one endpoint. The remaining eligible-neighbor losses are at most (2r+g+3)m; bad-edge losses are paid by distinct open two-cross paths through untouched vertices. Thus L<=m^2+(2r+59)m<=0.32mk for k>=600, while the sharper j=0,m=1 estimate is L<=2r+6<=0.1k. I checked the endpoint k=600 (r=25) and monotonicity of the bounds thereafter.

### 5. Final structural cases

The center case is strictly above U by the displayed center excess bound. In ordinary orientation, j>=2 is excluded by am+(j+1)(ja-k)-L>0; j=1,m>=1 by 0.508mk-0.344k>0; j=1,m=0 by the no-tie path-component classification on the smaller side; and j=0,m>=2 by (0.832-0.32)mk-k>0. For j=0,m=1, the expected palette either forces t_B=0 or gives b(k+1)-t_B-L>U; the reverse palette is excluded by the tie and adjusted-label inequalities. For j=m=0, the expected palette forces t_B=0: if t_B>0, no ties imply t_B>=2 and a vertex of internal degree at least two; paths through untouched vertices bound the number u of A-vertices of internal degree at most one by u U_B<=t_B. The degree-2 incidence inequalities then give t_B< U_B, forcing u=0 and t_B<=0.4, a contradiction. The reverse palette contradicts 5t_B>=6b+2m+delta_L-e_LL and b>(5k+3)/6. Equality therefore has j=m=t_B=0, no tied internal edge, and P(H)=0, giving exactly the stated minimizer class and formula P=b(k+R(H))+P(H).

### 6. Sharp predecessor

At b=M0, a=b-1, e_H=k+1, p=e_H mod 2, l=(e_H-p)/2, and slack=5k+3-6b, the quantity s=(slack-p)/2 is in {0,1,2} for all six residues. The low/high degree sums both equal e_H. For k>=30, h>=3 and l-p>=6; the stub-pairing construction is simple because each fresh low vertex joins two distinct positive high stubs, with the special degree-three low vertex joined to three distinct high vertices first. Deleting a cross edge at the distinguished vertex preserves strict adjusted-degree separation. If p=1 the three incident edges lose exactly three one-cross paths; if p=0 the deleted cross edge is not used by any monotone path. Thus P=a(k+1)-3p<U, R=0. This verifies the sharp predecessor for the theorem's entire k>=600 domain.

## Formalization boundary and priority

I independently decoded the exact transport `RankOdd600_1.lean.gz.b64`, confirmed the decoded SHA-256 `8e41ed4257b0e01d364e918bec2164834056b795a84321b6f24feebc8e8e8559`, and compiled it locally with Lean 4.36.0-rc2 using `--error=hasSorry -DwarningAsError=true`; all 18 declarations pass. The printed axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound` (the last three incidence declarations omit `Classical.choice`). These declarations cover scalar certificates and the missing-pair incidence lemma, not the full maximum-cut, palette, path-count, or realization arguments. My separate Lean file independently checks all seven concentration rows, with no axioms. The remaining graph proof is analytic and was checked by reconstruction above. Scoped literature priority for this companion remains separate and pending. The theorem is internally reviewed as a companion result, not a new solution to the original Caro–Tuza question.
