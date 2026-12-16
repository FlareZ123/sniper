from fractions import Fraction as F
from math import gcd,lcm
import json
L=20711697897040605
rn=[61615521746526,167904846693342,167904846693342,167904846693342,170647176092448,170722665669825,151342614332799,2280761259089003]
cn=[171143148944736,166236326415231,61615521746526,61615521746526,61615521746526,176800453666311,161063243543586,151447354719681,2280761259089003]
masks=[449,198,202,210,189,190,255,284]
rt=[0]*3+[1,2,3,4,5]+[6]*61+[7]*3
ct=list(range(6))+[6]*3+[7]*60+[8]*3
assert len(rt)==len(ct)==72
E=[[F(rn[rt[i]]+cn[ct[j]],L) if (masks[rt[i]]>>ct[j])&1 else F(0) for j in range(72)] for i in range(72)]
assert all(sum(row)==1 for row in E)
assert all(sum(E[i][j] for i in range(72))==1 for j in range(72))
assert min(rn)>0 and min(cn)>0
assert all(E[i][j]<=F(rn[rt[i]]+cn[ct[j]],L) for i in range(72) for j in range(72))
perm=[0,6,7,1,3,4,2,5]+list(range(8,72))
assert sorted(perm)==list(range(72))
norm=sum(x*x for row in E for x in row)
potential=sum(F(rn[t],L) for t in rt)+sum(F(cn[t],L) for t in ct)
assert sum(E[i][perm[i]] for i in range(72))==norm==potential
seen={0}; todo=[0]
while todo:
 v=todo.pop()
 ns=([72+j for j in range(72) if E[v][j]] if v<72 else [i for i in range(72) if E[i][v-72]])
 for w in ns:
  if w not in seen:seen.add(w);todo.append(w)
assert len(seen)==144
lcd=lcm(*(x.denominator for row in E for x in row))
assert lcd==L and E[0][69].denominator==L
assert 7007412733824974*2342376780835529-792499048751969*L==1
x1=E[3][65]-E[0][65];x2=E[65][1]-E[65][0];x3=E[7][65]-E[6][65]
assert 65*x1+x2==F(1,3)
assert 3*x1+65*x2+x3==0 and x2+65*x3==0
P1=65;P2=65*P1-3;P3=65*P2-P1
assert (P2,P3)==(4222,274365)
assert x3==F(1,P3) and L%P3==0 and gcd(L,P2)==1 and 2*L%P2==3058
print(json.dumps({"status":"PASS","order":72,"least_denominator":str(L),"full_continuant":P3,"prefix_continuant":P2,"gcd_lcd_prefix":gcd(L,P2),"twice_lcd_mod_prefix":2*L%P2,"squared_norm":str(norm),"support_vertices_reached":len(seen),"one_entry_minimality":str(E[0][69]),"scope":"Independent exact literal certificate replay; all-permutation bound follows from the verified nonnegative additive extension and unit margins."},indent=2))
