import Std

namespace ThreePathColor

def pred (k i : Nat) : Nat := if i = 0 then k-1 else i-1

theorem boundary (k : Nat) (S : Nat → Prop)
    (hne : ∃ i, i < k ∧ S i) (hproper : ∃ i, i < k ∧ ¬ S i) :
    ∃ i, i < k ∧ ¬ S i ∧ S (pred k i) := by
  classical
  apply Classical.byContradiction
  intro hn
  have step (i : Nat) (hi : i < k) : S (pred k i) → S i := by
    intro hs
    apply Classical.byContradiction
    intro hm
    exact hn ⟨i, hi, hm, hs⟩
  obtain ⟨a, ha, hSa⟩ := hne
  have up (d : Nat) : a+d < k → S (a+d) := by
    induction d with
    | zero => intro _; simpa using hSa
    | succ d ih =>
      intro hd
      apply step _ hd
      have he : pred k (a + (d+1)) = a+d := by simp [pred]
      rw [he]
      apply ih
      omega
  have last : S (k-1) := by
    have he : a+(k-1-a)=k-1 := by omega
    have hh := up (k-1-a) (by omega)
    simpa [he] using hh
  have first : S 0 := by
    apply step 0 (by omega)
    simpa [pred] using last
  have all (i : Nat) : i<k → S i := by
    induction i with
    | zero => exact fun _ => first
    | succ i ih =>
      intro hi
      apply step _ hi
      simp [pred]
      exact ih (by omega)
  obtain ⟨b,hb,hnb⟩ := hproper
  exact hnb (all b hb)

def Proper {V : Type} (E : V → V → Prop) (k : Nat) (c : V → Nat) : Prop :=
  (∀ v, c v < k) ∧ (∀ x y, E x y → c x ≠ c y)

def Unique {V : Type} (E : V → V → Prop) (k : Nat) (c : V → Nat) : Prop :=
  ∀ f : V → Nat, Proper E k f → ∀ x y, (f x = f y ↔ c x = c y)

theorem sees {V : Type} {E : V → V → Prop} {k : Nat} {c : V → Nat}
    (sym : ∀ x y, E x y → E y x) (pc : Proper E k c) (uc : Unique E k c)
    (onto : ∀ i, i<k → ∃ v, c v=i) (v : V) (i : Nat) (hi : i<k)
    (hiv : i ≠ c v) : ∃ w, E v w ∧ c w=i := by
  classical
  apply Classical.byContradiction
  intro hn
  have avoid (w : V) (hw : E v w) : c w ≠ i := fun h => hn ⟨w, hw, h⟩
  let f (w : V) := if w=v then i else c w
  have pf : Proper E k f := by
    constructor
    · intro w
      by_cases hw : w=v <;> simp [f,hw,hi,pc.1 w]
    · intro x y he
      by_cases hx : x=v
      · subst x
        have hy : y≠v := by
          intro h; subst y; exact pc.2 v v he rfl
        simp [f,hy]
        exact Ne.symm (avoid y he)
      · by_cases hy : y=v
        · subst y
          simp [f,hx]
          exact avoid x (sym x v he)
        · simp [f,hx,hy]
          exact pc.2 x y he
  obtain ⟨w,hw⟩ := onto i hi
  have hwv : w≠v := fun h => hiv (by simpa [h] using hw.symm)
  have hf : f v=f w := by simp [f,hwv,hw]
  exact hiv (hw.symm.trans ((uc f pf v w).mp hf).symm)

