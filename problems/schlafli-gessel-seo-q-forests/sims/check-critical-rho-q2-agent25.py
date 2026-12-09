import sympy as sp
q,r,z,c,L=sp.symbols('q r z c L')
h={n:sp.Poly(sp.prod(z+r*q**(j+1)+q**n for j in range(1,n)),r,q,z) for n in range(1,8)}
A=h[3]-h[2]**2;B=h[4]-h[2]*h[3];D=h[5]-h[3]**2;E=h[5]-h[2]*h[4];G=h[6]-h[3]*h[4];J=h[7]-h[4]**2
F=A*D-B*B;P=A*G-B*E;Q=A*J-E*E
U=h[2]*h[4]-h[3]**2;V=h[2]*h[5]-h[3]*h[4];W=h[2]*h[6]-h[4]**2;N=U*W-V*V
C=c**2*(c+3);T=(L+1)**4*(L+c+1)-L**5
expected={
 'A':(A,11,L*c),'F':(F,36,L**3*(C-L)), 'P':(P,45,L**4*c**2*(c+4)),
 'Q':(Q,54,L*c**2*T),'N':(N,67,L**7*c**2*(c+4)),
 'h6':(h[6],35,L**4*(L+c)), 'h7':(h[7],43,c*(L+1)**4*(L+c+1))}
for name,(poly,w,lead) in expected.items():
 assert max(i+j+7*k for (i,j,k),a in poly.terms())==w,name
 assert sp.expand(sum(a*c**i*L**k for (i,j,k),a in poly.terms() if i+j+7*k==w)-lead)==0,name
leaders={
 'A':(A,[7,4],None),'B':(B,[13,9,5],None),'D':(D,[21,16,11,6],None),'E':(E,[21,16,11,6],None),
 'F':(F,[28,25,20,15,8],4),'P':(P,[38,35,29,23,17,9],5),'Q':(Q,[50,47,40,33,26,19,10],6),
 'U':(U,[16,13,9,5],None),'V':(V,[24,21,16,11,6],None),'W':(W,[34,31,25,19,13,7],None),'N':(N,[50,47,44,40,36,30,24,18,10],8)}
count=0
for name,(poly,exps,negative) in leaders.items():
 assert poly.degree(z)==len(exps)-1,name
 for k,w in enumerate(exps):
  terms=[(i,j,a) for (i,j,kk),a in poly.terms() if kk==k]
  assert max(i+j for i,j,a in terms)==w,(name,k)
  leader=sp.Poly(sum(a*c**i for i,j,a in terms if i+j==w),c)
  assert all((a<0 if k==negative else a>0) for a in leader.coeffs()),(name,k,leader)
  count+=1
assert V*A-B*U==h[2]*F
assert all(a>0 for a in sp.Poly(T,L,c).coeffs())
assert count==55
print('Transition certificate: 7 weighted limits,',count,'coefficient leaders, positive T, and VA-BU=h2 F.')
