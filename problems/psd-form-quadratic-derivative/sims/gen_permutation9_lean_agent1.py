import sys
from permutation9_cone_agent1 import *
from pathlib import Path
fields=['c'+''.join(map(str,e)) for e in M]
vars=['a','b','z']
monom=lambda e: '*'.join(f'{v}^{n}' for v,n in zip(vars,e) if n) or '1'
L=['import Std','set_option maxRecDepth 100000','set_option maxHeartbeats 0','namespace A1Sextic','', '-- The 28 homogeneous degree-six integer coefficients.', 'structure Sextic where']+['  '+s+' : Int' for s in fields]+['', 'def eval (c : Sextic) (a b z : Int) : Int :=', '  '+' +\n  '.join(f'c.{s}*({monom(e)})' for s,e in zip(fields,M)), '', 'def coeffs (c : Sextic) : List Int := ['+', '.join('c.'+s for s in fields)+']','def positive (c : Sextic) : Bool := (coeffs c).all (fun x => decide (0 < x))','', 'theorem allPos (c : Sextic) (h : positive c = true) (a b z : Int)', '    (ha : 0 ≤ a) (hb : 0 ≤ b) (hz : 0 ≤ z) (hn : 0 < a ∨ 0 < b ∨ 0 < z) : 0 < eval c a b z := by','  have hpos := List.all_eq_true.mp h']
# hpos elaboration positive reducible? explicit unfold at h first
L[-1]='  unfold positive at h\n  have hpos := List.all_eq_true.mp h'
for e,s in zip(M,fields):
 L += [f'  have h{s} : 0 < c.{s} := by',f'    have h0 := hpos c.{s} (by simp [coeffs])',f'    simpa using h0']
for e,s in zip(M,fields):
 expr=monom(e)
 hs=[f'(Int.pow_nonneg h{v} : 0 ≤ {v}^{n})' for v,n in zip(vars,e) if n]
 proof=hs[0]
 for q in hs[1:]: proof=f'(Int.mul_nonneg {proof} {q})'
 L += [f'  have n{s} : 0 ≤ c.{s}*({expr}) := Int.mul_nonneg (Int.le_of_lt h{s}) {proof}']
L += ['  unfold eval','  rcases hn with ha0 | hb0 | hz0']
for e,v in [((6,0,0),'a'),((0,6,0),'b'),((0,0,6),'z')]:
 s='c'+''.join(map(str,e))
 L += [f'  · have hp : 0 < c.{s}*{v}^6 := Int.mul_pos h{s} (Int.pow_pos h{v}0)', '    omega']
# six transforms
for i,j in T:
 name='trans'+str(i)+str(j)
 coeff=[[] for _ in M]
 for s, terms in zip(fields,T[i,j]):
  for idx,w in terms: coeff[idx].append(f'{w}*c.{s}')
 L+=['',f'def {name} (c : Sextic) : Sextic :=','  ⟨'+',\n   '.join(' + '.join(q) for q in coeff)+'⟩']
 v=['2*a','2*b','2*z'];v[i]=f'2*{vars[i]}+{vars[j]}';v[j]=vars[j]
 L+=[f'theorem {name}_eval (c : Sextic) (a b z : Int) :',f'    eval ({name} c) a b z = eval c ({v[0]}) ({v[1]}) ({v[2]}) := by',f'  simp only [eval, {name}]', '  grind']
L+=['','theorem scale_eval (c : Sextic) (a b z : Int) : eval c (2*a) (2*b) (2*z) = 64*eval c a b z := by','  unfold eval','  grind','', 'inductive Tree where','  | leaf','  | ab : Tree → Tree → Tree','  | ac : Tree → Tree → Tree','  | bc : Tree → Tree → Tree','', 'def check (c : Sextic) : Tree → Bool','  | .leaf => positive c','  | .ab l r => check (trans01 c) l && check (trans10 c) r','  | .ac l r => check (trans02 c) l && check (trans20 c) r','  | .bc l r => check (trans12 c) l && check (trans21 c) r','', 'theorem check_sound (t : Tree) (c : Sextic) (hc : check c t = true) (a b z : Int)', '    (ha : 0 ≤ a) (hb : 0 ≤ b) (hz : 0 ≤ z) (hn : 0 < a ∨ 0 < b ∨ 0 < z) : 0 < eval c a b z := by','  induction t generalizing c a b z with','  | leaf => exact allPos c hc a b z ha hb hz hn']
for (i,j),name in [((0,1),'ab'),((0,2),'ac'),((1,2),'bc')]:
 L += [f'  | {name} l r ihl ihr =>',f'    have hh := Bool.and_eq_true_iff.mp hc',f'    by_cases h : {vars[j]} ≤ {vars[i]}']
 for u,v,ind in [(i,j,'l'),(j,i,'r')]:
  vc=vars.copy();vc[u]=f'({vars[u]}-{vars[v]})';vc[v]=f'(2*{vars[v]})'
  L += [f'    · have hp := ih{ind} (trans{u}{v} c) hh.{1 if ind=="l" else 2} {" ".join(vc)} (by omega) (by omega) (by omega) (by omega)', f'      rw [trans{u}{v}_eval] at hp', f'      have he : 2*({vars[u]}-{vars[v]})+2*{vars[v]} = 2*{vars[u]} := by omega', '      rw [he, scale_eval] at hp','      omega']
