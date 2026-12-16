import Std
namespace ForbiddenBlock100

-- All blocks have exactly s letters; the short final tail has its own
-- fixed residue length.  Literal prefix inclusion reflects to block prefix.
theorem flatten_length (s : Nat) (xs : List (List Bool))
    (hx : ∀ x ∈ xs, x.length = s) : xs.flatten.length = xs.length*s := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.flatten_cons, List.length_append, List.length_cons]
    rw [hx x (by simp), ih (fun y hy => hx y (by simp [hy])), Nat.add_mul]
    omega

theorem block_prefix (s : Nat) (hs : 0 < s) (xs ys : List (List Bool))
    (tx ty w : List Bool)
    (hx : ∀ x ∈ xs, x.length = s)
    (hy : ∀ y ∈ ys, y.length = s)
    (ht : tx.length = ty.length)
    (he : xs.flatten ++ tx ++ w = ys.flatten ++ ty) : ∃ zs, xs ++ zs = ys := by
  induction xs generalizing ys with
  | nil => exact ⟨ys, rfl⟩
  | cons x xs ih =>
    cases ys with
    | nil =>
      have hn := congrArg List.length he
      simp only [List.length_append, flatten_length s (x::xs) hx, List.flatten_nil,
        List.length_nil, List.length_cons] at hn
      rw [Nat.add_mul] at hn
      omega
    | cons y ys =>
      have hx' := hx x (by simp)
      have hy' := hy y (by simp)
      have he' : x ++ (xs.flatten ++ tx ++ w) = y ++ (ys.flatten ++ ty) := by
        simpa only [List.flatten_cons, List.append_assoc] using he
      obtain ⟨hxy, hrest⟩ := List.append_inj he' (hx'.trans hy'.symm)
      subst y
      obtain ⟨zs, hz⟩ := ih ys (fun z hz => hx z (by simp [hz]))
        (fun z hz => hy z (by simp [hz])) hrest
      exact ⟨zs, by simp [hz]⟩

def firstHit (v : List Bool) : List (List Bool) → Nat
  | [] => 0
  | x :: xs => if x = v then 0 else firstHit v xs + 1

theorem firstHit_append (v : List Bool) (xs ys : List (List Bool))
    (h : firstHit v xs < xs.length) : firstHit v (xs ++ ys) = firstHit v xs := by
  induction xs with
  | nil => simp [firstHit] at h
  | cons x xs ih =>
    by_cases hxy : x = v
    · simp [firstHit, hxy]
    · simp [firstHit, hxy] at h ⊢
      exact ih h

def Stopped (v : List Bool) (m : Nat) (xs : List (List Bool)) : Prop :=
  xs.length = firstHit v xs + (m+1)

theorem stopped_blocks_prefix_free (v : List Bool) (m : Nat)
    (xs ys zs : List (List Bool)) (hx : Stopped v m xs) (hy : Stopped v m ys)
    (he : xs ++ zs = ys) : xs = ys := by
  have hit : firstHit v xs < xs.length := by unfold Stopped at hx; omega
  have hs := firstHit_append v xs zs hit
  rw [← he] at hy
  unfold Stopped at hx hy
  rw [hs, List.length_append] at hy
  have hz : zs.length = 0 := by omega
  have hn := List.length_eq_zero_iff.mp hz
  simpa [hn] using he

-- For each fixed residue-length class the literal stopping words are
-- prefix-free.  The separate fixed-length residue tags used in the proof
-- make different residue classes mutually incomparable.
theorem stopped_literal_prefix_free (v : List Bool) (s m : Nat) (hs : 0<s)
    (xs ys : List (List Bool)) (tx ty w : List Bool)
    (hx : ∀ x ∈ xs, x.length = s) (hy : ∀ y ∈ ys, y.length = s)
    (ht : tx.length = ty.length) (hxstop : Stopped v m xs) (hystop : Stopped v m ys)
    (he : xs.flatten ++ tx ++ w = ys.flatten ++ ty) :
    xs.flatten ++ tx = ys.flatten ++ ty := by
  obtain ⟨zs, hz⟩ := block_prefix s hs xs ys tx ty w hx hy ht he
  have hxy := stopped_blocks_prefix_free v m xs ys zs hxstop hystop hz
  rw [← hxy] at he ⊢
  have hn : (xs.flatten ++ tx).length = (xs.flatten ++ ty).length := by simp [ht]
  exact List.append_inj_left (t₁ := w) (t₂ := []) (by simpa using he) hn

-- Integer versions of the mass split: a source coin lowered by d ranks
-- has exactly 2^d equal-weight replacements.
theorem split_mass (a d : Nat) (h : d≤a) : 2^d * 2^(a-d) = 2^a := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem marker_count (N d : Nat) (h : d<N) :
    2^(N-d) + (2^(d+1)-2)*2^(N-d-1) = 2^N := by
  have h1 : N-d = (N-d-1)+1 := by omega
  have h2 : N = (N-d-1)+(d+1) := by omega
  have hd : 2 ≤ 2^(d+1) := by
    rw [Nat.pow_succ]
    have hp : 0 < 2^d := Nat.pow_pos (by decide : 0<2)
    omega
  have e : 2^(N-d) = 2*2^(N-d-1) := by
    calc
      2^(N-d) = 2^((N-d-1)+1) := congrArg (fun x : Nat => 2^x) h1
      _ = 2*2^(N-d-1) := by rw [Nat.pow_succ, Nat.mul_comm]
  rw [e, ← Nat.add_mul]
  have he : 2+(2^(d+1)-2) = 2^(d+1) := by omega
  rw [he, ← Nat.pow_add]
  congr 1
  omega

#print axioms flatten_length
#print axioms block_prefix
#print axioms firstHit_append
#print axioms stopped_blocks_prefix_free
#print axioms stopped_literal_prefix_free
#print axioms split_mass
#print axioms marker_count

end ForbiddenBlock100