/-- The palette on one class cannot properly color its three-edge-path graph. -/
theorem three_path_obstruction {V : Type} {E : V → V → Prop} {k : Nat}
    {c : V → Nat} (sym : ∀ x y, E x y → E y x)
    (pc : Proper E k c) (uc : Unique E k c)
    (onto : ∀ i, i<k → ∃ v, c v=i) (hk : 3≤k) (t : Nat) (ht : t<k)
    (h : V → Nat) (palette : ∀ a, c a=t → h a<k)
    (paths : ∀ a x y b, c a=t → c b=t → c x≠t → c y≠t →
       E a x → E x y → E y b → h a≠h b) : False := by
  classical
  let N (v : V) (i : Nat) := ∃ a, c a=t ∧ E v a ∧ h a=i
  have nonempty (v : V) (hv : c v≠t) : ∃ i, i<k ∧ N v i := by
    obtain ⟨a,he,ha⟩ := sees sym pc uc onto v t ht (Ne.symm hv)
    exact ⟨h a,palette a ha,a,ha,he,rfl⟩
  have other (v : V) (hv : c v≠t) : ∃ w, E v w ∧ c w≠t := by
    have hi : ∃ i : Nat, i<k ∧ i≠t ∧ i≠c v := by
      by_cases h0 : 0=t ∨ 0=c v
      · by_cases h1 : 1=t ∨ 1=c v
        · exact ⟨2,by omega,by omega,by omega⟩
        · exact ⟨1,by omega,by omega,by omega⟩
      · exact ⟨0,by omega,by omega,by omega⟩
    obtain ⟨i,hik,hit,hiv⟩ := hi
    obtain ⟨w,he,hw⟩ := sees sym pc uc onto v i hik hiv
    exact ⟨w,he,by simpa [hw] using hit⟩
  have disjoint (x y : V) (hx : c x≠t) (hy : c y≠t) (he : E x y)
      (i : Nat) (hnx : N x i) (hny : N y i) : False := by
    obtain ⟨a,ha,hxa,hai⟩ := hnx
    obtain ⟨b,hb,hyb,hbi⟩ := hny
    exact paths a x y b ha hb hx hy (sym x a hxa) he hyb (hai.trans hbi.symm)
  have properN (v : V) (hv : c v≠t) : ∃ i, i<k ∧ ¬ N v i := by
    obtain ⟨w,he,hw⟩ := other v hv
    obtain ⟨i,hi,hn⟩ := nonempty w hw
    exact ⟨i,hi,fun hh => disjoint v w hv hw he i hh hn⟩
  have existsChoice (v : V) (hv : c v≠t) := boundary k (N v) (nonempty v hv) (properN v hv)
  let f (v : V) : Nat := if hv : c v=t then h v else Classical.choose (existsChoice v hv)
  have inside (v : V) (hv : c v=t) : f v=h v := by simp [f,hv]
  have outside (v : V) (hv : c v≠t) : f v<k ∧ ¬ N v (f v) ∧ N v (pred k (f v)) := by
    simpa [f,hv] using Classical.choose_spec (existsChoice v hv)
  have pf : Proper E k f := by
    constructor
    · intro v
      by_cases hv : c v=t
      · rw [inside v hv]; exact palette v hv
      · exact (outside v hv).1
    · intro x y he heq
      by_cases hx : c x=t
      · by_cases hy : c y=t
        · exact pc.2 x y he (hx.trans hy.symm)
        · exact (outside y hy).2.1 ⟨x,hx,sym x y he,(inside x hx).symm.trans heq⟩
      · by_cases hy : c y=t
        · exact (outside x hx).2.1 ⟨y,hy,he,(inside y hy).symm.trans heq.symm⟩
        · apply disjoint x y hx hy he (pred k (f x)) (outside x hx).2.2
          rw [heq]; exact (outside y hy).2.2
  have i : ∃ i : Nat, i<k ∧ i≠t := by
    by_cases h0 : t=0
    · exact ⟨1,by omega,by omega⟩
    · exact ⟨0,by omega,by omega⟩
  obtain ⟨i,hi,hit⟩ := i
  obtain ⟨x,hx⟩ := onto i hi
  have hxt : c x≠t := by simpa [hx] using hit
  obtain ⟨y,he,hyt⟩ := other x hxt
  obtain ⟨a,hea,ha⟩ := sees sym pc uc onto x t ht (Ne.symm hxt)
  obtain ⟨b,heb,hb⟩ := sees sym pc uc onto y t ht (Ne.symm hyt)
  have hfab : f a=f b := (uc f pf a b).mpr (ha.trans hb.symm)
  exact paths a x y b ha hb hxt hyt (sym x a hea) he heb ((inside a ha).symm.trans (hfab.trans (inside b hb)))

#print axioms boundary
#print axioms sees
#print axioms three_path_obstruction

end ThreePathColor
