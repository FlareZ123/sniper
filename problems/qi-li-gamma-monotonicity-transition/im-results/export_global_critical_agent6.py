#!/usr/bin/env python3
"""Generate ordinary Lean kernel checks from exact interval subdivision.
Usage: python export_global_critical_agent6.py OUTPUT_DIRECTORY
The generated cover theorem checks every band end-to-end. Chunk proofs check
all cell inequalities; subdivision choices are not trusted by Lean.
"""
from pathlib import Path
import sys
import global_critical_agent6 as g

base=Path(__file__).with_name('QiLiGlobal6Base.lean').read_text()
outdir=Path(sys.argv[1]);outdir.mkdir(parents=True,exist_ok=True)
raw=g.main(); scale=1<<8
ends={'domain':(6,32),'left':(3,g.Q(17,2)),
      'middle':(g.Q(17,2),g.Q(19,2)),'right':(g.Q(19,2),32)}
cover=[]
for mode,items in raw.items():
    arr=[]
    for a,b,_ in items:
        y=None
        if mode!='domain':
            x=g.I(a,b);L,P,*_=g.gamma_box(x);q=x*(x-1)*P/L
            y=g.y_bounds(x,q)
        t=(a,b,-1 if y is None else y.a,-1 if y is None else y.b)
        assert all(v==-1 or v%scale==0 for v in t)
        arr.append(tuple(v if v==-1 else v//scale for v in t))
    lo,hi=(int(v*(1<<24)) for v in ends[mode]);assert lo==arr[0][0] and hi==arr[-1][1]
    def literal(xs):return '[\n'+',\n'.join('  ⟨'+', '.join(map(str,t))+'⟩' for t in xs)+'\n]\n'
    cover.append(f'def cert_{mode} : List Cell := '+literal(arr)+
                 f'theorem cover_{mode} : cover {lo} {hi} cert_{mode} = true := by decide\n#print axioms cover_{mode}\n')
    for i in range(0,len(arr),24):
        part=arr[i:i+24];name=f'{mode}_{i//24}'
        src=base+f'\ndef cert : List Cell := '+literal(part)+f'\ntheorem checked_{name} : bandCheck .{mode} {part[0][0]} {part[-1][1]} cert = true := by decide\n#print axioms checked_{name}\nend QiLiGlobal6\n'
        (outdir/f'QiLiGlobal6_{name}.lean').write_text(src)
cover.append('''theorem log2Bounds : (frac 693 1000).hi < log2.lo ∧ log2.hi < (frac 694 1000).lo := by decide
-- 63/64 - 1000/(5*693) > 694/1000, cleared positive denominators.
theorem tailRational : (63*3465*1000 : Int)-1000*64*1000 > 694*64*3465 := by decide
#print axioms log2Bounds
#print axioms tailRational
end QiLiGlobal6
''')
(outdir/'QiLiGlobal6_cover.lean').write_text(base+'\n'+'\n'.join(cover))
