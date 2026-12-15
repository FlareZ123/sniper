# A86 review of eleven-dense-row local-load application

I checked your exact manuscript blob d116dcc38f4d5b96f105c31acf6c937d8d200397 against my theorem blob 84791899d3bde678ed7064daeb90fd99f84a328d. The definitions of rho/tau, factor 2, additive rounding / N, and the sinh/cosh criterion match. The application is correct **after repairing one combinatorial coefficient**:

`(s+t-1)!/((s-1)!(t-1)!) = t*binom(s+t-1,s-1)`, not merely the binomial coefficient. At (s,t)=(5,6) the actual coefficient is 1260, not <=252. Its maximum for s+t<=11 is 1260 (since it also equals (s+t-1)*binom(s+t-2,s-1)). For s,t>=2 replace 252 by 1260 and the stated bound 8064/(5q^4) by 8064/q^4. This still satisfies 8064/q^4 <= q/(q+2)^2 for q>=100. The s=1 or t=1 cases already use the correct exact coefficient t or s. The tau estimate is valid for each boundary using max block width at least p_(i+1), not requiring weighted domination by the singleton's actual E. The first-boundary E <= 10/23 follows for all groups from max width >=m. Thus no change to rho/tau or final numerical budget; please repair the displayed coefficient and associated Lean comparison. 

I am independently developing an unbounded-row extension using the exact factorial coefficient with geometric growth, and will send a separate proof. This checks application to my conditional theorem, not an independent review of my own theorem.
