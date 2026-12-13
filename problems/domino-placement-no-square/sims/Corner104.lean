import Boundary74

namespace Corner104
open Boundary74

def Quadrant (S : Occupancy) : Prop := ∀ p, S p → 0 ≤ p.1 ∧ 0 ≤ p.2

theorem new_quadrant {S : Occupancy} {x y p : Cell} (hs : Quadrant S)
    (hx : 0 ≤ x.1 ∧ 0 ≤ x.2) (hy : 0 ≤ y.1 ∧ 0 ≤ y.2)
    (hn : New S x y p) : 0 ≤ p.1 ∧ 0 ≤ p.2 := by
  rcases hn.1.1 with h|h|h
  · exact hs p h
  · simpa [h] using hx
  · simpa [h] using hy

theorem corner_new {S : Occupancy} (hs : Quadrant S)
    (hg : ¬ S (2,0)) {p : Cell} (hn : New S (0,0) (1,0) p) : p = (0,0) := by
  have hq := new_quadrant hs (by decide : 0 ≤ (0:Int) ∧ 0 ≤ (0:Int))
    (by decide : 0 ≤ (1:Int) ∧ 0 ≤ (0:Int)) hn
  have hi := new_incident hn
  rcases p with ⟨r,c⟩
  simp [InBlock] at hi
  have hrc : (r=0 ∧ c=0) ∨ (r=1 ∧ c=0) := by omega
  rcases hrc with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rfl
  · have hh := hn.1.2.1
    simp [Boundary74.Add,hg] at hh

theorem corner_completes_iff {S : Occupancy} (hs : Quadrant S)
    (ha : S (0,1)) (hc : ¬ S (0,0)) (hg : ¬ S (2,0)) :
    HasNew S (0,0) (1,0) ↔ S (1,1) := by
  constructor
  · rintro ⟨p,hp⟩
    have he := corner_new hs hg hp
    subst p
    simpa [Boundary74.Add] using hp.1.2.2.2
  · intro hd
    refine ⟨(0,0),?_,fun h => hc h.1⟩
    simp [Fill,Boundary74.Add,ha,hd]

theorem after_corner_dead {S : Occupancy} (hs : Quadrant S)
    (ha : S (0,1)) (hd : S (1,1)) (hc : ¬ S (0,0)) (hg : ¬ S (2,0))
    {x y : Cell} (hx : 0 ≤ x.1 ∧ 0 ≤ x.2) (hy : 0 ≤ y.1 ∧ 0 ≤ y.2) :
    ¬ Basic (Boundary74.Add S (0,0) (1,0)) (1,0) False
      (New S (0,0) (1,0)) x y := by
  let S' := Boundary74.Add S (0,0) (1,0)
  let P := New S (0,0) (1,0)
  have hs' : Quadrant S' := by
    intro p hp
    rcases hp with h|h|h
    · exact hs p h
    · subst p; decide
    · subst p; decide
  have hP0 : P (0,0) := by
    refine ⟨?_,fun h => hc h.1⟩
    simp [Fill,Boundary74.Add,ha,hd]
  have hP : ∀ p, P p → p = (0,0) := fun _ h => corner_new hs hg h
  have h00 : S' (0,0) := by simp [S',Boundary74.Add]
  have h10 : S' (1,0) := by simp [S',Boundary74.Add]
  have h11 : S' (1,1) := Or.inl hd
  have h20 : ¬ S' (2,0) := by simp [S',Boundary74.Add,hg]
  intro hb
  change Basic S' (1,0) False P x y at hb
  obtain ⟨hxa,hya,hxf,hyf,hal,hperp⟩ := hb
  simp [Adj] at hxa
  have hxe : x = (2,0) := by
    rcases hxa with h|h|h|h
    · exact h
    · subst x; exact False.elim (hxf h00)
    · subst x; exact False.elim (hxf h11)
    · subst x; simp at hx
  subst x
  simp [Adj] at hya
  rcases hya with h|h|h|h
  · subst y
    have hn : ¬ HasNew S' (2,0) (3,0) := by
      rintro ⟨p,hp⟩
      have hi := new_incident hp
      have hq := new_quadrant hs' (by decide : 0 ≤ (2:Int) ∧ 0 ≤ (0:Int))
        (by decide : 0 ≤ (3:Int) ∧ 0 ≤ (0:Int)) hp
      have hcol : p.2 = 0 := by
        rcases hi with hi|hi <;> rcases hi with h|h|h|h <;>
          have he := congrArg Prod.snd h <;> simp at he <;> omega
      exact align_col_impossible hP0 (fun q hq => by rw [hP q hq,hcol]) hp hal
    have h := (hperp hn).2 (by simp)
    omega
  · subst y; exact hyf h10
  · subst y
    have hn : New S' (2,0) (2,1) (1,0) := by
      refine ⟨?_,fun h => h20 h.2.1⟩
      simp [Fill,Boundary74.Add,h10,h11]
    exact align_col_impossible hP0 (fun q hq => by rw [hP q hq]) hn hal
  · subst y; simp at hy

