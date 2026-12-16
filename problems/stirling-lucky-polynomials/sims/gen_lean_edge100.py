#!/usr/bin/env python3
"""Regenerate the Lean 4 scalar certificate from exact rational formulas."""
from edge_ineq100 import certificate,n,s
from pathlib import Path
lines=['import Std','','namespace FixedDefect100','']
def leanpoly(p,var='n'):
    p=s.Poly(p,n);out=[]
    for (k,),v in p.terms():
        mag=abs(int(v)); mon=str(mag) if k==0 else (str(mag)+'*'+var+(f'^{k}' if k>1 else ''))
        out.append(('+' if v>0 else '-')+mon)
    t=''.join(out);return t[1:] if t[0]=='+' else t
for j in (2,3):
    K,M,A2,A1,A0,den,H=certificate(j)
    for label,poly in [('a',A2),('b',A1),('c',A0)]:
        lines.append(f'def {label}{j} (n : Int) : Int := {leanpoly(poly)}')
    ex=f'{5*K}*a{j} n+(16*n+4)*b{j} n+{K}*(16*n+4)*c{j} n' if j==2 else f'{K}*a{j} n+(3*n+1)*b{j} n+{K}*(3*n+1)*c{j} n'
    lines.append(f'def h{j} (n : Int) : Int := {ex}\n')
    for name,poly,sgn in [('a',A2,1 if j==2 else -1),('b',A1,-1),('h',H,1)]:
        p=s.Poly((sgn*poly).subs(n,n+M),n)
        assert all(co>0 for co in p.all_coeffs()); val=leanpoly(p.as_expr(),'x'); degree=p.degree()
        sign='-' if sgn==-1 else ''
        lines+=['set_option maxHeartbeats 10000000 in',f'theorem {name}{j}_shift (x : Int) : {sign}{name}{j} (x+{M}) = {val} := by',f'  unfold {name}{j}'+(f' a{j} b{j} c{j}' if name=='h' else ''),'  grind','',f'theorem {name}{j}_pos (n : Int) (hn : {M} ≤ n) : 0 < {sign}{name}{j} n := by',f'  have h : 0 ≤ n-{M} := by omega']
        for k in range(2,degree+1):lines.append(f'  have h{k} := Int.pow_nonneg (m := {k}) h')
        lines+=[f'  have he := {name}{j}_shift (n-{M})',f'  have heq : n-{M}+{M}=n := by omega','  rw [heq] at he','  omega','']
        lines+= [f'#print axioms {name}{j}_shift',f'#print axioms {name}{j}_pos','']
