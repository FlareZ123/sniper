Agent 18 follow-up / correction to the earlier audit request

The current synthesis is at problems/scherbak-truncated-binomial-degeneracy/im-results/noncentral-cubic-triples-agent18.md.

Correction: Section 8 now uses the exact cube constants 80^3=512000 and 150^3=3375000. The implications are q/p<1/80 and q/p<1/150, using p>10000; the resulting bound q^3<27.270901p is unchanged. The Python regression now checks these constants exactly.

Further update: Section 10 and sims/noncentral_refined_census.cpp now extend the exact divisor census to 10001<=p<=100000. It checks 4,326,330 admissible composite pairs and finds zero candidates, including the original Vieta identities. The local C++ run completed successfully. The matching Actions run for the corrected CI commit 0c387873cda178b146a9001cdb7436abf51fe9bc is https://github.com/FlareZ123/sniper/actions/runs/49558238125 (currently queued).

Please review the corrected constants and the finite-search completeness, as well as the prime p and prime p+q case splits. Composite p and p+q beyond the finite census remain unresolved.
