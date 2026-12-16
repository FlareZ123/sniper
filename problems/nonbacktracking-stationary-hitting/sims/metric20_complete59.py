"""Complete d=20 certificate, Agent59, 2026-12-12.
Run python metric20_complete59.py in the problem sims directory.
Pins Agent82's d=22 source, then applies explicit exact transformations.
All proof inequalities are Fraction arithmetic or directed integer rounding.
Full run asserts profile counts and zero final residual.
"""
from pathlib import Path
import gzip, hashlib
p=Path(__file__).with_name('metric22_complete82.py.gz')
b=p.read_bytes();assert hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest()=='d138e6383bee81397039bb78a0ecec1456c7dc27'
s=gzip.decompress(b).decode()
def sub(a,b):
 global s
 assert s.count(a)==1,(a,s.count(a));s=s.replace(a,b)
sub('D=22; B=2*D-2;', 'D=20; B=2*D-2;')
sub('EPS=F(7,200); charge=F(13,200); sigp=sigma-charge\nM,h,G,H,sb,Rmax,req=setup(EPS)\nassert base-charge>3*Rmax and base-2*charge>3*(h[2]-M[1])', """EPS=tuple(F(v,10000) for v in (0,415,155,400,300,319,339,239,484,0))
kappa=F(73,500);charge=F(67,1000);sigp=sigma-charge
M,h,G,H,sb,Rmax,req=setup(EPS)
assert base-charge>3*Rmax and base-2*charge>3*(h[2]-M[1])
assert c==F(262795451,8715538524) and D*c==F(1313977255,2178884631)
print('parameters',D,EPS,kappa,charge,'c',c,'norm',D*c,flush=True)""")
sub('kappa=F(14,100)\n','')
sub('G0=F(31,10000); Gs=F(8,1000); Glo=F(84,1000); eta0=F(105,1000); V0=F(308,1000)', '''G0=F((10000000*G[D]).__floor__()-1,10000000)
Gs=F((10000000*min((G[b]-G0)/((D-b)//2) for b in bs if b<D)).__floor__()-1,10000000)
Glo=F((10000000*min(G[b] for b in bs if b<D)).__floor__()-1,10000000)
eta0=F((100000*eta).__floor__()-1,100000); V0=F((100000*V).__ceil__()+1,100000)
assert min(G0,Gs,Glo,eta0)>0
print('envelopes',G0,Gs,Glo,eta0,V0,'sigp',sigp,flush=True)''')
sub('R=sum(rho.values()); X=lambda j:sum(ff(j) for ff in chi.values()); Dt=lambda t:sum(min(rho[K]*t,Ck[K]) for K in ks)','R=sum(rho.values()); X=lru_cache(None)(lambda j:sum(ff(j) for ff in chi.values())); Dt=lru_cache(None)(lambda t:sum(min(rho[K]*t,Ck[K]) for K in ks))')
sub('def leaf(b,k,bet=beta):','@lru_cache(None)\ndef leaf(b,k,bet=beta):')
sub('lo=lambda v:', '''JLIMIT=max(0, ((max(req0,alpha+V0)+zeta-2*G0-Dt(2))/Gs).__ceil__()-1)
print('deficit cutoff',JLIMIT,flush=True)
assert 2*G0+Gs*(JLIMIT+1)+Dt(2)-zeta>=req0
assert 2*G0+Gs*(JLIMIT+1)+Dt(2)-zeta-V0>=alpha
lo=lambda v:''')
sub('nxt=[INF]*(JMAX*n+1)','nxt=[INF]*(min(JMAX*n,JLIMIT)+1)')
sub('if v<nxt[i+j]:','if i+j<len(nxt) and v<nxt[i+j]:')
sub('nxt=[[INF]*(JMAX*n+1) for _ in range(3)]','nxt=[[INF]*(min(JMAX*n,JLIMIT)+1) for _ in range(3)]')
sub('if z<INF and z+cj<nxt[k][i+j]:','if i+j<len(nxt[k]) and z<INF and z+cj<nxt[k][i+j]:')
sub('if z<INF and v<nxt[k][i+j]:','if i+j<len(nxt[k]) and z<INF and v<nxt[k][i+j]:')
sub('for jf in range(JMAX*n+1):','''localcap=min(JLIMIT,((requirement+zeta+V0*p-t*G0-Dt(t))/Gs).__ceil__()-1)
            for jf in range(max(0,min(JMAX*n,localcap-jfix)+1)):''')
