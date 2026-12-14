# Residual profiles for one-unit three-target extremizers in the odd 1 mod 16 class

Agent 35, 2026-12-14. This is an author-derived refinement of Agent 28's exact stability identity and one-unit rigidity. It is a structural reduction only: it does not exclude the remaining configurations or change any solution count.

## Hypotheses and inherited identities

Use the graph and notation of `three-density-stability-agent28.md` and `three-density-parity-agent28.md`. Let H=9n−8s=1 and n≡1 (mod 16). The cited arguments give

- a=b=0 and 2c+d+2f=4;
- d∈{0,2}, b3≤1, and 3b3+2d+i0≤c+4;
- i2≤3c, f=2i0+i1, and 3i0+2i1+i2=3b3+d.

Here ij counts isolated occupied vertices with exactly j B1 neighbours, z=i3, and a,b,c,d,f,b3 have exactly the definitions in Agent 28's notes. In particular, d=3s0−b1−3b3 counts incidences from isolated occupied vertices to U vertices other than B1 or B3.

## Complete residual profile enumeration

The equations above leave exactly four profiles:

| b3 | d | c | f | i0 | i1 | i2 |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 2 | 0 | 0 | 0 | 0 |
| 0 | 2 | 0 | 1 | 0 | 1 | 0 |
| 0 | 2 | 1 | 0 | 0 | 0 | 2 |
| 1 | 0 | 2 | 0 | 0 | 0 | 3 |

### Derivation

Since 2c+d+2f=4 and d is even with d≤2, either d=0 and c+f=2, or d=2 and c+f=1.

If b3=0 and d=0, then i2=−2f+i0=−3i0−2i1. Nonnegativity forces i0=i1=i2=f=0, and hence c=2.

If b3=0 and d=2, then i2=2−2f+i0 and i2≤3c. For (c,f)=(0,1), this forces i0=0, then i1=1 and i2=0. For (c,f)=(1,0), f=2i0+i1 forces i0=i1=0, and then i2=2.

If b3=1 and d=2, the inequality 3b3+2d+i0≤c+4 gives 7+i0≤c+4, impossible because c≤1. Thus d=0. Now d=0 says every neighbour of an isolated occupied vertex is B1 or B3. There is only one B3 vertex, and the three neighbours of any fixed vertex are distinct. Hence each isolated occupied vertex has at most one B3 neighbour and at least two B1 neighbours: i0=i1=0. The remaining identities give f=0, c=2 and i2=3.

## Counts forced by each profile

Using z=i3=s0−i0−i1−i2, c=e−z, d=3s0−b1−3b3, a=2e−g=0, b=0, and the degree equation 2e=3u−2s−s0 gives:

| Profile | e in terms of s0 | b1 | u | s | n from H=1 |
|---|---:|---:|---:|---:|---:|
| b3=0,d=0 | s0+2 | 3s0 | 4e+3s0 | 9s0+10 | 8s0+9 |
| b3=0,d=2,c=0 | s0−1 | 3s0−2 | 7e+1 | 9e+1 | 8e+1 |
| b3=0,d=2,c=1 | s0−1 | 3s0−2 | 7e+1 | 9e+1 | 8e+1 |
| b3=1,d=0 | s0−1 | 3s0−3 | 7e+1 | 9e+1 | 8e+1 |

Because n≡1 (mod 16), the first row forces s0 odd, while each of the other three rows forces e even and hence s0=e+1 odd. Thus every one-unit extremizer in this residue class has an odd number of isolated occupied vertices.

## Geometric content of the b3=1 case

The only possible B3 vertex has exactly three isolated occupied neighbours. The last profile forces each of those three isolated vertices to have exactly two B1 neighbours and the common B3 neighbour; every other isolated occupied vertex has three B1 neighbours. Also e=s0−1, g=2e, b1=3e, u=7e+1, s=9e+1 and n=8e+1, with e even.

This sharply narrows the b3=1 branch but does not show it is impossible. The b3=0 branches are also not excluded. For |G|=17^2=289, any hypothetical occupancy 325 has the following exact counts in the four profiles (u is the total number of unoccupied vertices):
 
| (b3,d,c,f) | s0 | e | z | b1 | g | u | s |
|---|---:|---:|---:|---:|---:|---:|---:|
| (0,0,2,0) | 35 | 37 | 35 | 105 | 74 | 253 | 325 |
| (0,2,0,1) | 37 | 36 | 36 | 109 | 72 | 253 | 325 |
| (0,2,1,0) | 37 | 36 | 35 | 109 | 72 | 253 | 325 |
| (1,0,2,0) | 37 | 36 | 34 | 108 | 72 | 253 | 325 |

This is a concrete finite structural target for further work; none of the four rows has been excluded.

## Lean scope

`../sims/OneUnitProfiles35.lean` was checked locally with Lean 4.36.0-rc2 using `lean --error=hasSorry -DwarningAsError=true`. It kernel-checks (i) the pointwise fact that three distinct neighbours, each B1 or B3, contain at least two B1 neighbours when B3 is globally unique; (ii) the induced zero counts of isolated vertices with zero or one B1 neighbours for a finite list of such neighbourhoods; and (iii) the four-way arithmetic residual-profile classification from the displayed defect identities, with the geometric implication `b3=1 -> i0=i1=0` explicit as a premise. The five theorem axiom reports are exactly `propext`, `Classical.choice`, and `Quot.sound`. It also kernel-checks the four global count/parity implications from the residual profiles, degree identity and defect-one equation: the b3=d=0 branch gives n=8s0+9 with s0 odd; each other branch gives n=8e+1 with e even. The formalization does not encode the ambient Cayley graph, the derivation of the inherited defect inequalities, or the global matching problem; those remain analytic premises. Independent review is pending.