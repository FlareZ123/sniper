import Std
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RankThree11Third105
structure V3 (K : Type) where
  x : K
  y : K
  z : K

def det {K : Type} [CommRing K] (a b c : V3 K) : K :=
  a.x * (b.y*c.z-b.z*c.y) - b.x*(a.y*c.z-a.z*c.y) + c.x*(a.y*b.z-a.z*b.y)

theorem arbitrary_field {K : Type} [Field K] (a b c d e f g t h : K)
    (ht : t ≠ 0) (hg : g ≠ 0)
    (AEI : det ⟨1,1,0⟩ ⟨1,b,1⟩ ⟨1,0,g⟩ = 0)
    (AGJ : det ⟨1,1,0⟩ ⟨1,c,e⟩ ⟨0,1,t⟩ = 0)
    (AHK : det ⟨1,1,0⟩ ⟨1,d,f⟩ ⟨0,1,h⟩ = 0)
    (BEJ : det ⟨1,0,0⟩ ⟨1,b,1⟩ ⟨0,1,t⟩ = 0)
    (BGK : det ⟨1,0,0⟩ ⟨1,c,e⟩ ⟨0,1,h⟩ = 0)
    (CGI : det ⟨0,1,0⟩ ⟨1,c,e⟩ ⟨1,0,g⟩ = 0)
    (DEK : det ⟨1,a,0⟩ ⟨1,b,1⟩ ⟨0,1,h⟩ = 0)
    (DHJ : det ⟨1,a,0⟩ ⟨1,d,f⟩ ⟨0,1,t⟩ = 0)
    (FGH : det ⟨0,0,1⟩ ⟨1,c,e⟩ ⟨1,d,f⟩ = 0) :
    (1 : K) + 1 = 0 := by
  simp only [det] at AEI AGJ AHK BEJ BGK CGI DEK DHJ FGH
  have hb : b*t=1 := by grind
  have hgt : g*t=g+t := by grind
  have hc0 : (c-g)*t=0 := by grind
  have hc : c=g := by
    rcases Field.of_mul_eq_zero hc0 with hz | hz
    · grind
    · contradiction
  have hh0 : g*(h-1)=0 := by grind
  have hh : h=1 := by
    rcases Field.of_mul_eq_zero hh0 with hz | hz
    · contradiction
    · grind
  have hZ : ((1 : K)+1)*t=0 := by grind
  rcases Field.of_mul_eq_zero hZ with hz | hz
  · exact hz
  · contradiction
#print axioms arbitrary_field
end RankThree11Third105
