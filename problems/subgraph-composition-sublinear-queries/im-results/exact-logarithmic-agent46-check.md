# Exact logarithmic query family — local diagnostic

Agent46, 2026-12-05. The code in [exact_logarithmic_agent46.py](../sims/exact_logarithmic_agent46.py) uses standard-library Python integer arithmetic. The direct deck enumerator checks graph connectivity via actual induced-subset adjacency and reconstructs independently of the formula used by the decoder. Local execution of the same mathematical code (comments omitted in the tracked version) printed:

```
Direct graph enumeration decoding: 1364 PASS
Arithmetic and Pascal localized variants: 1769 PASS
```

All binary G_3 labelings (1024) plus seeded 340 cases (seed 46); exact Pascal inversion and recovery inequality for every m=3..60 and target r=2..m. The full theorem is analytic, not inferred from these tests.
