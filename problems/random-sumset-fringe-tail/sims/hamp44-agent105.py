"""Exact rational arithmetic certificate for HAMP arXiv:2001.08931v1 C4.4."""
from fractions import Fraction as F

a=b=F(1,2)
z=F(2)
q=F(1)
swaps=[]
for i in range(1,21):
    c=b+(1-b)*z
    d=1-(1-a)*c
    assert 0<a<1 and 0<b<1 and z>=1 and c>=1 and d>0
    q*=a/d
    b=b/c
    z=c
    if b<a:
        a,b=b,a
        swaps.append(i)
assert swaps==[1,4,5,6,8,10,11,12,13,14,16,18,19,20]
assert (a,b,z)==(F(230553625567232,786913667555123),F(163028646368000,556360041987891),F(786913667555123,786662791239782))
assert q<F(1167,100)
assert z*(1-a*b)<1
upper=q*(1+(z-1)*(1-a)*(1-b)/(a*b*(1-z*(1-a*b))))
assert upper<12
# HAMP Theorem 3.20: exact rational bounds for ell(2k).
bounds={0:(12165,12255),1:(18434,18614),2:(18713,18959),3:(15728,16019),4:(11801,12119),5:(8188,8523),6:(5355,5700)}
for i,j in zip([2,1,3,0,4,5],[1,3,0,4,5,6]):
    assert bounds[i][0]>bounds[j][1]
assert 256*F(bounds[6][0],100000)>12
# Reproduce sufficient comparisons directly from the source's Table 1,
# using the exact coupling error e for the anchored missing count.
counts=[8592305829704,4442759682300,2367846591103,1174068145740,
559669653171,256031157923,114186380080,49736070308,21123843993,
8778930083,3543398884,1378772067,508048560,174732658,54900922,
15344643,3692910,737437,116855,13885,1134,55,1]
assert sum(counts)==2**44
# With two anchored zeros, index 23 onward can be missing with total
# probability <= (1/4)*(3/4)^22/(1-3/4) = (3/4)^22.
# This equals the source's 16/9*(3/4)^24.
e=F(3,4)**22
p=[F(x,2**44) for x in counts]
# Signed comparison directly via convolution kernel; use oscillation of
# the kernel times TV bound, tighter than summing pointwise errors.
def kernel(k,j):
    return F(k-j+1,2**(k-j+2)) if j<=k else F(0)
for k,l in zip([2,1,3,0,4,5],[1,3,0,4,5,6]):
    coeff=[kernel(k,j)-kernel(l,j) for j in range(max(k,l)+2)]
    central=sum((kernel(k,j)-kernel(l,j))*pj for j,pj in enumerate(p))
    assert central-e*(max(coeff)-min(coeff))>0, (k,l,central)
central6=sum(kernel(6,j)*pj for j,pj in enumerate(p))
assert 256*(central6-e*F(1,4))>12
print("PASS: HAMP 4.4 20-step exact moment certificate; upper =", float(upper))
print("PASS: initial 6 strict gaps from published bounds and Table 1; U6 > 12")