# sign transforms
for i,j,n in [(-1,1,'negA'),(1,-1,'negB'),(-1,-1,'negAB')]:
 L+=['',f'def {n} (c : Sextic) : Sextic :=','  ⟨'+', '.join(('-' if i**e[0]*j**e[1]<0 else '')+'c.'+s for e,s in zip(M,fields))+'⟩',f'theorem {n}_eval (c : Sextic) (a b z : Int) : eval ({n} c) a b z = eval c ({"-a" if i<0 else "a"}) ({"-b" if j<0 else "b"}) z := by','  simp only [eval, '+n+']','  grind']
L+=['','theorem even_eval (c : Sextic) (a b z : Int) : eval c (-a) (-b) (-z) = eval c a b z := by','  unfold eval','  grind','', 'theorem upperHalf (c : Sextic) (t0 t1 t2 t3 : Tree)', '    (h0 : check c t0 = true) (h1 : check (negB c) t1 = true)', '    (h2 : check (negA c) t2 = true) (h3 : check (negAB c) t3 = true)', '    (a b z : Int) (hz : 0 ≤ z) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < eval c a b z := by','  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b']
for (n,ind,negA,negB) in [('',0,False,False),('negB',1,False,True),('negA',2,True,False),('negAB',3,True,True)]:
 L+=[f'  · have hp := check_sound t{ind} ({n+" " if n else ""}c) h{ind} ({"-a" if negA else "a"}) ({"-b" if negB else "b"}) z (by omega) (by omega) hz (by omega)']
 if n: L += [f'    rw [{n}_eval] at hp', '    simpa using hp']
 else: L+=['    exact hp']
L+=['','theorem allDirections (c : Sextic) (t0 t1 t2 t3 : Tree)', '    (h0 : check c t0 = true) (h1 : check (negB c) t1 = true)', '    (h2 : check (negA c) t2 = true) (h3 : check (negAB c) t3 = true)', '    (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < eval c a b z := by','  by_cases hz : 0 ≤ z','  · exact upperHalf c t0 t1 t2 t3 h0 h1 h2 h3 a b z hz hn','  · have hp := upperHalf c t0 t1 t2 t3 h0 h1 h2 h3 (-a) (-b) (-z) (by omega) (by omega)','    rwa [even_eval] at hp']
# profile definitions actual literal P, p_j at triple (hA,hB,-kA-lB)
L+=['','def profile (k l h a b : Int) (j : Nat) : Int := k*(h*a)^j + l*(h*b)^j + h*(-k*a-l*b)^j','', 'def P (z t p3 p4 p5 p6 : Int) : Int :=', '  196192*z^6 - 1350458*z^4*t + 1751613*z^3*p3 + 2072032*z^2*t^2 + 2696453*z^2*p4', '  - 6515526*z*t*p3 - 5573536*z*p5 + 91315*t^3 - 857125*t*p4 + 8241432*p3^2 + 1970274*p6', '','def F (k l h a b z : Int) : Int :=', '  P z (profile k l h a b 2) (profile k l h a b 3) (profile k l h a b 4) (profile k l h a b 5) (profile k l h a b 6) - 100*(z^2 + profile k l h a b 2)^3']
# exact trees parse
rows=run(100)
def parsetree(s):
 def one(i):
  c=s[i]
  if c=='L':return 'Tree.leaf',i+1
  a,j=one(i+1);b,k=one(j)
  return f'(Tree.{ {"1":"ab","2":"ac","5":"bc"}[c]} {a} {b})',k
 out,n=one(0);assert n==len(s);return out
for m in P3:
 name='p'+''.join(map(str,m));c=profile(*m,100)
 L+=['',f'def {name} : Sextic := ⟨'+', '.join(f'({x})' if x<0 else str(x) for x in c)+'⟩',f'theorem {name}_literal (a b z : Int) : eval {name} a b z = F {" ".join(map(str,m))} a b z := by',f'  simp only [eval, {name}, F, P, profile]','  grind']
 for i,row in enumerate(x for x in rows if x[0]==m):
  L += [f'def {name}t{i} : Tree := '+parsetree(row[6])]
  n=['','negB','negA','negAB'][i]
  L += [f'theorem {name}c{i} : check ({n+" " if n else ""}{name}) {name}t{i} = true := by decide +kernel']
 L+=[f'theorem {name}_positive (a b z : Int) (hn : a ≠ 0 ∨ b ≠ 0 ∨ z ≠ 0) : 0 < F {" ".join(map(str,m))} a b z := by',f'  rw [← {name}_literal]', f'  exact allDirections {name} {" ".join(name+"t"+str(i) for i in range(4))} {" ".join(name+"c"+str(i) for i in range(4))} a b z hn',f'#print axioms {name}_positive']
L+=['','end A1Sextic']
Path('Permutation9ConeAgent1.lean').write_text('\n'.join(L)+'\n')
