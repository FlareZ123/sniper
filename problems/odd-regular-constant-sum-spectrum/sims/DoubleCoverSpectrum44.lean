import Std

/-! Agent 44. A uniform large-modulus spectrum proof via a proper r-colouring
of the bipartite double cover of an r-regular graph. Hall's decomposition into
perfect matchings supplies the cover hypothesis in the prose proof. The entire
scalar choice and averaging transfer are verified here, for arbitrary r,k. -/
namespace DoubleCoverSpectrum44
set_option maxHeartbeats 800000

theorem bounded_sum (r D t : Nat) (ht : t ≤ r*D) :
    ∃ ls : List Nat, ls.length=r ∧ (∀ x ∈ ls, x≤D) ∧ ls.sum=t := by
  induction r generalizing t with
  | zero =>
    have hz : t=0 := by simp at ht; omega
    subst t; exact ⟨[],by simp,by simp,by simp⟩
  | succ r ih =>
    let x := min t D
    have hx : x≤D := Nat.min_le_right ..
    have hxt : x≤t := Nat.min_le_left ..
    have hr : t-x≤r*D := by
      rw [Nat.succ_mul] at ht
      dsimp [x]; by_cases hd : t≤D
      · rw [Nat.min_eq_left hd]; omega
      · rw [Nat.min_eq_right (by omega)]; omega
    obtain ⟨ls,hl,hb,hs⟩ := ih (t-x) hr
    refine ⟨x::ls,by simp [hl],?_,?_⟩
    · intro y hy; simp only [List.mem_cons] at hy
      rcases hy with rfl|hy
      · exact hx
      · exact hb y hy
    · simp [hs]; omega

def vsum (ls : List Int) : Int := ls.sum

theorem sum_affine (ls : List Nat) (p : Int) :
    ((ls.map (fun x : Nat => p+2*(x:Int))).sum) = (ls.length:Int)*p+2*(ls.sum:Int) := by
  induction ls with
  | nil => simp
  | cons x ls ih =>
    simp [ih,Int.add_mul]
    omega

