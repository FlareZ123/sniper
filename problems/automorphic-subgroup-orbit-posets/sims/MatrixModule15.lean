import Std
import Std.Tactic

namespace MatrixModule15

-- Elementary modular leading-layer extraction.  The argument is valid for
-- every positive modulus; primality belongs to the analytic linear algebra.
def evalTerms (p : Nat) (ts : List (Nat × Nat)) : Nat :=
  ts.foldr (fun t rest => p^t.1*t.2+rest) 0

theorem tail_dvd (p k : Nat) (ts : List (Nat × Nat))
    (h : ∀ t ∈ ts, k≤t.1) : p^k ∣ evalTerms p ts := by
  induction ts with
  | nil => simp [evalTerms]
  | cons t ts ih =>
    have ht : k≤t.1 := h t (List.mem_cons_self)
    have hr : ∀ t ∈ ts,k≤t.1 := fun t ht=>h t (List.mem_cons_of_mem _ ht)
    simp only [evalTerms,List.foldr_cons]
    exact Nat.dvd_add (Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p ht) t.2) (ih hr)

theorem leading_eq {p n k A B : Nat} (hp : 0<p) (hk : k<n)
    (ts us : List (Nat × Nat)) (ht : ∀ t ∈ ts,k+1≤t.1) (hu : ∀ t ∈ us,k+1≤t.1)
    (eq : (p^k*A+evalTerms p ts)%p^n = (p^k*B+evalTerms p us)%p^n) : A%p=B%p := by
  have hdiv : p^(k+1) ∣ p^n := Nat.pow_dvd_pow p (by omega)
  have he := congrArg (fun z : Nat => z % p^(k+1)) eq
  simp only [Nat.mod_mod_of_dvd _ hdiv] at he
  have htz : evalTerms p ts % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) ts ht)
  have huz : evalTerms p us % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) us hu)
  have left : (p^k*A+evalTerms p ts)%p^(k+1) = (p^k*A)%p^(k+1) := by
    rw [Nat.add_mod,htz]; simp
  have right : (p^k*B+evalTerms p us)%p^(k+1) = (p^k*B)%p^(k+1) := by
    rw [Nat.add_mod,huz]; simp
  rw [left,right] at he
  rw [Nat.pow_succ, Nat.mul_mod_mul_left, Nat.mul_mod_mul_left] at he
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) he

def dotList {I : Type} (xs : List I) (f g : I → Nat) : Nat :=
  xs.foldr (fun i s => f i*g i+s) 0

theorem dot_congr {I : Type} (xs : List I) (p : Nat) (f g f' g' : I → Nat)
    (hf : ∀ i, f i%p=f' i%p) (hg : ∀ i,g i%p=g' i%p) :
    dotList xs f g%p=dotList xs f' g'%p := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have hprod : (f a*g a)%p=(f' a*g' a)%p := by
      calc
        (f a*g a)%p = (f a%p*(g a%p))%p := Nat.mul_mod _ _ _
        _ = (f' a%p*(g' a%p))%p := by rw [hf a,hg a]
        _ = (f' a*g' a)%p := (Nat.mul_mod _ _ _).symm
    change (f a*g a+dotList xs f g)%p=(f' a*g' a+dotList xs f' g')%p
    calc
      (f a*g a+dotList xs f g)%p = ((f a*g a)%p+dotList xs f g%p)%p := Nat.add_mod _ _ _
      _ = ((f' a*g' a)%p+dotList xs f' g'%p)%p := by rw [hprod,ih]
      _ = (f' a*g' a+dotList xs f' g')%p := (Nat.add_mod _ _ _).symm

theorem dot_const_zero {I : Type} (xs : List I) (g : I → Nat) :
    dotList xs (fun _=>0) g=0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simpa [dotList] using ih

