"""Exact standard-library replay of the F61 all-multiplicity envelope.
Run next to coupled61-check97.py and weighted-all61-cert97.json.
For h=3, rows with slope below 20/7 cannot attain the H10 line.
For slope >=20/7, all 27 rows enumerated; 49 support branches have
integer Farkas certificates and the remaining five use weighted-all61-census97.cpp.
"""
import importlib.util,json,sys
from pathlib import Path
here=Path(__file__).parent
spec=importlib.util.spec_from_file_location('base',here/'coupled61-check97.py')
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
P=61

def candidates():
 for b in range(1,P):
  for c in range(1,P-b+1):
   for s in range(2*b+c-1,P):
    for t in range(1,min(c,P-s)+1):
     T=2*t-1
     if 43*b*T>=234*s or (7*b*t<20*s and 7*b*(3*t-1)<58*s):continue
     if not base.prior_filter(b,c,s,T):continue
     g=c-t;u=P-s;ex=s-2*b-c+1
     if ex<=2 and min(b,u)>=ex+3 and t>ex+1:continue
     if 2*t-u>g and 2*b*c>(P-min(P,2*c-1))*max(min(b,c),2*g):continue
     yield b,c,s,T

def vector(row,proper,kind,profile):
 b,c,s,T=row;a=b+c;u=P-s;t=(T+1)//2
 B,D,E,G=base.vector(*row,proper,kind,profile)
 rb,rc,e,f,ra,ru=profile if kind==0 else (0,)*6
 X,Y,Z,F=profile if kind==1 else (0,)*4
 r,q,cat=profile if kind==2 else (0,0,-1)
 def ge(rhs,v):D.append(rhs);G.append(v)
 # Exact good self-inclusive mass, from counting the same pairs.
 B.append(0);E.append(int(cat==1)*q-(1-F)*Z)
 # Minimum t is attained and epsilon=1 follows from the h=2 cap
 # for the candidate regimes. T is odd, so only 1+proper inequalities
 # precede the Pollard layers in the original checker.
 k0=1+int(proper);D[k0:k0]=[1,1]
 G[k0:k0]=[int(cat==1 and q==t),(1-F)*(Z%2)]
 # Near-period expansion (proper C-C, or target level cannot be full).
 for R,n,pr in [(rc,c,proper),(ra,a,False),(rb,b,False),(ru,u,False)]:
  for k in range(1,n):
   for l in range(k,n-k):
    if pr or (P-1)*(n-k-l)>n*(n-1):
     ge(0,2*(int(R>=n-k-l)-int(R>=n-k)-int(R>=n-l)))
 # Superlevel expansion via Lipschitz translation of representation counts.
 data=[(0,(e,f),b*c,60,[(rb,b),(rc,c)],0),
       (1,(X,),b*b,s,[(rb,b)],0),
       (1,(Y,),b*c,s,[(rb,b),(rc,c)],0),
       (1,(Z,),c*c,P,[(rc,c)],0),
       (1,(X+Y,),a*b,s,[(ra,a),(rb,b)],0),
       (1,(Y+Z,),a*c,P,[(ra,a),(rc,c)],0),
       (1,(X+2*Y+Z,),a*a,P,[(ra,a)],0),
       (2,(r,),u*b,P-a,[(ru,u),(rb,b)],0),
       (2,(q,),u*c,P-b,[(ru,u),(rc,c)],t),
       (2,(r+q,),u*a,P-b,[(ru,u),(ra,a)],t)]
 for block,values,mass,supp,sets,high in data:
  for k in range(2,max(high,(mass+supp-1)//supp)+1):
   for l in range(1,k):
    if supp==P and P*(k-l)<=mass:continue
    for R0,n in sets:
     v=-2*int(R0>=n-l)+sum(int(v>=k-l)-int(v>=k) for v in values)
     ge(0,v)
 # Reverse level-set Pollard: E={z:R(z)>=k} and E-E force
 # correlations of both inputs at least 2k-other input size.
 for V,xx,yy,RX,RY,zero in [((X,),b,b,rb,rb,0),((Y,),b,c,rb,rc,0),((Z,),c,c,rc,rc,0),((X+Y,),a,b,ra,rb,0),((Y+Z,),a,c,ra,rc,0),((X+2*Y+Z,),a,a,ra,ra,0),((r,),u,b,ru,rb,0),((q,),u,c,ru,rc,0),((r+q,),u,a,ru,ra,0),((e,f),b,c,rb,rc,0)]:
  for k in range(1,min(xx,yy)+1):
   lx,ly=max(0,2*k-yy),max(0,2*k-xx)
   if not(lx or ly):continue
   if not ((lx and (P-1)*lx>xx*(xx-1)) or (ly and (P-1)*ly>yy*(yy-1)) or xx*yy//k<=30):continue
   cap=P
   if lx:cap=min(cap,RX*yy//lx)
   if ly:cap=min(cap,RY*xx//ly)
   if RX<lx or RY<ly:cap=0
   for ell in [1,2,4,8]:
    ge(-ell*ell-ell,2*min(ell,cap)-2*ell*sum(int(v>=k) for v in V))
 return B,D,E,G

def verify(row,proper,cert):
 b,c,s,T=row
 dirs=list(base.dir_profiles(*row,proper))
 if cert=='empty':return not dirs
 B,D,_,_=vector(row,proper,0,(0,)*6);rhs=B+D
 assert isinstance(cert,list) and cert
 assert len(set(i for i,v in cert))==len(cert)
 assert all(type(i)==type(v)==int and 0<=i<len(rhs) and (i<len(B) or v>=0) for i,v in cert)
 assert sum(v*rhs[i] for i,v in cert)>0
 for kind,profs in enumerate((dirs,base.sum_profiles(b,c),base.point_profiles(b,c,P-s,(T+1)//2))):
  for profile in profs:
   _,_,E,G=vector(row,proper,kind,profile);vec=E+G
   assert sum(v*vec[i] for i,v in cert)<=0,(row,proper,kind,profile)
 return True

def main():
 rows=list(candidates());assert len(rows)==27
 assert all(7*b*((T+1)//2)>=20*s for b,c,s,T in rows)
 cert=json.loads((here/'weighted-all61-cert97.json').read_text())
 residual={0,1,3,12,19}
 assert set(cert)=={f'{i}:{j}' for i in range(len(rows)) for j in (0,1) if j==1 or i not in residual}
 assert len(cert)==49
 for key,v in cert.items():
  i,j=map(int,key.split(':'));assert verify(rows[i],j==0,v)
 assert [(i,*rows[i]) for i in sorted(residual)]==[(0,10,10,35,19),(1,10,11,35,19),(3,12,10,42,19),(12,14,9,44,17),(19,15,8,42,15)]
 print('27 profiles; 49 exact branch certificates; five literal census rows')
 if len(sys.argv)>1:
  W={i:[] for i in residual};seen=set();cnode=bnode=0
  for line in Path(sys.argv[1]).read_text().splitlines():
   fields=line.split()
   if fields[0]=='ROW':
    i,b,c,s,t=map(int,fields[1:6]);mode=fields[6]
    assert i in residual and (b,c,s,2*t-1)==rows[i] and mode in ('AP3','APFREE') and (i,mode) not in seen
    seen.add((i,mode));cnode+=int(fields[7]);bnode+=int(fields[13]);assert int(fields[-1])==(40 if i==3 and mode=='AP3' else 32 if i==12 and mode=='AP3' else 0)
   elif fields[0]=='WIT':
    i,B,C,S=map(int,fields[1:]);sets=[{x for x in range(P) if m>>x&1} for m in (B,C,S)];X,Y,Z=sets
    assert not X&Y and Z=={(x+y)%P for x in X for y in X|Y}
    b,c,s,T=rows[i];assert (len(X),len(Y),len(Z))==(b,c,s)
    t=min(sum((x+y)%P not in Z for y in Y) for x in Y);assert t==c==(T+1)//2
    W[i].append((B,C))
   else:raise AssertionError(fields)
  assert seen=={(i,m) for i in residual for m in ('AP3','APFREE')}
  assert (cnode,bnode)==(28433207,556899)
  for i,b,c,start,n in [(3,12,10,21,40),(12,14,9,22,32)]:
   orbit={(sum(1<<((d*x+a)%P) for x in range(b)),sum(1<<((d*x+a)%P) for x in range(start,start+c))) for d in range(1,P) for a in range(P)}
   assert len(W[i])==len(set(W[i]))==n and set(W[i])<=orbit
  assert not any(W[i] for i in residual-{3,12})
  print('All ten census subrows and 72 witnesses verified; two affine orbits only')
if __name__=='__main__':main()
