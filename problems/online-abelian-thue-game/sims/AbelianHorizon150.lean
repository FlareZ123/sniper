import Std

namespace AbelianHorizon150
abbrev Word (q : Nat) := List (Fin q)

def Square (w : Word q) : Prop :=
  ∃ l t u r : Word q, t ≠ [] ∧ t.Perm u ∧ w = l ++ t ++ u ++ r

def Lost (q : Nat) : Nat → Word q → Prop
  | 0, w => Square w
  | n+1, w => Square w ∨ ∃ l r : Word q, w = l ++ r ∧ ∀ a : Fin q, Lost q n (l ++ [a] ++ r)

def bad (w : Word q) : Bool :=
  (List.range w.length).any fun i => (List.range w.length).any fun j =>
    let k := j+1
    decide (i+2*k <= w.length) && decide (((w.drop i).take k).Perm ((w.drop (i+k)).take k))

theorem square_bad {w : Word q} (h : Square w) : bad w = true := by
  obtain ⟨l,t,u,r,hn,hp,rfl⟩ := h
  have ht : 0 < t.length := by cases t <;> simp_all
  have hu := hp.length_eq
  have hl : l.length < (l++t++u++r).length := by simp; omega
  have hk : t.length-1 < (l++t++u++r).length := by simp; omega
  have hb : l.length+2*t.length <= (l++t++u++r).length := by simp; omega
  simp only [bad, List.any_eq_true, List.mem_range]
  refine ⟨l.length,hl,t.length-1,hk,?_⟩
  have he : t.length-1+1=t.length := by omega
  rw [he]
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · exact hb
  · have h1 : ((l++t++u++r).drop l.length).take t.length = t := by
      rw [show l++t++u++r = l++(t++(u++r)) by simp [List.append_assoc]]
      simp
    have h2 : ((l++t++u++r).drop (l.length+t.length)).take t.length = u := by
      rw [show l.length+t.length=(l++t).length by simp]
      rw [show l++t++u++r=(l++t)++(u++r) by simp [List.append_assoc]]
      rw [hu]
      simp
    rw [h1,h2]
    exact hp

theorem safe_of_bad_false {w : Word q} (h : bad w = false) : ¬Square w := by
  intro hs
  rw [square_bad hs] at h
  contradiction

theorem square_lost {q : Nat} (n : Nat) (l t u r : Word q) (hne : t ≠ []) (hperm : t.Perm u) :
    Lost q n (l ++ t ++ u ++ r) := by
  cases n with
  | zero => exact ⟨l,t,u,r,hne,hperm,rfl⟩
  | succ n => exact Or.inl ⟨l,t,u,r,hne,hperm,rfl⟩

theorem lost_succ {q n : Nat} {w : Word q} (h : Lost q n w) : Lost q (n+1) w := by
  induction n generalizing w with
  | zero => exact Or.inl h
  | succ n ih =>
    rcases h with hs | ⟨l,r,he,hb⟩
    · exact Or.inl hs
    · exact Or.inr ⟨l,r,he,fun a => ih (hb a)⟩

theorem lost_le {q n m : Nat} {w : Word q} (hle : n ≤ m) (h : Lost q n w) : Lost q m w := by
  induction m with
  | zero =>
    have he : n = 0 := by omega
    subst n
    exact h
  | succ m ih =>
    by_cases hn : n ≤ m
    · exact lost_succ (ih hn)
    · have he : n = m+1 := by omega
      subst n
      exact h

theorem square_map {q : Nat} (f : Fin q → Fin q) {w : Word q} (h : Square w) : Square (w.map f) := by
  obtain ⟨l,t,u,r,hne,hperm,rfl⟩ := h
  refine ⟨l.map f,t.map f,u.map f,r.map f,?_,hperm.map f,?_⟩
  · intro hm
    apply hne
    cases t with
    | nil => rfl
    | cons x xs => simp at hm
  · simp [List.map_append]

