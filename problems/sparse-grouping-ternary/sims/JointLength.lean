import WeakAvoidance

namespace JointLength
open WeakAvoidance

/-- The nonnegative deficit of each block, scaled by the block count. -/
def deficit (b : Nat -> Nat) (m S i : Nat) := S-m*b i

def light (b : Nat -> Nat) (m S p q i : Nat) : Nat :=
  if p*S <= q*m*b i then 0 else 1

def heavyB (b : Nat -> Nat) (m S p q i : Nat) : Nat :=
  if p*S <= q*m*b i then 1 else 0

/-- The total downward deviation of block masses from uniform is at most
    2(1-p/q) of total mass. No comparability assumption is needed. -/
theorem block_deficit_bound (b : Nat -> Nat) (m S p q : Nat)
    (_hpq : p <= q) (H : p*m < q*mass (heavyB b m S p q) 0 m) :
    q*mass (deficit b m S) 0 m <= 2*(q-p)*m*S := by
  let l := light b m S p q
  let h := heavyB b m S p q
  have he : mass l 0 m + mass h 0 m = m := by
    rw [<-mass_add]
    calc
      _ = mass (fun _ => 1) 0 m := by
        apply mass_congr
        intro i _ _
        by_cases H : p*S <= q*m*b i <;> simp [l,h,light,heavyB,H]
      _ = _ := by simp [mass_const]
  have hl : q*mass l 0 m <= (q-p)*m := by
    have e : q*mass l 0 m + q*mass h 0 m = q*m := by
      rw [<-Nat.mul_add,he]
    rw [Nat.sub_mul]
    change p*m < q*mass h 0 m at H
    omega
  have hd : forall i : Nat, q*deficit b m S i <= (q-p)*S + q*S*l i := by
    intro i
    by_cases H : p*S <= q*m*b i
    · simp [l,light,deficit,Nat.mul_sub,Nat.sub_mul,Nat.mul_assoc]
      have H' : p*S <= q*(m*b i) := by simpa [Nat.mul_assoc] using H
      omega
    · simp [l,light,H,deficit]
      have := Nat.mul_le_mul_left q (Nat.sub_le S (m*b i))
      omega
  have hs := mass_mono (fun i => q*deficit b m S i) (fun i => (q-p)*S + q*S*l i) 0 m (fun i _ _ => hd i)
  rw [mass_scale,mass_add,mass_const,mass_scale] at hs
  have h2 : q*S*mass l 0 m <= (q-p)*m*S := by
    calc
      _ = (q*mass l 0 m)*S := by ac_rfl
      _ <= _ := Nat.mul_le_mul_right _ hl
  calc
    q*mass (deficit b m S) 0 m <= ((q-p)*S)*m + q*S*mass l 0 m := hs
    _ = (q-p)*m*S + q*S*mass l 0 m := by ac_rfl
    _ <= (q-p)*m*S + (q-p)*m*S := Nat.add_le_add_left h2 _
    _ = _ := by rw [Nat.mul_assoc 2, Nat.mul_assoc 2, Nat.two_mul]

/-- In a microblock, u positions of a union are selected and w is their mass.
    Only mixed blocks cost an extra one-unit uniform fraction; all full
    blocks pay at most their true downward mass deviation. -/
theorem partial_cell_deficit (b u w : Nat -> Nat) (m S k i : Nat)
    (hu : u i <= k) (hfull : u i = k -> w i = b i) :
    S*u i <= (m*k)*w i + k*deficit b m S i + S*k*(if 0 < u i ∧ u i < k then 1 else 0) := by
  by_cases h0 : u i = 0
  · simp [h0]
  by_cases hk : u i = k
  · have hb := hfull hk
    simp [hk,hb,deficit]
    have he : S <= m*b i + (S-m*b i) := by omega
    have h := Nat.mul_le_mul_left k he
    rw [Nat.mul_add] at h
    calc
      S*k = k*S := Nat.mul_comm _ _
      _ <= k*(m*b i)+k*(S-m*b i) := h
      _ = _ := by ac_rfl
  · have hm : 0 < u i ∧ u i < k := by omega
    simp [hm]
    have H := Nat.mul_le_mul_left S hu
    omega

