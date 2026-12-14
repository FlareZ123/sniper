#!/usr/bin/env python3
"""Complete coverage replay for the base and split stable-AND ledgers."""
import base64,gzip,json,sys
from pathlib import Path
from collections import Counter
try:
    from verify_conditioned_and80 import compositions, owner_domains, validate_record
    from verify_split_and80 import check
except ModuleNotFoundError:
    from verify80 import compositions,owner_domains,validate_record
    from verify_split80 import check

def verify(path,complete):
    a=json.loads(gzip.decompress(base64.b64decode(Path(path).read_text())))
    records={}
    for kind in ('base','split'):
        for rec in a[kind]:
            k,v=rec['k'],tuple(rec['v']);key=k,v
            assert key not in records and k in complete
            records[key]=kind,rec
    gaps=[];grand=Counter();reps=0
    for k in complete:
        counts=Counter();n=0
        for v in compositions(12-k,6):
            if max(v)>3 or tuple(sorted(v[1:],reverse=True))!=v[1:]:continue
            key=k,v
            if not all(owner_domains(v)):
                assert key not in records;counts['empty']+=1;continue
            assert key in records,('UNCOVERED',key)
            kind,rec=records.pop(key)
            if kind=='base':
                status,gap,r=validate_record(k,v,rec);assert status=='cert'
            else:gap,r=check(k,v,rec)
            counts[kind]+=1;n+=r;gaps.append(gap)
        print('COMPLETE',k,dict(counts),'row representatives',n,flush=True)
        grand.update(counts);reps+=n
    assert not records
    print('PASS COMPLETE',dict(grand),'row representatives',reps,'minimum positive gap',min(gaps),flush=True)
if __name__=='__main__':verify(sys.argv[1],[int(x) for x in sys.argv[2:]])
