#!/usr/bin/env python3
"""Check exact complete per-D logs from the shift-normalized C++ census.
Usage: python semimagic_shape_coverage_agent47.py H D_start D_end LOG_DIR
LOG_DIR/D<n>.log must contain full output, and D<n>.exit its exit code.
"""
import itertools, pathlib, re, sys
H,start,end=map(int,sys.argv[1:4])
root=pathlib.Path(sys.argv[4])
cols=['ident','shapes','shapeOK','shifts','validmid','x','xy','checks','found']
totals=[0]*len(cols)
num=0
complete=[]
incomplete=[]
for D in range(start,end+1):
    p=root/f'D{D}.log'
    exitp=root/f'D{D}.exit'
    ds=sorted(t for t in itertools.combinations_with_replacement(range(-D,D+1),4)
              if sum(t)==0 and max(-t[0],t[3])==D and t<=tuple(-x for x in t[::-1]))
    if not exitp.exists() or exitp.read_text().strip()!='0':
        incomplete.append(D)
        continue
    lines=p.read_text().splitlines()
    assert lines[0]==f'delta count={len(ds)}', (D,lines[0],len(ds))
    assert len(lines)==2*len(ds)+1,(D,len(lines),len(ds))
    for i,d in enumerate(ds):
        assert lines[2*i+1]==f'index={i}'
        line=lines[2*i+2]
        pref='delta='+','.join(map(str,d))+f', H={H} '
        assert line.startswith(pref),(D,i,line,pref)
        counts=dict((k,int(v)) for k,v in re.findall(r'(\w+)=(\d+)',line[len(pref):]))
        assert set(counts)==set(cols)
        assert counts['found']==0
        totals=[x+counts[k] for x,k in zip(totals,cols)]
    num+=len(ds)
    complete.append(D)
print('H',H,'D completed',complete,'incomplete',incomplete,'patterns',num,'totals',dict(zip(cols,totals)))
if incomplete:
    raise SystemExit(1)