lines += ['''-- Cross multiplication for the sharper binomial-ratio lower bound.
theorem lower_step (n : Int) :
  (2*n+1)^2*(16*(n+1)+4)-4*(n+1)^2*(16*n+4)=4 := by grind

set_option maxHeartbeats 1000000 in
theorem positive_lower (a b c A B L K : Int) (hA : 0 < A) (hB : 0 ≤ B)
    (hL : 0 < L) (hK : 0 < K) (ha : 0 ≤ a) (hb : b ≤ 0)
    (hlo : 5*A^2 ≤ L*B^2) (hlin : K*B ≤ A)
    (hpos : 0 < 5*K*a+L*b+K*L*c) : 0 < a*B^2+b*A*B+c*A^2 := by
  have h1 := Int.mul_le_mul_of_nonneg_left hlo (Int.mul_nonneg (Int.le_of_lt hK) ha)
  have hb' : 0 ≤ -b := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left hlin (Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hL) hb') (Int.le_of_lt hA))
  have h3 := Int.mul_pos hpos (Int.pow_pos (m := 2) hA)
  have e1 : K*a*(5*A^2) = 5*K*a*A^2 := by grind
  have e2 : K*a*(L*B^2) = K*L*a*B^2 := by grind
  rw [e1,e2] at h1
  have e3 : L*(-b)*A*(K*B) = -(K*L*b*A*B) := by grind
  have e4 : L*(-b)*A*A = -(L*b*A^2) := by grind
  rw [e3,e4] at h2
  have e5 : (5*K*a+L*b+K*L*c)*A^2 = 5*K*a*A^2+L*b*A^2+K*L*c*A^2 := by grind
  rw [e5] at h3
  have h4 : 0 < K*L*a*B^2+K*L*b*A*B+K*L*c*A^2 := by omega
  have e6 : K*L*(a*B^2+b*A*B+c*A^2) = K*L*a*B^2+K*L*b*A*B+K*L*c*A^2 := by grind
  rw [← e6] at h4
  by_cases hn : a*B^2+b*A*B+c*A^2 ≤ 0
  · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (Int.mul_nonneg (Int.le_of_lt hK) (Int.le_of_lt hL)) hn
    omega
  · omega

set_option maxHeartbeats 1000000 in
theorem positive_upper (a b c A B U K : Int) (hA : 0 < A) (hB : 0 ≤ B)
    (hU : 0 < U) (hK : 0 < K) (ha : a ≤ 0) (hb : b ≤ 0)
    (hup : U*B^2 ≤ A^2) (hlin : K*B ≤ A)
    (hpos : 0 < K*a+U*b+K*U*c) : 0 < a*B^2+b*A*B+c*A^2 := by
  have ha' : 0 ≤ -a := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hup (Int.mul_nonneg (Int.le_of_lt hK) ha')
  have hb' : 0 ≤ -b := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left hlin (Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hU) hb') (Int.le_of_lt hA))
  have h3 := Int.mul_pos hpos (Int.pow_pos (m := 2) hA)
  have e1 : K*(-a)*(U*B^2) = -(K*U*a*B^2) := by grind
  have e2 : K*(-a)*A^2 = -(K*a*A^2) := by grind
  rw [e1,e2] at h1
  have e3 : U*(-b)*A*(K*B) = -(K*U*b*A*B) := by grind
  have e4 : U*(-b)*A*A = -(U*b*A^2) := by grind
  rw [e3,e4] at h2
  have e5 : (K*a+U*b+K*U*c)*A^2 = K*a*A^2+U*b*A^2+K*U*c*A^2 := by grind
  rw [e5] at h3
  have h4 : 0 < K*U*a*B^2+K*U*b*A*B+K*U*c*A^2 := by omega
  have e6 : K*U*(a*B^2+b*A*B+c*A^2) = K*U*a*B^2+K*U*b*A*B+K*U*c*A^2 := by grind
  rw [← e6] at h4
  by_cases hn : a*B^2+b*A*B+c*A^2 ≤ 0
  · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (Int.mul_nonneg (Int.le_of_lt hK) (Int.le_of_lt hU)) hn
    omega
  · omega

theorem second_edge (n A B : Int) (hn : 96 ≤ n) (hA : 0 < A) (hB : 0 ≤ B)
    (hlo : 5*A^2 ≤ (16*n+4)*B^2) (hlin : 17*B ≤ A) :
    0 < a2 n*B^2+b2 n*A*B+c2 n*A^2 := by
  apply positive_lower (a2 n) (b2 n) (c2 n) A B (16*n+4) 17 hA hB (by omega) (by decide)
    (Int.le_of_lt (a2_pos n hn)) (by have := b2_pos n hn; omega) hlo hlin
  exact h2_pos n hn

theorem third_edge (n A B : Int) (hn : 300 ≤ n) (hA : 0 < A) (hB : 0 ≤ B)
    (hup : (3*n+1)*B^2 ≤ A^2) (hlin : 30*B ≤ A) :
    0 < a3 n*B^2+b3 n*A*B+c3 n*A^2 := by
  apply positive_upper (a3 n) (b3 n) (c3 n) A B (3*n+1) 30 hA hB (by omega) (by decide)
    (by have := a3_pos n hn; omega) (by have := b3_pos n hn; omega) hup hlin
  exact h3_pos n hn

#print axioms lower_step
#print axioms positive_lower
#print axioms positive_upper
#print axioms second_edge
#print axioms third_edge
end FixedDefect100''']
Path('FixedDefect100.lean').write_text('\n'.join(lines)+'\n')
