import GreedyCore9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

def Rep (ws : List Int) (P N z : Int) : Prop :=
  ∃ e : List Int, e.length=ws.length ∧ pos e≤P ∧ neg e≤N ∧ dot ws e=z

-- A tail bound sufficient for sound interval pruning; actual descending
-- order is not assumed by the correctness theorem.
def tailMax : List Int → Int
  | [] => 0
  | w::ws => max w (tailMax ws)

theorem tailMax_nonneg (ws : List Int) : 0 ≤ tailMax ws := by
  induction ws with
  | nil => simp [tailMax]
  | cons w ws ih => simp [tailMax]; omega

theorem tailMax_bound (ws : List Int) (w : Int) (hw : w∈ws) : w ≤ tailMax ws := by
  induction ws with
  | nil => simp at hw
  | cons a ws ih =>
    simp at hw
    simp only [tailMax]
    rcases hw with rfl|hw
    · omega
    · have h := ih hw; omega

theorem pos_nonneg (e : List Int) : 0 ≤ pos e := by
  induction e with
  | nil => simp [pos]
  | cons a es ih => simp [pos] at *; omega

theorem neg_nonneg (e : List Int) : 0 ≤ neg e := by
  induction e with
  | nil => simp [neg]
  | cons a es ih => simp [neg] at *; omega

theorem dot_lower (ws e : List Int) (M : Int) (hM : 0 ≤ M) (hw : ∀ w∈ws, 0≤w ∧ w≤M) :
  -M*neg e ≤ dot ws e := by
  induction ws generalizing e with
  | nil =>
    simp only [dot]
    have hp := Int.mul_nonneg hM (neg_nonneg e)
    rw [Int.neg_mul]; omega
  | cons w ws ih =>
    cases e with
    | nil => simp [dot,neg]
    | cons a e =>
      have hw0 := hw w (by simp)
      have hwt : ∀ z ∈ ws, 0 ≤ z ∧ z ≤ M := fun z hz => hw z (by simp [hz])
      have ht := ih e hwt
      have hm : 0 ≤ max (-a) 0 := by omega
      have h1 := Int.mul_le_mul_of_nonneg_left (show -(max (-a) 0) ≤ a by omega) hw0.1
      rw [Int.mul_neg] at h1
      have h2 := Int.mul_le_mul_of_nonneg_right hw0.2 hm
      simp only [dot,neg,List.map_cons,List.sum_cons,Int.mul_add,Int.neg_mul] at *
      omega

theorem rep_bounds (ws : List Int) (P N z : Int) (hw : ∀ w∈ws, 0≤w)
    (hr : Rep ws P N z) : 0≤P ∧ 0≤N ∧ -(tailMax ws*N)≤z ∧ z≤tailMax ws*P := by
  obtain ⟨e,he,hp,hn,hz⟩ := hr
  have hM := tailMax_nonneg ws
  have hw' : ∀ w∈ws, 0≤w ∧ w≤tailMax ws := fun w h => ⟨hw w h,tailMax_bound ws w h⟩
  have h1 := dot_upper ws e _ hM hw'
  have h2 := dot_lower ws e _ hM hw'
  rw [Int.neg_mul] at h2
  have h3 := Int.mul_le_mul_of_nonneg_left hp hM
  have h4 := Int.mul_le_mul_of_nonneg_left hn hM
  have h5 := pos_nonneg e
  have h6 := neg_nonneg e
  omega

def intRange (lo hi : Int) : List Int := (List.range (hi-lo+1).toNat).map (fun (i : Nat) => lo+(i:Int))

theorem mem_intRange (lo hi e : Int) : e∈intRange lo hi ↔ lo≤e ∧ e≤hi := by
  unfold intRange
  constructor
  · intro hm
    obtain ⟨i,hi0,he⟩ := List.mem_map.mp hm
    have hi1 := List.mem_range.mp hi0
    omega
  · intro hm
    have hnn : 0≤e-lo := by omega
    have hc := Int.toNat_of_nonneg hnn
    have hlt : (e-lo).toNat < (hi-lo+1).toNat := by omega
    exact List.mem_map.mpr ⟨(e-lo).toNat,List.mem_range.mpr hlt,by omega⟩

def lowerCarry (w M P N z : Int) : Int := max (-N) (-((M*P-z)/w))
def upperCarry (w M P N z : Int) : Int := min P ((z+M*N)/w)

def repSearch : List Int → Int → Int → Int → Bool
  | [], P,N,z => decide (0≤P ∧ 0≤N ∧ z=0)
  | w::ws, P,N,z =>
    if P<0 ∨ N<0 ∨ w≤0 then false
    else
      let M := tailMax ws
      (intRange (lowerCarry w M P N z) (upperCarry w M P N z)).any fun e =>
        repSearch ws (P-max e 0) (N-max (-e) 0) (z-w*e)

