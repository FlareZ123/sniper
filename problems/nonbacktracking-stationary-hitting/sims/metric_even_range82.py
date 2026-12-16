"""Exact degree-range certificate with analytic half-deficit cutoff.
Run NB_DEGREE=34 (or another even degree) python metric_even_range82.py.
Depends on pinned metric_even_multi82.py and its pinned d=22 source.
"""
from pathlib import Path
import hashlib
raw=Path(__file__).with_name('metric_even_multi82.py').read_bytes()
assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()=='11aaec7010caee8e95e2319d338a853b8303031a'
exec(raw.decode().rsplit('\nexec(compile(',1)[0],globals())
s=s.replace('R=sum(rho.values()); X=lambda j:sum(ff(j) for ff in chi.values()); Dt=lambda t:sum(min(rho[K]*t,Ck[K]) for K in ks)', 'R=sum(rho.values()); X=lru_cache(None)(lambda j:sum(ff(j) for ff in chi.values())); Dt=lru_cache(None)(lambda t:sum(min(rho[K]*t,Ck[K]) for K in ks))')
s=s.replace('def leaf(b,k,bet=beta):','@lru_cache(None)\ndef leaf(b,k,bet=beta):')
s=s.replace('range(2,500)','range(2,5*D+500)').replace('range(1,100)','range(1,5*D+100)').replace('range(1,500)','range(1,5*D+500)')
s=s.replace('G0=F((100000*G[D]).__floor__()-1,100000)','G0=F((10000000*G[D]).__floor__()-1,10000000)').replace('Gs=F((100000*min','Gs=F((10000000*min').replace('for b in bs if b<D)).__floor__()-1,100000)','for b in bs if b<D)).__floor__()-1,10000000)').replace('Glo=F((100000*','Glo=F((10000000*')
s=s.replace('lo=lambda v:', '''# A uniform degree-deficit cutoff from Q. If J exceeds JLIMIT,
# G0*t+Gs*J+Dt(t)-zeta+eta0*q-V0*p meets either core budget.
JLIMIT=max(0, ((max(req0,alpha+V0)+zeta-2*G0-Dt(2))/Gs).__ceil__()-1)
print('deficit cutoff',JLIMIT,flush=True)
assert 2*G0+Gs*(JLIMIT+1)+Dt(2)-zeta>=req0
assert 2*G0+Gs*(JLIMIT+1)+Dt(2)-zeta-V0>=alpha
lo=lambda v:''')
s=s.replace('nxt=[INF]*(JMAX*n+1)','nxt=[INF]*(min(JMAX*n,JLIMIT)+1)').replace('if v<nxt[i+j]:','if i+j<len(nxt) and v<nxt[i+j]:')
s=s.replace('nxt=[[INF]*(JMAX*n+1) for _ in range(3)]','nxt=[[INF]*(min(JMAX*n,JLIMIT)+1) for _ in range(3)]').replace('if z<INF and z+cj<nxt[k][i+j]:','if i+j<len(nxt[k]) and z<INF and z+cj<nxt[k][i+j]:').replace('if z<INF and v<nxt[k][i+j]:','if i+j<len(nxt[k]) and z<INF and v<nxt[k][i+j]:')
s=s.replace('for jf in range(JMAX*n+1):','''localcap=min(JLIMIT,((requirement+zeta+V0*p-t*G0-Dt(t))/Gs).__ceil__()-1)
            # All larger J close by Q for every q>=0. No profile enumeration there.
            for jf in range(max(0,min(JMAX*n,localcap-jfix)+1)):''')
s=s.replace('if t%10==0:', 'if t%50==0:')
assert hashlib.sha256(s.encode()).hexdigest()=='e62ecacc1b18d02542f3b9bcadeab8f0505b34108a426ef7405e7c106225846c'
exec(compile(s,'metric_even_range82.generated.py','exec'),globals())
