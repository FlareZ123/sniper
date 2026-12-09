from itertools import combinations
from math import comb

W = {
    1:[13],2:[13,49],3:[13,49,38],4:[13,49,38,26],
    5:[7,11,21,50,44],6:[19,37,41,14,50,28],
    7:[7,41,49,26,50,28,44],
    8:[7,35,13,49,22,26,44,56],
    9:[11,35,21,37,14,22,50,44,56],
    10:[7,11,21,41,49,38,26,50,28,44],
}

def witness(a,b0):
    return [3,5,10,25,22] if a==5 and b0==5 else [m&((1<<a)-1) for m in W[b0]]

def counts(a,masks):
    return [sum((m>>i&1)==c==(m>>j&1) for m in masks)
            for i,j in combinations(range(a),2) for c in (0,1)]

def formula(a,b):
    q,r=divmod(b,5)
    alpha=4 if a==5 else 6
    return 2*comb(a,2)*comb(q,2)+alpha*r*q+(0 if b%10!=5 else (2 if a==5 else 4))

def check():
    for a in (5,6):
        assert set(counts(a,witness(a,10)))=={2}
        for b in range(1,101):
            t,r=divmod(b-1,10);b0=r+1
            masks=witness(a,b0)+t*witness(a,10)
            assert len(masks)==b
            assert all(m.bit_count() in {a//2,(a+1)//2} for m in masks)
            v=counts(a,masks)
            R=sum(comb(x,2) for x in v)
            assert R==formula(a,b),(a,b,R,formula(a,b))
    print('PASS: 20 base matrices, 200 periodic witnesses, exact rectangle counts')

if __name__=='__main__':check()
