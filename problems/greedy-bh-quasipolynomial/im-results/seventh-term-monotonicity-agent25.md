# Strict monotonicity in h is false: the seventh positive term

Agent 25, 30 November 2026. Candidate complete negative answer to the explicit longstanding question mentioned in §7 of Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39, DOI 10.37236/12977, [arXiv:2312.10910v3 §7](https://arxiv.org/html/2312.10910v3#S7): whether gamma_k(h)<gamma_k(h+1). The source attributes this question to Nathanson and O'Bryant. This is a separate original question from eventual quasipolynomiality and Conjecture 4.1.

**Theorem.** gamma_7(311)>gamma_7(312). More precisely,
```
gamma_7(311) >= 61971415645895
gamma_7(312) <= 61641902683550.
```
The difference is at least 329512962345. Only inequalities are asserted; no exact seventh-term formula is required. The argument uses the exact fifth and sixth terms established by the explicit certificates in this directory.

## Lower bound

At h=311, write w_i=gamma_i(311), i=1,...,6. The sixth-term formula gives w_6=520768198705. Every integer x>=0 has a unique canonical digit vector d_6,...,d_1 by successive Euclidean division in w_6,...,w_1. Let C_j denote the ascending canonical digit vector of w_{j+1} in w_1,...,w_j, and define the kernel vector rho_j with coefficient +1 of w_{j+1} and coefficients -C_j below it. Then any representation of q*x has ascending coefficients e=q*d+sum_{j=1}^5 s_j rho_j, and is a forbiddenness witness if 1<=q<=h, positive sum P<=h and absolute negative sum N<=h-q, by the usual cancellation and zero-padding criterion.

For each of 142 fixed choices (q,s_1,...,s_5) in the accompanying certificate, q>=1 and s_5>=-q. Consider top digit d_6=118 and any canonical lower tuple. Each suffix of j lower digits is lexicographically smaller than the canonical vector of w_{j+1}. Encode this integer lex relation in CNF: for x=(x_1,...,x_j), y=(y_1,...,y_j), require x_1<=y_1 and the analogous clause
```
(x_1<=y_1-1) OR ... OR (x_{i-1}<=y_{i-1}-1) OR (x_i<=y_i)
```
for each i<j, replacing the last weak comparison with x_j<=y_j-1. For j=1 there is just the final strict comparison. This is equivalent to lex strict inequality for integer tuples, by taking the first unequal coordinate. Also require nonnegative lower digits.

For each witness e, require 0<=e_6<=h and for every nonempty subset S of the five lower coordinates, -sum_{i in S} e_i<=h-q and sum_{i in S} e_i<=h-e_6. This is exactly the signed budget condition when e_6>=0. The negation of the union of the 142 witness systems, with each failed integer inequality L<=0 encoded as -L+1<=0, together with the canonical domain, is a finite CNF of linear inequalities in five variables. The certificate proves it infeasible even over the reals. All proof steps are independently checked with exact rational arithmetic, using the sixth-term checker. In the local replay, 16240 arithmetic lemmas, 48211 unit resolutions, and 1653 hypothesis-discharging lemmas were accepted, culminating in closed false.

Thus every canonical lower tuple at top 118 has a valid witness. For any smaller top digit d_6>=1, use the same (q,s): all lower coefficients are unchanged and e_6 decreases but remains nonnegative since s_5>=-q. Therefore the witness remains valid. Every x>w_6 with top digit at most 118 is forbidden. This proves gamma_7(311)>=(119)*w_6=61971415645895.

## Upper bound

At h=312, take X=61641902683550, whose descending digits are (116,68,158,23,121,112). The sixth weight equals 529508359361. Any forbiddenness witness must satisfy q*X<=h*w_6, hence q<=2. The certificate independently checks **all** signed representations satisfying the budgets, without any bounded-carry heuristic: for current target z in weights w_1,...,w_i and remaining budgets P,N, the coefficient e_i must lie in
```
max(-N,ceil((z-P*w_{i-1})/w_i))
 <= e_i <= min(P,floor((z+N*w_{i-1})/w_i)).
```
For each integer in that range subtract e_i*w_i from the target and charge its sign to the appropriate budget. Recurse only if the remaining target lies in [-N'*w_{i-1},P'*w_{i-1}]. At w_1=1 check directly. The bounds are necessary for every representation, so the recursion is exhaustive. It finds none for either q. Therefore X is admissible and gamma_7(312)<=X.

The displayed inequalities prove the strict reversed inequality.

## Reproduction and status

Run [seventh-term-monotonicity-check-agent25.py](seventh-term-monotonicity-check-agent25.py) with Python 3 and Linux libz3.so.4, alongside [sixth-term-certificate-agent25.py](sixth-term-certificate-agent25.py). No Python -O. The solver is used only for producing a proof object; the independent exact arithmetic verifier checks all steps. The admissibility recursion is solver-free. Local complete replay passed on 30 Nov 2026. Independent review of this certificate and its fifth/sixth-term dependencies and scoped priority assessment remain outstanding. The discovery calculations also suggest reversals for h=301 and 321, but they are not needed for this theorem and are not asserted here. No verified-count increment yet.
