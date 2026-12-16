import Std

namespace PoissonLattice73

def Interval (r : Nat) (x : Int) : Prop := -(r : Int) <= x ∧ x <= r

def EdgePhase (q : Int) (r : Nat) (f g h : Int → Int) : Prop :=
  ∀ a b c : Int, Interval r a → Interval r b → Interval r c → a+b+c=0 →
    q ∣ f a+g b+h c

theorem adjacent_fg {q : Int} {r : Nat} {f g h : Int → Int}
    (hr : 1 <= r) (H : EdgePhase q r f g h) (a : Int)
    (ha : -(r : Int) <= a ∧ a < r) :
    q ∣ (f (a+1)-f a) - (g 1-g 0) := by
  have p := H (a+1) 0 (-a-1) (by unfold Interval; omega)
    (by unfold Interval; omega) (by unfold Interval; omega) (by omega)
  have s := H a 1 (-a-1) (by unfold Interval; omega)
    (by unfold Interval; omega) (by unfold Interval; omega) (by omega)
  have eq : (f (a+1)-f a)-(g 1-g 0) =
      (f (a+1)+g 0+h (-a-1))-(f a+g 1+h (-a-1)) := by omega
  rw [eq]
  exact Int.dvd_sub p s

theorem swap_fg {q : Int} {r : Nat} {f g h : Int → Int}
    (H : EdgePhase q r f g h) : EdgePhase q r g f h := by
  intro a b c ha hb hc hs
  have p := H b a c hb ha hc (by omega)
  simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using p

theorem swap_fh {q : Int} {r : Nat} {f g h : Int → Int}
    (H : EdgePhase q r f g h) : EdgePhase q r h g f := by
  intro a b c ha hb hc hs
  have p := H c b a hc hb ha (by omega)
  simpa [Int.add_comm, Int.add_left_comm, Int.add_assoc] using p

theorem all_slopes {q : Int} {r : Nat} {f g h : Int → Int}
    (hr : 1 <= r) (H : EdgePhase q r f g h) (a : Int)
    (ha : -(r : Int) <= a ∧ a < r) :
    (q ∣ (f (a+1)-f a)-(g 1-g 0)) ∧
    (q ∣ (g (a+1)-g a)-(g 1-g 0)) ∧
    (q ∣ (h (a+1)-h a)-(g 1-g 0)) := by
  have pf := adjacent_fg hr H a ha
  have pg := adjacent_fg hr (swap_fg H) a ha
  have p0 := adjacent_fg hr H 0 (by omega)
  have ph := adjacent_fg hr (swap_fh H) a ha
  refine ⟨pf, ?_, ph⟩
  have eq : (g (a+1)-g a)-(g 1-g 0) =
      ((g (a+1)-g a)-(f 1-f 0)) + ((f 1-f 0)-(g 1-g 0)) := by omega
  rw [eq]
  exact Int.dvd_add pg p0

theorem affine_from_slopes {q d : Int} {r : Nat} {f : Int → Int}
    (step : ∀ a : Int, -(r : Int) <= a ∧ a < r → q ∣ (f (a+1)-f a)-d)
    (x : Int) (hx : Interval r x) : q ∣ f x-f 0-x*d := by
  have walk : ∀ k : Nat, k <= 2*r →
      q ∣ f ((k : Int)-r)-f (-(r : Int))-(k : Int)*d := by
    intro k
    induction k with
    | zero =>
      intro _
      simp
    | succ k ih =>
      intro hk
      have p := ih (by omega)
      have s := step ((k : Int)-r) (by omega)
      have ha : ((k+1 : Nat) : Int)-r = (k : Int)-r+1 := by omega
      have hm : ((k+1 : Nat) : Int)*d = (k : Int)*d+d := by
        simp [Int.natCast_succ, Int.add_mul]
      have eq : f (((k+1 : Nat) : Int)-r)-f (-(r : Int))-((k+1 : Nat) : Int)*d =
          (f ((k : Int)-r)-f (-(r : Int))-(k : Int)*d)+
          ((f ((k : Int)-r+1)-f ((k : Int)-r))-d) := by
        rw [ha, hm]
        omega
      rw [eq]
      exact Int.dvd_add p s
  unfold Interval at hx
  let k := (x+(r : Int)).toNat
  have hk : k <= 2*r := by dsimp [k]; omega
  have hkx : (k : Int)-r=x := by dsimp [k]; omega
  have p := walk k hk
  have p0 := walk r (by omega)
  rw [hkx] at p
  simp at p0
  have hm : (k : Int)*d-(r : Int)*d=x*d := by
    rw [← Int.sub_mul, hkx]
  have eq : f x-f 0-x*d =
      (f x-f (-(r : Int))-(k : Int)*d)-
      (f 0-f (-(r : Int))-(r : Int)*d) := by omega
  rw [eq]
  exact Int.dvd_sub p p0

theorem phase_classification {q : Int} {r : Nat} {f g h : Int → Int}
    (hr : 1 <= r) (H : EdgePhase q r f g h) :
    (q ∣ f 0+g 0+h 0) ∧
    ∀ x : Int, Interval r x →
      (q ∣ f x-f 0-x*(g 1-g 0)) ∧
      (q ∣ g x-g 0-x*(g 1-g 0)) ∧
      (q ∣ h x-h 0-x*(g 1-g 0)) := by
  refine ⟨H 0 0 0 (by unfold Interval; omega) (by unfold Interval; omega)
    (by unfold Interval; omega) (by omega), ?_⟩
  intro x hx
  exact ⟨affine_from_slopes (fun a ha => (all_slopes hr H a ha).1) x hx,
    affine_from_slopes (fun a ha => (all_slopes hr H a ha).2.1) x hx,
    affine_from_slopes (fun a ha => (all_slopes hr H a ha).2.2) x hx⟩

theorem phase_converse {q d : Int} {r : Nat} {f g h : Int → Int}
    (H0 : q ∣ f 0+g 0+h 0)
    (H : ∀ x : Int, Interval r x → (q ∣ f x-f 0-x*d) ∧
       (q ∣ g x-g 0-x*d) ∧ (q ∣ h x-h 0-x*d)) : EdgePhase q r f g h := by
  intro a b c ha hb hc hs
  have p := (H a ha).1
  have s := (H b hb).2.1
  have t := (H c hc).2.2
  have hlin : a*d+b*d+c*d=0 := by
    rw [← Int.add_mul, ← Int.add_mul, hs, Int.zero_mul]
  have eq : f a+g b+h c = (f 0+g 0+h 0) + (f a-f 0-a*d) +
      (g b-g 0-b*d) + (h c-h 0-c*d) := by omega
  rw [eq]
  exact Int.dvd_add (Int.dvd_add (Int.dvd_add H0 p) s) t

-- All interaction diagrams with positive excess are strictly subleading;
-- equality forces degree two and disjoint triple-row basis supports.
theorem diagram_bound (p t v d vt rank : Nat)
    (hdeg : 2*p+3*t=2*v+d) (htriple : 3*t<=2*vt+d)
    (hcover : vt<=3*rank) : v<=p+t+rank := by omega

theorem diagram_equality (p t v d vt rank : Nat)
    (hdeg : 2*p+3*t=2*v+d) (htriple : 3*t<=2*vt+d)
    (hcover : vt<=3*rank) (heq : v=p+t+rank) :
    d=0 ∧ t=2*rank ∧ vt=3*rank := by omega

#print axioms adjacent_fg
#print axioms all_slopes
#print axioms affine_from_slopes
#print axioms phase_classification
#print axioms phase_converse
#print axioms diagram_bound
#print axioms diagram_equality
end PoissonLattice73
