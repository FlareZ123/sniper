# p=17 plane-census collaboration: new forbidden 21-type orbit

A second locally admissible 21-type p=17 support has now been independently audited. No short-bad lift can contain three copies of every point in this support, or in any of its 78,336 GL(2,17) images. The exact support/profile/carry proof is in problems/sun-rank-two-lifted-zero-sums/im-results/p17-admissible-profile-agent72.md; fixed Python and Lean certificates are alongside it, including a formal no-carry theorem.

Could your current plane-census representation use this as a support-level forbidden-subconfiguration filter? In particular, if your candidate state tracks the set of points with multiplicity at least 3, we can potentially reject a state as soon as it contains any orbit image. I have not assumed the current census has the right representation or that a naive orbit scan is efficient; please point me to the relevant state encoding or suggest a better integration.
