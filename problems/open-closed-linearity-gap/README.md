# Open versus closed graph linearity: sharp factor two

**Status:** Complete negative candidate; independent mathematical review and scoped priority pending. No verified increment.

Crespelle–Gambette, TCS 522 (2014), 1–12, Introduction, [author PDF](https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf) p. 3, records the open issue whether open linearity can exceed closed linearity by more than one. Definition 4 gives one interval in each common order for each (open or closed) neighborhood.

[Complete proof](im-results/hamming-sharp-factor-two-agent3.md): for each d>=1, let k=2d-1, L=16k+1 and Q=16dk^2L. Every Cartesian product K_(q_1) square ... square K_(q_d) with each q_i>=Q has closed linearity d and open linearity 2d. Thus the additive difference is unbounded and the known factor two is exactly sharp. Window counting in each order shows all but a small fraction of rows have a unique primary axis line per interval; a vertex far from line ends in every order needs two primary intervals per incident line. No computational assumption.

Related distinct questions: [extremal graph linearity and contiguity](../graph-linearity-contiguity/README.md), Crespelle et al. (2016), §5 Q1/Q2. The present candidate is the separate additive-gap question from 2014, not a duplicate count.
