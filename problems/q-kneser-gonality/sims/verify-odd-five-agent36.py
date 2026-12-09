from itertools import combinations, product
# Binary generator: 35 coordinate functionals on F_2^16, grouped in sevens of five.
G=[30125,1901,32347,52962,49437,60383,3839,63725,48504,41551,54119,7479,54783,23092,16551,42739,6675,43959,38042,33235,19769,5321,21267,10700,9193,40469,2469,34505,29614,25461,14539,5083,11557,59222,58043]
d=16

def rank(rows):
    a=list(rows)
    r=0
    for j in range(2*d):
        i=next((i for i in range(r,len(a)) if (a[i]>>j)&1),None)
        if i is None: continue
        a[r],a[i]=a[i],a[r]
        for k in range(r+1,len(a)):
            if (a[k]>>j)&1: a[k]^=a[r]
        r+=1
    return r

for s in combinations(range(7),4):
    assert rank(G[5*i+j] for i in s for j in range(5))==d
count=0
for p in product(range(3),repeat=7):
    if max(p.count(i) for i in range(3))>3: continue
    rows=[]
    for i,c in enumerate(p):
        for g in G[5*i:5*i+5]:
            rows.append(g if c==0 else g<<d if c==1 else g|(g<<d))
    assert rank(rows)==2*d,p
    count+=1
assert count==1050
print('PASS: 35 four-block projections,',count,'ordered colour systems')
