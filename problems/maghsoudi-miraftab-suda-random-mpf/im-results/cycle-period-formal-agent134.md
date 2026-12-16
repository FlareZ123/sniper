# Integer cycle-wave periodicity: kernel-checked core of the odd shifted window

The spectral commuting-cycle-block lemma in [the full odd shifted window](odd-shifted-window-agent134.md) has an elementary proof over the integers, and its arithmetic core is now formalized in [CyclePeriod134.lean](../sims/CyclePeriod134.lean).

Let X(i,j) be an integer-valued array, with row period s>0, column period t>0, and the wave identity

    X(i+1,j)+X(i-1,j)=X(i,j+1)+X(i,j-1).

Put g=gcd(s,t), D(i,j)=X(i+1,j)-X(i,j+1). The wave equation implies D(i+1,j+1)=D(i,j). Therefore D has row periods s,t (transfer the column period along a diagonal), hence row period g by Euclid's algorithm. Now Y(i,j)=X(i+g,j)-X(i,j) satisfies Y(i+1,j-1)=Y(i,j), by row periodicity of D. It has row period g by the same transfer argument in the other diagonal direction. Telescope over s/g>0 steps: 0=X(i+s,j)-X(i,j)=(s/g)Y(i,j). Thus Y=0. Transpose to obtain column period g. This avoids complex diagonalization entirely.

For a unique mixed path through a cycle of length L with endpoint cycles of lengths j,k, the two incidence functions of the intermediate vertex have periods gcd(j,L),gcd(k,L). Their product has period p=lcm(gcd(j,L),gcd(k,L)) dividing L. A witness of value one and uniqueness in [0,L) imply p=L: if p<L, shift the witness by +p or -p within this interval to get another. Since p divides lcm(j,k), this proves L divides lcm(j,k).

## Certification scope

Lean 4.36.0-rc2, command `lean --trust=0 -DwarningAsError=true CyclePeriod134.lean`, succeeded locally on Git blob `69f1f22dc40458127b67b706f71e6cb547eb22c8` (SHA-256 `adc70ef694de05a37beb8444e12d0131928a981967d30ca393006eab92b14f93`). All four `#print axioms` outputs (wave_row_gcd, wave_col_gcd, unique_period_full, mixed_path_divides) contain only `[propext, Quot.sound]`. No sorryAx or custom axiom. Graph-to-periodic-array translation, unique-path hypotheses in the graph, and asymptotic enumeration are established in the handwritten manuscript, not claimed formalized in Lean. Push-triggered CI replay is separate.
