import SandwichCycle10

namespace SandwichCycle10

-- Two distinct witnesses in a strict interval suffice without a nodup hypothesis.
theorem cnt_two {P : List Nat} {l r x y : Nat}
    (hx : x ∈ P) (hy : y ∈ P) (hne : x ≠ y)
    (hxl : l < x) (hxr : x < r) (hyl : l < y) (hyr : y < r) :
    2 ≤ cnt l r P := by
  have hxf : x ∈ P.filter (inside l r) := List.mem_filter.mpr ⟨hx, by simp [inside,hxl,hxr]⟩
  have hyf : y ∈ P.filter (inside l r) := List.mem_filter.mpr ⟨hy, by simp [inside,hyl,hyr]⟩
  unfold cnt
  rw [List.countP_eq_length_filter]
  generalize he : P.filter (inside l r) = Q at hxf hyf ⊢
  cases Q with
  | nil => simp at hxf
  | cons z zs =>
    cases zs with
    | nil => simp at hxf hyf; exact False.elim (hne (hxf.trans hyf.symm))
    | cons w ws => simp

theorem next_inj {n i j : Nat} (hi : i < n) (hj : j < n)
    (h : next n i = next n j) : i = j := by
  unfold next at h; split at h <;> split at h <;> omega

-- Every proper nonempty subset of cycle indices has an exiting edge.
theorem cut_exit {n : Nat} (hn : 0 < n) (S : Nat → Prop)
    (hin : ∃ i, i < n ∧ S i) (hout : ∃ j, j < n ∧ ¬ S j) :
    ∃ i, i < n ∧ S i ∧ ¬ S (next n i) := by
  apply Classical.byContradiction
  intro hno
  have step : ∀ i, i < n → S i → S (next n i) := by
    intro i hi hs
    apply Classical.byContradiction
    intro h; exact hno ⟨i,hi,hs,h⟩
  obtain ⟨a,ha,hs⟩ := hin
  have tail : ∀ k, a+k < n → S (a+k) := by
    intro k
    induction k with
    | zero => intro _; simpa using hs
    | succ k ih =>
      intro hk
      have H := step (a+k) (by omega) (ih (by omega))
      have hnxt : next n (a+k) = a+(k+1) := by unfold next; split <;> omega
      rw [hnxt] at H; simpa [Nat.succ_eq_add_one] using H
  have hlast : S (n-1) := by
    have H := tail (n-1-a) (by omega)
    rwa [show a+(n-1-a)=n-1 by omega] at H
  have hzero : S 0 := by
    have H := step (n-1) (by omega) hlast
    have h : next n (n-1)=0 := by unfold next; split <;> omega
    simpa [h] using H
  have all : ∀ k, k < n → S k := by
    intro k
    induction k with
    | zero => exact fun _ => hzero
    | succ k ih =>
      intro hk
      have H := step k (by omega) (ih (by omega))
      have h : next n k = k+1 := by unfold next; split <;> omega
      simpa [h, Nat.succ_eq_add_one] using H
  obtain ⟨b,hb,hbnot⟩ := hout
  exact hbnot (all b hb)

theorem two_other_indices {n a m : Nat} (hn : 4 ≤ n) :
    ∃ x y, x < n ∧ y < n ∧ x ≠ y ∧ x ≠ a ∧ x ≠ m ∧ y ≠ a ∧ y ≠ m := by
  have h : (0≠a ∧ 0≠m ∧ 1≠a ∧ 1≠m) ∨
           (0≠a ∧ 0≠m ∧ 2≠a ∧ 2≠m) ∨
           (0≠a ∧ 0≠m ∧ 3≠a ∧ 3≠m) ∨
           (1≠a ∧ 1≠m ∧ 2≠a ∧ 2≠m) ∨
           (1≠a ∧ 1≠m ∧ 3≠a ∧ 3≠m) ∨
           (2≠a ∧ 2≠m ∧ 3≠a ∧ 3≠m) := by omega
  rcases h with h|h|h|h|h|h
  · exact ⟨0,1,by omega,by omega,by omega,h.1,h.2.1,h.2.2.1,h.2.2.2⟩
  · exact ⟨0,2,by omega,by omega,by omega,h.1,h.2.1,h.2.2.1,h.2.2.2⟩
  · exact ⟨0,3,by omega,by omega,by omega,h.1,h.2.1,h.2.2.1,h.2.2.2⟩
  · exact ⟨1,2,by omega,by omega,by omega,h.1,h.2.1,h.2.2.1,h.2.2.2⟩
  · exact ⟨1,3,by omega,by omega,by omega,h.1,h.2.1,h.2.2.1,h.2.2.2⟩
  · exact ⟨2,3,by omega,by omega,by omega,h.1,h.2.1,h.2.2.1,h.2.2.2⟩

