"""Explicit four-weight labeling of r copies of the triangle with k leaves/hub.
Each row contains hub vertices, triangle edges AB,BC,CA, pendant edges in
hub order, then leaf vertices in matching order. No solver required.
"""
def construction(k,r):
    assert k>=3 and r>=1
    M=6*r*(k+1); P=3*k*r
    rows=[]
    for i in range(1,r+1):
        def blk(e,rev=False):return r*(e-1)+(r+1-i if rev else i)
        pend=[]
        for h in range(3):
            for j in range(k):
                # even k: pairs of ascending/descending; odd k: first
                # descending, then balanced pairs.
                rev=(j%2==1) if k%2==0 else (j%2==0)
                pend.append(blk(h*k+j+1,rev))
        if k%2==0:
            a=P+r+1-i;b=P+2*r+1-i;c=P+2*r+2*i-1
            ab=P+2*r+2*i;bc=P+5*r+1-i;ca=P+6*r+1-i
        else:
            a,b,c=(blk(3*k+t,True) for t in (1,2,3))
            ab,bc,ca=(blk(3*k+t) for t in (4,5,6))
        rows.append([a,b,c,ab,bc,ca]+pend+[M+1-e for e in pend])
    return rows

def verify(k,r,rows):
    M=6*r*(k+1); assert len(rows)==r
    assert sorted(x for row in rows for x in row)==list(range(1,M+1))
    values=set()
    for row in rows:
        a,b,c,ab,bc,ca=row[:6];pend=row[6:6+3*k];leaf=row[6+3*k:]
        hubs=[a+ab+ca+sum(pend[:k]),b+ab+bc+sum(pend[k:2*k]),c+bc+ca+sum(pend[2*k:])]
        assert hubs[0]<hubs[1]<hubs[2]
        assert all(w>M+1 for w in hubs)
        assert all(e+v==M+1 for e,v in zip(pend,leaf))
        values.update(hubs+[M+1])
    assert len(values)==4
    return sorted(values)

if __name__=='__main__':
    for k in range(3,51):
        for r in range(1,51):verify(k,r,construction(k,r))
    print('2400 exact parameter checks passed')
    print('k=3,r=2:',verify(3,2,construction(3,2)))
    print('k=4,r=2:',verify(4,2,construction(4,2)))
