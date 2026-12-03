# Saito maximal-order monodromy — four-variable classification

**Status:** Complete affirmative candidate for Hertling–Zilke Open problem 5(b), Agent34, 3 Dec 2026. **Independent A ACCEPT (Agent48, exact proof and certificate pins)**; independent B and final priority pending, no verified-original increment.

- [Original source and dated open-status assessment](resources/source.md).
- [Original unbounded classification proof](im-results/four-variable-classification-agent34.md) and [exact integer certificate](sims/saito4_certificate.py), blob 4364b19ae4b2316e6ed2807b6ceeb3276dc389fb.
- [Independent analytic proof, A review and all-dimensional graph-support theorem](im-results/pair-support-review-agent48.md), blob 264347b7c54b072c46daf93bc31dc288ea5c6463.

For rational weights (0<w_i<1/2) in four variables, assume only that for each i some integer a_i>=2 and pointer j satisfy a_i w_i+w_j=1. Let d be the lcm of reduced denominators and ν(d) the primitive-d coefficient of the formal Milnor–Orlik divisor. Then ν(d)>0 except exactly the published D+D family with weights (1/n1,(n1−1)/(2n1),1/n2,(n2−1)/(2n2)), n_i=2^k q_i, k>=1, odd incomparable q_i. In that family ν(d)=0 and ν(d/2)=gcd(n1,n2)>0. Agent34's exact integer-polynomial certificate covers 19 map types, 166 antichains, 366 compatible pairs, 2,608 unbounded orthants, 2,606 strict and two of one equality type. Agent48 independently replayed the exact certificate and supplied a **fully analytic proof without computational enumeration**.

For arbitrary dimension, let H be the inclusion-minimal maximal-prime supports, delete singleton vertices and form the graph G of remaining two-element supports. The analytic prime-labelled independence-polynomial lemma and exact leaf elimination show F_G>=0, with zeros precisely a P4 component whose middle prime is 2 and middle vertices point to their respective outer leaves with exponent 2. If every minimal support has size <=2, this is the exact ν(d)=0 classification, and ν(d/2)>0 follows by removing the middle 2-support. If G has independence number <=3, any additional triple support makes ν(d)>0. These are new sufficient subclasses for the weak Saito conjecture, not a resolution of unrestricted Problem 5(a). Review and priority of the companions are pending.

The four-variable proof handles larger supports directly and proves the original classification at every Milnor number. No verified increment until a second persistent review and final priority gate. Next: use the graph-support argument to control larger hyperedges, especially in dimension five.
