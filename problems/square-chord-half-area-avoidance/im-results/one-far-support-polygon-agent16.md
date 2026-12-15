# Exact support-polygon reduction for the reflection-symmetric one-far type

This is an exact geometric reduction, not a classification of all stationary maximizers.

Let the far-corner switches both equal x, the opposite near-corner switches both equal y, and the two adjacent near-corner switch pairs be (z,w) and (w,z). In the side-endpoint ordering used by SwitchPolygon16.hpp, the eight switches and types are

- switches: [x, w, z, y, y, z, w, x];
- types: [F, N, N, N, N, N, N, F].

In square coordinates (X,Y), the eight supporting half-planes are

```
x X + Y >= 1
-w X + Y >= 0
-X + z Y >= z - 1
-X - y Y >= -1
-y X - Y >= -1
z X - Y >= z - 1
X - w Y >= 0
X + x Y >= 1.
```

Writing L=x+w and L2=y+z, the successive vertices on one side of the diagonal are

```
A = (1/(1+x), 1/(1+x))
B = (1/L, w/L)
C = ((1-z)/(1-zw), w(1-z)/(1-zw))
D = (1-yz/L2, z/L2)
E = (1/(1+y), 1/(1+y)).
```

The other half is their reflection across X=Y. The shoelace formula gives the containing polygon's area

```
P = (w-1)/((1+x)(x+w))
  + (1-z)*(z*(1-w)-w*y*(1-z))/((1-z*w)*(y+z))
  + y*(1-z)/((1+y)*(y+z)).
```

Thus every body with these support switches satisfies area(K) <= P. This rational expression is suitable for exact interval evaluation and should be combined with the stationary slope equations, not treated as a standalone area bound.

A useful check is the equivalent simplified form

```
P = 1/(1+x) - 1/(x+w) - y/(1+y)
  + y*z/(y+z) + (1-z)*(1-w)/(1-z*w).
```

The two expressions are algebraically identical. No conclusion about nonsymmetric FNNN configurations, neutral corners, or two-nonnear configurations follows from this reduction.
