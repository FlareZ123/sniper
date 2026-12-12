import PlanarTail29
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace PlanarTail29

def bridge : Array (Nat × Nat × Nat × Nat) := #[
 (2,0,0,40),(1,2,1,23),(8,2,0,3),(3,3,0,16),(0,2,1,27),
 (7,2,0,7),(2,3,0,20),(1,0,2,29),(6,2,0,11),(1,3,0,24),
 (0,0,2,33),(5,2,0,15),(0,3,0,28),(9,1,0,6),(4,2,0,19),
 (1,1,1,30),(8,1,0,10),(3,2,0,23),(0,1,1,34),(7,1,0,14),
 (2,2,0,27),(11,0,0,5),(6,1,0,18),(1,2,0,31),(10,0,0,9),
 (5,1,0,22),(0,2,0,35),(9,0,0,13),(4,1,0,26),(1,0,1,37)]

theorem bridgeCheck : ∀ i : Fin 30,
    let (a,b,c,d) := bridge[i.val]!
    let S := 4*a+7*b+8*c+d
    let W := 3*a+14*b+22*c
    2 ≤ a+b+c ∧ 4 ≤ a+b+c+d ∧ i.val+1122+W=tri S := by decide

theorem bridgeAll (C : Nat) (hl : 1122 ≤ C) (hu : C < 1152) : Represents C := by
  let i : Fin 30 := ⟨C-1122, by omega⟩
  have he : i.val+1122=C := by dsimp [i]; omega
  have h := bridgeCheck i
  generalize heq : bridge[i.val]! = t at h
  rcases t with ⟨a,b,c,d⟩
  simp only at h
  rw [he] at h
  exact ⟨_,_,⟨a,b,c,d,rfl,rfl,h.1,h.2.1⟩,h.2.2⟩

theorem sharpAll (C : Nat) (h : 1122 ≤ C) : Represents C := by
  by_cases hu : C < 1152
  · exact bridgeAll C h hu
  · exact allCounts C (by omega)

theorem tri_mono {n m : Nat} (h : n ≤ m) : tri n ≤ tri m := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    subst n
    exact Nat.le_refl _
  | succ m ih =>
    by_cases h' : n ≤ m
    · have h'' := ih h'
      rw [tri]
      omega
    · have : n=m+1 := by omega
      subst n
      exact Nat.le_refl _

theorem largeGap (S : Nat) (h : 51 ≤ S) : 4484+11*S < 4*tri S := by
  induction S with
  | zero => omega
  | succ s ih =>
    by_cases hs : 51 ≤ s
    · have hh := ih hs
      rw [tri]; omega
    · have he : s=50 := by omega
      subst s
      decide

theorem gapSmall : ∀ (i : Fin 3) (a : Fin 13) (b : Fin 8) (c : Fin 7),
    ¬ (4*a.val+7*b.val+8*c.val ≤ i.val+48 ∧
       1121+3*a.val+14*b.val+22*c.val = tri (i.val+48)) := by decide

theorem gap1121 : ¬ Represents 1121 := by
  rintro ⟨S,W,⟨a,b,c,d,hS,hW,hg,ht⟩,hC⟩
  have low : 48 ≤ S := by
    by_cases hn : 48 ≤ S
    · exact hn
    · have h := tri_mono (n:=S) (m:=47) (by omega)
      have he : tri 47=1081 := by decide
      omega
  have high : S ≤ 50 := by
    by_cases hn : S ≤ 50
    · exact hn
    · have h := largeGap S (by omega)
      omega
  let i : Fin 3 := ⟨S-48, by omega⟩
  let aa : Fin 13 := ⟨a, by omega⟩
  let bb : Fin 8 := ⟨b, by omega⟩
  let cc : Fin 7 := ⟨c, by omega⟩
  have he : i.val+48=S := by dsimp [i]; omega
  have h := gapSmall i aa bb cc
  dsimp [aa,bb,cc] at h
  rw [he] at h
  exact h ⟨by omega,by omega⟩

#print axioms bridgeCheck
#print axioms sharpAll
#print axioms gap1121
end PlanarTail29
