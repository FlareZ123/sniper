"""Three fixed regular line-graph complements; exact unbounded divisor reduction.
A73 scalar and certified Bezout/Hensel helpers are imported unchanged.
"""
from cone_small_complement73 import *
from cone_bitdiv73 import candidates_fast
import sys,time,json
from pathlib import Path
CASES=[(10,6,'tri5'),(12,6,'octa'),(15,8,'tri6')]

@lru_cache(None)
def exact_factor(C):
 fac={int(q):int(e) for q,e in S.factorint(C).items()}
 assert prod(q**e for q,e in fac.items())==C
 for q in fac:
  assert q>=2
  if q>2:
   assert q%2 and all(q%d for d in range(3,isqrt(q)+1,2))
 return fac

def matrix_polynomial(poly,A,variable):
 result=S.zeros(A.rows);I=S.eye(A.rows)
 for coefficient in S.Poly(poly,variable).all_coeffs():result=result*A+coefficient*I
 return result

def local_identity_checks():
 x,y=S.symbols('local_x local_y');checked=0
 for n,kind in [(5,'tri5'),(6,'octa'),(6,'tri6')]:
  forbidden={(0,1),(2,3),(4,5)} if kind=='octa' else set()
  edges=[(i,j) for i in range(n) for j in range(i+1,n) if (i,j) not in forbidden]
  Fmat=S.Matrix([[int(i!=j and bool(set(e)&set(e2))) for j,e2 in enumerate(edges)] for i,e in enumerate(edges)])
  for vertex in range(len(edges)):
   neighbors=[j for j in range(len(edges)) if Fmat[vertex,j]];A=Fmat.extract(neighbors,neighbors)
   if kind=='octa':
    g=x*(x-2)*(x*x-2)*(x*x+2*x-2)
    assert S.expand(A.charpoly(x).as_expr().subs(x,-x)-g)==0
    assert matrix_polynomial(g.subs(x,-y),A,y)==S.zeros(A.rows)
    quotient,remainder=S.div(g-g.subs(x,-y),x+y,y)
   else:
    h=y*(y-n+4)*(y+2);g=x*(x+n-4)*(x-2)
    assert matrix_polynomial(h,A,y)==n*S.ones(A.rows)
    quotient,remainder=S.div(g+h,x+y,y)
   assert remainder==0
   assert S.Poly(quotient,x,y).domain==S.ZZ
   checked+=1
 return checked

def local_functions(x,kind):
 return [x,x-2,x*x-2,x*x+2*x-2] if kind=='octa' else [x,x-2,x+(1 if kind=='tri5' else 2)]
def Bcap(vals,ell):return sum(vals)

