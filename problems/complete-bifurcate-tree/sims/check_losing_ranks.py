from pathlib import Path
from collections import Counter, defaultdict

def canon(w):
    m={}
    return ''.join(m.setdefault(x,str(len(m))) for x in w)
def key(w):return min(canon(w),canon(w[::-1]))
def square(w,p):
    return any(w[i:i+k]==w[i+k:i+2*k] for k in range(1,p+1) for i in range(len(w)-2*k+1))
def factor_keys(w,lengths):
    return {key(w[i:i+k]) for k in lengths for i in range(len(w)-k+1)}
def check(records,p):
    known={}; lengths=set()
    for w,gap in records:
        f=key(w); assert f not in known and not square(w,p) and 0<=gap<=len(w)
        r=1
        for x in '01234':
            v=w[:gap]+x+w[gap:]
            if square(v,p):continue
            hits=factor_keys(v,lengths)&known.keys()
            assert hits,(w,gap,x,v)
            r=max(r,1+min(known[z] for z in hits))
        known[f]=r;lengths.add(len(f))
    minimal=[]
    for f in sorted(known,key=lambda x:(len(x),x)):
        if not (factor_keys(f,{len(z) for z in minimal})&set(minimal)):minimal.append(f)
    print('period',p,'records',len(known),'maxrank',max(known.values()),'minimal',len(minimal),'lengths',sorted(Counter(map(len,minimal)).items()))
    return known,minimal
def read(name):
    return [(w,int(g)) for w,g in map(str.split,(Path(__file__).parent/name).read_text().splitlines())]
if __name__=='__main__':
    A,M=check(read('losing5.cert'),5)
    assert len(A)==131 and len(M)==58 and max(A.values())==14
    assert {w:A[w] for w in ['0102010','01023010','012030120','0120232042','01202324214']}=={'0102010':4,'01023010':8,'012030120':13,'0120232042':10,'01202324214':11}
    B,_=check(read('losing6.cert'),6)
    assert len(B)==49 and B['01201301']==20
    print('PASS')
