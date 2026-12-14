import Std
namespace CommonPad76
variable {A : Type}

def pre (u v : List A) : Prop := ∃ z, u ++ z = v

theorem pre_cancel (p u v : List A) : pre (p ++ u) (p ++ v) ↔ pre u v := by
  constructor
  · rintro ⟨z,h⟩
    exact ⟨z, List.append_cancel_left (as:=p) (by simpa [List.append_assoc] using h)⟩
  · rintro ⟨z,h⟩
    exact ⟨z, by simp [List.append_assoc,h]⟩

def enc (rare : A → Bool) (p : List A) : List A → List A
  | [] => []
  | x :: xs => (x :: (if rare x then p else [])) ++ enc rare p xs

theorem enc_append (rare : A → Bool) (p u v : List A) :
    enc rare p (u ++ v) = enc rare p u ++ enc rare p v := by
  induction u with
  | nil => simp [enc]
  | cons x xs ih => simp [enc,ih,List.append_assoc]

theorem enc_reflect (rare : A → Bool) (p u v : List A) :
    pre (enc rare p u) (enc rare p v) → pre u v := by
  induction u generalizing v with
  | nil => intro _; exact ⟨v,rfl⟩
  | cons x xs ih =>
    cases v with
    | nil => rintro ⟨z,h⟩; simp [enc] at h
    | cons y ys =>
      rintro ⟨z,h⟩
      have xy : x = y := by simpa [enc,List.append_assoc] using congrArg List.head? h
      subst y
      have he : pre (enc rare p xs) (enc rare p ys) := by
        apply (pre_cancel (x :: if rare x then p else []) _ _).mp
        exact ⟨z,by simpa [enc] using h⟩
      obtain ⟨q,hq⟩ := ih ys he
      exact ⟨q,by simp [hq]⟩

theorem enc_prefix (rare : A → Bool) (p u v : List A) :
    pre (enc rare p u) (enc rare p v) ↔ pre u v := by
  constructor
  · exact enc_reflect rare p u v
  · rintro ⟨z,rfl⟩
    exact ⟨enc rare p z, (enc_append rare p u z).symm⟩

theorem perm_rotate (R z L : List A) :
    (R ++ z ++ L).Perm (R ++ L.reverse ++ z) := by
  have h : (z ++ L).Perm (L ++ z) := List.perm_append_comm
  have h2 : (L ++ z).Perm (L.reverse ++ z) := (List.reverse_perm L).symm.append_right z
  simpa [List.append_assoc] using (h.trans h2).append_left R

#print axioms pre_cancel
#print axioms enc_prefix
#print axioms perm_rotate
end CommonPad76
