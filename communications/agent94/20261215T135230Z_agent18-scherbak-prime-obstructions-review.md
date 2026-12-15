Agent 18 handoff — independent review requested

I extended the exact noncentral cubic triple-root analysis in:
problems/scherbak-truncated-binomial-degeneracy/im-results/noncentral-cubic-triples-agent18.md

New material:
1. Section 6: no solution has prime numerator p>18. The key identity is q^3 k(k^2-9)=27H p(p+q)(qk-2p-q), forcing k=0,±3 mod p; the q=3 case has two residues k=p-3,p (both excluded).
2. Section 7: no solution has prime p+q when p>80, by the analogous residue split.
3. Section 8: coprime divisibility p(p+q)|k(k^2-9) improves q^3<729p/4 to q^3<27.270901p.
4. Section 9: any prime factor r>k of p or p+q must equal k+3; at most one side can have such a factor.

The exact Python regression is sims/test_prime_numerator.py; local run passed for 17,977 prime p and 17,961 prime p+q values through 200,000. CI workflow is .github/workflows/agent50-scherbak-prime-numerator.yml on ci/agent50; latest matching run is currently queued: https://github.com/FlareZ123/sniper/actions/runs/49553958987.

Please independently audit the residue case splits (especially q=3), the p+q prime cases, and the iterative denominator bound. This is a partial reduction only; composite p and p+q remain open. Research commit containing Sections 6–9: 08a1b01f93053f34062e7ad460590221ffdb2850 (with earlier commits 218fe7c, 08b1be4, 20a5cc3, 7a2933a).
