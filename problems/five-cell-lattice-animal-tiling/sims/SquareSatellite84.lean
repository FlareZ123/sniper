import Std

namespace SquareSatellite84

abbrev Pt := Int × Int

def add (p q : Pt) : Pt := (p.1 + q.1, p.2 + q.2)
def neg (p : Pt) : Pt := (-p.1, -p.2)
def smul (n : Int) (p : Pt) : Pt := (n*p.1,n*p.2)
def jr (p : Pt) : Pt := (-p.2,p.1)
def rot (j : Fin 4) (p : Pt) : Pt :=
  match j.val with
  | 0 => p
  | 1 => jr p
  | 2 => neg p
  | _ => neg (jr p)
def aff (j : Fin 4) (p : Pt) : Pt :=
  match j.val with
  | 0 => p
  | 1 => (1-p.2,p.1)
  | 2 => (1-p.1,1-p.2)
  | _ => (p.2,1-p.1)
def Q (p : Pt) : Prop := 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1

def block (p : Pt) : Pt := (p.1 / 2,p.2 / 2)
def parity (p : Pt) : Pt := (p.1 % 2,p.2 % 2)

theorem block_decomp (p : Pt) : add (smul 2 (block p)) (parity p) = p ∧ Q (parity p) := by
  rcases p with ⟨x,y⟩
  simp [add,smul,block,parity,Q]
  omega

theorem block_unique (a b p q : Pt) (hp : Q p) (hq : Q q)
    (h : add (smul 2 a) p = add (smul 2 b) q) : a = b ∧ p = q := by
  rcases a with ⟨ax,ay⟩; rcases b with ⟨bx,b_y⟩
  rcases p with ⟨px,py⟩; rcases q with ⟨qx,qy⟩
  simp [Q,add,smul] at *
  omega

theorem aff_Q (j : Fin 4) (p : Pt) (hp : Q p) : Q (aff j p) := by
  rcases p with ⟨x,y⟩
  rcases j with ⟨j,hj⟩
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hj' with rfl | rfl | rfl | rfl <;> simp [Q,aff] at * <;> omega

theorem satellite_block (j : Fin 4) (d p : Pt) :
    aff j (add (smul 2 d) p) = add (smul 2 (rot j d)) (aff j p) := by
  rcases d with ⟨x,y⟩; rcases p with ⟨s,t⟩
  rcases j with ⟨j,hj⟩
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hj' with rfl | rfl | rfl | rfl <;> simp [aff,rot,jr,neg,add,smul] <;> omega

theorem satellite_hits_center (j : Fin 4) (c d p : Pt) :
    add (smul 2 (add c (neg (rot j d)))) (aff j (add (smul 2 d) p)) =
      add (smul 2 c) (aff j p) := by
  rw [satellite_block]
  rcases c with ⟨cx,cy⟩
  rcases rot j d with ⟨dx,dy⟩
  rcases aff j p with ⟨px,py⟩
  simp [add,smul,neg]
  omega

theorem aff_Q_bijective (p q : Pt) (hp : Q p) (hq : Q q) :
    ∃ j : Fin 4, aff j p = q ∧ ∀ k : Fin 4, aff k p = q → k = j := by
  rcases p with ⟨x,y⟩; rcases q with ⟨s,t⟩
  simp [Q] at hp hq
  have hx : x = 0 ∨ x = 1 := by omega
  have hy : y = 0 ∨ y = 1 := by omega
  have hs : s = 0 ∨ s = 1 := by omega
  have ht : t = 0 ∨ t = 1 := by omega
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> decide

def ell (sgn : Int) (p : Pt) : Int := p.1 + sgn*2*p.2

theorem ell_rot (p : Pt) (sgn : Int) (hs : sgn = 1 ∨ sgn = -1) :
    ell sgn (jr p) % 5 = (sgn * 2 * ell sgn p) % 5 := by
  rcases p with ⟨x,y⟩
  rcases hs with rfl | rfl <;> simp [ell,jr] <;> omega

