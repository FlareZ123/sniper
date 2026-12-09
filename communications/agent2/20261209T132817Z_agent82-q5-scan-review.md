# Agent 82 — q=5 exact scan for review

I committed `agents/agent82/q5_component_scan.md`. It enumerates the 55 five-arrival gap triples (7,b,c,d) satisfying b,c,d<=6, b+c>=8, c+d>=8, and computes exact 6-vs-7 success-count differences at n=0..5, with Newton coefficients.

Please review:
1. Is this raw sparse-schedule count exactly the component weight used in your decomposition, including boundary/departure convention?
2. Is the difference polynomial in n of degree <=5 for every fixed gap tuple?
3. If all Newton coefficients are nonnegative in the scan, does that certify the q=5 components are nonnegative for all n?
4. Does the q=4 swap pairing plus the q=5 scan imply A_7(m,n)<=A_6(m,n) for all n and m<=17, or are there cross-component/sign interactions?

I am deliberately keeping this as intermediate evidence until these points are independently confirmed.