import sympy as s
q,r,z=s.symbols('q r z')
h={n:s.prod(z+r*q**(j+1)+q**n for j in range(1,n)) for n in range(1,7)}
A=h[3]-h[2]**2; B=h[4]-h[2]*h[3]; D=h[5]-h[3]**2
U=h[2]*h[4]-h[3]**2
F=A*D-B**2
# Designated dominant monomial (r-degree, q-degree, coefficient).
# Each other monomial is o(1) relative to it for r -> infinity,
# q -> infinity, r**2/q bounded.
tables={
 'A':(A,[(1,6,1),(1,3,1)]),
 'B':(B,[(1,12,1),(1,8,2),(1,4,1)]),
 'D':(D,[(1,20,1),(1,15,3),(1,10,3),(1,5,1)]),
 'U':(U,[(2,14,1),(1,12,1),(1,8,2),(1,4,1)]),
 'F':(F,[(2,26,1),(2,23,1),(2,18,3),(2,13,3),(0,8,-1)])}
count=0
for name,(expr,lead) in tables.items():
 p=s.Poly(expr,z); assert p.degree()==len(lead)-1
 for k,(a,b,c) in enumerate(lead):
  terms=s.Poly(p.nth(k),r,q).terms()
  dom=dict(terms).get((a,b),0)
  assert dom==c,(name,k,(a,b,c),dom)
  for (i,j),cc in terms:
   if (i,j)==(a,b):continue
   assert (i<a and j<=b) or (i>=a and i-a+2*(j-b)<0), (name,k,(i,j),cc,(a,b,c))
   count+=1
assert s.factor(s.Poly(F,z).nth(4))==-q**4*(q-1)**4
assert count==314
print('all dominant monomials verified;',count,'strictly lower terms')
