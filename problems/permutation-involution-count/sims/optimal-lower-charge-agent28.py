"""Exact arithmetic for the optimal permutation involution lower bound.
The structural and classification reductions are in the companion manuscript.
"""
from fractions import Fraction as F
from math import factorial, prod

def strict_charge(charge, degree):
    charge = F(charge)
    assert charge**2 < 3**(degree-1), (charge, degree)


# Binary information-set split, threshold 2/9.
assert 2**14 < 3**9
assert (F(9,7)**9 * F(7,2)**2)**2 < 3**9
# Degree five: sign rank <= k/8 or >= k/8.
assert F(8,7)**8 * 28 < F(9,5)**8
assert 10**8 * 2 < 9**8 * 5
# Remaining small affine layers (9 handled by strict binomial inequality).
for b, charge in [(4,4),(7,21),(8,21),(9,72)]:
    strict_charge(charge,b)
assert 16 < 3**4   # degree 16, remaining charge 3**(7/2)
assert 32*31 < 3**8  # degree 32, remaining charge 3**(15/2)

# All prime powers <=55; omit the special affine degrees already handled.
prime_powers={}
for p in range(2,56):
    if any(p%d==0 for d in range(2,p)):
        continue
    b,s=p,1
    while b<=55:
        prime_powers[b]=(p,s)
        b*=p; s+=1
special={2,3,4,5,7,8,9,16,32}
for b,(p,s) in sorted(prime_powers.items()):
    if b not in special:
        strict_charge(b*prod(b-p**j for j in range(s)), b)
print('affine degrees:',sorted(prime_powers))

# Alternating socles, with exact involution count in the small cases.
for a in range(5,13):
    i=sum(factorial(a)//(2**t*factorial(t)*factorial(a-2*t))
          for t in range(0,a//2+1,2))
    o=4 if a==6 else 2
    strict_charge(max(F(o),F(o*factorial(a),2*i*i)),a)
assert (36*14)**2 < 3**12
assert F(15,14)**2 < 3
# PSL2(q): outer order <= log2(b!), and i(T)>=sqrt(|T|).
for b in range(5,56):
    strict_charge(factorial(b).bit_length(),b)

# Every other simple socle of minimum faithful degree <=55.
# Columns: name, order, outer order, minimum degree, lower i(T).
# M12 and M24 use one involution class from ATLAS; other rows use
# the minimum faithful degree of T plus the identity.
rows=[
 ('PSL3(3)',5616,2,13,14),
 ('PSL3(4)',20160,12,21,22),
 ('PSL3(5)',372000,2,31,32),
 ('PSL4(3)',6065280,4,40,41),
 ('PSL5(2)',9999360,2,31,32),
 ('PSU3(3)',6048,2,28,29),
 ('PSU3(5)',126000,6,50,51),
 ('PSp4(3)=PSU4(2)',25920,2,27,28),
 ('Sp6(2)',1451520,1,28,29),
 ('M11',7920,1,11,12),
 ('M12',95040,2,12,1+95040//240),
 ('M22',443520,2,22,23),
 ('M23',10200960,1,23,24),
 ('M24',244823040,1,24,1+244823040//21504),
]
for name,order,o,b,i in rows:
    strict_charge(max(F(o),F(o*order,i*i)),b)
    print(name,b,'charge <=',max(F(o),F(o*order,i*i)))
# Small product-action primitive groups.
for m in (5,6,7):
    strict_charge(2*factorial(m)**2,m*m)
# Maroti large-degree bound; monotonicity handled analytically.
assert 56**15 < 3**55
print('all sharp lower-charge exact arithmetic checks passed')
