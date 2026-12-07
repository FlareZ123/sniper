import Std
open Lean.Grind
namespace AU91Dimension

theorem ratio_shift {F : Type} [CommRing F] (x y a b u v : F)
    (hy : y = u*x) (hs : y+b = v*(x+a)) :
    (u-v)*x = v*a-b := by grind

theorem coordinate_ratio_injective {F : Type} [Field F]
    (X Y A B u v : F) (hn : X+A ≠ 0)
    (hu : Y+B = u*(X+A)) (hv : Y+B = v*(X+A)) : u = v := by
  have h : (u-v)*(X+A)=0 := by grind
  grind

theorem tangent_translate {F : Type} [CommRing F] (x y a b : F) :
    (y+b)*(x*x)-(x+a)*(x*y) = x*(b*x-a*y) := by grind

theorem scale_unique {F : Type} [Field F] (q : Nat)
    (x X c : F) (hx : x^q*c=1) (hX : X^q*c=1)
    (hf : Function.Injective (fun z : F => z^q)) : x=X := by
  have hc : c ≠ 0 := by
    intro h
    rw [h] at hx
    grind
  have h : (x^q-X^q)*c=0 := by grind
  have he : x^q=X^q := by grind
  exact hf he

theorem defect_exponent (m d s k t r h : Int)
    (hs : 2*d=m+s) (hh : h=t-2*r) :
    2*(m*r-(m-d)*t-s*k) = -m*h-s*(2*k-t) := by grind

theorem defect_step (t r t' r' h h' : Int)
    (hh : h=t-2*r) (hh' : h'=t'-2*r')
    (ht : t'=t+1) (hr : r'≤r) : h'≥h+1 := by omega

theorem proper_cut_step (t r t' r' h h' : Int)
    (hh : h=t-2*r) (hh' : h'=t'-2*r')
    (ht : t'=t) (hr : r'<r) : h'≥h+2 := by omega

theorem moment_range (m K k : Int) (hm : m≥40*K) (hk : k≤K) :
    26*k-m ≤ -14*K := by omega

#print axioms ratio_shift
#print axioms coordinate_ratio_injective
#print axioms tangent_translate
#print axioms scale_unique
#print axioms defect_exponent
#print axioms defect_step
#print axioms proper_cut_step
#print axioms moment_range
end AU91Dimension