theorem construct_weights (r : Nat) (k p D t h : Int) (hp : 0<p) (hD : 0≤D) (ht : 0≤t)
    (hb : t≤(r:Int)*D) (hmax : p+2*D<k) (hs : ((r:Int)*p+2*t)%k=h%k) :
    ∃ cs : List Int, cs.length=r ∧ (∀ c∈cs,0<c ∧ c<k ∧ c%2=p%2) ∧ cs.sum%k=h%k := by
  have hD' : (D.toNat:Int)=D := Int.toNat_of_nonneg hD
  have ht' : (t.toNat:Int)=t := Int.toNat_of_nonneg ht
  have hb' : t.toNat ≤ r*D.toNat := by
    have hh : ((t.toNat:Int))≤((r*D.toNat:Nat):Int) := by simp [hD',ht']; exact hb
    exact Int.ofNat_le.mp hh
  obtain ⟨ls,hl,hr,hts⟩ := bounded_sum r D.toNat t.toNat hb'
  refine ⟨ls.map (fun x : Nat => p+2*(x:Int)),by simp [hl],?_,?_⟩
  · intro c hc
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hc
    have hx' : (x:Int)≤D := by have H := Int.ofNat_le.mpr (hr x hx); rw [hD'] at H; exact H
    omega
  · rw [sum_affine,hl,hts,ht']; exact hs

theorem mod_shift (k a h : Int) (_hk : 0<k) (d : Int) (hd : d=(h-a)%k) :
    (a+d)%k=h%k := by
  subst d
  rw [Int.add_emod,Int.emod_emod,←Int.add_emod]
  have he : a+(h-a)=h := by omega
  rw [he]

theorem odd_mod_weights (r : Nat) (k h : Int) (hr : 3≤r) (hk : 5≤k) (ho : k%2=1)
    (hlarge : 7≤k ∨ 4≤r) :
    ∃ cs : List Int, cs.length=r ∧ (∀ c∈cs,0<c ∧ c<k ∧ c%2=1) ∧ cs.sum%k=h%k := by
  let D := (k-3)/2
  let d := (h-(r:Int))%k
  let t := if d%2=0 then d/2 else (d+k)/2
  have hd0 : 0≤d := Int.emod_nonneg _ (by omega)
  have hdk : d<k := Int.emod_lt_of_pos _ (by omega)
  have hD : 0≤D := by dsimp [D]; omega
  have ht0 : 0≤t := by dsimp [t]; split <;> omega
  have htk : t<k := by dsimp [t]; split <;> omega
  have hbound : k-1≤(r:Int)*D := by
    rcases hlarge with h7|h4
    · have h3 : 3*D≥k-1 := by dsimp [D]; omega
      have hm := Int.mul_le_mul_of_nonneg_right (show (3:Int)≤(r:Int) by omega) hD
      omega
    · by_cases h7 : 7≤k
      · have h3 : 3*D≥k-1 := by dsimp [D]; omega
        have hm := Int.mul_le_mul_of_nonneg_right (show (3:Int)≤(r:Int) by omega) hD
        omega
      · have hk5 : k=5 := by omega
        have hDe : D=1 := by dsimp [D]; omega
        rw [hDe,Int.mul_one]; omega
  have hmax : 1+2*D<k := by dsimp [D]; omega
  have hsum : ((r:Int)*1+2*t)%k=h%k := by
    rw [Int.mul_one]
    have hshift := mod_shift k (r:Int) h (by omega) d rfl
    dsimp [t]; split <;> rename_i hh
    · have he : 2*(d/2)=d := by omega
      rw [he]; exact hshift
    · have he : 2*((d+k)/2)=d+k := by omega
      rw [he,←Int.add_assoc,Int.add_emod,Int.emod_self]; simpa using hshift
  obtain ⟨cs,hl,hc,hs⟩ := construct_weights r k 1 D t h (by decide) hD ht0 (by omega) hmax hsum
  exact ⟨cs,hl,by simpa using hc,hs⟩

theorem even_mod_weights (r : Nat) (k h : Int) (hr : 3≤r) (hro : r%2=1) (hk : 6≤k) (he : k%2=0) :
    ∃ p : Int, ∃ cs : List Int, cs.length=r ∧ (∀ c∈cs,0<c ∧ c<k ∧ c%2=p%2) ∧ cs.sum%k=h%k := by
  let p : Int := if h%2=1 then 1 else 2
  let D := (k-1-p)/2
  let d := (h-(r:Int)*p)%k
  let t := d/2
  have hp : p=1 ∨ p=2 := by dsimp [p]; split <;> simp
  have hD : 0≤D := by dsimp [D]; omega
  have hd0 : 0≤d := Int.emod_nonneg _ (by omega)
  have hdk : d<k := Int.emod_lt_of_pos _ (by omega)
  have hd2 : d%2=0 := by
    have hdiv : (2:Int)∣k := ⟨k/2,by omega⟩
    dsimp [d]; rw [Int.emod_emod_of_dvd _ hdiv]
    dsimp [p]; split <;> rename_i hh
    · rw [Int.mul_one]; omega
    · omega
  have ht0 : 0≤t := by dsimp [t]; omega
  have htb : t≤k/2-1 := by dsimp [t]; omega
  have h3 : k/2-1≤3*D := by dsimp [D]; omega
  have hm := Int.mul_le_mul_of_nonneg_right (show (3:Int)≤(r:Int) by omega) hD
  have hmax : p+2*D<k := by dsimp [D]; omega
  have hsum : ((r:Int)*p+2*t)%k=h%k := by
    have hh : 2*t=d := by dsimp [t]; omega
    rw [hh]; exact mod_shift k ((r:Int)*p) h (by omega) d rfl
  obtain ⟨cs,hl,hc,hs⟩ := construct_weights r k p D t h (by omega) hD ht0 (by omega) hmax hsum
  exact ⟨p,cs,hl,hc,hs⟩

theorem odd_regular_weights (r : Nat) (k h : Int) (hr : 3≤r) (hro : r%2=1) (hk : 5≤k) :
    ∃ p : Int, ∃ cs : List Int, cs.length=r ∧ (∀ c∈cs,0<c ∧ c<k ∧ c%2=p%2) ∧ cs.sum%k=h%k := by
  by_cases he : k%2=0
  · exact even_mod_weights r k h hr hro (by omega) he
  · by_cases hlarge : 7≤k ∨ 4≤r
    · obtain ⟨cs,hl,hc,hs⟩ := odd_mod_weights r k h hr hk (by omega) hlarge
      exact ⟨1,cs,hl,by simpa using hc,hs⟩
    · have hk5 : k=5 := by omega
      have hr3 : r=3 := by omega
      subst k; subst r
      have hs : h%5=0 ∨ h%5=1 ∨ h%5=2 ∨ h%5=3 ∨ h%5=4 := by omega
      rcases hs with hh|hh|hh|hh|hh
      · exact ⟨1,[1,1,3],by decide,by decide,by rw [hh]; decide⟩
      · exact ⟨2,[2,2,2],by decide,by decide,by rw [hh]; decide⟩
      · exact ⟨1,[1,3,3],by decide,by decide,by rw [hh]; decide⟩
      · exact ⟨1,[1,1,1],by decide,by decide,by rw [hh]; decide⟩
      · exact ⟨1,[3,3,3],by decide,by decide,by rw [hh]; decide⟩

-- A proper colour decomposition of the double cover gives two lists of
-- colours at each original vertex, both permutations of the common palette.
-- The edge averaging operation is independent of which endpoint is named first.
def avg (x y : Int) : Int := (x+y)/2

theorem avg_twice {x y : Int} (hp : x%2=y%2) : 2*avg x y=x+y := by
  unfold avg; omega

theorem avg_bounds {x y k : Int} (hx : 0<x ∧ x<k) (hy : 0<y ∧ y<k) : 0<avg x y ∧ avg x y<k := by
  unfold avg; omega

theorem sum_perm {xs ys : List Int} (h : xs.Perm ys) : xs.sum=ys.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap x y l => simp; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sum_avg {E : Type} (ls : List E) (x y : E→Int) (hp : ∀ e∈ls,x e%2=y e%2) :
    2*(ls.map (fun e => avg (x e) (y e))).sum = (ls.map x).sum+(ls.map y).sum := by
  induction ls with
  | nil => simp
  | cons e ls ih =>
    have he := hp e (by simp)
    have hl : ∀ i∈ls,x i%2=y i%2 := fun i hi => hp i (by simp [hi])
    have h := ih hl
    have ha := avg_twice he
    simp; omega

-- All incidence equations transfer through the average, with the two
-- cover-colour multisets given explicitly at each vertex.
theorem averaging_transfer {V E : Type} (inc : V→List E) (lab₁ lab₂ : E→Int) (cs : List Int)
    (p k : Int) (hc : ∀ c∈cs,0<c ∧ c<k ∧ c%2=p%2)
    (he : ∀ e, lab₁ e∈cs ∧ lab₂ e∈cs)
    (hv : ∀ v, (inc v |>.map lab₁).sum+(inc v |>.map lab₂).sum=2*cs.sum) :
    ∃ lab : E→Int, (∀ e,0<lab e ∧ lab e<k) ∧ ∀ v,(inc v |>.map lab).sum=cs.sum := by
  refine ⟨fun e => avg (lab₁ e) (lab₂ e),?_,?_⟩
  · intro e; exact avg_bounds ⟨(hc _ (he e).1).1,(hc _ (he e).1).2.1⟩ ⟨(hc _ (he e).2).1,(hc _ (he e).2).2.1⟩
  · intro v
    have hp : ∀ e∈inc v, lab₁ e%2=lab₂ e%2 := fun e _ => ((hc _ (he e).1).2.2).trans ((hc _ (he e).2).2.2).symm
    have hs := sum_avg (inc v) lab₁ lab₂ hp
    have hv' := hv v
    omega

#print axioms DoubleCoverSpectrum44.odd_regular_weights
#print axioms DoubleCoverSpectrum44.averaging_transfer
end DoubleCoverSpectrum44
