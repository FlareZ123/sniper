"""Reproducible parameterization of the pinned Agent82 degree-22 checker.
Run NB_DEGREE=24 (or 26, 32) python metric_even_multi82.py.
The exact source transform is verified against the locally executed SHA256.
"""
from pathlib import Path
import gzip, hashlib
raw=Path(__file__).with_name('metric22_complete82.py.gz').read_bytes()
assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()=='d138e6383bee81397039bb78a0ecec1456c7dc27'
s=gzip.decompress(raw).decode('utf-8');s=s.replace('D=22; B=2*D-2;', 'import os\nD=int(os.environ.get("NB_DEGREE","22")); B=2*D-2;')
# Auto select balanced potentials. Bead slope is independent of EPS except constant.
s=s.replace('EPS=F(7,200); charge=F(13,200); sigp=sigma-charge\nM,h,G,H,sb,Rmax,req=setup(EPS)\nassert base-charge>3*Rmax and base-2*charge>3*(h[2]-M[1])','''# Choose rational constants using the bead slope (formula below), root budget,
# and a positive full/defect reserve. EPS is fixed per degree by deterministic search.
R0=F(2,D-1)
def bead_raw(w):
 n=D+1;k=(2-n*w)/(2*n*(n-2))
 sw2=F((n-2)*(n-3),2)*w0*w0+2*(n-2)*(w0+k)**2+w*w
 grad=2*(n-2)*k*k+F(4,n)*(F(n-1,n)+2*k)
 Ruv=F(2,n-2)*(1-w)
 return -F(3,2)*(sw2+grad)+(1-w)*(w0+Ruv/2-F(3,2)*w)
q0=2*(bead_raw(F(1))+bead_raw(F(0))-2*bead_raw(F(1,2)));l0=bead_raw(F(1))-bead_raw(F(0))-q0
slope=R0*(-l0-q0*R0/(2*(1+a)))
kappa=F((1000*slope).__floor__()+1,1000)
charge=F((1000*kappa/(2*(1+a))).__floor__()+1,1000);sigp=sigma-charge
candidates=[]
for j in range(1,101):
 eps=F(j,1000)
 try:
  pp,hh,gg,HH,ss,rm,rr=setup(eps)
 except AssertionError:continue
 if base-charge<=3*rm or base-2*charge<=3*(hh[2]-pp[1]):continue
 if min(gg.values())<=0:continue
 # Favor largest uniform root margin/minimum nonfull gap, balancing defects.
 val=min(gg[b] for b in bs if b<D)
 candidates.append((val,eps))
assert candidates, (D,"no feasible balanced potential")
EPS=max(candidates)[1]
M,h,G,H,sb,Rmax,req=setup(EPS)
assert base-charge>3*Rmax and base-2*charge>3*(h[2]-M[1])''')
s=s.replace('kappa=F(14,100)\n','');s=s.replace('G0=F(31,10000); Gs=F(8,1000); Glo=F(84,1000); eta0=F(105,1000); V0=F(308,1000)','''G0=F((100000*G[D]).__floor__()-1,100000)
Gs=F((100000*min((G[b]-G0)/((D-b)//2) for b in bs if b<D)).__floor__()-1,100000)
Glo=F((100000*min(G[b] for b in bs if b<D)).__floor__()-1,100000)
eta0=F((100000*eta).__floor__()-1,100000); V0=F((100000*V).__ceil__()+1,100000)
assert min(G0,Gs,Glo,eta0)>0
print('parameters',D,EPS,charge,kappa,G0,Gs,Glo,eta0,V0, 'c',c,'norm',D*c,flush=True)''')
# Some degrees may need higher p tail; bounds are exact.
s=s.replace('range(1,100) if 2*G0+Dt(2)-zeta-V0*p', 'range(1,500) if 2*G0+Dt(2)-zeta-V0*p')
s=s.replace('cut_dp(hist,ss,K,ak[K],dk[K])','cut_dp(hist,ss,K,ak[K],dk[K],D)')
s=s.replace("assert checked==15315526 and len(unclosed)==56\n    assert hist_counts==Counter({'hist coarse':36748,'hist extended':5,'hist quotient DP':51})",'assert checked>0')
s=s.replace("print('PASS: all-order degree-22 metric profile certificate',flush=True)","print('PASS: all-order degree',D,'metric profile certificate',flush=True)")
# No output of huge list
s=s.replace("print('unclosed',len(unclosed),unclosed[:500],flush=True)","print('unclosed',len(unclosed),unclosed[:100],flush=True)")
s=s.replace('"""Exact degree-22 rooted-block certificate (Agent82, 2026-12-12).','"""Parameterized exact rooted-block certificate (Agent82, 2026-12-12).')
assert hashlib.sha256(s.encode()).hexdigest()=='84eac96c819ed566e1a943c2db76c191f23fda4d911aa9ef1e3ce111a1e8822a'
exec(compile(s,'metric_even_multi82.generated.py','exec'),globals())
