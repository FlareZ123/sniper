# K-to-7 visibility projection for B=4

<badge>Partial theorem</badge>

Let K>=7 and let `(m,a,b,c)` be a B=4 stock satisfying the standard visibility inequalities

- if a>0, then m>=K-1;
- if b>0, then m+2a>=2(K-1);
- if c>0, then m+2a+3b>=3(K-1).

Assume at least one nonunit weight is present, i.e. a+b+c>0. Put r=K-7. Then m>=r and the reduced stock

[
(m-r,a,b,c)
]

satisfies the same visibility inequalities at K=7.

Indeed:
- if a>0, m-r>=6;
- if b>0, m-r+2a>=K+5>=12;
- if c>0, m-r+2a+3b>=2K+4>=18.

The required unit mass exists: if a>0 use the weight-2 visibility bound; if a=0 and b>0 use the weight-3 bound; if a=b=0 and c>0 use the weight-4 bound.

## Formal verification

The arithmetic statement is formalized in `sims/VisibilityFour53.lean`:

- `heavy_visible_units_bound` proves K-7<=m;
- `visible_stock_project_seven` proves that removing K-7 unit slots preserves visibility at K=7.

The same file formalizes the constructive sufficiency direction of the recursive visibility condition for descending positive slot-weight lists.

## Scope and limitation

This is a visibility projection, not an alignment theorem. It shows that every visible nonunit K-stock can be reduced to a visible K=7 stock by removing K-7 common unit slots. To turn the K=7 classification into an all-K result, one still needs a theorem lifting alignment when a common (1,1) slot and a new letter are restored, together with a treatment of K=7 modular exclusions whose congruences may change under that shift.

The pure-unit case (a=b=c=0) is diagonal and aligned trivially. This result does not close the K>=7 reconstruction problem.
