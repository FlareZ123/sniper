#!/usr/bin/env python3
"""Exact finite proof check for h=t=1, after the analytic Pell unit cutoff."""
from math import prod
assert 8**64 > (5+145800*64**4)*5**64
assert 5*65**4 < 8*64**4
def rise(a,d):
    return prod(range(a,a+d))
f0,f1=0,1
l0,l1=2,1
rows=[]
count=0
hits=[]
for n in range(1,64):
    D,U=f1,l1
    assert U*U-5*D*D==4*(-1)**n
    f0,f1=f1,f0+f1
    l0,l1=l1,l0+l1
    if n%2==0 or (U-4)%5: continue
    k=(U-4)//5
    if k<=0 or (k+D-2)%2: continue
    l=(k+D-2)//2
    g=l-k
    assert (l+1)*(l+2)==(k+1)*(l+k+2)
    if g<=0 or g%2==0: continue
    top=(k-1)//2
    if k>=10: top=min(top,3*n)
    candidates=0
    for b in range(2,top+1):
        candidates+=1
        count+=1
        if rise(k-b,b+1)==b*rise(l+1-b,b):
            hits.append((n,k,l,b))
    rows.append((n,k,l,candidates))
    print("Pell row",n,k,l,"candidates",candidates)
assert rows==[(7,5,8,1),(19,1869,3024,56),(31,602069,974168,92),(43,193864605,313679520,128),(55,62423800997,101003831720,164)]
assert count==441 and not hits
print("exact candidates",count,"positive magnitude hits",len(hits))