-- Literal 12211 uses the first and penultimate occurrences, with one tail.
-- This theorem excludes all chordless cycles of length >= 4, not merely
-- finite computational examples. The occurrence lists contain both endpoints.
theorem one_left_two_middle_two_right {α : Type}
    (L U : α → Nat) (P : α → List Nat)
    (hL : ∀ x y, L x = L y → x = y) (hU : ∀ x y, U x = U y → x = y)
    (hlu : ∀ x, L x < U x)
    (hLm : ∀ x, L x ∈ P x) (hUm : ∀ x, U x ∈ P x)
    (hfirst : ∀ x p, p ∈ P x → L x ≤ p)
    (htail : ∀ x, (P x).countP (fun p => decide (U x < p)) ≤ 1)
    (hanti : ∀ x y, edge L U P (fun _ => 2) x y → ¬ edge L U P (fun _ => 2) y x)
    (hcycle : ∃ n, HasCycle (edge L U P (fun _ => 2)) n) :
    ∃ x y z, edge L U P (fun _ => 2) x y ∧ edge L U P (fun _ => 2) y z ∧
      edge L U P (fun _ => 2) z x := by
  obtain ⟨n,v,hn,hv,he,hchord⟩ := shortest_chordless
    (fun x h => h.1 rfl) hanti hcycle
  have distinct : ∀ i j, i < n → j < n → i ≠ j → v i ≠ v j := by
    intro i j hi hj hne h; exact hne (hv i j hi hj h)
  have Ldistinct : ∀ i j, i < n → j < n → i ≠ j → L (v i) ≠ L (v j) := by
    intro i j hi hj hij h; exact distinct i j hi hj hij (hL _ _ h)
  have pred_unique : ∀ i j k, i < n → j < n → k < n →
      edge L U P (fun _ => 2) (v i) (v k) → edge L U P (fun _ => 2) (v j) (v k) → i=j := by
    intro i j k hi hj hk hik hjk
    exact next_inj hi hj ((hchord i k hi hk hik).symm.trans (hchord j k hj hk hjk))
  have proper : ∀ i j, i < n → j < n → L (v i) < L (v j) → U (v i) < U (v j) := by
    intro i j hi hj hl
    apply Classical.byContradiction
    intro hu
    have hu_ne : U (v i) ≠ U (v j) := by
      intro h; have h' := hU _ _ h; rw [h'] at hl; omega
    have hur : U (v j) < U (v i) := by omega
    have hne : v i ≠ v j := by intro h; rw [h] at hl; omega
    have H : edge L U P (fun _ => 2) (v i) (v j) :=
      ⟨hne, cnt_two (hLm _) (hUm _) (by have H := hlu (v j); omega) hl
        (by have H := hlu (v j); omega) (by have H := hlu (v j); omega) hur⟩
    have hsucc := hchord i j hi hj H
    let k := next n j
    have hk : k < n := next_lt hj
    have hki : k ≠ i := by dsimp [k]; rw [hsucc]; exact next_next_ne hn hi
    have hkj : k ≠ j := next_ne (by omega) hj
    have H' := edge_inherit (Nat.le_of_lt hl) (Nat.le_of_lt hur)
      (distinct i k hi hk (Ne.symm hki)) (he j hj)
    have hsucc' := hchord i k hi hk H'
    exact hkj (hsucc'.trans hsucc.symm)
  have proper_le : ∀ i j, i < n → j < n → L (v i) ≤ L (v j) → U (v i) ≤ U (v j) := by
    intro i j hi hj h
    by_cases heq : i=j
    · simp [heq]
    · exact Nat.le_of_lt (proper i j hi hj (by have H := Ldistinct i j hi hj heq; omega))
  -- Any ascending cut yields its largest lower vertex pointing at its
  -- smallest upper vertex. We only need the following two consequences.
  obtain ⟨a,ha,hmin⟩ := min_index (fun i => L (v i)) n (by omega)
  obtain ⟨m,hm,hmax⟩ := max_index (fun i => L (v i)) n (by omega)
  let p := prev n a
  have hp : p<n := prev_lt ha
  have hpa : p≠a := prev_ne (by omega) ha
  have hpae : edge L U P (fun _ => 2) (v p) (v a) := by
    have H := he p hp
    dsimp [p] at H
    simpa [next_prev ha] using H
  have pmax : ∀ j, j<n → L (v j) ≤ L (v p) := by
    intro j hj
    apply Classical.byContradiction
    intro h
    let S := fun i => L (v i) ≤ L (v p)
    obtain ⟨i,hi,hSi,hnS⟩ := cut_exit (by omega : 0<n) S
      ⟨p,hp,by simp [S]⟩ ⟨j,hj,h⟩
    let t := next n i
    have ht : t<n := next_lt hi
    have hlt : L (v p) < L (v t) := by dsimp [S,t] at hnS ⊢; omega
    have H : edge L U P (fun _ => 2) (v p) (v t) :=
      edge_skip_right hlt (proper_le i p hi hp hSi) (fun u hu => hfirst _ _ hu)
        (by intro h; rw [h] at hlt; omega) (he i hi)
    have h1 := hchord p t hp ht H
    have h2 := hchord p a hp ha hpae
    have ht_eq : t=a := h1.trans h2.symm
    have Hmin := hmin p hp
    rw [ht_eq] at hlt
    omega
  have hpm : p=m := by
    have h1 := pmax m hm
    have h2 := hmax p hp
    exact hv p m hp hm (hL _ _ (by omega))
  have overlap : L (v m) < U (v a) := by
    apply Classical.byContradiction
    intro h
    have hcount : cnt (L (v p)) (U (v p)) (P (v a)) ≤
        (P (v a)).countP (fun u => decide (U (v a)<u)) := by
      apply count_mono
      intro u hu hin
      simp [inside] at hin ⊢
      rw [hpm] at hin
      omega
    have ht := htail (v a)
    have he2 : 2 ≤ cnt (L (v p)) (U (v p)) (P (v a)) := hpae.2
    omega
  have overlap_all : ∀ i j, i<n → j<n → L (v i) < U (v j) := by
    intro i j hi hj
    have hl := hmax i hi
    have hu := proper_le a j ha hj (hmin j hj)
    omega
  have nsmall : n=3 := by
    apply Classical.byContradiction
    intro hnot
    have h4 : 4≤n := by omega
    obtain ⟨x,y,hx,hy,hxy,hxa,hxm,hya,hym⟩ := two_other_indices (a:=a) (m:=m) h4
    have hxs : L (v a)<L (v x) := by have H := hmin x hx; have H' := Ldistinct x a hx ha hxa; omega
    have hys : L (v a)<L (v y) := by have H := hmin y hy; have H' := Ldistinct y a hy ha hya; omega
    have hxe : L (v x)<L (v m) := by have H := hmax x hx; have H' := Ldistinct x m hx hm hxm; omega
    have hye : L (v y)<L (v m) := by have H := hmax y hy; have H' := Ldistinct y m hy hm hym; omega
    have hxyn := Ldistinct x y hx hy hxy
    obtain ⟨s,j,hs,hj,has,hsj,hjm⟩ : ∃ s j, s<n ∧ j<n ∧
        L (v a)<L (v s) ∧ L (v s)<L (v j) ∧ L (v j)<L (v m) := by
      rcases Nat.lt_or_gt_of_ne hxyn with h|h
      · exact ⟨x,y,hx,hy,hxs,h,hye⟩
      · exact ⟨y,x,hy,hx,hys,h,hxe⟩
    let S := fun i => L (v i) < L (v j)
    obtain ⟨i,hi,hSi,hnS⟩ := cut_exit (by omega : 0<n) S
      ⟨s,hs,hsj⟩ ⟨j,hj,by simp [S]⟩
    let t := next n i
    have ht : t<n := next_lt hi
    have hjt : L (v j) ≤ L (v t) := by dsimp [S,t] at hnS ⊢; omega
    have hteq : t=j := by
      apply Classical.byContradiction
      intro hneq
      have Hne := Ldistinct t j ht hj hneq
      have Hlt : L (v j)<L (v t) := by omega
      have H : edge L U P (fun _ => 2) (v j) (v t) :=
        edge_skip_right Hlt (proper_le i j hi hj (Nat.le_of_lt hSi))
          (fun u hu => hfirst _ _ hu) (distinct j t hj ht (Ne.symm hneq)) (he i hi)
      have hij := pred_unique i j t hi hj ht (he i hi) H
      rw [hij] at hSi
      exact Nat.lt_irrefl _ hSi
    have hij : edge L U P (fun _ => 2) (v i) (v j) := by
      have H := he i hi
      change edge L U P (fun _ => 2) (v i) (v t) at H
      rwa [hteq] at H
    have hsi : L (v s) ≤ L (v i) := by
      apply Classical.byContradiction
      intro H
      have hs_i : L (v i)<L (v s) := by omega
      have H' : edge L U P (fun _ => 2) (v s) (v j) :=
        edge_skip_right hsj (Nat.le_of_lt (proper i s hi hs hs_i))
          (fun u hu => hfirst _ _ hu) (by intro h; rw [h] at hsj; omega) hij
      have H'' := pred_unique i s j hi hs hj hij H'
      rw [H''] at hs_i; exact Nat.lt_irrefl _ hs_i
    have hai : L (v a)<L (v i) := by omega
    have haij : ¬ edge L U P (fun _ => 2) (v a) (v j) := by
      intro H
      have heq := pred_unique a i j ha hi hj H hij
      rw [heq] at hai; exact Nat.lt_irrefl _ hai
    -- Since a lacks an edge to j, an i-witness must be at/after U(a).
    have witness : ∃ u ∈ P (v j), L (v i)<u ∧ u<U (v i) ∧ U (v a)≤u := by
      apply Classical.byContradiction
      intro hno
      apply haij
      refine ⟨by intro h; have H : L (v i) < L (v j) := hSi; rw [← h] at H; omega, Nat.le_trans hij.2 ?_⟩
      apply count_mono
      intro u hu hinside
      simp [inside] at hinside ⊢
      have H : u<U (v a) := by
        apply Classical.byContradiction
        intro H; exact hno ⟨u,hu,hinside.1,hinside.2,by omega⟩
      omega
    obtain ⟨u,hu,hul,hur,hua⟩ := witness
    have huij := proper i j hi hj hSi
    have hujm := proper j m hj hm hjm
    have hmu : L (v m)<u := by have H := overlap_all m a hm ha; omega
    have hmuJ := overlap_all m j hm hj
    have hmj : edge L U P (fun _ => 2) (v m) (v j) :=
      ⟨by intro h; rw [h] at hjm; omega,
       cnt_two hu (hUm _) (by omega) hmu (by omega) hmuJ hujm⟩
    have hmi := pred_unique m i j hm hi hj hmj hij
    rw [hmi] at hjm
    omega
  have h01 := he 0 (by omega)
  have h12 := he 1 (by omega)
  have h20 := he 2 (by omega)
  rw [show next n 0=1 by simp [next,nsmall]] at h01
  rw [show next n 1=2 by simp [next,nsmall]] at h12
  rw [show next n 2=0 by simp [next,nsmall]] at h20
  exact ⟨v 0,v 1,v 2,h01,h12,h20⟩

#print axioms cnt_two
#print axioms cut_exit
#print axioms one_left_two_middle_two_right
end SandwichCycle10
