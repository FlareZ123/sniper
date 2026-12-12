import Std
open Lean.Grind

namespace MedialQuadratic115
variable {K : Type} [Field K]

theorem discriminant_square (u v w x : K)
    (h : u+v*x+w*x*x=0) :
    (2*w*x+v)*(2*w*x+v)=v*v-4*u*w := by grind

theorem binary_trace_normalization (u v w x : K)
    (hv : v≠0) (hw : w≠0)
    (h : u+v*x+w*x*x=0) :
    (w*x/v)*(w*x/v)+(w*x/v)= -(u*w/(v*v)) := by grind

theorem projection_entry (q a b : Rat) (hq : q≠0) :
    q*(a-1/q)*(b-1/q)=q*a*b-a-b+1/q := by grind

theorem sign_product_nozeros (a b : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1) :
    (1-a)*(1-b)= (if a= -1 ∧ b= -1 then 4 else 0) := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> simp [ha,hb]

theorem sign_product_zeros (a b : Int)
    (ha : a=1 ∨ a=0 ∨ a= -1) (hb : b=1 ∨ b=0 ∨ b= -1) :
    (1-a)*(1-b) <= (if a= -1 ∧ b= -1 then 4 else 0)
      + (if a=0 ∨ b=0 then 4 else 0) := by
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> simp [ha,hb]

theorem single_sign_count (a : Int) (h : a=1 ∨ a=0 ∨ a= -1) :
    1-a = (if a= -1 then 2 else 0)+(if a=0 then 1 else 0) := by
  rcases h with h|h|h <;> simp [h]

theorem singular_root_count (r a : Int) (singular missing : Bool)
    (hm : missing=true → singular=true)
    (h : a = if singular then (if missing then 0 else r) else 1) :
    r*(if missing then 1 else 0)=1+(r-1)*(if singular then 1 else 0)-a := by
  cases singular <;> cases missing <;> simp_all <;> omega

theorem nonnegative_mixed_count (n b c z r : Int)
    (h : b-c=2*r+z) (hb : b>=n) (hc : c<=0) (hz : z<=0) :
    2*r>=n := by omega

#print axioms discriminant_square
#print axioms binary_trace_normalization
#print axioms projection_entry
#print axioms sign_product_nozeros
#print axioms sign_product_zeros
#print axioms single_sign_count
#print axioms singular_root_count
#print axioms nonnegative_mixed_count
end MedialQuadratic115