theorem dot_zero_left {I : Type} (xs : List I) (p : Nat) (f g : I → Nat)
    (hf : ∀ i,f i%p=0) : dotList xs f g%p=0 := by
  have e := dot_congr xs p f g (fun _=>0) g (by simpa using hf) (fun _=>rfl)
  have z := dot_const_zero xs g
  simpa [z] using e

abbrev Mat (n m : Nat) := Fin n → Fin m → Nat
def mmul {n k m : Nat} (a : Mat n k) (b : Mat k m) : Mat n m :=
  fun i j=>dotList (List.finRange k) (a i) (fun h=>b h j)

-- Exact necessary coordinate congruences from Tu,Tv,Tw_A.  The omitted
-- four coordinate equations impose additional constraints, never weaken
-- the conclusion.  The higher powers are retained as literal tails.
structure GeneratorSystem (p n m : Nat) (A : Mat m m) (B : Mat n n) where
  t : Fin 5 → Fin 5 → Mat n m
  α : Mat n m
  β : Mat n m
  γ : Mat n m
  δ : Mat n m
  ε : Mat n m
  ζ : Mat n m
  η : Mat n m
  θ : Mat n m
  κ : Mat n m
  u1 : ∀ i j,
    (p^4*t 0 0 i j+evalTerms p [(5,t 0 3 i j),(6,t 0 4 i j)])%p^7 =
    (p^4*α i j+evalTerms p [])%p^7
  u2 : ∀ i j,
    (p^3*0+evalTerms p [(4,t 1 0 i j),(4,t 1 3 i j),(5,t 1 4 i j)])%p^6 =
    (p^3*β i j+evalTerms p [])%p^6
  u3 : ∀ i j,
    (p^2*t 2 3 i j+evalTerms p [(4,t 2 0 i j),(3,t 2 4 i j)])%p^4 =
    (p^2*β i j+evalTerms p [(3,γ i j)])%p^4
  u4 : ∀ i j,
    (p^1*t 3 3 i j+evalTerms p [(4,t 3 0 i j),(2,t 3 4 i j)])%p^3 =
    (p^1*α i j+evalTerms p [(2,mmul B γ i j)])%p^3
  u5 : ∀ i j,
    (p^0*t 4 4 i j+evalTerms p [(4,t 4 0 i j),(1,t 4 3 i j)])%p^1 =
    (p^0*(α i j+β i j)+evalTerms p [])%p^1
  v2 : ∀ i j,
    (p^3*t 1 1 i j+evalTerms p [(4,t 1 2 i j),(5,t 1 4 i j)])%p^6 =
    (p^3*ε i j+evalTerms p [])%p^6
  v3 : ∀ i j,
    (p^2*t 2 2 i j+evalTerms p [(3,t 2 1 i j),(3,t 2 4 i j)])%p^4 =
    (p^2*ε i j+evalTerms p [(3,ζ i j)])%p^4
  v4 : ∀ i j,
    (p^1*0+evalTerms p [(3,t 3 1 i j),(2,t 3 2 i j),(2,t 3 4 i j)])%p^3 =
    (p^1*δ i j+evalTerms p [(2,mmul B ζ i j)])%p^3
  v5 : ∀ i j,
    (p^0*t 4 4 i j+evalTerms p [(3,t 4 1 i j),(2,t 4 2 i j)])%p^1 =
    (p^0*(δ i j+ε i j)+evalTerms p [])%p^1
  w3 : ∀ i j,
    (p^3*(t 2 2 i j+mmul (t 2 3) A i j)+evalTerms p [])%p^4 =
    (p^3*κ i j+evalTerms p [(4,θ i j)])%p^4
  w4 : ∀ i j,
    (p^2*mmul (t 3 3) A i j+evalTerms p [(3,t 3 2 i j)])%p^3 =
    (p^2*mmul B κ i j+evalTerms p [(3,η i j)])%p^3

