"""Two actual-position profiles exclude the remaining zero outlier.

E=(4,5,8,12), exterior masses at least(1,0,0,1), with m8=0.
Ordinary quotient scalars are(1,2,1,z), z!=0, and the type12
exception has scalar0 and is selected in both profiles.
"""
E=(4,5,8,12)
U=(6,7,9,10,11,13,14,15)
I=(13,14,15)
ROWS=(((-1,1,0,0),-1),((0,0,0,0),2))

def hit(w,g):
    return (w&g).bit_count()%2

def gaps(d):
    return tuple(sum(hit(w,g)*(1-2*int(g in I)) for g in U)
                 +sum(hit(w,g)*(1-2*t) for g,t in zip(E,d))
                 for w in range(16))

def verify():
    expected=(
        (0,0,2,0,2,6,4,6,2,2,4,2,8,4,2,4),
        (0,2,2,2,2,4,4,4,2,4,4,4,8,2,2,2),
    )
    dual={}
    for (d,a),want in zip(ROWS,expected):
        gs=gaps(d)
        assert gs==want and min(gs)==0 and sum(d)+len(I)==3
        for w,G in enumerate(gs):
            if G:continue
            dd=tuple(1-t if hit(w,g) else t for g,t in zip(E,d))
            s=sum(dd);b=1-hit(w,12)
            assert s in (-1,0) and b==1
            if s==-1:
                # The p-1 exterior positions include the zero-projection one,
                # so only p-2 nonzero projection factors remain.
                continue
            assert w==0 and dd[3]==0
            key=(w,'exceptional_H')
            dual[key]=dual.get(key,0)+a*2**dd[1]
    assert all(v==0 for v in dual.values())
    assert sum(a for _,a in ROWS)==1
    print('PASS: two literal profiles; 32 binary gaps; four ties; common-H dual zero; RHS 1')

if __name__=='__main__':verify()
