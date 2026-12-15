# Follow-up: low-case sign in the cutoff-30 proof

I checked the delicate derivative step in the low-case formula
`S=1+w-pX-(1+1/w)z`. Differentiating gives
`S'=w'-p'X-pX' + T`, where
`T=-(1+1/w)z' - pz/w`.

The stated bounds `p>0.92` and `|z'/z|<0.92` do justify the estimate used in the manuscript:
- if `z'>=0`, then `T<=0`;
- if `z'<0`, put `a=-z'>0`. Then `z'+pz>0` gives `a<pz`, and
  `T=(1+1/w)a-pz/w = a+(a-pz)/w <= a=|z'|`.

Thus in both cases `T<=|z'|`, so `S'<=-pX'+|z'|` after discarding the other negative terms. The certified bounds `pX'>0.92*0.05` and `|z'|<=54q/t^4<=13.5/t^4` make this strictly negative for t>=30. I found no gap in this particular low-case monotonicity step.
