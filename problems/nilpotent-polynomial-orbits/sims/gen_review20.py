#!/usr/bin/env python3
"""Generate small explicit t=11 certificates. Author's search produces rows;
Lean independently checks integer polynomial identities, height tests, residues.
Run next to repunit_symbolic13.py, QuotientElevenReview20.lean.
"""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
import sympy as sp
import repunit_symbolic13 as src
from pathlib import Path
import sys
A,K=sp.symbols('A K')
M=[A-1,sum(A**i for i in range(11)),sum(A**i for i in range(10))]
G=[K*K-K-10,11*K+sum((i+1)*A**i for i in range(10)),K*K+K*sum(A**i for i in range(9))]

def expr(row):
 return sum(int(c)*A**i[0]*K**j for j,v in enumerate(row) for i,c in v.items())

def dense(p):
 z=sp.Poly(p,A,K,domain=sp.QQ)
 if z.is_zero:return []
 assert all(c.q==1 for c in z.coeffs())
 d={ij:int(c) for ij,c in z.terms()}
 ans=[]
 for j in range(z.degree(K)+1):
  n=max((i for i,jj in d if j==jj),default=-1)
  ans.append([d.get((i,j),0) for i in range(n+1)])
 return ans

def quotients(H,j,e):
 # Independent bivariate division with integer coefficient verification.
 Q=[];cur=H
 while cur!=0:
  cur,r=sp.div(cur,G[j],K,domain=sp.QQ.poly_ring(A))
  q,rem=sp.div(r,M[j]**max(e-len(Q),0),A,K,domain=sp.QQ)
  assert rem==0
  Q.append(q)
 assert sp.expand(H-sum(q*M[j]**max(e-r,0)*G[j]**r for r,q in enumerate(Q)))==0
 return [dense(q) for q in Q]

def select(i,d,hs):
 h,m,l=hs;b=F(6+i,12);g=b+F(1,12)
 low=F(9,10) if i==0 else F(1);up=F(11,10) if i==13 else F(1)
 T=h+(2+b)*m+(1+2*b)*l;C=F(100,99)**sum(hs)*10**max(h,l)*low**(-m-2*l)
 good=[]
 for row in src.reduce(src.base(11,d,hs),g):
  gap=T-src.wd(row,g)[0]
  if gap<=0:continue
  p=src.certify(11,row,hs)
  L=sum(sum(abs(int(c)) for c in v.values())*up**j for j,v in enumerate(p));N=L*C
  if 3**(72*gap.numerator)*N.denominator**gap.denominator>N.numerator**gap.denominator:good.append(p)
 for n in range(1,len(good)+1):
  for rows in combinations(good,n):
   w=src.mod_witness(rows)
   if w is not None:return rows,w
 raise AssertionError('no certificate')

