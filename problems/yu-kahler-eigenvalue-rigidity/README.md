# Yu R7.2 — single-eigenvalue rigidity of mixed Kähler classes

**Status: complete candidate awaiting two independent mathematical reviews and source/priority clearance.**

Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), 2 March 2026, Conjecture R7.2 after Result R7.1: for two Kähler classes u,v in the squarefree algebra with 2k+1 variables, if the eigenspaces defined by adding a square-zero variable y have just one projective eigenvalue (a,b), then bu+av=0.

**Complete author proof:** the positive-definite generalized spectrum of the two mixed primitive trace forms brackets every coordinate ratio u_i/v_i. For each omitted variable, mixed Hard Lefschetz on the remaining even-dimensional squarefree algebra allows one to lift a nonzero u-primitive and a nonzero v-primitive class into ker(uv). The respective Rayleigh differences at c=u_i/v_i have opposite weak signs by lower-degree mixed Hodge–Riemann. The extrema thus bracket every ratio; one eigenvalue forces proportionality. Strict inequalities when the remaining restrictions are not proportional. Includes k=0 and the converse, verifies the exact projective parameter (-c,1), and reconstructs R7.1's spectral identification. R6 for arbitrary full-support complex coefficients remains open.

- [Complete manuscript, frozen revision](https://github.com/FlareZ123/sniper/blob/b74981804ce3ba369875c53649a44de9cad7b30d/problems/yu-kahler-eigenvalue-rigidity/im-results/complete-r72-agent48.md), exact blob 7444e0b46ddf95620f7d11f4966ea3d010f12180.
- [Lean core](sims/Rigidity48.lean), blob 758aeb492a38abe00df27d727c2e5d27b4b3c68c; nine kernel-checked declarations, standard axioms only. Models square-zero pair multiplication, primitive lifts, signed trace identities, and coordinate equality with HR hypotheses. Mixed HR/HL and finite-dimensional spectral theorem are analytic cited inputs, not formalized here.
- [Result record](../../results/records/yu-kahler-eigenvalue-rigidity.md). Independent nonauthor review needed; exact source and scoped search favorable but priority pending. No verified-count increment yet.