theorem lost_map {q n : Nat} {w : Word q} (f : Fin q → Fin q)
    (hs : ∀ a : Fin q, ∃ b : Fin q, f b = a) (h : Lost q n w) : Lost q n (w.map f) := by
  induction n generalizing w with
  | zero => exact square_map f h
  | succ n ih =>
    rcases h with hsq | ⟨l,r,rfl,hb⟩
    · exact Or.inl (square_map f hsq)
    · right
      refine ⟨l.map f,r.map f,by simp,?_⟩
      intro a
      obtain ⟨b,hb'⟩ := hs a
      simpa [List.map_append,hb'] using ih (hb b)

theorem square_reverse {q : Nat} {w : Word q} (h : Square w) : Square w.reverse := by
  obtain ⟨l,t,u,r,hne,hperm,rfl⟩ := h
  refine ⟨r.reverse,u.reverse,t.reverse,l.reverse,?_,?_,?_⟩
  · intro hu
    have he : u = [] := by simpa using congrArg List.reverse hu
    exact hne ((he ▸ hperm).eq_nil)
  · exact (List.reverse_perm u).trans (hperm.symm.trans (List.reverse_perm t).symm)
  · simp [List.reverse_append,List.append_assoc]

theorem lost_reverse {q n : Nat} {w : Word q} (h : Lost q n w) : Lost q n w.reverse := by
  induction n generalizing w with
  | zero => exact square_reverse h
  | succ n ih =>
    rcases h with hsq | ⟨l,r,rfl,hb⟩
    · exact Or.inl (square_reverse hsq)
    · right
      refine ⟨r.reverse,l.reverse,by simp [List.reverse_append],?_⟩
      intro a
      simpa [List.reverse_append,List.append_assoc] using ih (hb a)

theorem step {q n : Nat} (l r : Word q) (h : ∀ a : Fin q, Lost q n (l ++ [a] ++ r)) :
    Lost q (n+1) (l ++ r) := Or.inr ⟨l,r,rfl,h⟩

-- The dual finite-horizon certificate: for every split choose a safe continuation.
theorem not_lost_step {q n : Nat} {w : Word q} (hs : ¬Square w)
    (h : ∀ i : Fin (w.length+1), ∃ a : Fin q, ¬Lost q n (w.take i.val ++ [a] ++ w.drop i.val)) :
    ¬Lost q (n+1) w := by
  intro hl
  rcases hl with hsq | ⟨l,r,he,hb⟩
  · exact hs hsq
  · have hlt : l.length < w.length+1 := by rw [he]; simp; omega
    obtain ⟨a,ha⟩ := h ⟨l.length,hlt⟩
    apply ha
    change Lost q n (w.take l.length ++ [a] ++ w.drop l.length)
    rw [he]
    simpa using hb a

theorem not_lost_map {q n : Nat} {w : Word q} (f g : Fin q → Fin q)
    (hi : ∀ a, g (f a) = a) (h : ¬Lost q n w) : ¬Lost q n (w.map f) := by
  intro hl
  have hs : ∀ a : Fin q, ∃ b : Fin q, g b = a := fun a => ⟨f a,hi a⟩
  have hh := lost_map g hs hl
  apply h
  simpa [List.map_map, Function.comp_def, hi] using hh

theorem not_lost_reverse {q n : Nat} {w : Word q} (h : ¬Lost q n w) : ¬Lost q n w.reverse := by
  intro hl
  exact h (by simpa using lost_reverse hl)

-- Inserting a globally unused color cannot create an abelian square.
theorem fresh_safe {q : Nat} (l r : Word q) (x : Fin q)
    (hf : x ∉ l ++ r) (hs : ¬Square (l ++ r)) : ¬Square (l ++ [x] ++ r) := by
  intro hsq
  obtain ⟨a,u,v,b,hn,hp,he⟩ := hsq
  have hcount : (l++[x]++r).count x = 1 := by
    have h := List.count_eq_zero.mpr hf
    simp [List.count_append] at h ⊢
    omega
  rw [he] at hcount
  simp only [List.count_append] at hcount
  have huc : u.count x = 0 := by have h := hp.count_eq x; omega
  have hvc : v.count x = 0 := by have h := hp.count_eq x; omega
  let f := fun y : Fin q => y != x
  have hu : u.filter f = u := List.filter_eq_self.mpr (by
    intro y hy
    have hx := List.count_eq_zero.mp huc
    simp [f]
    intro h; subst y; exact hx hy)
  have hv : v.filter f = v := List.filter_eq_self.mpr (by
    intro y hy
    have hx := List.count_eq_zero.mp hvc
    simp [f]
    intro h; subst y; exact hx hy)
  have hl : l.filter f = l := List.filter_eq_self.mpr (by
    intro y hy
    simp [f]
    intro h; subst y; exact hf (List.mem_append.mpr (Or.inl hy)))
  have hr : r.filter f = r := List.filter_eq_self.mpr (by
    intro y hy
    simp [f]
    intro h; subst y; exact hf (List.mem_append.mpr (Or.inr hy)))
  have he' := congrArg (List.filter f) he
  simp only [List.filter_append, hu,hv,hl,hr] at he'
  have hx : ([x] : Word q).filter f = [] := by simp [f]
  rw [hx] at he'
  simp only [List.append_nil] at he'
  exact hs ⟨a.filter f,u,v,b.filter f,hn,hp,he'⟩

-- A reserve of n distinct fresh symbols certifies survival for n moves.
theorem not_lost_fresh {q n : Nat} {w : Word q} (hs : ¬Square w) (xs : Word q)
    (hlen : n ≤ xs.length) (hnd : xs.Nodup) (hdisj : ∀ x ∈ xs, x ∉ w) : ¬Lost q n w := by
  induction n generalizing w xs with
  | zero => exact hs
  | succ n ih =>
    cases xs with
    | nil => simp at hlen
    | cons x xs =>
      apply not_lost_step hs
      intro i
      refine ⟨x,?_⟩
      have hf : x ∉ w := hdisj x (by simp)
      have hw : w.take i.val ++ w.drop i.val = w := List.take_append_drop _ _
      have hs' : ¬Square (w.take i.val ++ [x] ++ w.drop i.val) :=
        fresh_safe _ _ x (by rw [hw]; exact hf) (by rw [hw]; exact hs)
      apply ih hs' xs
      · simp at hlen; omega
      · exact (List.nodup_cons.mp hnd).2
      · intro y hy hmem
        have hyw := hdisj y (by simp [hy])
        have hyx : y ≠ x := by
          intro he; subst y; exact (List.nodup_cons.mp hnd).1 hy
        simp only [List.mem_append, List.mem_singleton] at hmem
        rcases hmem with (ht | he) | hd
        · exact hyw (List.mem_of_mem_take ht)
        · exact hyx he
        · exact hyw (List.mem_of_mem_drop hd)

#print axioms fresh_safe
#print axioms not_lost_fresh
#print axioms safe_of_bad_false
#print axioms not_lost_step
#print axioms not_lost_map
#print axioms not_lost_reverse
end AbelianHorizon150
