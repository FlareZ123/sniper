import Std.Tactic

namespace SingletonSkeleton62

def UD {A : Type} (C : List A -> Prop) : Prop :=
  forall xs ys : List (List A),
    (forall w, w ∈ xs -> C w) -> (forall w, w ∈ ys -> C w) ->
    xs.flatten = ys.flatten -> xs = ys

theorem filter_central {A : Type} (keep : List A -> Bool)
    (p q : List (List A)) (u : List A)
    (hp : forall w, w ∈ p -> keep w = false)
    (hq : forall w, w ∈ q -> keep w = false)
    (hu : keep u = true) :
    (p ++ [u] ++ q).filter keep = [u] := by
  have emptyFilter (l : List (List A))
      (h : forall w, w ∈ l -> keep w = false) : l.filter keep = [] := by
    induction l with
    | nil => rfl
    | cons x xs ih =>
      have hx := h x (by simp)
      have hxs : forall w, w ∈ xs -> keep w = false := by
        intro w hw
        exact h w (by simp [hw])
      simp [hx, ih hxs]
  simp [List.filter_append, emptyFilter p hp, emptyFilter q hq, hu]

theorem padded_unique {A : Type} (C : List A -> Prop) (hC : UD C)
    (keep : List A -> Bool) (p q r s : List (List A)) (u v : List A)
    (hp : forall w, w ∈ p -> C w /\ keep w = false)
    (hq : forall w, w ∈ q -> C w /\ keep w = false)
    (hr : forall w, w ∈ r -> C w /\ keep w = false)
    (hs : forall w, w ∈ s -> C w /\ keep w = false)
    (hu : C u /\ keep u = true) (hv : C v /\ keep v = true)
    (he : (p ++ [u] ++ q).flatten = (r ++ [v] ++ s).flatten) : u = v := by
  have h := hC (p ++ [u] ++ q) (r ++ [v] ++ s) (by
    intro w hw
    simp only [List.mem_append, List.mem_singleton] at hw
    rcases hw with (h|h)|h
    exact (hp w h).1
    exact h ▸ hu.1
    exact (hq w h).1) (by
    intro w hw
    simp only [List.mem_append, List.mem_singleton] at hw
    rcases hw with (h|h)|h
    exact (hr w h).1
    exact h ▸ hv.1
    exact (hs w h).1) he
  have hf := congrArg (List.filter keep) h
  rw [filter_central keep p q u (fun w hw => (hp w hw).2)
        (fun w hw => (hq w hw).2) hu.2,
      filter_central keep r s v (fun w hw => (hr w hw).2)
        (fun w hw => (hs w hw).2) hv.2] at hf
  simpa using hf

theorem singleton_padding_unique {A : Type} (C : List A -> Prop) (hC : UD C)
    (S : A -> Bool) (hS : forall a, S a = true -> C [a])
    (keep : List A -> Bool) (hkeep : forall a, S a = true -> keep [a] = false)
    (p q r s u v : List A)
    (hp : forall a, a ∈ p -> S a = true)
    (hq : forall a, a ∈ q -> S a = true)
    (hr : forall a, a ∈ r -> S a = true)
    (hs : forall a, a ∈ s -> S a = true)
    (hu : C u /\ keep u = true) (hv : C v /\ keep v = true)
    (he : p ++ u ++ q = r ++ v ++ s) : u = v := by
  have fact (l : List A) (hl : forall a, a ∈ l -> S a = true) :
      forall w, w ∈ l.map (fun a => [a]) -> C w /\ keep w = false := by
    intro w hw
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hw
    exact ⟨hS a (hl a ha), hkeep a (hl a ha)⟩
  have flat (l : List A) : (l.map (fun a => [a])).flatten = l := by
    induction l with
    | nil => rfl
    | cons a xs ih => simp [ih]
  apply padded_unique C hC keep (p.map (fun a => [a])) (q.map (fun a => [a]))
    (r.map (fun a => [a])) (s.map (fun a => [a])) u v
    (fact p hp) (fact q hq) (fact r hr) (fact s hs) hu hv
  simpa [List.flatten_append, flat] using he

theorem cross_gaps (n A B C D k l p q : Nat)
    (hW : A+k+B <= n) (hZ : C+l+D <= n)
    (hbig : n + max p q <= k+l) : D+p <= k /\ A+q <= l := by
  have hp := Nat.le_max_left p q
  have hq := Nat.le_max_right p q
  omega

theorem one_singleton_bound (n p q k l K L : Nat)
    (hU : p+q <= n) (hK : K <= k+1) (hL : L <= l+1)
    (hgap : k+l < n+max p q) :
    n-(p+q)+1+K+L <= 2*(n+1) := by
  have hmax : max p q <= p+q := by
    exact Nat.max_le.mpr (by omega)
  omega

theorem two_singleton_bound (n i j p q K L : Nat)
    (h1 : i+j <= n) (h2 : p+q <= n)
    (hK : K <= j+p) (hL : L <= q+i) :
    n-(i+j)+1 + (n-(p+q)+1) + K+L <= 2*(n+1) := by omega

theorem repeated_singleton_bound (n p q K : Nat)
    (h1 : p+q <= n) (hK : K <= p+q) :
    n-(p+q)+1+K <= n+1 := by omega

#print axioms cross_gaps
#print axioms one_singleton_bound
#print axioms two_singleton_bound
#print axioms repeated_singleton_bound
#print axioms filter_central
#print axioms padded_unique
#print axioms singleton_padding_unique
end SingletonSkeleton62
