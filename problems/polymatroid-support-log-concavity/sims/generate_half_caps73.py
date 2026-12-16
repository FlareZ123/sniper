"""Eight small-parameter symbolic certificates for half-rank caps."""
import sympy as S
from pathlib import Path
x=S.symbols('x')
lines=['import Std','namespace HalfRankCaps73','set_option maxHeartbeats 0']
for s in range(2,6):
 for z in [0,1]:
  D=s+x; R=2*D+z; T=S.prod(D-j for j in range(s)); U=S.prod(R-j for j in range(s)); Q=R-s; v=D-s
  P=S.Poly((U*Q-s*T*v)**2-s*(s+1)*T*U*(R-D)**2,x)
  coeff=list(reversed(P.all_coeffs()))
  assert all(c>=0 for c in coeff)
  print(s,z,coeff)
  ds=f'({s}+x)';rs=f'(2*{ds}+{z})';ts='('+' * '.join(f'({ds}-{j})' for j in range(s))+')';us='('+' * '.join(f'({rs}-{j})' for j in range(s))+')'
  expr=f'({us}*({rs}-{s})-{s}*{ts}*({ds}-{s}))^2-{s*(s+1)}*{ts}*{us}*({rs}-{ds})^2'
  es=[];hs=[]
  for i,c in enumerate(coeff):
   if c==0:continue
   es.append(str(c) if i==0 else f'{c}*x^{i}')
   hs.append('(by decide)' if i==0 else '(Int.mul_nonneg (by decide) (Int.pow_nonneg hx))')
  exp=es[0];proof=hs[0]
  for e,h in zip(es[1:],hs[1:]):
   exp=f'({exp})+({e})';proof=f'(Int.add_nonneg {proof} {h})'
  name=f'cert_{s}_{z}'
  lines.append(f'theorem {name} (x : Int) (hx : 0 ≤ x) :\n  0 ≤ {expr} := by\n  have heq : {expr} = {exp} := by grind\n  rw [heq]\n  exact {proof}\n#print axioms {name}')
lines.append('end HalfRankCaps73')
Path('HalfRankCaps73.lean').write_text('\n\n'.join(lines)+'\n')
