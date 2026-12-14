from itertools import product
weights=[1,3,5,7,9]
fibers={}
for bits in product((0,1),repeat=5):
    value=sum(w*b for w,b in zip(weights,bits))
    cardinality=sum(bits)
    fibers.setdefault(value,[0]*6)[cardinality]+=1
profile=[fibers.get(s,[0]*6) for s in range(sum(weights)+1)]
expected={
 8:[0,0,2,0,0,0],9:[0,1,0,1,0,0],10:[0,0,2,0,0,0],
 12:[0,0,2,0,0,0],13:[0,0,0,2,0,0],15:[0,0,0,2,0,0],
 16:[0,0,1,0,1,0],17:[0,0,0,2,0,0]}
assert {s:c for s,c in enumerate(profile) if sum(c)>1}==expected
assert sum(sum(c) for c in profile)==32
assert sum(1 for c in profile if sum(c)>1)==8
print("PASS: all 32 subsets; six equal-cardinality pairs and two mixed-cardinality pairs")
