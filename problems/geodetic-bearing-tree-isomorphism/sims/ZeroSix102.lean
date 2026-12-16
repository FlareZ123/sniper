import Std
namespace ZeroSix102

def cycDist (h i j : Nat) : Nat :=
  let p := 2*h+1
  min ((i+p-j)%p) ((j+p-i)%p)

def covered (h s t : Nat) : Bool :=
  (List.range (2*h+1)).all fun i =>
    i==0 || i==s || i==t || cycDist h i 0 == h ||
      cycDist h i s == h || cycDist h i t == h

def configurations : List (Nat × Nat × Nat) :=
  (List.range 4).flatMap fun hm =>
    let h:=hm+1
    let p:=2*h+1
    (List.range p).flatMap fun s =>
      (List.range p).filterMap fun t =>
        if 0<s && s<t && (s<p-t || (s==p-t && t<=p-s)) && covered h s t
        then some (h,s,t) else none

theorem exact_mark_patterns : configurations =
    [(1,1,2),(2,1,2),(2,1,3),(2,1,4),(2,2,3),
     (3,1,2),(3,1,6),(3,2,4),(3,2,5),(4,3,6)] := by decide

-- All nonmark cycle roots are deficient: the total incidence bound
-- comes from two antipodal roots per mark minus twice each marked pair.
theorem radius_bounds (h t e f : Int)
    (hh : h>=1) (_ht : 0<=t ∧ t<=2) (he : 0<=e ∧ e<=t)
    (hf : 0<=f ∧ f<=1) (_hf0 : t<2 → f=0)
    (hc : 2*h-t <= 2+2*t-2*e-2*f) :
    (t=0 → h=1) ∧
    (t=1 ∧ e=0 → h<=2) ∧
    (t=1 ∧ e=1 → h=1) ∧
    (t=2 ∧ e=0 → h<=4-f) ∧
    (t=2 ∧ e=1 → h<=3-f) := by omega

end ZeroSix102
#print axioms ZeroSix102.exact_mark_patterns
#print axioms ZeroSix102.radius_bounds
