"""Lower-cap extension of the published literal-triple certificate.

Run beside check_literal_triple135.py and literal_triple135_certificates.json.
The original checker verifies the exact identities. This extension independently
checks actual selection and tied-complement feasibility at the lower mass caps.
"""
from pathlib import Path
import json
import check_literal_triple135 as core

def check(data):
 core.check(data)
 original_rows=tied_rows=0
 for cert in data['certificates']:
  cap=(1,1,1,0)if cert['side']==0 else(1,0,1,0)
  for v,d,B,a,e in cert['rows']:
   assert all(0<=m+t<=2*m+1 for m,t in zip(cap,d))
   assert len(B)==cap[2]+d[2]and set(B)<=set(range(3))
   Q=set(data['Q0'])^{g for g in core.U if core.hit(v,g)}
   gaps=[sum(core.hit(w,g)*(1-2*(g in Q))for g in core.U)
         +sum(core.hit(w,g)*(1-2*t)for g,t in zip(core.E,d))for w in range(16)]
   assert min(gaps)==0;original_rows+=1
   for w,G in enumerate(gaps):
    if G:continue
    ds=tuple(1-t if core.hit(w,g)else t for g,t in zip(core.E,d))
    BB=set(range(3))-set(B)if core.hit(w,6)else set(B)
    assert all(0<=m+t<=2*m+1 for m,t in zip(cap,ds))
    assert len(BB)==cap[2]+ds[2]
    # All pure-fiber shifts stay in[-1,2]. Hence a singular fiber of
    # size p has 1<=m+d<=p-1 already at p>=5, m=(p-1)/2>=2.
    assert all(-1<=ds[j]<=2 for j in(0,1,3))
    tied_rows+=1
   assert all(-1<=d[j]<=2 for j in(0,1,3))
 assert original_rows==24
 print(f'PASS: minimal caps(1,1,1,0) for the x-1 identities and(1,0,1,0) '
       f'for the z-1 identities (hence also(2,1,1,2)/(2,0,1,2)); '
       f'{original_rows} actual profiles, {tied_rows} tied selections; '
       'all literal subsets and complements feasible; singular pure-fiber shifts valid for p>=5.')
 return tied_rows

if __name__=='__main__':
 check(json.loads(Path(__file__).with_name('literal_triple135_certificates.json').read_text()))