@lru_cache(None)
def setup_fixed(X,f,kind):
 u=X-1-f;vv=scalars(X,f,1);pairs=[numden(g) for g in vv]
 (gn,J),(cn,cd),(on,od),(cin,cid),(gin,gid),(un,ud),(dn,dd),(qn,qd),(wn,wd),_=pairs
 Lr=S.cancel((vv[4]+(u+1)*vv[3]+(p-1)*vv[1])/vv[3]);gs=local_functions(Lr,kind);pairs.extend(numden(g) for g in gs)
 fs=[gn,cd,od,cin,cid,ud,dd,qd,wn]+[pairs[i][0] for i in range(10,len(pairs))]
 cs=[bezout_const(J,k) for k in fs];fac=[exact_factor(C) for C in cs];primes=set().union(*(set(fa) for fa in fac));powers={}
 for ell in sorted(primes):
  g,c,o,ci,cd,ud,dd,qd,w,*v=[fa.get(ell,0) for fa in fac];B=Bcap(v,ell);K=max(ud,dd,qd);R=max(c,o);CC=ci+B
  cap=max(g,c,o,ci,cd,ud,dd,qd,w,*v,g+R,g+2*c+CC,g+(w+max(R,2*c+K+B))//2)
  if cap:powers[ell]=cap
 return pairs,J,fs,fac,powers,cs

def prune_fixed(X,f,kind):
 pairs,J,fs,fac,powers,cs=setup_fixed(X,f,kind);u=X-1-f;M=u//gcd(u,2);r0=0;allowed={}
 for l,cap in powers.items():
  vconst={ff:fa.get(l,0) for ff,fa in zip(fs,fac)};content=min(val(int(co),l) for co in J.all_coeffs());J0=J.exquo_ground(l**content);me=val(M,l)
  if me:
   jv=val(polyval(J0,r0),l)
   if jv<me:
    if jv+content>cap:return J,{},r0,M,False
    allowed[l]=[jv+content];continue
  exps=set()
  if content<=cap and (not me or polyval(J0,r0,l)!=0):exps.add(content)
  if cap<content:return J,{},r0,M,False
  if cap==content:
   if not exps:return J,{},r0,M,False
   allowed[l]=sorted(exps);continue
  roots=polyroots_mod_prime(J0,l)
  def plimits(poly,r,E,e):
   vv=polyval(poly,r,l**E)
   if vv:z=val(vv,l);return z,z
   hi=vconst.get(poly,INF)
   if e<=hi:hi=INF
   return E,hi
  def exclude(r,E,e):
   def lim(idx):
    A,B=pairs[idx];al,ah=plimits(A,r,E,e);bl,bh=plimits(B,r,E,e)
    return al-bh,ah-bl
   (_,z)=lim(0);z=min(z,plimits(pairs[0][0],r,E,e)[1]-e)
   gam,_=lim(1);co,_=lim(2);ci,chi=lim(3)
   B=Bcap([max(0,lim(i)[1]) for i in range(10,len(pairs))],l);C=chi+B
   if not(z<min(gam,co) and 2*gam-z>C):return False
   m0=min(lim(j)[0] for j in (5,6,7));w=lim(8)[1];j=m0-B
   return -2*z+min(min(gam,co),2*gam+j)>w
  mod=l
  for E in range(1,cap-content+1):
   e=content+E;roots=[r for r in roots if (r-r0)%(l**min(me,E))==0 and not exclude(r,E,e)]
   if not roots:break
   if E>=me:exps.add(e)
   if E==cap-content:break
   out=[];der=J0.diff();too_many=False
   for r in roots:
    vv=polyval(J0,r,mod*l)//mod;d=polyval(der,r,l)
    if d:out.append(r+mod*((-vv*pow(d,-1,l))%l))
    elif vv%l==0:
     if E<me:out.append(r+mod*((r0-r)//mod%l))
     elif l*len(roots)>50000:too_many=True;break
     else:out.extend(r+mod*k for k in range(l))
   if too_many:exps.update(range(e+1,cap+1));break
   roots=out;mod*=l
  if not exps:return J,{},r0,M,False
  allowed[l]=sorted(exps)
 return J,allowed,r0,M,True

def gate_fixed(X,f,kind,k,V,primes,shift=False):
 Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;u=X-1-f;v0=2*k//u;Lam=G+(u+1)*ci+a*c-(a*c*c/Go if shift else 0);R=Lam/ci
 for ell in primes:
  z=val(Go,ell);r=min(val(c+v0*co,ell),val(co,ell));gam=val(c,ell);al=val(ci,ell);la=val(Lam,ell);m0=min(val(U,ell),val(D,ell),val(Q,ell))
  if la<al:B=0;C=la
  else:B=Bcap([val(x,ell) for x in local_functions(R,kind)],ell);C=al+B
  if z<r and 2*gam-z+(r-z if shift else 0)>C and -2*z+min(r,2*gam+m0-B)>val(W,ell):return ell
 return None

def gate_certificate(X,f,kind,k,V,ell,shift=False,cross=False):
 Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;u=X-1-f;v0=2*k//u;Y=X*a
 out={'X':X,'f':f,'kind':kind,'p':k,'prime':ell,'a':a,'b':1,'u':u,'v':v0,'Y':Y,'d':u+k,'e':v0+2,'g':Y-1-v0}
 if cross:
  m=-val(Go,ell);res=lambda q:q.numerator*pow(q.denominator,-1,ell)%ell
  C1=res(ell**m*c);G1=res(ell**m*Go);H1=(C1+G1)%ell
  out.update({'gate':'cross-star','m':m,'other_conductance_min':min(val(G,ell),val(ci,ell),val(co,ell)),'C1':C1,'G1':G1,'H1':H1,'aC1G1H1':a*C1*G1*H1%ell,'Wval':val(W,ell)})
  assert m>0 and val(c,ell)==-m and out['other_conductance_min']>-m and out['aC1G1H1'] and out['Wval']<m
 else:
  Lam=G+(u+1)*ci+a*c-(a*c*c/Go if shift else 0);x=Lam/ci
  z=val(Go,ell);r0=min(val(c+v0*co,ell),val(co,ell));gamma=val(c,ell);alpha=val(ci,ell);lam=val(Lam,ell);m0=min(val(U,ell),val(D,ell),val(Q,ell))
  factors=local_functions(x,kind);fv=[val(t,ell) for t in factors]
  B=0 if lam<alpha else sum(fv);C=lam if lam<alpha else alpha+B
  perturbation=2*gamma-z+(r0-z if shift else 0);lower=-2*z+min(r0,2*gamma+m0-B)
  out.update({'gate':'shifted-pole' if shift else 'pole','z':z,'r0':r0,'gamma':gamma,'alpha':alpha,'lambda':lam,'m0':m0,'local_factor_valuations':fv,'B':B,'C':C,'perturbation':perturbation,'Po_offdiag_lower':lower,'Wval':val(W,ell)})
  assert z<r0 and perturbation>C and lower>val(W,ell)
 return out

def real_trace(X,f,k,V):
 Go,c,co,ci,G,U,D,Q,W,_=V;u=X-1-f;v0=F(2*k,u);a=k-1;S0=X+u-1
 phi=(X*D+(u-1)*Q-X*u*U)/S0
 kap=c*c*a/(Go+c+2*X*v0*co/S0)
 H=G+a*c+2*u*X*ci/S0-kap
 return H*phi<1

if __name__=='__main__':
 start=time.time();totals=[];rem=[];records=[];expected=[
  [8064,640,2,2,2,0,0],[3440640,430080,3,3,2,1,0],[450560,11520,4,4,4,0,0]]
 print('local polynomial identities PASS:',local_identity_checks(),'neighborhoods',flush=True)
 for case_index,(X,f,kind) in enumerate(CASES):
  pairs,J,fs,fac,powers,cs=setup_fixed(X,f,kind)
  raw=prod(v+1 for v in powers.values())
  J,allowed,r0,M,ok=prune_fixed(X,f,kind)
  new=prod(len(es) for es in allowed.values()) if ok else 0
  print('CAP',X,kind,'J',J.as_expr(),'raw',raw,'pruned',new,'allowed',allowed,flush=True)
  np,pp=candidates_fast(X,f,1,J,allowed,r0,M,feasible,polyval) if ok else (0,[])
  counts=[raw,new,np,len(pp),0,0,0];left=[];gates=[]
  for k in pp:
   V=evals(X,f,1,k);den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
   for ell in primes:
    while den%ell==0:den//=ell
   assert den==1
   gate=gate_fixed(X,f,kind,k,V,primes)
   if gate:
    counts[4]+=1;gates.append(gate_certificate(X,f,kind,k,V,gate));continue
   gate=gate_fixed(X,f,kind,k,V,primes,True)
   if gate:
    counts[4]+=1;gates.append(gate_certificate(X,f,kind,k,V,gate,True));continue
   gate=crossstar(X,f,1,k,V,primes)
   if gate:
    counts[5]+=1;gates.append(gate_certificate(X,f,kind,k,V,gate,cross=True));continue
   if real_trace(X,f,k,V):counts[6]+=1;continue
   rem.append((X,f,1,k));left.append(k)
  assert counts==expected[case_index] and not left
  totals.append(counts)
  records.append({'X':X,'f':f,'kind':kind,'J_coefficients':[int(a) for a in J.all_coeffs()],'Bezout_constants':cs,'factorizations':fac,'raw_caps':powers,'allowed_exponents':allowed,'forced_p_modulus':M,'counts':counts,'feasible_p':pp,'gates':gates})
  print('RESULT',X,kind,'counts',counts,'feasible_p',pp,'left',left,flush=True)
  for gate in gates:print('GATE',json.dumps(gate,sort_keys=True),flush=True)
 assert not rem and sum(row[3] for row in totals)==9
 report={'local_identity_count':37,'cases':records,'remaining':rem,'max_certified_prime':max(q for record in records for fac in record['factorizations'] for q in fac)}
 if '--json' in sys.argv:
  destination=Path(sys.argv[sys.argv.index('--json')+1]);destination.write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
 print('PASS all nine feasible parameters excluded; all three fixed line graphs excluded at every opposite order.',flush=True)
 print('Max trial-division-certified prime',report['max_certified_prime'],'seconds',round(time.time()-start,3),flush=True)
