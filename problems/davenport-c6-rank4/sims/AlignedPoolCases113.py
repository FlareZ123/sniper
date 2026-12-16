from AlignedPoolBranch113 import *

def cases():
 def casesE(name, gss, forbidden,target=2):
  for E in Eplacements:
   yield name+' '+str(E), [V(E,gs,target) for gs in gss], forbidden
 def sub(a,b):return add(a,scale(b,-1))
 # Constant all regular pair projections, k=2,3.
 d=1;x=var(d,0);one=const(d,1);a=add(const(d,-2),scale(x,-1))
 yield from casesE('C0-2',[[(0,5,one),(1,1,one),(2,1,x),(3,1,a)],[(0,3,one),(1,3,one),(2,1,x),(3,1,a)]],[x,a])
 d=0;one=const(d,1);a=const(d,-3)
 yield from casesE('C0-3',[[(0,5,one),(1,1,one),(2,1,one),(3,1,a)],[(0,3,one),(1,3,one),(2,1,one),(3,1,a)],[(0,3,one),(1,1,one),(2,3,one),(3,1,a)]],[])
 # C1-2 has constant mass p-1, excluded by large-fiber lemma.
 d=1;u=var(d,0);one=const(d,1);v=scale(u,-3)
 yield from casesE('C1-3',[[(0,3,u),(1,3,one),(2,1,one),(3,1,v)],[(0,3,u),(1,1,one),(2,3,one),(3,1,v)]],[u,sub(u,one),v])
 # C2: single mass-two nonunit, scaled by 2. Two distinct mass-one nonunits imply zero inactive or too little mass.
 d=1;a=var(d,0);one=const(d,1);two=const(d,2);b=sub(one,a)
 yield from casesE('C2-2',[[(0,5,one),(1,1,two),(2,1,a),(3,1,b)]],[a,b],4)
 d=0;one=const(d,1);two=const(d,2);a=const(d,-1)
 yield from casesE('C2-3',[[(0,5,one),(1,1,two),(2,1,two),(3,1,a)]],[],4)
 # Large one-outlier active A, B=0.
 d=2;s,a=[var(d,i) for i in range(d)];one=const(d,1);b=add(const(d,-1),scale(s,-1),scale(a,-1))
 yield from casesE('L0-2',[[(0,2,one),(0,1,s),(1,3,one),(2,1,a),(3,1,b)],[(0,4,one),(0,1,s),(1,1,one),(2,1,a),(3,1,b)]],[sub(s,one),a,b])
 d=1;s=var(d,0);one=const(d,1);v=add(const(d,-2),scale(s,-1))
 yield from casesE('L0-3',[[(0,2,one),(0,1,s),(1,3,one),(2,1,one),(3,1,v)],[(0,2,one),(0,1,s),(1,1,one),(2,3,one),(3,1,v)],[(0,4,one),(0,1,s),(1,1,one),(2,1,one),(3,1,v)]],[sub(s,one),v])
 # B=1: other mass-one u, exceptional s=1-2u, remaining inactive sum 3-k-u.
 d=2;u,a=[var(d,i) for i in range(d)];one=const(d,1);s=sub(one,scale(u,2));b=add(one,scale(u,-1),scale(a,-1))
 yield from casesE('L1-2',[[(0,2,one),(0,1,s),(1,3,u),(2,1,a),(3,1,b)]],[u,sub(u,one),a,b])
 d=1;u=var(d,0);one=const(d,1);s=sub(one,scale(u,2));v=scale(u,-1)
 yield from casesE('L1-3',[[(0,2,one),(0,1,s),(1,3,u),(2,1,one),(3,1,v)],[(0,1,s),(1,3,u),(2,3,one),(3,1,v)]],[u,sub(u,one),v])
 # B=2: mass-two exceptional, regular projection 1/2, outlier 3/2. Scale by 2.
 d=1;one=const(d,1);two=const(d,2);three=const(d,3);a=var(d,0);b=add(const(d,-1),scale(a,-1))
 yield from casesE('L2-2',[[(0,4,one),(0,1,three),(1,1,two),(2,1,a),(3,1,b)]],[a,b],4)
 d=0;one=const(d,1);two=const(d,2);three=const(d,3);v=const(d,-3)
 yield from casesE('L2-3',[[(0,4,one),(0,1,three),(1,1,two),(2,1,two),(3,1,v)]],[],4)
 # Mass-one exceptional fiber A. k2 excluded by constant p-1 fiber. k3, B1 cases.
 d=1;u=var(d,0);one=const(d,1);s=add(const(d,1),scale(u,-2));v=scale(u,-1)
 yield from casesE('S1a-3',[[(0,2,one),(0,1,s),(1,3,u),(2,1,one),(3,1,v)]],[u,sub(u,one),v])
 s=add(const(d,1),u);v=scale(u,-2)
 yield from casesE('S1b-3',[[(0,2,sub(one,u)),(0,1,s),(1,3,u),(2,1,one),(3,1,v)]],[u,sub(u,one),v])
 # B0: arbitrary triple, remaining inactive is minus its sum.
 d=3;a,b,c=[var(d,i) for i in range(d)];one=const(d,1);v=scale(add(a,b,c),-1)
 yield from casesE('S0-3',[[(0,1,a),(0,1,b),(0,1,c),(1,3,one),(2,1,one),(3,1,v)],[(0,1,a),(0,1,b),(0,1,c),(1,1,one),(2,3,one),(3,1,v)]],[v])

 # Reprove the all-active boundary through the same polynomial terminal.
 d=0;one=const(d,1);three=const(d,3);u=const(d,-1)
 yield from casesE('C1-4',[[(0,3,u),(1,3,three),(2,1,three),(3,1,three)],[(0,3,u),(1,1,three),(2,3,three),(3,1,three)]],[],6)
 d=0;one=const(d,1);s=const(d,-3)
 yield from casesE('L0-4',[[(0,2,one),(0,1,s),(1,3,one),(2,1,one),(3,1,one)],[(0,2,one),(0,1,s),(1,1,one),(2,3,one),(3,1,one)],[(0,4,one),(0,1,s),(1,1,one),(2,1,one),(3,1,one)]],[])
 s=const(d,3);u=const(d,-1)
 yield from casesE('L1-4',[[(0,2,one),(0,1,s),(1,3,u),(2,1,one),(3,1,one)],[(0,1,s),(1,3,u),(2,3,one),(3,1,one)]],[])
 # Both size-one exceptional alternatives; first has same displayed 8 bits as L1-4.
 yield from casesE('S1a-4',[[(0,2,one),(0,1,s),(1,3,u),(2,1,one),(3,1,one)]],[])
 two=const(d,2)
 yield from casesE('S1b-4',[[(0,2,s),(0,1,one),(1,3,u),(2,1,two),(3,1,two)]],[],4)
 d=2;a,b=[var(d,i) for i in range(d)];one=const(d,1);c=add(const(d,-1),scale(a,-1),scale(b,-1))
 yield from casesE('S0-4',[[(0,1,a),(0,1,b),(0,1,c),(1,3,one),(2,1,one),(3,1,one)],[(0,1,a),(0,1,b),(0,1,c),(1,1,one),(2,3,one),(3,1,one)]],[])

if __name__=='__main__':
 filt=sys.argv[1] if len(sys.argv)>1 else ''
 p=int(sys.argv[2]) if len(sys.argv)>2 else 0
 failed=[];exceptions=set();nodes=certs=0
 for name,vs,fs in cases():
  if filt and not name.startswith(filt) and filt not in name.split()[0]:continue
  for v in vs:
   total=add(*(scale(a,n) for i,n,a in v.groups))
   assert total==const(len(total)-1,2*v.target),(name,total,v)
   assert sum(n for i,n,a in v.groups)==8
  s=run_case(name,vs,fs,p);nodes+=s.nodes;certs+=len(s.certdata);exceptions|=s.exceptions
  if s.leaves or s.nodes>s.limit:failed.append(name)
 print('TOTAL',filt,'p',p,'nodes',nodes,'certs',certs,'failed',failed,'exceptions',sorted(exceptions),flush=True)
 assert not failed, failed
