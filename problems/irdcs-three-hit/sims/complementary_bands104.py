#!/usr/bin/env python3
"""Exact complementary-modulus-band capacity certificate (Agent104).

All operations are Python standard-library exact integers or Fractions.
The analytic proof derives the floor identities and period for every n;
the 840 capacity residues and 2520 ratio residues establish the finite conclusions.
"""
from fractions import Fraction as F
import json

def ceil_div(n,d):
    assert n>=1 and d>=1
    return (n+d-1)//d

def low_capacity(n):
    return (4*(n//4)+sum(ceil_div(n,j) for j in range(4,9))
            -5-9*(n//10))

def interior_capacity(n):
    return (4*(n//4)+sum(ceil_div(n,j) for j in range(4,9))
            -5-9*(n//9))

def direct_low(n):
    return sum(min(9,ceil_div(n,d))
               for d in range(n//10+1,n//4+1))

def direct_interior(n):
    return sum(ceil_div(n,d) for d in range(n//9+1,n//4+1))

def ceiling_sum(n):
    return sum(ceil_div(n,j) for j in range(4,9))

def ratio_margin(n):
    return n-ceiling_sum(n)-4-n//9

def main():
    rows=[]
    for n in range(1,841):
        b=low_capacity(n)
        i=interior_capacity(n)
        assert b==direct_low(n)
        assert i==direct_interior(n)
        assert b-i==9*(n//9-n//10)
        assert low_capacity(n+840)-b==827
        rows.append((n,n-b,840*b-827*n))

    assert min((gap,n) for n,gap,error in rows)==(-5,9)
    assert min((gap,n) for n,gap,error in rows if n>=310)==(1,329)
    assert max(error for n,gap,error in rows)==4717
    assert 840*low_capacity(169)-827*169==4717
    assert 309-low_capacity(309)==0
    # If n=r+840*q with 1<=r<=840, its gap is gap(r)+13*q.
    # q>=1 gives at least -5+13=8; q=0,n>=310 is checked above.
    assert -5+13>0

    assert sum(F(1,j) for j in range(4,9))==F(743,840)
    assert F(1)+F(743,840)-F(9,10)==F(827,840)
    assert F(1)-F(743,840)==F(97,840)
    assert F(1)-F(827,840)==F(13,840)
    assert F(1,4)+F(13,3360)==F(853,3360)

    examples=[]
    for n,a,h in [(2000,4,50),(10000,16,254)]:
        required=n-interior_capacity(n)-9*a
        assert h==(required+3)//4
        assert 4*(h-1)<required<=4*h
        examples.append({"n":n,"A":a,"H_at_least":h,
                         "extreme_points_at_least":n-interior_capacity(n)})
    for n,h in [(1000,5),(2000,9),(10000,40)]:
        required=n-low_capacity(n)
        assert h==(required+3)//4

    # General tradeoff: liminf(4H/n) >= 97/840-limsup(9A/n).
    # At most 1.5% low-nine points forces at least 211/2100 high-four points.
    low_nine_point_cap=F(3,200)
    conditional_high=F(97,840)-low_nine_point_cap
    assert conditional_high==F(211,2100)
    assert conditional_high>F(1,10)

    # Exact cancellation behind 4*M-9*m >= n-ceiling_sum(n)-4.
    # This is the constant coefficient after replacing the two band
    # counts by their distinct-modulus slot capacities.
    for n in range(1,2521):
        assert (9*(n//9+1)-4*(n//4)-n+interior_capacity(n)
                ==-n+ceiling_sum(n)+4)
    assert 2520-sum(2520//j for j in range(4,9))-2520//9==11
    ratio_rows=[(ratio_margin(n),n) for n in range(1,2521)]
    assert min(ratio_rows)==(-8,1)
    assert min((f,n) for f,n in ratio_rows if n>=1802)==(1,1802)
    assert max(n for f,n in ratio_rows if f<=0)==1801
    assert ratio_margin(1801)==0 and ratio_margin(1802)==1
    assert all(ratio_margin(n+2520)-f==11 for f,n in ratio_rows)
    assert -8+11>0
    # n=r+2520*q: either r>=1802,q=0, or q>=1. Thus f(n)>0
    # for n>=1802, forcing 4*M>10*m and M>=floor(5*m/2)+1.
    assert (F(3,2)-F(743,840))/4==F(517,3360)

    # Couple the exact extreme inequality to the degree-18 least-modulus
    # endpoint alpha_* < 673/6138, independently checking that comparison.
    C=F(100001,100000)
    delta=F(133,100000)
    ell=F(1,682)
    assert (C-F(1,10))*ell+F(9,2)*ell*ell<delta
    upper_m=F(1,9)-ell
    assert upper_m==F(673,6138)
    ratio_lower=F(9,4)+F(97,3360)/upper_m
    assert ratio_lower==F(947211,376880)
    assert ratio_lower>F(251329,100000)

    print(json.dumps({
        "status":"PASS",
        "residues":840,
        "period":840,
        "capacity_period_increment":827,
        "smallest_gap_in_period":-5,
        "smallest_gap_for_310_through_840":1,
        "largest_scaled_rounding_error":4717,
        "four_hit_row_above_n_over_4_for_all_n_at_least":310,
        "high_four_point_density":"13/840",
        "combined_extreme_point_density":"97/840",
        "conditional_low_nine_point_upper":str(low_nine_point_cap),
        "conditional_high_four_point_lower":str(conditional_high),
        "largest_modulus_lim_inf":"853/3360",
        "extreme_span_lim_inf":"517/3360",
        "extreme_ratio_lim_inf_strict_lower":"947211/376880",
        "ratio_period":2520,
        "ratio_period_increment":11,
        "ratio_above_five_halves_for_all_n_at_least":1802,
        "conditional_examples":examples
    },sort_keys=True))

if __name__=="__main__":
    main()