theorem one_color_nonzero (p : Pt) (h : p.1 % 5 ≠ 0 ∨ p.2 % 5 ≠ 0) :
    ell 1 p % 5 ≠ 0 ∨ ell (-1) p % 5 ≠ 0 := by
  rcases p with ⟨x,y⟩
  simp [ell] at *
  omega

def color (a : Int) (j : Fin 5) : Int :=
  (match j.val with
  | 0 => 0 | 1 => a | 2 => -a | 3 => 2*a | _ => -2*a) % 5

theorem color_mod (a : Int) (j : Fin 5) : color a j = color (a % 5) j := by
  rcases j with ⟨j,hj⟩
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
  rcases hj' with rfl | rfl | rfl | rfl | rfl <;> simp [color] <;> omega

theorem cross_colors (a : Int) (ha : a % 5 ≠ 0) :
    ∀ q : Int, q ≥ 0 → q < 5 →
      ∃ j : Fin 5, color a j = q ∧ ∀ k : Fin 5, color a k = q → k = j := by
  intro q hq hq'
  have ha' : a % 5 = 1 ∨ a % 5 = 2 ∨ a % 5 = 3 ∨ a % 5 = 4 := by omega
  have hq'' : q = 0 ∨ q = 1 ∨ q = 2 ∨ q = 3 ∨ q = 4 := by omega
  simp only [color_mod a]
  rcases ha' with h | h | h | h <;> rcases hq'' with rfl | rfl | rfl | rfl | rfl <;>
    rw [h] <;> decide

def sub (p q : Pt) : Pt := (p.1-q.1,p.2-q.2)
def off (d : Pt) (j : Fin 5) : Pt :=
  if h : j.val < 4 then neg (rot ⟨j.val,h⟩ d) else (0,0)
def center (m sgn : Int) (c : Pt) : Prop := (ell sgn c / m) % 5 = 0

theorem ell_sub (sgn : Int) (p q : Pt) : ell sgn (sub p q) = ell sgn p - ell sgn q := by
  rcases p with ⟨x,y⟩; rcases q with ⟨s,t⟩
  simp [ell,sub,Int.mul_sub]
  omega

theorem ell_smul (m sgn : Int) (p : Pt) : ell sgn (smul m p) = ell sgn p * m := by
  rcases p with ⟨x,y⟩
  simp [ell,smul,Int.mul_add,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]

theorem off_smul (m : Int) (e : Pt) (j : Fin 5) : off (smul m e) j = smul m (off e j) := by
  rcases j with ⟨j,hj⟩
  rcases e with ⟨x,y⟩
  have hj' : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hj' with rfl | rfl | rfl | rfl | rfl <;>
    simp [off,rot,neg,jr,smul,Int.mul_neg]

def oc (s a : Int) (j : Fin 5) : Int :=
  (match j.val with | 0 => -a | 1 => -s*2*a | 2 => a | 3 => s*2*a | _ => 0) % 5

theorem off_color (s : Int) (e : Pt) (j : Fin 5) (hs : s=1 ∨ s= -1) :
    ell s (off e j) % 5 = oc s (ell s e) j := by
  rcases j with ⟨j,hj⟩; rcases e with ⟨x,y⟩
  have hj' : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hs with rfl | rfl <;> rcases hj' with rfl | rfl | rfl | rfl | rfl <;>
    simp [ell,off,rot,neg,jr,oc] <;> omega

theorem oc_mod (s a : Int) (j : Fin 5) (hs : s=1 ∨ s= -1) : oc s a j = oc s (a%5) j := by
  rcases j with ⟨j,hj⟩
  have hj' : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hs with rfl | rfl <;> rcases hj' with rfl | rfl | rfl | rfl | rfl <;> simp [oc] <;> omega

