"""Independent order-10 grid-animal enumeration by Redelmeier branching.

Unlike the search's iterative grow-and-deduplicate generator, this anchors
the lexicographically least vertex at (0,0), branches on a frontier, and
forbids previously skipped frontier vertices. It checks the complete final
translation/central-inversion orbit set against the saved search output.
"""

from __future__ import annotations

import hashlib
import json
from pathlib import Path


def shifted(shape):
    xmin=min(x for x,y in shape)
    ymin=min(y for x,y in shape)
    return tuple(sorted((x-xmin,y-ymin) for x,y in shape))


def halfplane(p):
    x,y=p
    return x>0 or x==0 and y>=0


def enumerate_redelmeier(n):
    output=set()
    leaves=0

    def visit(occupied,frontier,forbidden):
        nonlocal leaves
        remaining=set(frontier)
        blocked=set(forbidden)
        while remaining:
            p=min(remaining)
            remaining.remove(p)
            larger=occupied|{p}
            if len(larger)==n:
                representative=shifted(larger)
                assert representative not in output, 'Redelmeier duplicate'
                output.add(representative)
                leaves+=1
            else:
                new=set(remaining)
                x,y=p
                for q in ((x+1,y),(x-1,y),(x,y+1),(x,y-1)):
                    if halfplane(q) and q not in larger and q not in blocked:
                        new.add(q)
                visit(larger,new,blocked)
            blocked.add(p)

    visit(set(),{(0,0)},set())
    assert leaves==len(output)
    return output


def reflected(shape):
    return shifted([(-x,-y) for x,y in shape])


def mask(shape):
    assert all(0<=x<10 and 0<=y<10 for x,y in shape)
    return sum(1<<(x+10*y) for x,y in shape)


def main():
    import argparse
    import gzip
    parser=argparse.ArgumentParser()
    parser.add_argument('certificate',nargs='?',default=str(Path(__file__).with_name('grid-completions-agent96.json')))
    parser.add_argument('--output')
    args=parser.parse_args()
    source=Path(args.certificate)
    raw=source.read_bytes()
    decoded=gzip.decompress(raw) if source.suffix=='.gz' else raw
    data=json.loads(decoded)
    assert data['format']=='grid-covariance-v1' and data['size']==10 and data['stride']==10
    stored=set()
    for code,_ in data['cases']:
        value=int(code,16)
        assert value>0 and value<1<<100 and value.bit_count()==10
        shape=tuple(sorted((i%10,i//10) for i in range(100) if value>>i&1))
        assert shape not in stored
        stored.add(shape)
    fixed=enumerate_redelmeier(10)
    representatives={min(shape,reflected(shape)) for shape in fixed}
    assert representatives==stored
    byte_string='\n'.join(format(mask(shape),'x') for shape in sorted(fixed)).encode()
    record={'method':'Redelmeier anchored frontier with forbidden vertices',
            'fixed_animals':len(fixed),'central_inversion_orbits':len(representatives),
            'fixed_by_central_inversion':sum(shape==reflected(shape) for shape in fixed),
            'orbit_set_matches_growth_enumeration':True,
            'compact_certificate_sha256':hashlib.sha256(decoded).hexdigest(),
            'sorted_fixed_mask_sha256':hashlib.sha256(byte_string).hexdigest()}
    print(json.dumps(record,indent=2))
    if args.output:
        Path(args.output).write_text(json.dumps(record,indent=2)+'\n')


if __name__=='__main__':
    main()
