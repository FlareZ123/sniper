import Std

set_option maxHeartbeats 0
namespace TileProfile51

/-- Clipping every summand at K cannot create a sum below a threshold <= K. -/
theorem clip_sum_lt_iff (L : List Nat) (k K : Nat) (hk : k <= K) :
    (L.map (fun x => min x K)).sum < k ↔ L.sum < k := by
  induction L generalizing k with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons]
    constructor
    · intro h
      have ha : a < K := by omega
      have hma : min a K = a := Nat.min_eq_left (by omega)
      rw [hma] at h
      have hk' : k-a <= K := by omega
      have htail : (L.map (fun x => min x K)).sum < k-a := by omega
      have hs := (ih (k-a) hk').mp htail
      omega
    · intro h
      have ha : a < K := by omega
      have hma : min a K = a := Nat.min_eq_left (by omega)
      rw [hma]
      have hk' : k-a <= K := by omega
      have htail : L.sum < k-a := by omega
      have hs := (ih (k-a) hk').mpr htail
      omega

/-- The same threshold statement for nonnegative countable sums, expressed
    using all finite-prefix sums. No exchange of limits is required. -/
def below (f : Nat → Nat) (k : Nat) : Prop :=
  ∀ n : Nat, ((List.range n).map f).sum < k

theorem clip_prefix_lt_iff (f : Nat → Nat) (k K : Nat) (hk : k <= K) :
    below (fun i => min (f i) K) k ↔ below f k := by
  unfold below
  constructor <;> intro h n
  · have hh := h n
    have he : (List.range n).map (fun i => min (f i) K) =
        ((List.range n).map f).map (fun x => min x K) := by simp [List.map_map, Function.comp_def]
    rw [he] at hh
    exact (clip_sum_lt_iff _ _ _ hk).mp hh
  · have hh := h n
    have he : (List.range n).map (fun i => min (f i) K) =
        ((List.range n).map f).map (fun x => min x K) := by simp [List.map_map, Function.comp_def]
    rw [he]
    exact (clip_sum_lt_iff _ _ _ hk).mpr hh

/-- A local deficit can also be clipped at K if some exterior cut costs < K. -/
theorem clip_deficit_iff {α : Type} (cost : α → Nat) (d K : Nat)
    (hsmall : ∃ a : α, cost a < K) :
    (∃ a : α, cost a < min d K) ↔ ∃ a : α, cost a < d := by
  constructor
  · intro ⟨a,ha⟩
    exact ⟨a, by omega⟩
  · intro ⟨a,ha⟩
    by_cases h : d <= K
    · exact ⟨a, by omega⟩
    · obtain ⟨b,hb⟩ := hsmall
      exact ⟨b, by omega⟩

/-- Combine clipping of internal contributions and the local deficit.
    Exterior costs are represented by arbitrary finite lists. -/
theorem clip_profile_iff {α : Type} (costs : α → List Nat) (d K : Nat)
    (hsmall : ∃ a : α, (costs a).sum < K) :
    (∃ a : α, ((costs a).map (fun x => min x K)).sum < min d K) ↔
      ∃ a : α, (costs a).sum < d := by
  rw [← clip_deficit_iff (fun a => (costs a).sum) d K hsmall]
  constructor <;> intro ⟨a,ha⟩
  · exact ⟨a, (clip_sum_lt_iff _ _ _ (by omega)).mp ha⟩
  · exact ⟨a, (clip_sum_lt_iff _ _ _ (by omega)).mpr ha⟩

/-- Countable version, with the same finite-prefix definition of finite total. -/
theorem clip_countable_profile_iff {α : Type} (costs : α → Nat → Nat) (d K : Nat)
    (hsmall : ∃ a : α, below (costs a) K) :
    (∃ a : α, below (fun i => min (costs a i) K) (min d K)) ↔
      ∃ a : α, below (costs a) d := by
  constructor
  · intro ⟨a,ha⟩
    have hb := (clip_prefix_lt_iff (costs a) (min d K) K (by omega)).mp ha
    exact ⟨a, fun n => by have h := hb n; omega⟩
  · intro ⟨a,ha⟩
    by_cases h : d <= K
    · have hmin : min d K = d := Nat.min_eq_left h
      rw [hmin]
      exact ⟨a,(clip_prefix_lt_iff _ _ _ h).mpr ha⟩
    · obtain ⟨b,hb⟩ := hsmall
      have hmin : min d K = K := Nat.min_eq_right (by omega)
      rw [hmin]
      exact ⟨b,(clip_prefix_lt_iff _ _ _ (by omega)).mpr hb⟩

#print axioms clip_sum_lt_iff
#print axioms clip_prefix_lt_iff
#print axioms clip_deficit_iff
#print axioms clip_profile_iff
#print axioms clip_countable_profile_iff
end TileProfile51