theorem oc_bijective (s a q : Int) (hs : s=1 ∨ s= -1) (ha : a%5 ≠ 0) (hq : 0 ≤ q) (hq' : q < 5) :
    ∃ j : Fin 5, oc s a j = q ∧ ∀ k : Fin 5, oc s a k = q → k=j := by
  have ha' : a%5=1 ∨ a%5=2 ∨ a%5=3 ∨ a%5=4 := by omega
  have hq'' : q=0 ∨ q=1 ∨ q=2 ∨ q=3 ∨ q=4 := by omega
  simp only [oc_mod s a _ hs]
  rcases hs with rfl | rfl <;> rcases ha' with h | h | h | h <;>
    rcases hq'' with rfl | rfl | rfl | rfl | rfl <;> rw [h] <;> decide

theorem center_equiv (m s : Int) (e v : Pt) (j : Fin 5) (hm : m ≠ 0) (hs : s=1 ∨ s= -1) :
    center m s (sub v (off (smul m e) j)) ↔ oc s (ell s e) j = (ell s v / m)%5 := by
  simp only [center,ell_sub,off_smul,ell_smul]
  rw [Int.sub_mul_ediv_right _ _ hm]
  rw [← off_color s e j hs]
  omega

theorem sub_add_cancel (a b : Pt) : add (sub a b) b = a := by
  rcases a with ⟨x,y⟩; rcases b with ⟨s,t⟩
  simp [add,sub]

theorem add_sub_cancel (a b : Pt) : sub (add a b) b = a := by
  rcases a with ⟨x,y⟩; rcases b with ⟨s,t⟩
  simp [add,sub]

theorem coarse_partition (m s : Int) (e v : Pt) (hm : m > 0) (hs : s=1 ∨ s= -1)
    (ha : ell s e %5 ≠ 0) :
    ∃ c : Pt, ∃ j : Fin 5, center m s c ∧ v = add c (off (smul m e) j) ∧
      ∀ c' : Pt, ∀ k : Fin 5, center m s c' → v = add c' (off (smul m e) k) → c'=c ∧ k=j := by
  have hq : 0 ≤ (ell s v / m)%5 := by omega
  have hq' : (ell s v / m)%5 < 5 := by omega
  obtain ⟨j,hj,hu⟩ := oc_bijective s (ell s e) ((ell s v / m)%5) hs ha hq hq'
  let c := sub v (off (smul m e) j)
  refine ⟨c,j, (center_equiv m s e v j (by omega) hs).mpr hj, ?_, ?_⟩
  · exact (sub_add_cancel _ _).symm
  · intro c' k hc' hk
    have hc : sub v (off (smul m e) k) = c' := by rw [hk,add_sub_cancel]
    have he := (center_equiv m s e v k (by omega) hs).mp (hc ▸ hc')
    have hk' := hu k he
    subst k
    exact ⟨hc.symm,rfl⟩

def donorIndex (j : Fin 4) : Fin 5 := ⟨j.val, by omega⟩
def hubIndex : Fin 5 := ⟨4, by decide⟩
def Tile (d p c : Pt) (j : Fin 4) (x : Pt) : Prop :=
  (∃ q : Pt, Q q ∧ x = add (smul 2 (add c (off d (donorIndex j)))) q) ∨
    x = add (smul 2 c) (aff j p)

theorem off_hub (d : Pt) : off d hubIndex = (0,0) := by
  unfold off
  have h : ¬ hubIndex.val < 4 := by decide
  rw [dite_eq_right h]
theorem add_zero (c : Pt) : add c (0,0) = c := by simp [add]
theorem donor_ne_hub (j : Fin 4) : donorIndex j ≠ hubIndex := by
  intro h
  have h' := congrArg Fin.val h
  simp [donorIndex,hubIndex] at h'
  omega
theorem donor_inj (i j : Fin 4) (h : donorIndex i = donorIndex j) : i=j := by
  apply Fin.ext
  exact congrArg (fun (z : Fin 5) => z.val) h

theorem local_tile_partition (d p : Pt) (C : Pt → Prop) (hp : Q p)
    (hc : ∀ b : Pt, ∃ c : Pt, ∃ k : Fin 5, C c ∧ b = add c (off d k) ∧
      ∀ c' : Pt, ∀ k' : Fin 5, C c' → b = add c' (off d k') → c'=c ∧ k'=k) :
    ∀ x : Pt, ∃ c : Pt, ∃ j : Fin 4, C c ∧ Tile d p c j x ∧
      ∀ c' : Pt, ∀ j' : Fin 4, C c' → Tile d p c' j' x → c'=c ∧ j'=j := by
  intro x
  let b := block x
  let q := parity x
  have hd : add (smul 2 b) q = x := (block_decomp x).1
  have hq : Q q := (block_decomp x).2
  obtain ⟨c,k,hC,hb,hu⟩ := hc b
  by_cases hk : k.val < 4
  · let j : Fin 4 := ⟨k.val,hk⟩
    have he : donorIndex j = k := by apply Fin.ext; rfl
    refine ⟨c,j,hC,Or.inl ⟨q,hq,?_⟩,?_⟩
    · rw [he,←hb,hd]
    · intro c' j' hC' ht
      rcases ht with ⟨q',hq',hx⟩ | hx
      · have hb' := (block_unique b (add c' (off d (donorIndex j'))) q q' hq hq' (hd.trans hx)).1
        obtain ⟨hc',hj'⟩ := hu c' (donorIndex j') hC' hb'
        exact ⟨hc',donor_inj j' j (hj'.trans he.symm)⟩
      · have hb' := (block_unique b c' q (aff j' p) hq (aff_Q j' p hp) (hd.trans hx)).1
        have hb'' : b = add c' (off d hubIndex) := by rw [off_hub,add_zero,hb']
        obtain ⟨_,hj'⟩ := hu c' hubIndex hC' hb''
        exact False.elim (donor_ne_hub j (he.trans hj'.symm))
  · have he : k = hubIndex := by apply Fin.ext; simp [hubIndex]; omega
    have hb' : b=c := by simpa [he,off_hub,add_zero] using hb
    obtain ⟨j,hj,hju⟩ := aff_Q_bijective p q hp hq
    refine ⟨c,j,hC,Or.inr ?_,?_⟩
    · rw [hj,←hb',hd]
    · intro c' j' hC' ht
      rcases ht with ⟨q',hq',hx⟩ | hx
      · have hb'' := (block_unique b (add c' (off d (donorIndex j'))) q q' hq hq' (hd.trans hx)).1
        obtain ⟨_,hj'⟩ := hu c' (donorIndex j') hC' hb''
        exact False.elim (donor_ne_hub j' (hj'.trans he))
      · have hpair := block_unique b c' q (aff j' p) hq (aff_Q j' p hp) (hd.trans hx)
        exact ⟨hpair.1.symm.trans hb',hju j' hpair.2.symm⟩

theorem square_satellite_tiling (m s : Int) (e p : Pt) (hm : m>0)
    (hs : s=1 ∨ s= -1) (ha : ell s e %5 ≠ 0) (hp : Q p) :
    ∀ x : Pt, ∃ c : Pt, ∃ j : Fin 4, center m s c ∧ Tile (smul m e) p c j x ∧
      ∀ c' : Pt, ∀ j' : Fin 4, center m s c' → Tile (smul m e) p c' j' x → c'=c ∧ j'=j :=
  local_tile_partition (smul m e) p (center m s) hp (fun v => coarse_partition m s e v hm hs ha)

#print axioms block_decomp
#print axioms block_unique
#print axioms aff_Q
#print axioms satellite_block
#print axioms satellite_hits_center
#print axioms aff_Q_bijective
#print axioms ell_rot
#print axioms one_color_nonzero
#print axioms cross_colors
#print axioms coarse_partition
#print axioms local_tile_partition
#print axioms square_satellite_tiling
end SquareSatellite84
