#!/usr/bin/env python3
"""Placement-level sharding of pinned Agent11 exact census; no math change."""
import hashlib
import pathlib
import sys
raw = pathlib.Path(sys.argv[1]).read_bytes()
sha = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()
assert sha == "ffd6c1e38d76423d3db639d8b19531966ebafcec", sha
s = raw.decode("utf-8")
def patch(old, new):
    global s
    assert s.count(old) == 1, old
    s = s.replace(old,new)
patch("bool densebad=false;", "bool densebad=false; long long placement_index=0, selected_placements=0; int placement_stride=1, placement_worker=0;")
patch("if(i==u){gaps[i]=e;M Q;", "if(i==u){gaps[i]=e; long long index=placement_index++; if(index%placement_stride!=placement_worker)return false; selected_placements++; M Q;")
patch("for(int i=first+worker;i<last;i+=stride){", "placement_stride=stride; placement_worker=worker; for(int i=first;i<last;i++){")
patch("if((i-first-worker)/stride%25==0)", "if((i-first)%5==0)")
patch('<<" hist";for(auto[k,c]:report.hist)', '<<" placements="<<placement_index<<" selected="<<selected_placements<<" hist";for(auto[k,c]:report.hist)')
sys.stdout.write(s)