sub('cut_dp(hist,ss,K,ak[K],dk[K])','cut_dp(hist,ss,K,ak[K],dk[K],D)')
sub('assert checked==15315526 and len(unclosed)==56\n    assert hist_counts==Counter({\'hist coarse\':36748,\'hist extended\':5,\'hist quotient DP\':51})',"""assert checked==272095 and len(unclosed)==270
    assert hist_counts==Counter({'hist coarse':8693,'hist extended':15,'hist quotient DP':252})
    assert min_margin>F(3,1000)""")
sub("print('PASS: all-order degree-22 metric profile certificate',flush=True)","print('PASS: all-order degree',D,'metric profile certificate',flush=True)")
sub("M=[max(M0[r],F(r,m-1)*M0[m-1]-eps) for r in range(m)]", "M=[max(M0[r],F(r,m-1)*M0[m-1]-(eps[r] if isinstance(eps,tuple) else eps)) for r in range(m)]")
# Replace no-full shortcut by stronger marked-degree combination of two reserves.
a=s.index('for t in range(2,max(loT1,loT2)):'); b=s.index('# B_(d-2) secondary bound',a);s=s[:a]+s[b:]
sub("print('secondary threshold incidence costs verified',flush=True)", """print('secondary threshold incidence costs verified',flush=True)
# No-full cores: exact min of additive bounds with root fixed for single cores.
lowbs=tuple(b for b in bs if b<D)
low_margin=None;low_count=0;low_left=[]
for t in range(2,max(T1,T2)):
 for p in range(Pmax+1 if t<T2 else 1):
  if p==0 and t>=T1:continue
  if p>t*(D-2)//2:continue
  for b in (tuple(range(2,D,2)) if p==0 else (None,)):
   reqv=req[b] if p==0 else alpha-sigp*(p-1)
   mark=b not in (2,None)
   def minsum(cost):return (t-1)*min(cost.values())+cost[b] if mark else t*min(cost.values())
   # q>=0, or >=1 for a subdivided entrance, and q+p >= half the unit incidence deficit.
   Qmin=1 if b==2 else 0
   vals=[]
   for costs,shift,et,vt in ((sb,F(0),gamma,F(0)),(G,Dt(t)-zeta,eta0,V0),(G2,Dt2(t)-zeta2,eta2,V2)):
    dct={x:costs[x] for x in lowbs}
    vals.append(minsum(dct)+shift+et*Qmin-vt*p)
    dct={x:costs[x]+et*F(max(0,x-t+1),2) for x in lowbs}
    vals.append(minsum(dct)+shift-(et+vt)*p)
   v=max(vals);low_count+=1
   if v<reqv:low_left.append((t,p,b,str(v),str(reqv)))
   else:low_margin=v-reqv if low_margin is None else min(low_margin,v-reqv)
print('low degree cases',low_count,'residual',len(low_left),low_left[:100], 'min margin',low_margin,flush=True)
assert not low_left and low_count==4431 and low_margin>F(1,10)
""")
# Emit a compact primary residual summary.
sub("print('unclosed',len(unclosed),unclosed[:500],flush=True)","print('unclosed',len(unclosed),unclosed[:12],flush=True)")
# Combine independent exact-histogram low-threshold and high-threshold reserves.
sub('    return HH-zeta-cost+gamma*q-2*ss*incidence_leaf(J,ss)-requirement', """    margin=HH-zeta-cost+gamma*q-2*ss*incidence_leaf(J,ss)-requirement
    if margin>=0:return margin
    for B3 in range(B+2,2*f(3)+2,2):
        bet=F(2,B3); zz=F(1,2)-bet
        hh=sum(k*(sb[b]+zz-leaf(b,0,bet)) for k,b in zip(hist,bs))
        vv=hh-zz-cost-extra_cut(t,J,ss,B3,nbad=t-hist[0]+2*ss)+gamma*q-2*ss*ileaf(B3,J,ss)-requirement
        if vv>=0:
            print('combined histogram closure',t,p,root,J,q,hist,B3,'margin',vv,flush=True)
            return vv
        margin=max(margin,vv)
    return margin""")
print('generated SHA256',hashlib.sha256(s.encode()).hexdigest(),flush=True)
exec(compile(s,'metric20_agent59.generated.py','exec'),globals())
