#!/usr/bin/env python3
"""Expand exact integer certificates to ordinary kernel-checked Lean proofs.
Run the Producer first, or supply its triagg17.json ... triagg20.json output.
Optional frozen data: StrictTriangleAggregate40.certs (gzip/base64 per order)."""
import base64,gzip,json,pathlib
p=pathlib.Path(__file__).resolve().parent
rows={'Mantel':'mantel','I3':'i3','Euler':'euler'}
f=p/'StrictTriangleAggregate40.certs'
if f.exists():
    data=[]
    for line in f.read_text().splitlines():
        n,b64=line.split(); data.append((n,json.loads(gzip.decompress(base64.b64decode(b64)))))
else:
    data=[(str(n),json.loads((p/f'triagg{n}.json').read_text())['certs']) for n in range(17,21)]
for n,certs in data:
    for key,terms in certs.items():
        ds=key.split(','); assert sum(map(int,ds))==int(n)
        name='Check'+n+'_'+ '_'.join(ds)
        lines=['import StrictTriangleAggregate40','open StrictTriangleAggregate40','set_option maxRecDepth 100000','set_option maxHeartbeats 0','namespace '+name, 'def p : Profile := \u27e8'+','.join([n]+ds)+'\u27e9','def cert : List Term := [']
        for (s,r,*args),weight in terms:
            assert s in (1,-1) and weight>=0 and isinstance(weight,int)
            row='.'+rows.get(r,r)+' '+ ' '.join(map(str,args))
            lines.append('  \u27e8'+('('+row.strip()+')' if args else row.strip())+','+str(s==-1).lower()+','+str(weight)+'\u27e9,')
        lines+= [']','theorem ok : check p cert = true := by decide','theorem impossible (xs : List Col) (hv : \u2200 x \u2208 xs, x \u2208 columns p) (hh : \u2200 t \u2208 cert, tsum xs (t.co p) <= t.bound p) : False := sound p cert ok xs hv hh','#print axioms impossible','end '+name]
        (p/(name+'.lean')).write_text('\n'.join(lines)+'\n')
