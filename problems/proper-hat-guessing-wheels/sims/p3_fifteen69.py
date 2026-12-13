#!/usr/bin/env python3
"""Literal P3 K4,4 minus one edge witness, with base-eight row codes."""
import itertools as I
L=[12579920,14675970,12049443,12013956,14615129,8914139,86747,1204817]
R=[12055792,14641411,9597465,9588818,4391641,14442499,10743809,1332306]
M=[10384593,12021522,12019809,12018681,12001273,9495761,8910033,3282129,4793554,11817347,12782085,12804418,11796870,7079298,4268227,610499,10383961,12581891,13787693,14671916,12553270,9462299,8646683,1200667,10383953,9568263,1179649,2093124,2064385,9437265,8646673,37140,2397401,14090242,14090753,14090306,14090241,2360538,1242,34010,10285649,12586759,13632001,14446660,14417921,9437761,8392697,6436,6599249,10735619,10506753,10735682,10715137,6292050,6533138,86617,2761433,1465731,1465398,745836,1507329,812050,111633,676059]
def g(row,h):return (row>>3*h)&7
for h,b in I.product(range(8),repeat=2):
    if h!=b:
        assert g(L[b],h) not in (h,b)
        assert g(R[b],h) not in (h,b)
for h,a,c in I.product(range(8),repeat=3):
    if h not in (a,c):
        assert g(M[8*a+c],h) not in (h,a,c)
edges=[]
for h,k in I.combinations(range(8),2):
    D=set(range(8))-{h,k}
    misses=0
    for a,b,c in I.product(D,repeat=3):
        if b in (a,c):continue
        if not any(g(L[b],z)==a or g(M[8*a+c],z)==b or g(R[b],z)==c for z in (h,k)):
            misses+=1
    if misses==0:edges.append((h,k))
    if (h,k)==(0,4):assert misses==9
    print(h,k,misses)
expected=[(h,k) for h in range(4) for k in range(4,8) if (h,k)!=(0,4)]
assert edges==expected
print("PASS: exact fifteen-edge graph; 2250 required proper triples")
