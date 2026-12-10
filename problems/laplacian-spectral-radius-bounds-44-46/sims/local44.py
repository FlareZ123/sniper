import sympy as s
x,y,r=s.symbols('x y r');a,b,c,t=s.symbols('a b c t',nonnegative=True);p=x*y
F=2*(x*x+y*y+r*r+2*r-x*y-x-y)
H=s.expand(p*(F+(x-1)*(y-1))-(x+1)*(y+1)*r*r)
P=s.expand(H*H-p*p*(x+y-2)**2*F)
for mode in ['r>=y','x<=r<=y','r<=x']:
 xx=3+a;yy=xx+b
 if mode=='r>=y': rr=yy+c;dd=1
 elif mode=='x<=r<=y':rr=xx+b*c/(1+c);dd=(1+c)**4
 else:rr=xx/(1+c);dd=(1+c)**4
 print(mode,flush=True)
 for name,poly in [('H',H),('P',P)]:
  q=s.Poly(s.cancel(poly.subs({x:xx,y:yy,r:rr},simultaneous=True)*dd),a,b,c)
  neg=[(m,v) for m,v in q.terms() if v<0]
  assert not neg,(mode,name,neg)
  print(name,'terms',len(q.terms()),'all coefficients nonnegative',flush=True)
