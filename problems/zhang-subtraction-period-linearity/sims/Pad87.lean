import Std
namespace Pad87
def rho (J E x : Int) : Int :=
  if x < J then x else if x < J+E then J+(x-J)%12 else x-E
theorem rho_mod (J E x : Int) (hE : E%12=0) : rho J E x % 12 = x%12 := by
  unfold rho
  split
  · rfl
  · split <;> omega
theorem rho_local (J E x d B : Int) (hE : 0 ≤ E) (hm : E%12=0)
    (hB : 0 ≤ B) (hd0 : -B ≤ d) (hd1 : d ≤ B) :
    rho J E (x+d) = rho J E x+d ∨
    (J-B ≤ rho J E (x+d) ∧ rho J E (x+d) ≤ J+B+11 ∧
      J-B ≤ rho J E x+d ∧ rho J E x+d ≤ J+B+11 ∧
      (rho J E (x+d))%12 = (rho J E x+d)%12) := by
  have h1 := rho_mod J E (x+d) hm
  have h2 := rho_mod J E x hm
  unfold rho at *
  split at * <;> split at * <;> omega
theorem padded_shift (w : Int → Nat) (J E x d B : Int)
    (hE : 0≤E) (hm : E%12=0) (hB : 0≤B) (hd0 : -B≤d) (hd1 : d≤B)
    (hlocal : ∀ a b, J-B≤a → a≤J+B+11 → J-B≤b → b≤J+B+11 →
       a%12=b%12 → w a=w b) :
    w (rho J E (x+d)) = w (rho J E x+d) := by
  rcases rho_local J E x d B hE hm hB hd0 hd1 with h|⟨ha,hb,hc,hd,he⟩
  · rw [h]
  · exact hlocal _ _ ha hb hc hd he
theorem rho_range (c J E x : Int) (hc : 0≤J) (hj : J+12≤c)
    (hE : 0≤E) (hx : 0≤x) (hx' : x<c+E) :
    0≤rho J E x ∧ rho J E x<c := by
  unfold rho
  split
  · omega
  · split <;> omega
theorem rho_wrap_left (c J E x s : Int) (hc : 0<c) (hE : 0≤E)
    (hs : 0≤s) (hj : s<J) (hj' : J+s≤c) (hx : 0≤x) (hxs : x<s) :
    rho J E x=x ∧ rho J E (c+E+x-s)=c+x-s := by
  unfold rho
  split
  · omega
  · split <;> omega
theorem rho_wrap_right (c J E x d : Int) (hE : 0≤E) (hd : 0≤d)
    (hj : J+d≤c) (hj' : d≤J) (hx : x<c+E) (hw : c+E≤x+d) :
    rho J E x=x-E ∧ rho J E (x+d-c-E)=x+d-c-E := by
  unfold rho
  split
  · omega
  · split <;> omega
theorem rho_no_wrap (c J E x d : Int) (hE : 0≤E) (hd : 0≤d)
    (hj : J+12+d≤c) (hx : x+d<c+E) : rho J E x+d<c := by
  unfold rho
  split
  · omega
  · split <;> omega
#print axioms rho_mod
#print axioms rho_local
#print axioms padded_shift
#print axioms rho_range
#print axioms rho_wrap_left
#print axioms rho_wrap_right
#print axioms rho_no_wrap
end Pad87