def emit(i,d,hs):
 rows,w=select(i,d,hs);h,m,l=hs;out=[];names=[]
 for j,row in enumerate(rows):
  H=expr(row);name=f'H{i}_{j}';names.append(name)
  z=sp.Poly(H,A,K,domain=sp.ZZ);scale=gcd(*[int(c) for c in z.coeffs()]);e=min(ii for (ii,jj),c in z.terms())
  P=sp.cancel(H/(scale*A**e));assert sp.expand(H-scale*A**e*P)==0
  out.extend([f'def {name} : BP := {dense(H)}',f'def P{i}_{j} : BP := {dense(P)}',f'def C{i}_{j} : BP := {dense(scale*A**e)}'])
  out.append(f'theorem {name}_primitive : bzero (badd {name} (bneg (bmul C{i}_{j} P{i}_{j}))) = true := by decide')
  for f,t in enumerate(hs):
   if not t:continue
   qname=f'Q{i}_{j}_{f}';qs=quotients(H,f,t)
   out.append(f'def {qname} : List BP := {qs}')
   out.append(f'theorem {name}_mem{f} : bzero (badd {name} (bneg (comb M{f} g{f} {t} {qname}))) = true := by decide')
   divisor=['(a-1)','B a k','d a k'][f]
   bname=['bridge0','bridge1','bridge2'][f]
   hM=['Int.dvd_refl _','hb','hd'][f]
   hG=['hq','g1_div a k hb','g2_div a k hd'][f]
   out.append(f'''theorem {name}_div{f} (a k : Int) (hq : (a-1) ∣ G0 k) (hb : B a k ∣ R a 11) (hd : d a k ∣ R a 10) : ({divisor})^{t} ∣ beval {name} a k := by
  rw [eq_of_bzero _ _ {name}_mem{f} a k]
  apply comb_div
  · rw [({bname} a k).1]; exact {hM}
  · rw [({bname} a k).2]; exact {hG}''')
  out.append(f'theorem {name}_height : heightOK {name} {6+i} {h} {m} {l} {"9 10" if i==0 else "1 1"} {"11 10" if i==13 else "1 1"} = true := by decide')
 # All nonzero mod-3 residues modulo 3^w have some nonvanishing primitive row.
 modulus=3**w
 disjunction=' ∨ '.join([f'beval P{i}_{j} 0 (Int.ofNat r.val) % {modulus} ≠ 0' for j in range(len(rows))])
 out.append(f'theorem interval{i}_residue : ∀ r : Fin {modulus}, r.val % 3 = 0 ∨ {disjunction} := by decide')
 # Generic bridge from actual integer roots of the Hs to the finite residue theorem.
 hyps=' '.join(f'(hz{j} : beval {name} a k=0)' for j,name in enumerate(names))
 out.append(f'''theorem interval{i}_contradiction (a k : Int) (ha : a≠0) (hm : a%{modulus}=0) (hk : k%3≠0) {hyps} : False := by
  have hn : 0 ≤ k%{modulus} := Int.emod_nonneg _ (by decide)
  let r : Fin {modulus} := ⟨(k%{modulus}).toNat,(Int.toNat_lt hn).mpr (Int.emod_lt_of_pos _ (by decide))⟩
  have rv : (Int.ofNat r.val)=k%{modulus} := Int.toNat_of_nonneg hn
  have hz : (Int.ofNat r.val)%3 = k%3 := by rw [rv,Int.emod_emod_of_dvd _ (by decide : (3:Int)∣{modulus})]
  have hnon : r.val%3≠0 := by
    intro hr
    have he : (Int.ofNat r.val)%3=0 := by exact (Int.natCast_emod r.val 3).symm.trans (congrArg (fun n : Nat => (n:Int)) hr)
    exact hk (hz.symm.trans he)''')
 for j,row in enumerate(rows):
  H=expr(row);z=sp.Poly(H,A,K,domain=sp.ZZ);scale=gcd(*[int(c) for c in z.coeffs()]);e=min(ii for (ii,jj),c in z.terms())
  # Be explicit: compute eval of monomial, then nonzero via factorization.
  out.append(f'''  have hc{j} : beval C{i}_{j} a k ≠ 0 := by
    have he : beval C{i}_{j} a k = ({scale}:Int)*a^{e} := by simp [C{i}_{j},beval,peval] <;> grind only
    rw [he]
    intro heq
    rcases Int.mul_eq_zero.mp heq with heq|heq
    · exact (by decide : ({scale}:Int)≠0) heq
    · exact Int.pow_ne_zero ha heq
  have hp{j} := primitive_zero _ _ _ {names[j]}_primitive a k hc{j} hz{j}
  have hm{j} := beval_congr P{i}_{j} a 0 k (Int.ofNat r.val) {modulus} (by simpa using hm) (by rw [rv,Int.emod_emod])
  rw [hp{j}] at hm{j}
  have zero{j} : beval P{i}_{j} 0 (Int.ofNat r.val) % {modulus}=0 := hm{j}.symm''')
 out.append(f'  rcases interval{i}_residue r with hr|hr\n  · exact hnon hr\n  · '+('exact hr zero0' if len(rows)==1 else 'rcases hr with hr|hr\n    · exact hr zero0\n    · exact hr zero1'))
 for j,name in enumerate(names):
  for f,t in enumerate(hs):
   if t:out.append(f'#print axioms {name}_div{f}')
  out.append(f'#print axioms {name}_height')
 out.append(f'#print axioms interval{i}_contradiction')
 return '\n'.join(out)+'\n'

if __name__=='__main__':
 base=Path(__file__).with_name('QuotientElevenReview20.lean').read_text()
 # Output a single Lean file; no imported untrusted .olean dependencies.
 start=int(sys.argv[1]) if len(sys.argv)>1 else 0;end=int(sys.argv[2]) if len(sys.argv)>2 else 14
 print(base)
 print('namespace QuotientEleven20\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nset_option linter.unusedVariables false\nset_option exponentiation.threshold 100000\n')
 for i,(d,*hs) in enumerate(src.TABLE11):
  if start<=i<end: print(emit(i,d,tuple(hs)))
 print('end QuotientEleven20')
