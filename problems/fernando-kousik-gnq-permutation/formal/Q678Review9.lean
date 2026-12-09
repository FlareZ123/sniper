import Std
open Lean.Grind
namespace FK678Review9
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
variable {F : Type} [Field F] [IsCharP F 2]

def A (x : F) := x+x^4
def B (x : F) := x+x^4+x^16

def source67 (x t : F) :=
  ((A x)^4*B x+x*B x+t*(t+x))*(1+(1+x^3)*(A x)^3)
  + x*(B x)^2*((1+x^3)*(A x)^2+x^2*(A x)^3)
  + (B x)^2*t*(t+x)*((1+x^3)*A x+x^5*(A x)^2)

def reduced67 (x t : F) := (B x)^2+t*(t+x)*(1+(x^3+x^15)^3)

def source68 (x t : F) :=
  x*B x+(A x)^4*B x+(A x)^5+A x*B x+t^2+x^4*A x+x^2*A x*t^2+A x*(B x)^2*t^2

def reduced68 (x t : F) := x^32+t^2*(1+(A x)^9)

theorem source67_reduction (x t : F) : source67 x t = reduced67 x t := by
  unfold source67 reduced67 A B
  grind

theorem source68_reduction (x t : F) : source68 x t = reduced68 x t := by
  unfold source68 reduced68 A B
  grind

-- A genuine Frobenius trace map is additive and invariant under fourth powers.
-- These bridges are conditional only on the trace-map identities and, where needed,
-- existence of the stated trace targets. The Weil-bound existence step is analytic.
theorem trace67 (T : F → F) (Tadd : ∀ a b, T (a+b)=T a+T b)
    (Tfour : ∀ a, T (a^4)=T a) (Tsq : ∀ a, T (a^2)=(T a)^2)
    (x : F) (hx : T x=1) :
    T (reduced67 x (T x))=T 1+T ((1+x)*(x^3+x^15)^3) := by
  have h16 : T (x^16)=T x := by
    have h : x^16=(x^4)^4 := by grind
    rw [h,Tfour,Tfour]
  have hb : T (B x)=1 := by
    unfold B; rw [Tadd,Tadd,Tfour,h16,hx]; grind
  unfold reduced67
  rw [hx]
  have he : (1:F)*(1+x)*(1+(x^3+x^15)^3)=1+x+(1+x)*(x^3+x^15)^3 := by grind
  rw [he,Tadd,Tadd,Tadd,Tsq,hb,hx]
  grind

theorem trace68 (T : F → F) (Tadd : ∀ a b, T (a+b)=T a+T b)
    (Tfour : ∀ a, T (a^4)=T a) (Tsq : ∀ a, T (a^2)=(T a)^2)
    (h1 : T 1=0) (x : F) (hx : T x=1) :
    T (reduced68 x (T x))=1+T (x^3+x^33) := by
  have h32 : T (x^32)=1 := by
    have h : x^32=((x^4)^4)^2 := by grind
    rw [h,Tsq,Tfour,Tfour,hx]; grind
  have h9 : (A x)^9=x^9+x^12+x^33+x^36 := by unfold A; grind
  have h12 : T (x^12)=T (x^3) := by
    have h : x^12=(x^3)^4 := by grind
    rw [h,Tfour]
  have h36 : T (x^36)=T (x^9) := by
    have h : x^36=(x^9)^4 := by grind
    rw [h,Tfour]
  unfold reduced68
  rw [hx,h9]
  have he : (1:F)^2*(1+(x^9+x^12+x^33+x^36))=1+(x^9+x^12+x^33+x^36) := by grind
  rw [he,Tadd,h32,Tadd,Tadd,Tadd,Tadd,h1,h12,h36,Tadd]
  grind

theorem odd_collision68 (T : F → F) (h0 : T 0=0) (h1 : T 1=1) :
    reduced68 0 (T 0)=reduced68 1 (T 1) := by
  rw [h0,h1]; unfold reduced68 A; grind

theorem B_kernel (x : F) (h : B x=0) : x^64=x := by
  unfold B at h
  have h4 := congrArg (fun z : F => z^4) h
  grind

theorem B_fixed (x : F) (h : x^4=x) : B x=x := by
  unfold B; grind

theorem cross_trace_collision67 (T : F → F)
    (surj0 : ∀ v, T v=0 → ∃ y, T y=0 ∧ (B y)^2=v)
    (x : F) (hx : T x=1) (hv : T (reduced67 x (T x))=0) :
    ∃ y, x≠y ∧ reduced67 x (T x)=reduced67 y (T y) := by
  obtain ⟨y,hy,hB⟩ := surj0 _ hv
  refine ⟨y,?_,?_⟩
  · intro h; rw [h,hy] at hx; grind
  · rw [hy]; unfold reduced67 at *; grind

theorem cross_trace_collision68 (T : F → F)
    (surj0 : ∀ v, T v=0 → ∃ y, T y=0 ∧ y^32=v)
    (x : F) (hx : T x=1) (hv : T (reduced68 x (T x))=0) :
    ∃ y, x≠y ∧ reduced68 x (T x)=reduced68 y (T y) := by
  obtain ⟨y,hy,hB⟩ := surj0 _ hv
  refine ⟨y,?_,?_⟩
  · intro h; rw [h,hy] at hx; grind
  · rw [hy]; unfold reduced68 at *; grind

#print axioms source67_reduction
#print axioms source68_reduction
#print axioms trace67
#print axioms trace68
#print axioms odd_collision68
#print axioms B_kernel
#print axioms B_fixed
#print axioms cross_trace_collision67
#print axioms cross_trace_collision68
end FK678Review9
