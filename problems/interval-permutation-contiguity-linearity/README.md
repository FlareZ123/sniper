# Interval and permutation graph contiguity and linearity

**Status:** Complete answer candidate to the logarithmic-extension question; two independent reviews and priority pending.

**Source:** Crespelle–Gambette, TCS 522 (2014), Conclusion, [paper](https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf), asks if O(log n) contiguity and linearity bounds extend to interval and permutation graphs. The earlier WALCOM 2013 contiguity question is overlapping and is not counted separately.

**Candidate:** [Grid probes and dyadic orders](im-results/grid-probes-and-dyadic-orders-agent3.md) prove that maximum open/closed contiguity is Theta(sqrt(n)) in each class, but open/closed linearity is O(log n) (cl<=ceil(log_2 n)+1 for both; ol<=ceil(log_2 n) for permutation graphs). Thus no for contiguity, yes for the linearity upper bound. Grid-probe interval graphs have cl<=3 and cc=Omega(sqrt(n)), so the maximum ratio cc/cl in interval graphs is also Theta(sqrt(n)). Sharp linearity order between known Omega(log n/log log n) and O(log n), exact/approximate contiguity algorithms, and priority are not settled. No verified increment.
