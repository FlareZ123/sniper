"""Exact sharp threshold at n=15 when all complementary singletons occur.
Replays sparse rational duals; standard library only.
"""
from codimension_three_seventeen_agent23 import powers,rank_condition
from fractions import Fraction as F
from math import comb
from pathlib import Path
import base64,zlib,json

n=15; Q=10**9; p=powers(n)

def system(I,witness):
    bits=2+witness; P=I+1; bounds=[]; rows=[]
    allowed=[not (s&3==3 and not s&4) for s in range(1<<bits)]
    for s in range(1<<bits):
        for t in range(P):
            lo=0 if allowed[s] else comb(I,t)
            hi=0 if s.bit_count()+t<=1 else comb(I,t)
            bounds.append((lo,hi))
    for s in range(1<<bits):
        if not allowed[s]:continue
        js=[j for j in range(bits) if not s>>j&1 and allowed[s|1<<j]]
        for t in range(P):
            for sub in range(1<<len(js)):
                J=[j for k,j in enumerate(js) if sub>>k&1]
                row={s*P+t:I-t-1+len(J)}
                if t<I:row[s*P+t+1]=-(t+1)
                for j in J:row[(s|1<<j)*P+t]=-1
                rows.append(row)
    return bounds,rows

def objective(I,witness,virtual):
    P=I+1; coeff=[]; const=0; bits=2+witness
    weights=[17,17,14,20]; delta=1
    W=sum(delta if virtual>>j&1 else weights[j] for j in range(2))+(14 if witness else 0)+I*20
    for s in range(1<<bits):
        g=s.bit_count()-(s==7)
        vs=[j for j in range(2) if virtual>>j&1 and s>>j&1]
        ww=sum(weights[j] for j in range(bits) if s>>j&1 and not virtual>>j&1)
        for t in range(P):
            z=p[s.bit_count()+t]*(0 if len(vs)>1 else (n-4)*delta if vs else n*(ww+t*20)-4*W)
            if z<0 and g+t>3:const+=comb(I,t)*z;z=0
            coeff.append(z)
    return coeff,const

def main():
    assert rank_condition(15,3)
    cert=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('pair_dual15_agent23.txt').read_text())))
    seen=set(); positive=0
    for I,witness,virtual,dual in cert:
        key=(I,witness,virtual);assert key not in seen;seen.add(key)
        assert 0<=I<=12 and witness in (0,1) and virtual in (0,1,3)
        bounds,rows=system(I,witness);c,const=objective(I,witness,virtual)
        residual=list(map(F,c));used=set()
        for rec in dual:
            j=rec[0]; assert j not in used and 0<=j<len(rows);used.add(j)
            v=F(rec[1]*p[0],Q) if len(rec)==2 else F(rec[1],rec[2])
            assert v<=0
            for k,a in rows[j].items():residual[k]-=v*a
        lower=const+sum(v*(lo if v>=0 else hi) for v,(lo,hi) in zip(residual,bounds))
        assert lower>=0,(key,lower)
        positive+=lower>0
    assert seen=={(I,j,v) for I in range(13) for j in (0,1) for v in (0,1,3)}
    print('PASS: 78 exact pair-cylinder duals;',positive,'strict bounds;',78-positive,'zero bounds')
if __name__=='__main__':main()