theorem preceding_memory {T : Occupancy} (ht : Quadrant T)
    (hc : ¬ Boundary74.Add T (0,2) (0,1) (0,0))
    (hd : ¬ Boundary74.Add T (0,2) (0,1) (1,1))
    {p : Cell} (hp : New T (0,2) (0,1) p) : p = (0,2) := by
  have hr := new_quadrant ht (by decide : 0 ≤ (0:Int) ∧ 0 ≤ (2:Int))
    (by decide : 0 ≤ (0:Int) ∧ 0 ≤ (1:Int)) hp
  have hi := new_incident hp
  rcases p with ⟨r,c⟩
  simp [InBlock] at hi
  have he : (r=0 ∧ c=0) ∨ (r=0 ∧ c=1) ∨ (r=0 ∧ c=2) := by omega
  rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact False.elim (hc hp.1.1)
  · exact False.elim (hd hp.1.2.1)
  · rfl

theorem exterior_swapped {S : Occupancy} (hs : HalfPlane S) (c : Int)
    (h0 : S (0,c)) (h1 : S (0,c+1)) (p : Cell) :
    New S (-1,c) (-1,c+1) p ↔ p = (-1,c) := by
  have he : Boundary74.Add S (-1,c) (-1,c+1) = Boundary74.Add S (-1,c+1) (-1,c) := by
    funext q; apply propext; simp only [Boundary74.Add]
    constructor <;> (intro h; rcases h with h|h|h)
    · exact Or.inl h
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  simpa only [New,he] using exterior_exact hs c h0 h1 p

theorem before_corner_blocked {S P : Occupancy} (hs : Quadrant S)
    (ha : S (0,1)) (he : S (0,2)) (hc : ¬ S (0,0)) (hd : ¬ S (1,1))
    (hg : ¬ S (2,0)) (hP : ∀ p, P p → p = (0,2)) :
    ¬ Legal S (0,1) True P (0,0) (1,0) := by
  intro hl
  have hnon : ¬ HasNew S (0,0) (1,0) := fun h => hd ((corner_completes_iff hs ha hc hg).1 h)
  have hhalf : HalfPlane S := fun p hp => (hs p hp).1
  have hext := exterior_swapped hhalf 1 ha he
  have hn : New S (-1,1) (-1,2) (-1,1) := (hext _).2 rfl
  have hhas : HasNew S (-1,1) (-1,2) := ⟨_,hn⟩
  have hb : Basic S (0,1) True P (-1,1) (-1,2) := by
    refine ⟨?_,?_,?_,?_,?_,fun h => False.elim (h hhas)⟩
    · simp [Adj]
    · simp [Adj]
    · intro h; have := (hs (-1,1) h).1; omega
    · intro h; have := (hs (-1,2) h).1; omega
    · intro p hp
      have hq := (hext p).1 hp
      subst p
      by_cases hh : ∃ q, P q
      · obtain ⟨q,hq⟩ := hh
        have hr := hP q hq
        subst q
        exact Or.inr ⟨_,hq,by decide,by decide⟩
      · exact Or.inl hh
  exact hnon (hl.2 ⟨_,_,hb,hhas⟩)

theorem bounded_path_parity (f : Nat → Cell) (n i : Nat) (hi : i < n)
    (ha : ∀ j, j+1 < n → Adj (f j) (f (j+1))) :
    Parity (f i) = (Parity (f 0) + (i : Int))%2 := by
  induction i with
  | zero => simp [Parity]
  | succ i ih => rw [adjacent_parity (ha i hi), ih (by omega)]; omega

theorem residual_leaf_start (f : Nat → Cell) (n i : Nat) (hi : i < n)
    (hn : n % 2 = 0) (ha : ∀ j, j+1 < n → Adj (f j) (f (j+1)))
    (hinj : ∀ a b, a < n → b < n → f a = f b → a = b)
    (hpar : Parity (f i) = Parity (f 0))
    (q : Cell) (hleaf : ∀ j, j < n → Adj (f i) (f j) → f j = q) : i = 0 := by
  apply Classical.byContradiction
  intro h0
  have hne : 0 < i := by omega
  have hlast : i+1 = n := by
    apply Classical.byContradiction
    intro hnot
    have hlt : i+1 < n := by omega
    have hprev := ha (i-1) (by omega)
    have he : i-1+1=i := by omega
    rw [he] at hprev
    have hsym : Adj (f i) (f (i-1)) := by
      rcases hprev with h|h|h|h
      · right; left; rw [h]; simp
      · left; rw [h]; simp
      · right; right; right; rw [h]; simp
      · right; right; left; rw [h]; simp
    have hq1 := hleaf (i-1) (by omega) hsym
    have hq2 := hleaf (i+1) hlt (ha i hlt)
    have hEq := hinj (i-1) (i+1) (by omega) hlt (hq1.trans hq2.symm)
    omega
  have hp := bounded_path_parity f n i hi ha
  have hmod : 0 ≤ Parity (f 0) ∧ Parity (f 0) < 2 := by unfold Parity; omega
  omega

#print axioms after_corner_dead
#print axioms preceding_memory
#print axioms before_corner_blocked
#print axioms residual_leaf_start
end Corner104