theorem common_diagonal {p n m : Nat} (hp : 0<p) {A : Mat m m} {B : Mat n n}
    (s : GeneratorSystem p n m A B) :
    (∀ i j,s.β i j%p=0 ∧ s.δ i j%p=0 ∧ s.t 2 3 i j%p=0) ∧
    (∀ h i j,s.t h h i j%p=s.t 0 0 i j%p) := by
  have hβ : ∀ i j,s.β i j%p=0 := by
    intro i j
    have h := leading_eq hp (by decide : 3<6) _ _ (by simp) (by simp) (s.u2 i j)
    simpa using h.symm
  have hδ : ∀ i j,s.δ i j%p=0 := by
    intro i j
    have h := leading_eq hp (by decide : 1<3) _ _ (by simp) (by simp) (s.v4 i j)
    simpa using h.symm
  have h34 : ∀ i j,s.t 2 3 i j%p=0 := by
    intro i j
    have h := leading_eq hp (by decide : 2<4) _ _ (by simp) (by simp) (s.u3 i j)
    exact h.trans (hβ i j)
  refine ⟨fun i j=>⟨hβ i j,hδ i j,h34 i j⟩, ?_⟩
  intro h i j
  have h11 := leading_eq hp (by decide : 4<7) _ _ (by simp) (by simp) (s.u1 i j)
  have h44 := leading_eq hp (by decide : 1<3) _ _ (by simp) (by simp) (s.u4 i j)
  have h55 := leading_eq hp (by decide : 0<1) _ _ (by simp) (by simp) (s.u5 i j)
  have h22 := leading_eq hp (by decide : 3<6) _ _ (by simp) (by simp) (s.v2 i j)
  have h33 := leading_eq hp (by decide : 2<4) _ _ (by simp) (by simp) (s.v3 i j)
  have h55' := leading_eq hp (by decide : 0<1) _ _ (by simp) (by simp) (s.v5 i j)
  rw [Nat.add_mod,hβ i j,Nat.add_zero,Nat.mod_mod] at h55
  rw [Nat.add_mod,hδ i j,Nat.zero_add,Nat.mod_mod] at h55'
  have e : s.ε i j%p=s.α i j%p := h55'.symm.trans h55
  have hh : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 := by omega
  rcases hh with hh|hh|hh|hh|hh <;> subst h
  · rfl
  · exact h22.trans (e.trans h11.symm)
  · exact h33.trans (e.trans h11.symm)
  · exact h44.trans h11.symm
  · exact h55.trans h11.symm

theorem generator_intertwiner {p n m : Nat} (hp : 0<p) {A : Mat m m} {B : Mat n n}
    (s : GeneratorSystem p n m A B) :
    ∀ i j,mmul (s.t 0 0) A i j%p=mmul B (s.t 0 0) i j%p := by
  obtain ⟨zero,diag⟩ := common_diagonal hp s
  have hk : ∀ i j,s.κ i j%p=s.t 0 0 i j%p := by
    intro i j
    have h := leading_eq hp (by decide : 3<4) _ _ (by simp) (by simp) (s.w3 i j)
    have z : mmul (s.t 2 3) A i j%p=0 :=
      dot_zero_left _ _ _ _ (fun k=>(zero i k).2.2)
    rw [Nat.add_mod,z,Nat.add_zero,Nat.mod_mod] at h
    exact h.symm.trans (diag 2 i j)
  intro i j
  have h := leading_eq hp (by decide : 2<3) _ _ (by simp) (by simp) (s.w4 i j)
  have l := dot_congr (List.finRange m) p (s.t 3 3 i) (fun k=>A k j)
    (s.t 0 0 i) (fun k=>A k j) (fun k=>diag 3 i k) (fun _=>rfl)
  have r := dot_congr (List.finRange n) p (B i) (fun k=>s.κ k j)
    (B i) (fun k=>s.t 0 0 k j) (fun _=>rfl) (fun k=>hk k j)
  exact l.symm.trans (h.trans r)

#print axioms leading_eq
#print axioms dot_congr
#print axioms dot_zero_left
#print axioms common_diagonal
#print axioms generator_intertwiner

end MatrixModule15
