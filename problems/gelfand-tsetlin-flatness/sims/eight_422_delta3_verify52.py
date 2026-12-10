#!/usr/bin/env python3
"""Exact replay of the (4,2,2) third-difference identity; no modular rank assertion."""
import collections as co, math, gzip, base64, json
from fractions import Fraction as Q
import numpy as np
from nonhook8_verify52 import character_rows, full_groups, localpart, add
DATA = (
'H4sIAAAAAAAC/61UW3IcMQi8i7/3QwgQcBZX7n+NMJJojZ1UKjXrrXVNm0erGzT7+ZkferVX+/X655Pmk+b/fcd5PhNcf/9H0zYN'
'/QTN16dM2rdoaNO8pYa2mvZUDX2jeVMNPaP528J70ezKZ94OG/0A21eNh+31mPVoW3eT3r+bVDRJSI9F0R+D64v34Rro2etH37b4'
'7W48HXj9GOAtvng+ukmoupOJ9hjq4uHNmHh8ZD6tyOhZ2V5m3SZg48YT0TAaEwmxrmSX4RO5txXqIbo7W0ismLitMmLTFRuktMoo'
'bJ1Jvju7qqyTuvPYZSk0Nofvk8h9mt56qFQQtBL0U1kiqCaIJYgliCWI7cXbb7xbP1eOcRKXHkY5n3leo5f5I7IbBY1SjYJGuTVK'
'xDUnRb0WhVajolGrUWFXYVdhV2FXYVfLm2I3WrtR7EaxG8VuFLthN1l7GyP2JWg+VY9SPWBklP4B/eO+m61inBWeq9KazMv9QRTS'
'vHvn0ESNNb/RdLhF3nLPYEava57jpeaXPMvz0v9EbG1MMFrrE6iOBTqPjU5jb3leIq9Gr0avxqhUVCpOqjgDnAHOgKykCKOVJY5m'
'k//0ZnbY5pNVxt48VkNjWyin0hdxV4u26phLirDzQkG6EPdoC5HpZKF2nJZkv42hJDskOyRnL4ZTkr0kGxoMDXYrK0NJsqfnsJax'
'GobDpcOlw6XDpdW5RGUoEZZepxnOMBAbiA3Edife4zOMz2+xGqQje0lR2cmYPzq9lCQqdXxDlW3YQQb3WBLVMBLe8rWkK7q3dJHu'
'qV8zvBXUyhgrmLyyubANxoDkpq9GdcE9q6sJW8BtkrNDgavDJMfKeV2vaCkVuJZjSo4pOU7kOBE4keNEoPqQaim5CVHo1FV3fX4D'
'duiKGPQLAAA=')

def main():
    patterns,certs=json.loads(gzip.decompress(base64.b64decode(DATA)))
    one=(1,0,0)
    target={tuple(sorted([one]*4+[(2+i,1,0),(5-i,0,1)])):c for i,c in enumerate([1,-3,3,-1])}
    def drop(v):
        return len(v)<6 or len(v)==6 and (v.count(one)>=5 or v.count(one)>=4 and any((a,0,0) in v for a in (2,3))) or len(v)==7 and v.count(one)>=6
    rows=character_rows((4,2,2),{t for d,tags in certs for i,t in tags})
    ids={v:j for j,v in enumerate(target)};raw={}
    for i,(ar,rho) in enumerate(patterns):
        ar=tuple(map(tuple,ar));rho=tuple(map(tuple,rho))
        assert len(ar)==8 and all(len(a)==3 and a[0]>=1 and min(a)>=0 for a in ar+rho)
        assert tuple(map(sum,zip(*(ar+rho))))==(11,1,1)
        keys,g=full_groups(ar);keys=[tuple(sorted(v+rho)) for v in keys]
        keep={j:ids.setdefault(v,len(ids)) for j,v in enumerate(keys) if not drop(v)}
        for t in {t for d,tags in certs for j,t in tags if j==i}:
            r=np.zeros(len(keys),np.int64);np.add.at(r,g,rows[t]);raw[i,t]={u:int(r[j]) for j,u in keep.items() if r[j]}
    tv={ids[v]:Q(c) for v,c in target.items()};g=0
    for expected,tags in certs:
        basis={};tags=list(map(tuple,tags))
        for i,tag in enumerate(tags):
            a={u:Q(x) for u,x in raw[tag].items()};w={i:Q(1)}
            while a:
                u=max(a);x=a[u]
                if u not in basis:
                    basis[u]=({j:v/x for j,v in a.items()},{j:v/x for j,v in w.items()});break
                b,c=basis[u];add(a,b,-x);add(w,c,-x)
        z=tv.copy();ww={}
        while z:
            u=max(z);x=z[u];b,c=basis[u];add(z,b,-x);add(ww,c,x)
        den=math.lcm(*(x.denominator for x in ww.values()));assert den==int(expected)
        out={}
        for i,x in ww.items():add(out,raw[tags[i]],int(x*den))
        assert out=={ids[v]:c*den for v,c in target.items()}
        g=math.gcd(g,den)
        print('PASS 422 third difference',den,'weighted rows',len(ww),flush=True)
    assert g==144 and localpart(g)==1
    print('PASS localized gcd',g,'patterns',len(patterns),'projected columns',len(ids),flush=True)
if __name__=='__main__':main()