/-- Exact cross-multiplied one-sided total-variation bound for an arbitrary
    union of coarse pieces. u_i counts selected indices of microblock i,
    w_i is their selected mass, and B bounds the number of cut microblocks.
    With M=m*k and S the total mass, it reads
      |U|/M - mass(U)/S <= 2(1-p/q) + B/m.
    The complementary union gives the other side. -/
theorem coarse_union_lower (b u w : Nat -> Nat) (m S k p q B : Nat)
    (hpq : p<=q) (H : p*m < q*mass (heavyB b m S p q) 0 m)
    (hu : forall i : Nat, i<m -> u i<=k)
    (hf : forall i : Nat, i<m -> u i=k -> w i=b i)
    (hcut : mass (fun i => if 0 < u i ∧ u i < k then 1 else 0) 0 m <= B) :
    q*S*mass u 0 m <= q*(m*k)*mass w 0 m + 2*(q-p)*m*S*k + q*S*k*B := by
  let c := fun i => if 0 < u i ∧ u i < k then 1 else 0
  have h := mass_mono (fun i => S*u i) (fun i => (m*k)*w i + k*deficit b m S i + S*k*c i) 0 m
    (fun i _ hi => partial_cell_deficit b u w m S k i (hu i (by omega)) (hf i (by omega)))
  rw [mass_scale,mass_add,mass_add,mass_scale,mass_scale,mass_scale] at h
  have hq := Nat.mul_le_mul_left q h
  rw [Nat.mul_add,Nat.mul_add] at hq
  have hd := block_deficit_bound b m S p q hpq H
  have hd' : q*(k*mass (deficit b m S) 0 m) <= 2*(q-p)*m*S*k := by
    calc
      _ = (q*mass (deficit b m S) 0 m)*k := by ac_rfl
      _ <= _ := Nat.mul_le_mul_right _ hd
  have hc : q*(S*k*mass c 0 m) <= q*S*k*B := by
    calc
      _ = (q*S*k)*mass c 0 m := by ac_rfl
      _ <= _ := Nat.mul_le_mul_left _ hcut
  calc
    _ = q*(S*mass u 0 m) := by ac_rfl
    _ <= q*((m*k)*mass w 0 m) + q*(k*mass (deficit b m S) 0 m) + q*(S*k*mass c 0 m) := hq
    _ <= q*((m*k)*mass w 0 m) + 2*(q-p)*m*S*k + q*S*k*B := Nat.add_le_add (Nat.add_le_add (Nat.le_refl _) hd') hc
    _ = _ := by ac_rfl

#print axioms block_deficit_bound
#print axioms coarse_union_lower


/-- The complementary union has the same number of mixed microblocks.
    Together the two inequalities give the total-variation bound. -/
theorem coarse_union_both (b u w : Nat -> Nat) (m S k p q B : Nat)
    (hpq : p<=q) (H : p*m < q*mass (heavyB b m S p q) 0 m)
    (hS : mass b 0 m = S)
    (hu : forall i : Nat, i<m -> u i<=k)
    (hw : forall i : Nat, i<m -> w i<=b i)
    (h0 : forall i : Nat, i<m -> u i=0 -> w i=0)
    (hf : forall i : Nat, i<m -> u i=k -> w i=b i)
    (hcut : mass (fun i => if 0 < u i ∧ u i < k then 1 else 0) 0 m <= B) :
    q*S*mass u 0 m <= q*(m*k)*mass w 0 m + 2*(q-p)*m*S*k + q*S*k*B ∧
    q*(m*k)*mass w 0 m <= q*S*mass u 0 m + 2*(q-p)*m*S*k + q*S*k*B := by
  refine ⟨coarse_union_lower b u w m S k p q B hpq H hu hf hcut, ?_⟩
  let U := fun i => k-u i
  let W := fun i => b i-w i
  have hu' : forall i : Nat, i<m -> U i<=k := fun i _ => Nat.sub_le _ _
  have hf' : forall i : Nat, i<m -> U i=k -> W i=b i := by
    intro i hi he
    have h := hu i hi
    have he' : u i=0 := by dsimp [U] at he; omega
    simp [W,h0 i hi he']
  have hc' : mass (fun i => if 0 < U i ∧ U i < k then 1 else 0) 0 m <= B := by
    have he : mass (fun i => if 0 < U i ∧ U i < k then 1 else 0) 0 m = mass (fun i => if 0 < u i ∧ u i < k then 1 else 0) 0 m := by
      apply mass_congr
      intro i _ hi
      have h := hu i (by omega)
      have e : (0 < U i ∧ U i < k) ↔ (0 < u i ∧ u i < k) := by dsimp [U]; omega
      simp only [e]
    rw [he]
    exact hcut
  have huSum : mass u 0 m+mass U 0 m = k*m := by
    rw [<-mass_add, <-mass_const 0 m k]
    apply mass_congr
    intro i _ hi
    have h := hu i (by omega)
    dsimp [U]
    omega
  have hwSum : mass w 0 m+mass W 0 m = S := by
    rw [<-mass_add,<-hS]
    apply mass_congr
    intro i _ hi
    have h := hw i (by omega)
    dsimp [W]
    omega
  have H' := coarse_union_lower b U W m S k p q B hpq H hu' hf' hc'
  have eU : q*S*mass u 0 m + q*S*mass U 0 m = q*S*(m*k) := by
    rw [<-Nat.mul_add,huSum,Nat.mul_comm k m]
  have eW : q*(m*k)*mass w 0 m + q*(m*k)*mass W 0 m = q*(m*k)*S := by
    rw [<-Nat.mul_add,hwSum]
  have e : q*S*(m*k) = q*(m*k)*S := by ac_rfl
  omega

/-- Bridge to the literal sequence/grouping predicate from WeakAvoidance. -/
theorem group_coarse_variation (f u w : Nat -> Nat) (h n g m k p q B : Nat)
    (hpq : p<=q) (hk : 0<k) (hg : h<=g) (hend : g+m*k<=h+n)
    (H : Avoid f h n m p q)
    (hu : forall i : Nat, i<m -> u i<=k)
    (hw : forall i : Nat, i<m -> w i<=mass f (g+i*k) k)
    (h0 : forall i : Nat, i<m -> u i=0 -> w i=0)
    (hf : forall i : Nat, i<m -> u i=k -> w i=mass f (g+i*k) k)
    (hcut : mass (fun i => if 0<u i ∧ u i<k then 1 else 0) 0 m <= B) :
    q*mass f g (m*k)*mass u 0 m <= q*(m*k)*mass w 0 m + 2*(q-p)*m*mass f g (m*k)*k + q*mass f g (m*k)*k*B ∧
    q*(m*k)*mass w 0 m <= q*mass f g (m*k)*mass u 0 m + 2*(q-p)*m*mass f g (m*k)*k + q*mass f g (m*k)*k*B := by
  exact coarse_union_both (fun i => mass f (g+i*k) k) u w m (mass f g (m*k)) k p q B hpq
    (H g k hg hend hk) (mass_blocks f g m k).symm hu hw h0 hf hcut

#print axioms group_coarse_variation


def selectedCount (U : Nat -> Bool) (g n : Nat) : Nat :=
  mass (fun x => if U x then 1 else 0) g n

def selectedMass (f : Nat -> Nat) (U : Nat -> Bool) (g n : Nat) : Nat :=
  mass (fun x => if U x then f x else 0) g n

def changeAt (U : Nat -> Bool) (x : Nat) : Nat := if U x = U (x+1) then 0 else 1

theorem selected_count_le (U : Nat -> Bool) (g n : Nat) : selectedCount U g n <= n := by
  have H := mass_mono (fun x => if U x then 1 else 0) (fun _ => 1) g n (fun i _ _ => by cases U i <;> decide)
  rw [mass_const] at H
  simpa [selectedCount] using H

theorem selected_mass_le (f : Nat -> Nat) (U : Nat -> Bool) (g n : Nat) : selectedMass f U g n <= mass f g n := by
  apply mass_mono
  intro i _ _
  cases U i <;> simp

theorem selected_count_zero (U : Nat -> Bool) (g n : Nat) (H : selectedCount U g n=0) :
    forall i : Nat, g<=i -> i<g+n -> U i=false := by
  intro i hl hr
  have h := mass_contained (fun x => if U x then 1 else 0) (h:=g) (n:=n) (g:=i) (l:=1) hl (by omega)
  rw [mass_one] at h
  change (if U i then 1 else 0) <= selectedCount U g n at h
  cases e : U i <;> simp [e,H] at h ⊢

theorem selected_count_compl (U : Nat -> Bool) (g n : Nat) :
    selectedCount U g n+selectedCount (fun i => !U i) g n=n := by
  unfold selectedCount
  rw [<-mass_add]
  calc
    _ = mass (fun _ => 1) g n := by
      apply mass_congr
      intro i _ _
      cases e : U i <;> simp [e]
    _ = _ := by simp [mass_const]

theorem selected_count_full (U : Nat -> Bool) (g n : Nat) (H : selectedCount U g n=n) :
    forall i : Nat, g<=i -> i<g+n -> U i=true := by
  have he := selected_count_compl U g n
  have hz : selectedCount (fun i => !U i) g n=0 := by omega
  intro i hl hr
  have h := selected_count_zero (fun i => !U i) g n hz i hl hr
  cases e : U i <;> simp [e] at h ⊢

theorem selected_mass_zero (f : Nat -> Nat) (U : Nat -> Bool) (g n : Nat) (H : selectedCount U g n=0) : selectedMass f U g n=0 := by
  calc
    _ = mass (fun _ => 0) g n := by
      apply mass_congr
      intro i hl hr
      simp [selected_count_zero U g n H i hl hr]
    _ = _ := by simp [mass_const]

theorem selected_mass_full (f : Nat -> Nat) (U : Nat -> Bool) (g n : Nat) (H : selectedCount U g n=n) : selectedMass f U g n=mass f g n := by
  apply mass_congr
  intro i hl hr
  simp [selected_count_full U g n H i hl hr]

theorem change_zero_const (U : Nat -> Bool) (g n : Nat) (H : mass (changeAt U) g (n-1)=0) :
    forall j : Nat, j<n -> U (g+j)=U g := by
  intro j hj
  induction j with
  | zero => simp
  | succ j ih =>
    have he := mass_contained (changeAt U) (h:=g) (n:=n-1) (g:=g+j) (l:=1) (by omega) (by omega)
    rw [mass_one,H] at he
    have hz : changeAt U (g+j)=0 := by omega
    have eq : U (g+j)=U (g+j+1) := by
      unfold changeAt at hz
      split at hz <;> simp_all
    have h := ih (by omega)
    rw [Nat.add_succ,<-eq,h]

theorem mixed_le_changes (U : Nat -> Bool) (g n : Nat) :
    (if 0<selectedCount U g n ∧ selectedCount U g n<n then 1 else 0) <= mass (changeAt U) g (n-1) := by
  split
  next hm =>
    apply Nat.le_of_not_gt
    intro H
    have H0 : mass (changeAt U) g (n-1)=0 := by omega
    have HC := change_zero_const U g n H0
    have eq : selectedCount U g n = mass (fun _ => if U g then 1 else 0) g n := by
      apply mass_congr
      intro i hl hr
      have he := HC (i-g) (by omega)
      have hi : g+(i-g)=i := by omega
      rw [hi] at he
      simp [he]
    rw [mass_const] at eq
    cases e : U g <;> simp [e] at eq <;> omega
  next _ => exact Nat.zero_le _

/-- Mixed microblocks inject in aggregate into adjacent changes of a Boolean union. -/
theorem mixed_count_le_changes (U : Nat -> Bool) (g m k : Nat) :
    mass (fun j => if 0<selectedCount U (g+j*k) k ∧ selectedCount U (g+j*k) k<k then 1 else 0) 0 m
    <= mass (changeAt U) g (m*k-1) := by
  by_cases hm : m*k=0
  · have H : m=0 ∨ k=0 := Nat.mul_eq_zero.mp hm
    rcases H with h|h
    · simp [h]
    · simp [h,selectedCount,mass_const]
  let C := fun x => if x+1<g+m*k then changeAt U x else 0
  have H : forall j : Nat, j<m ->
      (if 0<selectedCount U (g+j*k) k ∧ selectedCount U (g+j*k) k<k then 1 else 0) <= mass C (g+j*k) k := by
    intro j hj
    have e := mixed_le_changes U (g+j*k) k
    have hC : mass (changeAt U) (g+j*k) (k-1)=mass C (g+j*k) (k-1) := by
      apply mass_congr
      intro i hl hr
      have hend := Nat.mul_le_mul_right k (show j+1<=m by omega)
      rw [Nat.succ_mul] at hend
      have h : i+1<g+m*k := by omega
      simp [C,h]
    rw [hC] at e
    exact Nat.le_trans e (mass_contained C (Nat.le_refl _) (by omega))
  have he := mass_mono _ _ 0 m (fun j _ hj => H j (by omega))
  rw [<-mass_blocks] at he
  have hC : mass C g (m*k)=mass (changeAt U) g (m*k-1) := by
    have hN : m*k-1+1=m*k := by omega
    have h1 : mass C g (m*k)=mass C g (m*k-1)+C (g+(m*k-1)) := by
      calc
        _ = mass C g (m*k-1+1) := by rw [hN]
        _ = _ := mass_succ _ _ _
    rw [h1]
    have h2 : C (g+(m*k-1))=0 := by
      have hh : ¬ g+(m*k-1)+1<g+m*k := by omega
      simp [C,hh]
    rw [h2,Nat.add_zero]
    apply mass_congr
    intro i hl hr
    have hh : i+1<g+m*k := by omega
    simp [C,hh]
  rw [hC] at he
  exact he

/-- Literal total variation theorem for selected original indices, with B
    internal adjacent changes of the Boolean selector, not abstract cell data. -/
theorem selected_variation (f : Nat -> Nat) (U : Nat -> Bool) (h n g m k p q B : Nat)
    (hpq : p<=q) (hk : 0<k) (hg : h<=g) (hend : g+m*k<=h+n)
    (H : Avoid f h n m p q)
    (hcut : mass (changeAt U) g (m*k-1)<=B) :
    q*mass f g (m*k)*selectedCount U g (m*k) <= q*(m*k)*selectedMass f U g (m*k) + 2*(q-p)*m*mass f g (m*k)*k + q*mass f g (m*k)*k*B ∧
    q*(m*k)*selectedMass f U g (m*k) <= q*mass f g (m*k)*selectedCount U g (m*k) + 2*(q-p)*m*mass f g (m*k)*k + q*mass f g (m*k)*k*B := by
  let u := fun j => selectedCount U (g+j*k) k
  let w := fun j => selectedMass f U (g+j*k) k
  have H' := group_coarse_variation f u w h n g m k p q B hpq hk hg hend H
    (fun j _ => selected_count_le U (g+j*k) k)
    (fun j _ => selected_mass_le f U (g+j*k) k)
    (fun j _ => selected_mass_zero f U (g+j*k) k)
    (fun j _ => selected_mass_full f U (g+j*k) k)
    (Nat.le_trans (mixed_count_le_changes U g m k) hcut)
  have eu : mass u 0 m=selectedCount U g (m*k) := (mass_blocks (fun x => if U x then 1 else 0) g m k).symm
  have ew : mass w 0 m=selectedMass f U g (m*k) := (mass_blocks (fun x => if U x then f x else 0) g m k).symm
  rw [eu,ew] at H'
  exact H'

#print axioms selected_variation

end JointLength
