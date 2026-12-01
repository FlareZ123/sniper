import sympy as s
q,r,z=s.symbols('q r z')
h={n:s.Poly(s.prod(z+r*q**(j+1)+q**n for j in range(1,n)),r,q,z) for n in range(1,8)}
A=h[3]-h[2]**2; B=h[4]-h[2]*h[3]; D=h[5]-h[3]**2
E=h[5]-h[2]*h[4]; G=h[6]-h[3]*h[4]
F=A*D-B*B; P=A*G-B*E
U=h[2]*h[4]-h[3]**2; V=h[2]*h[5]-h[3]*h[4]; W=h[2]*h[6]-h[4]**2
N=U*W-V**2
tables={
 'A':(A,[(1,6,1),(1,3,1)]),
 'B':(B,[(1,12,1),(1,8,2),(1,4,1)]),
 'D':(D,[(1,20,1),(1,15,3),(1,10,3),(1,5,1)]),
 'E':(E,[(1,20,1),(1,15,3),(1,10,3),(1,5,1)]),
 'F':(F,[(2,26,1),(2,23,1),(2,18,3),(2,13,3),(0,8,-1)]),
 'P':(P,[(2,36,1),(2,33,1),(2,27,4),(2,21,6),(2,15,4),(0,9,-2)]),
 'U':(U,[(2,14,1),(1,12,1),(1,8,2),(1,4,1)]),
 'V':(V,[(2,22,1),(1,20,1),(1,15,3),(1,10,3),(1,5,1)]),
 'W':(W,[(2,32,1),(1,30,1),(1,24,4),(1,18,6),(1,12,4),(1,6,1)]),
 'N':(N,[(4,46,1),(3,44,2),(2,42,1),(2,38,2),(2,34,1),(2,28,4),(2,22,6),(2,16,4),(0,10,-1)])}
count=0
for name,(poly,leaders) in tables.items():
 assert poly.degree(z)==len(leaders)-1
 for k,(a,b,c) in enumerate(leaders):
  terms=[(i,j,cc) for (i,j,kk),cc in poly.terms() if kk==k]
  assert (a,b,c) in terms,(name,k,(a,b,c))
  for i,j,cc in terms:
   if (i,j)==(a,b): continue
   assert (i<a and j<=b) or (i>=a and j<b and i-a+j-b<=0),(name,k,(i,j),cc,(a,b,c))
   count+=1
assert V*A-B*U==h[2]*F
assert count==1836
print('Wide wedge coefficient certificate:', count, 'strictly lower terms; VA-BU=h2 F exactly.')
