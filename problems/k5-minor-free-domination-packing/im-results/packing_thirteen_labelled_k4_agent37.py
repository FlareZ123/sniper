#!/usr/bin/env python3
"""Exact executed D9q5 tight four-edge labelled profile extension."""
from pathlib import Path
from hashlib import sha1
p=Path(__file__).with_name('packing_thirteen_labelled_k3_agent37.py')
raw=p.read_bytes()
def blob(x):return sha1(b'blob '+str(len(x)).encode()+b'\0'+x).hexdigest()
assert blob(raw)=='e20a5acc94dc4ffb67c4aaa1e4a026fde829d5a0'
s=raw.decode()
s=s.replace('q=4; ep=4; h=8','q=5; ep=2; h=9')
s=s.replace("N['face_types'](4,4,0,True)","N['face_types'](q,ep,0,True)").replace('if e+ee>4:','if e+ee>ep:').replace('p=32-6-B','p=4*h-2*len(es)-B').replace('if B==8:','if B==2*q:')
s=s.replace("N['patterns'](h,es,es,4,nb,(0,)*h)","N['patterns'](h,es,es,q,nb,(0,)*h)")
s=s.replace('B not in (7,8) or ((hh<0)!=(B==8))','B!=2*q or hh>=0').replace('B+x[0]>8','B+x[0]>2*q').replace("N['allowed_d'](4,4,0,4,nv)","N['allowed_d'](q,ep,0,q,nv)")
s=s.replace("    run('K2+P3',((0,1),(2,3),(3,4)))\n    run('P4',((0,1),(1,2),(2,3)))","    run('K2+P4',((0,1),(2,3),(3,4),(4,5)))\n    run('2P3',((0,1),(1,2),(3,4),(4,5)))\n    run('P5',((0,1),(1,2),(2,3),(3,4)))")
assert blob(s.encode())=='9ca6c7e510b6e2eeb946a0ecafdf3f546d7010d4'
exec(compile(s,str(p),'exec'),{'__file__':str(p),'__name__':'__main__'})
