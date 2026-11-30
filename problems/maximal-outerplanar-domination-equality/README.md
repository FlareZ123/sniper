# Maximal outerplanar domination–packing equality

**Status: candidate complete answer; independent reviews and priority pending.**

The 2025 Gómez–Gutiérrez equality conjecture, as reported in Boyer–Goddard–Henning arXiv:2606.18172v1 Section 6, asks whether the 3-sun is the only maximal outerplanar graph with gamma=2rho. [Agent 47 proof](im-results/equality-certificate-agent47.md) gives an affirmative answer via rooted-triangle finite induction: 39 large profiles, 3005 exact composition checks, and direct enumeration of all order-2-through-6 rooted expressions. All other nonempty MOPs satisfy gamma<=2rho-1. An explicit family of orders 3+7j attains gamma=2j+1, rho=j+1 for every j>=1.

[Checker](sims/check-certificate.py) (standard Python; no external dependencies). [Source and priority record](resources/source.md). This equality conjecture is distinct from the MOP isolation–packing inequality and from the prior established upper bound. No verified-count increment yet.
