#!/usr/bin/env python3
"""Exclude f=3, m=0, b>=13 at every opposite degree g>=2.

Exact dependency: the sibling cone_zero_ray_size63.py supplies the complete
integer numerator ledger, specialized to m=0.  Requires Python 3 and SymPy.
See q1-cone-cubic-lower-degree-agent63.md for the full theorem and inherited
b<=12 result.  This script performs a universal coefficient check, no census.
"""
from pathlib import Path
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
import argparse,hashlib,json,time
import cone_zero_ray_size63 as zero

EXPECTED = {
    'positivity': (640,(39,15),1),
    'row_contradiction': (714,(41,16),3),
}

def cubic_tail():
    R,x,y=ring('x,y',ZZ)
    b=13+x;g=2+y;den=b-3;an=b*((b-1)*g+2*b)
    out={}
    for name,p in zip(('positivity','row_contradiction'),zero.polynomials()):
        mf,mb,ma=p.degrees();cs={j:{} for j in range(ma+1)}
        for (i,k,j),c in p.items():cs[j][k]=cs[j].get(k,0)+c*3**i
        def base(j):
            ans=R.zero
            for k in range(mb,-1,-1):ans=ans*b+cs[j].get(k,0)
            return ans
        poly=base(ma);dn=den
        for j in range(ma-1,-1,-1):
            poly=poly*an+base(j)*dn;dn*=den
        item={'terms':len(poly),'min':min(poly.values()),
              'constant':poly.get((0,0),0),'degrees':poly.degrees(),
              'sha256':zero.fingerprint(poly),'a_degree':ma}
        assert item['min']>0 and item['constant']>0,name
        assert (item['terms'],item['degrees'],item['min'])==EXPECTED[name],name
        print(name,item,flush=True);out[name]=item
    out['all_pass']=True
    return out

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,
        default=Path(__file__).with_name('cone-cubic-zero-tail63-output.json'))
    args=parser.parse_args();start=time.monotonic();result=cubic_tail()
    result['source_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    result['ledger_dependency']='cone_zero_ray_size63.py'
    result['ledger_dependency_sha256']=hashlib.sha256(Path(zero.__file__).read_bytes()).hexdigest()
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print('PASS all; elapsed',time.monotonic()-start,flush=True)
