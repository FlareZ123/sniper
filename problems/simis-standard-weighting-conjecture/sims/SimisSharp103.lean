import Std
namespace SimisSharp103

-- The auxiliary blocks may overlap, so require at most one auxiliary demand.
def BlockPack (A B D E M N k : Nat) : Prop :=
  ∃ p q u v : Nat,
    p+q+u+v=k ∧ q+v≤A ∧ p+v≤B ∧ q+u≤D ∧ p+u≤E ∧
    u≤M ∧ v≤N ∧ (u=0 ∨ v=0)

def BlockCuts (A B D E M N k : Nat) : Prop :=
  k≤B+D ∧ k≤A+E ∧ k≤A+B+M ∧ k≤D+E+N

theorem block_pack_iff (A B D E M N k : Nat) :
    BlockPack A B D E M N k ↔ BlockCuts A B D E M N k := by
  constructor
  · rintro ⟨p,q,u,v,hk,ha,hb,hd,he,hm,hn,hzero⟩
    unfold BlockCuts
    omega
  · rintro ⟨hBD,hAE,hABC,hDEC⟩
    let u := k-(A+B)
    let v := k-(D+E)
    have huD : u≤D := by dsimp [u]; omega
    have huE : u≤E := by dsimp [u]; omega
    have hvA : v≤A := by dsimp [v]; omega
    have hvB : v≤B := by dsimp [v]; omega
    have huv : u+v≤k := by dsimp [u,v]; omega
    have hzero : u=0 ∨ v=0 := by dsimp [u,v]; omega
    have hur : u≤M := Nat.sub_le_iff_le_add'.2 hABC
    have hvs : v≤N := Nat.sub_le_iff_le_add'.2 hDEC
    let P := min (B-v) (E-u)
    let Q := min (A-v) (D-u)
    have hPQ : k-u-v≤P+Q := by
      dsimp [P,Q]
      have hAB : k+v≤A+B+u := by dsimp [u,v]; omega
      have hDE : k+u≤D+E+v := by dsimp [u,v]; omega
      omega
    let p := min (k-u-v) P
    let q := k-u-v-p
    have hp : p≤P := Nat.min_le_right _ _
    have hpk : p≤k-u-v := Nat.min_le_left _ _
    have hq : q≤Q := by dsimp [q,p]; omega
    have hpB : p≤B-v := Nat.le_trans hp (Nat.min_le_left _ _)
    have hpE : p≤E-u := Nat.le_trans hp (Nat.min_le_right _ _)
    have hqA : q≤A-v := Nat.le_trans hq (Nat.min_le_left _ _)
    have hqD : q≤D-u := Nat.le_trans hq (Nat.min_le_right _ _)
    refine ⟨p,q,u,v,?_,?_,?_,?_,?_,hur,hvs,hzero⟩
    · dsimp [q]; omega
    · omega
    · omega
    · omega
    · omega

-- Saturating the low-weight row forces every factor to use the low x-weight.
def Xsum : List (Nat × Nat) → Nat
  | [] => 0
  | z::zs => z.1 + Xsum zs

def Ysum : List (Nat × Nat) → Nat
  | [] => 0
  | z::zs => z.2 + Ysum zs

theorem x_lower (p : Nat) (L : List (Nat × Nat))
    (H : ∀ z ∈ L, p≤z.1) : L.length*p≤Xsum L := by
  induction L with
  | nil => simp [Xsum]
  | cons z zs ih =>
    have hz : p≤z.1 := H z (by simp)
    have ht : ∀ w ∈ zs, p≤w.1 := by
      intro w hw; exact H w (by simp [hw])
    have hsum := ih ht
    simp only [List.length_cons, Nat.succ_mul, Xsum]
    omega

theorem saturated_y (p q h : Nat) (L : List (Nat × Nat)) (hpq : p<q)
    (H : ∀ z ∈ L, p≤z.1 ∧ (q≤z.1 ∨ h≤z.2))
    (Hx : Xsum L≤L.length*p) : L.length*h≤Ysum L := by
  induction L with
  | nil => simp [Ysum]
  | cons z zs ih =>
    have hz := H z (by simp)
    have ht : ∀ w ∈ zs, p≤w.1 ∧ (q≤w.1 ∨ h≤w.2) := by
      intro w hw; exact H w (by simp [hw])
    have hl := x_lower p zs (fun w hw => (ht w hw).1)
    simp only [List.length_cons, Nat.succ_mul, Xsum] at Hx
    have hxt : Xsum zs≤zs.length*p := by omega
    have hzy : h≤z.2 := by omega
    have hyt := ih ht hxt
    simp only [List.length_cons, Nat.succ_mul, Ysum]
    omega

theorem saturated_conflict (p q h k : Nat) (L : List (Nat × Nat))
    (hpq : p<q) (hh : 0<h) (hk : 0<k) (hlen : L.length=k)
    (H : ∀ z ∈ L, p≤z.1 ∧ (q≤z.1 ∨ h≤z.2))
    (Hx : Xsum L≤k*p) : ¬ Ysum L≤(k-1)*h := by
  have hy := saturated_y p q h L hpq H (by simpa [hlen] using Hx)
  rw [hlen] at hy
  have heq : k*h = (k-1)*h+h := by
    have hk1 : k = (k-1)+1 := by omega
    calc
      k*h = ((k-1)+1)*h := congrArg (fun t => t*h) hk1
      _ = (k-1)*h+h := by simp [Nat.add_mul]
  omega

#print axioms block_pack_iff
#print axioms x_lower
#print axioms saturated_y
#print axioms saturated_conflict
end SimisSharp103
