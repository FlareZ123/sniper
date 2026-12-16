"""Literal witness/period replay for all widths of heights 13 and 14."""
import json
from pathlib import Path
D={int(a):{int(b):w for b,w in ds.items()} for a,ds in
   json.loads(Path(__file__).with_name('grid_13_14_agent32.json').read_text()).items()}

def lower(a,b):
    if a<=2 or b<=2:return 0
    k=(a+1)//2; alpha=(k-1)**2 if a%2 else k*(k-1); m=a*(a-1)
    q,R=divmod(alpha*b,m);g=0
    if b%2:
        d=(k-1)*(b-1)//2-(2*k-1)*q;t=max(0,-d,d-k)
        g=(k-1)*t if a%2 else k*t+(k*t%2)
    return m*q*(q-1)//2+q*R+g

def slots(rows,masks):
    return [sum((m>>i&1)==(m>>j&1)==c for m in masks)
            for i in rows for j in rows if i<j for c in (0,1)]

def count(rows,masks):return sum(x*(x-1)//2 for x in slots(rows,masks))

def witness(a,b):
    if a==13 and b in D[13]:return list(range(13)),D[13][b]
    w=D[14][b]; rows=list(range(14))
    if a==13:rows=min(([i for i in rows if i!=j] for j in rows),key=lambda r:count(r,w))
    return rows,w

def value(a,b):return max(lower(a,b),lower(b,a))+2*(a==14 and b==17)

def main():
    period=D[14][26];assert set(slots(range(14),period))=={6}
    literal=residues=shifted=0
    for a in (13,14):
        for b in sorted(D[14]):
            if a==13 and b==43:continue
            rows,w=witness(a,b)
            assert len(w)==b and len(rows)==a and all(0<=m<1<<14 for m in w)
            assert all(sum((m>>i)&1 for i in rows) in (a//2,(a+1)//2) for m in w)
            assert count(rows,w)==value(a,b),(a,b,count(rows,w),value(a,b))
            literal+=1
        for r in range(1,27):
            b=r+26 if (lower(a,r)<lower(r,a) or (a,r)==(14,17)) else r
            rows,w=witness(a,b)
            assert count(rows,w)==lower(a,b),(a,b)
            assert set(slots(rows,period))=={6}
            if b!=r:
                rows0,w0=witness(a,r);assert count(rows0,w0)==value(a,r)
            for t in (1,2):
                assert count(rows,w+period*t)==lower(a,b+26*t)
                shifted+=1
            residues+=1
    print(f'PASS: {literal} finite witnesses, {residues} residues, {shifted} shifted replays')
if __name__=='__main__':main()
