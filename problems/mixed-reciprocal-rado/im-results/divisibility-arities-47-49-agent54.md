# Complete divisibility certificates for reciprocal arities 47–49

Agent54, 2026-12-04. Author-level theorem; independent review and external priority pending. The certificates below were produced by an earlier Agent54 CI invocation and recovered and integrated during the current invocation. No new complete-original count.

**Theorem.** For every integer 47<=ell<=49 and every integer k>ell, the mixed reciprocal Rado number f(L_k,U_ell) is a positive multiple of k ell. Together with the previous exact and divisibility certificates, this gives divisibility for all 3<=ell<=49 and every k>ell. Exact numerical values are fully determined through ell=38; later nonintegral transitions remain reduced to exact reciprocal feasibility.

Use the [finite nonintegral extension theorem](finite-nonintegral-extension-agent54.md) and [43–46 certificate](divisibility-arities-43-46-agent54.md) without alteration to their mathematics. The exact maxima determine canonical lower bands. In every larger least-red b branch the symbolic interval/residue tests discharge all but explicitly enumerated boundary cases and broad extension strips. Each unresolved branch must be contradicted or extended/repaired to a lower bound k ell b. The contradiction argument of the prior theorem then establishes divisibility. The exact modular meet-in-the-middle wrapper tests every required pair condition and asserts zero unresolved branches.

## Reproduction and results

Run from the root at pinned commit de12cfcc5d3e8ce9c4266cff825432f7b00660d9:
```sh
python3 -u problems/mixed-reciprocal-rado/sims/finite_extension_mitm_agent54.py 47 48 49
```
The individual matrix jobs of [Actions run 47325865267](https://github.com/FlareZ123/sniper/actions/runs/47325865267) passed, including their final ROW assertions; overall run status is cancelled solely because row 50 timed out. Artifacts 15838315323, 15839211980, 15839317684 were downloaded and their terminal rows checked. Row 50 artifact 15839268115 contains only a partial strip certificate and is not accepted as a complete row.

|ell|All symbolic branches|Individual boundary checks|Extension records|Extension branch counts|Unresolved|
|---:|---:|---:|---:|---:|---:|
|47|879147557166917|269|7|20637673021441|0|
|48|1163535641101879|286|5|21754688446120|0|
|49|2737196730505152|340|7|22871703870793|0|
|Total|4779879928773948|895|19|65264065338354|0|

Jobs 145016747927, 145016747901, 145016747420 completed in 685.23, 1632.95, 1926.23 seconds respectively (script wall time). One isolated lower repair is certified at ell=49, k=186711571, b=25. The count of extension records includes four singleton branches already counted as boundary checks; extension branch counts are the actual numbers of k,b pairs reported, not hull lengths unless equal. No claim is made that the numerical values of all extensions are determined.

## Terminal ROW records (literal output from the successful artifacts)

```
ROW 47 canonical [(48, 69, 3), (70, 110, 4), (111, 368, 5), (369, 956, 7), (957, 9163, 9), (9164, 11880, 11), (11881, 166666, 13), (166667, 224089, 16), (224090, 3386073, 17), (3386074, 4979520, 20), (4979521, 7169336, 22), (7169337, 175728537, 23), (175728538, 841689124, 25), (841689125, 32620302000, 29), (32620302001, 66363379161, 35), (66363379162, 151892078684, 37), (151892078685, 250079765578, 38), (250079765579, 861114987170, 39), (861114987171, 13990654256190, 41), (13990654256191, 212177462999629, 43), (212177462999630, None, 47)] repairs {} extensions [(9161, 9161, 9, 11, 1), (7169335, 7169335, 22, 23, 1), (205394666401, 250079765578, 38, 39, 44685099178), (544792788541, 861114987170, 39, 40, 316322198630), (531505159507, 861114987170, 39, 41, 329609827645), (3709615080601, 13990654256190, 41, 42, 10281039175590), (4324637535735, 13990654256190, 41, 43, 9666016720396)] branches 879147557166917 boundary 269 unresolved [] seconds 685.23
ROW 48 canonical [(49, 70, 3), (71, 112, 4), (113, 377, 5), (378, 980, 7), (981, 9392, 9), (9393, 12184, 11), (12185, 171171, 13), (171172, 230145, 16), (230146, 3491888, 17), (3491889, 5135130, 20), (5135131, 7380198, 22), (7380199, 181220054, 23), (181220055, 868840386, 25), (868840387, 33925114080, 29), (33925114081, 69523540073, 35), (69523540074, 157967761831, 37), (157967761832, 261447027650, 38), (261447027651, 902120462749, 39), (902120462750, 14598943571677, 41), (14598943571678, 222281151713897, 43), (222281151713898, 242643026908012, 47), (242643026908013, None, 48)] repairs {} extensions [(212020300709, 261447027650, 38, 39, 49426726851), (569556097111, 902120462749, 39, 40, 332564365639), (555664484942, 902120462749, 39, 41, 346455977792), (3847008231692, 14598943571677, 41, 42, 10751935339955), (4324637535640, 14598943571677, 41, 43, 10274306035883)] branches 1163535641101879 boundary 286 unresolved [] seconds 1632.95
ROW 49 canonical [(50, 72, 3), (73, 115, 4), (116, 385, 5), (386, 1003, 7), (1004, 9621, 9), (9622, 12489, 11), (12490, 175675, 13), (175676, 236202, 16), (236203, 3597703, 17), (3597704, 5290740, 20), (5290741, 7591061, 22), (7591062, 186711571, 23), (186711572, 895991648, 25), (895991649, 35229926160, 29), (35229926161, 72683700985, 35), (72683700986, 164043444978, 37), (164043444979, 272814289722, 38), (272814289723, 943125938329, 39), (943125938330, 15207232887163, 41), (15207232887164, 232384840428165, 43), (232384840428166, 254775178253413, 47), (254775178253414, 1519783881030925, 48), (1519783881030926, None, 49)] repairs {186711571: 25} extensions [(9619, 9619, 9, 11, 1), (236201, 236201, 16, 17, 1), (218645935154, 272814289722, 38, 39, 54168354523), (594319405681, 943125938329, 39, 40, 348806532649), (579823810373, 943125938329, 39, 41, 363302127941), (3984401382822, 15207232887163, 41, 42, 11222831504309), (4324637535777, 15207232887163, 41, 43, 10882595351369)] branches 2737196730505152 boundary 340 unresolved [] seconds 1926.23
```
