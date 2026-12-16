"""Independent exact switch profiles and direct small glued graphs."""
from psd_twin_unbounded_decrease_agent13 import graph,profile,sizes,arm,wedge,lower,forts
T=((0,1),(0,2),(1,2))
D=T+((0,3),(2,3))
W=D+((0,4),(1,4),(3,4))
expected=[
 {'P':{(False,False):2},'Q':{(True,True):1},'PF':{(True,True):1},'QF':{(True,True):1}},
 {'P':{(False,False):2,(False,True):2},'Q':{(True,True):1},'PF':{(True,True):1,(False,True):2},'QF':{(True,True):1}},
 {'P':{(False,False):3},'Q':{(True,True):2},'PF':{(True,True):2},'QF':{(True,True):2}}
]
if __name__=='__main__':
 gs=[graph(n,e) for n,e in [(3,T),(4,D),(5,W)]]
 for G,expect in zip(gs,expected):
  _,p=profile(G,0);assert sizes(p)==expect
  print('switch',len(G),'forts',len(forts(G)),'profiles',p)
 for m in (2,3):
  zs=[lower(wedge(arm(m),0,G,0)) for G in gs]
  print('m',m,'lower',zs);assert zs==[2*m+1,m+2,2*m+2]
 print('PASS')