theorem rep_cons (w : Int) (ws : List Int) (P N z : Int) :
    Rep (w::ws) P N z ↔ ∃ e : Int, Rep ws (P-max e 0) (N-max (-e) 0) (z-w*e) := by
  constructor
  · rintro ⟨es,hl,hp,hn,hz⟩
    cases es with
    | nil => simp at hl
    | cons e es =>
      simp only [List.length_cons,Nat.add_right_cancel_iff] at hl
      simp only [pos,neg,List.map_cons,List.sum_cons,dot] at hp hn hz
      exact ⟨e,es,hl,by unfold pos; omega,by unfold neg; omega,by omega⟩
  · rintro ⟨e,es,hl,hp,hn,hz⟩
    refine ⟨e::es,by simp [hl],?_,?_,?_⟩
    · simp [pos] at *; omega
    · simp [neg] at *; omega
    · simp [dot]; omega

theorem bounded_carry (w M P N z e : Int) (hw : 0<w) (hM : 0≤M)
    (hP : 0≤P-max e 0) (hN : 0≤N-max (-e) 0)
    (hl : -(M*(N-max (-e) 0)) ≤ z-w*e) (hu : z-w*e ≤ M*(P-max e 0)) :
    lowerCarry w M P N z ≤ e ∧ e ≤ upperCarry w M P N z := by
  have heP : max e 0 ≤ P := by omega
  have heN : max (-e) 0 ≤ N := by omega
  have he0 : 0≤max e 0 := by omega
  have he1 : 0≤max (-e) 0 := by omega
  have hp := Int.mul_le_mul_of_nonneg_left (show P-max e 0 ≤ P by omega) hM
  have hn := Int.mul_le_mul_of_nonneg_left (show N-max (-e) 0 ≤ N by omega) hM
  have hcomm : w*e=e*w := Int.mul_comm _ _
  have hlow : (-e)*w ≤ M*P-z := by rw [Int.neg_mul]; omega
  have hhigh : e*w ≤ z+M*N := by omega
  have hld := (Int.le_ediv_iff_mul_le hw).mpr hlow
  have hud := (Int.le_ediv_iff_mul_le hw).mpr hhigh
  unfold lowerCarry upperCarry
  omega

theorem repSearch_correct (ws : List Int) (P N z : Int) (hw : ∀ w∈ws, 0<w) :
    repSearch ws P N z = true ↔ Rep ws P N z := by
  induction ws generalizing P N z with
  | nil =>
    constructor
    · intro h
      simp [repSearch] at h
      exact ⟨[],by simp,by simpa [pos] using h.1,by simpa [neg] using h.2.1,by simpa [dot] using h.2.2.symm⟩
    · rintro ⟨e,he,hp,hn,hz⟩
      have he0 : e=[] := by simpa using he
      subst e
      simp [repSearch,pos,neg,dot] at *
      omega
  | cons w ws ih =>
    have hw0 : 0<w := hw w (by simp)
    have hwt : ∀ v∈ws, 0<v := fun v hv => hw v (by simp [hv])
    have hwtn : ∀ v∈ws, 0≤v := fun v hv => by have h := hwt v hv; omega
    constructor
    · intro hs
      rw [repSearch] at hs
      split at hs
      · simp at hs
      · obtain ⟨e,he,hrep⟩ := List.any_eq_true.mp hs
        exact (rep_cons w ws P N z).mpr ⟨e,(ih _ _ _ hwt).mp hrep⟩
    · intro hr
      obtain ⟨e,hr'⟩ := (rep_cons w ws P N z).mp hr
      have ht := rep_bounds ws (P-max e 0) (N-max (-e) 0) (z-w*e) hwtn hr'
      have hM := tailMax_nonneg ws
      have hc := bounded_carry w (tailMax ws) P N z e hw0 hM ht.1 ht.2.1 ht.2.2.1 ht.2.2.2
      rw [repSearch]
      split
      · omega
      · exact List.any_eq_true.mpr ⟨e,(mem_intRange _ _ _).mpr hc,(ih _ _ _ hwt).mpr hr'⟩

def forbiddenSearch (h : Int) (ws : List Int) (x : Int) : Bool :=
  (intRange 1 h).any fun q => repSearch ws h (h-q) (q*x)

theorem forbiddenSearch_correct (h x : Int) (ws : List Int) (hw : ∀ w∈ws, 0<w) :
    forbiddenSearch h ws x = true ↔ Forbidden h ws x := by
  unfold forbiddenSearch Forbidden
  constructor
  · intro hs
    obtain ⟨q,hq,hr⟩ := List.any_eq_true.mp hs
    have hq' := (mem_intRange _ _ _).mp hq
    obtain ⟨e,he,hp,hn,hz⟩ := (repSearch_correct ws h (h-q) (q*x) hw).mp hr
    exact ⟨q,e,hq'.1,hq'.2,he,hp,hn,hz.symm⟩
  · rintro ⟨q,e,hq,hqh,he,hp,hn,hz⟩
    exact List.any_eq_true.mpr ⟨q,(mem_intRange _ _ _).mpr ⟨hq,hqh⟩,
      (repSearch_correct ws h (h-q) (q*x) hw).mpr ⟨e,he,hp,hn,hz.symm⟩⟩

#print axioms repSearch_correct
#print axioms forbiddenSearch_correct
end GreedyBh9
