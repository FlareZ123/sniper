import Std.Tactic

namespace PQScopeRepair50

-- A list of optional parity-repair edges, with their cycle-space columns.
def xsum (f : α → BitVec n) : List α → BitVec n
  | [] => 0
  | a :: xs => f a ^^^ xsum f xs

@[simp] theorem xsum_nil (f : α → BitVec n) : xsum f [] = 0 := rfl
@[simp] theorem xsum_cons (f : α → BitVec n) (a : α) (xs : List α) :
    xsum f (a :: xs) = f a ^^^ xsum f xs := rfl

theorem xsum_append (f : α → BitVec n) (xs ys : List α) :
    xsum f (xs ++ ys) = xsum f xs ^^^ xsum f ys := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, BitVec.xor_assoc]

theorem xsum_width (f : α → BitVec n) (xs : List α) (k : Nat) :
    (xsum f xs).setWidth k = xsum (fun a => (f a).setWidth k) xs := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih]

theorem xsum_msb_false (f : α → BitVec n) (xs : List α)
    (h : ∀ a ∈ xs, (f a).msb = false) : (xsum f xs).msb = false := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [ha, ht]

theorem width_msb_ext {x y : BitVec (n+1)}
    (hl : x.setWidth n = y.setWidth n) (hm : x.msb = y.msb) : x = y := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  by_cases h : i < n
  · have H := congrArg (fun z : BitVec n => z.getLsbD i) hl
    simpa [BitVec.getLsbD_setWidth, h] using H
  · have e : i = n := by omega
    subst i
    simpa [BitVec.msb_eq_getLsbD_last] using hm

def elim (p x : BitVec n) : BitVec n := if x.msb then x ^^^ p else x

@[simp] theorem elim_zero (p : BitVec n) : elim p 0 = 0 := by simp [elim]

theorem elim_msb (p x : BitVec n) (hp : p.msb = true) : (elim p x).msb = false := by
  cases h : x.msb <;> simp [elim, h, hp]

theorem elim_self (p : BitVec n) (hp : p.msb = true) : elim p p = 0 := by
  simp [elim,hp]

theorem elim_xor (p x y : BitVec n) :
    elim p (x ^^^ y) = elim p x ^^^ elim p y := by
  cases hx : x.msb <;> cases hy : y.msb <;> simp [elim,hx,hy]
  all_goals try ac_rfl
  calc
      x ^^^ y = (x ^^^ y) ^^^ (p ^^^ p) := by simp
      _ = (x ^^^ p) ^^^ (y ^^^ p) := by ac_rfl

theorem xsum_elim (p : BitVec n) (f : α → BitVec n) (xs : List α) :
    elim p (xsum f xs) = xsum (fun a => elim p (f a)) xs := by
  induction xs with
  | nil => exact elim_zero p
  | cons a xs ih => simp [elim_xor,ih]

theorem elim_fiber (p x y : BitVec n) (h : elim p x = elim p y) :
    x = y ∨ x ^^^ p = y := by
  cases hx : x.msb <;> cases hy : y.msb <;> simp [elim,hx,hy] at h
  · exact Or.inl h
  · right
    calc
      x ^^^ p = (y ^^^ p) ^^^ p := by rw [h]
      _ = y := by simp [BitVec.xor_assoc]
  · exact Or.inr h
  · exact Or.inl h

theorem split_mem {a : α} {xs : List α} (h : a ∈ xs) :
    ∃ l r, xs = l ++ a :: r := by
  induction xs with
  | nil => simp at h
  | cons b ys ih =>
    simp only [List.mem_cons] at h
    rcases h with e|h
    · subst b; exact ⟨[],ys,rfl⟩
    · obtain ⟨l,r,hr⟩ := ih h
      exact ⟨b::l,r,by simp [hr]⟩

-- Universal parity repair: a subset attaining a given XOR of r-bit columns
-- always has a sub-subset of size at most r attaining the same XOR.
theorem short_repair (n : Nat) (f : α → BitVec n) (xs : List α) :
    ∃ ys : List α, List.Sublist ys xs ∧ ys.length ≤ n ∧ xsum f ys = xsum f xs := by
  induction n generalizing xs with
  | zero =>
    exact ⟨[], List.nil_sublist _, by simp, by exact Subsingleton.elim _ _⟩
  | succ n ih =>
    classical
    by_cases H : ∃ a ∈ xs, (f a).msb = true
    · obtain ⟨a,ha,hp⟩ := H
      obtain ⟨l,r,hr⟩ := split_mem ha
      subst xs
      let g : α → BitVec (n+1) := fun b => elim (f a) (f b)
      obtain ⟨ys,hy,hlen,hx⟩ := ih (fun b => (g b).setWidth n) (l++r)
      have hg : xsum g ys = xsum g (l++r) := by
        apply width_msb_ext
        · simpa only [xsum_width] using hx
        · rw [xsum_msb_false g ys (fun b _ => elim_msb _ _ hp),
              xsum_msb_false g (l++r) (fun b _ => elim_msb _ _ hp)]
      have hga : g a = 0 := elim_self _ hp
      have hs : xsum g (l++r) = xsum g (l++a::r) := by
        simp [xsum_append,hga]
      have he : elim (f a) (xsum f ys) = elim (f a) (xsum f (l++a::r)) := by
        simpa only [xsum_elim] using hg.trans hs
      rcases elim_fiber _ _ _ he with hsame|hflip
      · have hskip : List.Sublist (l++r) (l++a::r) := (List.Sublist.cons a (List.Sublist.refl r)).append_left l
        exact ⟨ys,hy.trans hskip,by omega,hsame⟩
      · obtain ⟨yl,yr,hyEq,hyl,hyr⟩ := List.sublist_append_iff.mp hy
        refine ⟨yl++a::yr,hyl.append (List.Sublist.cons_cons a hyr),?_,?_⟩
        · rw [hyEq] at hlen
          simp only [List.length_append,List.length_cons] at *
          omega
        · rw [hyEq] at hflip
          simp only [xsum_append,xsum_cons] at hflip ⊢
          calc
            xsum f yl ^^^ (f a ^^^ xsum f yr) = (xsum f yl ^^^ xsum f yr) ^^^ f a := by ac_rfl
            _ = xsum f l ^^^ (f a ^^^ xsum f r) := hflip
    · have h0 : ∀ a ∈ xs, (f a).msb = false := by
        intro a ha
        cases h : (f a).msb
        · rfl
        · exact False.elim (H ⟨a,ha,h⟩)
      obtain ⟨ys,hy,hlen,hx⟩ := ih (fun b => (f b).setWidth n) xs
      refine ⟨ys,hy,by omega,?_⟩
      apply width_msb_ext
      · simpa only [xsum_width] using hx
      · rw [xsum_msb_false f ys (fun a ha => h0 a (hy.subset ha)),xsum_msb_false f xs h0]

#print axioms short_repair
end PQScopeRepair50
