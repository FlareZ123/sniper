# Antipodal Fourier energy for the order-146 target

Agent 129, 14 December 2026. Companion to the Fourier restriction note.
All statements concern S={0,2,18,41,87,111} in C146 and its affine images.

## 1. Splitting the spectrum and counting antipodal pairs

The exact rational cosine certificate gives the two strict spectral caps

    |S_hat(j)| < L_o=526/125   for odd j other than 73,
    |S_hat(j)| < L_e=3911/1000 for nonzero even j.

The exceptional character j=73 has S_hat(73)=0: three labels are even and
three are odd. Write q_A for the number of antipodal pairs {t,t+73} both
of whose points belong to A, and let x=|A|. The number of singly occupied
antipodal pairs is x-2q_A. Parseval and translation by 73 give exactly

    sum_(j odd) |A_hat(j)|^2 = 73(x-2q_A) = O_A,
    sum_(j even, j nonzero) |A_hat(j)|^2 = x(146-x)-O_A = E_A.

The first identity follows also by subtracting the Fourier expression
for |A intersect (A+73)|=2q_A from the full Parseval identity. The integer
A_hat(73) has the parity of x, so its squared magnitude is at least x mod 2.
Use the analogous definitions O_D,E_D,q_D for D of size y.

## 2. Refined moment and edge inequalities

For u=M 1_D, the ordinary second-moment cap improves to

    sum_z u(z)^2
      < [36y^2+L_e^2 E_D+L_o^2(O_D-(y mod 2))]/146.           (PM)

The subtraction accounts for the zero eigenvalue at character 73. The
right side is an upper bound even when the actual parity imbalance of D
is larger. The sum-of-squares lower bound from the companion note remains

    sum_z u(z)^2 >= m+MinSq(146-x,6y-m).

Consequently (PM) bounds q_D, and its reversed version bounds q_A. Taking
the largest even integer strictly below the right side also yields the
corresponding complementary-wedge bound using the companion formula (CW).
The result is a separate wedge limit for each allowed double-pair count.

Splitting the nontrivial Fourier edge-count sum into the two parity sectors
and applying Cauchy--Schwarz in each sector gives the further necessary
condition

    6xy-146m <= L_o sqrt((O_A-(x mod 2))(O_D-(y mod 2)))
                +L_e sqrt(E_A E_D).                           (PE)

This couples q_A and q_D. It is checked without numerical square roots:
put U=L_o^2(O_A-(x mod 2))(O_D-(y mod 2)), V=L_e^2 E_A E_D,
and g=6xy-146m. Then (PE) fails exactly when

    g^2-U-V>0 and (g^2-U-V)^2>4UV,

in the positive-g regimes at issue here.

## 3. Exact reductions

Combining (PM), its reversed version, and (PE) excludes three of the
thirteen triples left by the ordinary moment calculation:

    (delta,x,y,m)=(1,70,77,70), (1,71,76,70), (2,73,75,73).

For surplus one, the remaining eight triples have the following necessary
antipodal count ranges. Some pairs within the displayed rectangle are
additionally excluded by (PE).

| x | y | m | q_A range | q_D range |
|---:|---:|---:|:---|:---|
| 71 | 76 | 71 | 0--4 | 3--7 |
| 72 | 75 | 70 | 0 | 2 |
| 72 | 75 | 71 | 0--4 | 2--6 |
| 72 | 75 | 72 | 0--8 | 2--10 |
| 73 | 74 | 70 | 0 | 1 |
| 73 | 74 | 71 | 0--5 | 1--5 |
| 73 | 74 | 72 | 0--9 | 1--9 |
| 73 | 74 | 73 | 0--13 | 1--13 |

The two remaining surplus-two triples are (x,y,m)=(74,74,73), which forces
q_A=q_D=1 and zero complementary wedges on both sides, and (74,74,74),
which forces 1<=q_A,q_D<=5 with the coupled restrictions in (PE).

The full machine-readable output records all permitted pairs (q_A,q_D)
and both side-specific wedge budgets as functions of the double-pair
counts. For example, (x,y,m)=(72,75,70) forces q_A=0,q_D=2 and zero
complementary wedges on both sides. For (73,74,70), q_A=0,q_D=1; the
complementary wedge limits are zero on the left and one on the right.

## 4. Certificate and scope

[`check_parity_spectrum146.py`](../sims/check_parity_spectrum146.py) imports
the exact rational cosine and ordinary moment routines from
[check_spectral_window129.py](../sims/check_spectral_window129.py). It proves the even-character spectral cap
using rational Taylor enclosures, checks the zero eigenvalue, and performs
every subsequent comparison using exact fractions. It completed with
`PASS` on 14 December 2026. The script prints the complete finite output; the combined replay report records the exclusion.

These are necessary occupancy constraints. Neither a surviving parameter
triple nor an allowed pair of antipodal counts is a matching witness. The
[antipodal Sidon obstruction](antipodal-sidon-agent129.md) completes the
infeasibility proof from these bounds, without an occupancy search.
