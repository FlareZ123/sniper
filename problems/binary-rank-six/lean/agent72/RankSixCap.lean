import Std
namespace RankSixLower

def triples : List Nat := [7,11,13,14,19,21,22,25,26,28,35,37,38,41,42,44,49,50,52,56]
def rows : List Nat := triples.map fun x => x + (63-x)*64

def width (c : Nat) : Nat := (List.range 12).countP c.testBit
def cap (c : Nat) : Nat := rows.countP (fun r => r &&& c == c)

def check (c : Nat) : Prop :=
  (width c = 1 → cap c ≤ 10) ∧
  (width c = 2 → cap c ≤ 6) ∧
  (3 ≤ width c → width c * cap c ≤ 9)

instance (c : Nat) : Decidable (check c) := by unfold check; infer_instance
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem cap_check_0 : ∀ i : Fin 64, check (0+i.val) := by decide +kernel
theorem cap_check_1 : ∀ i : Fin 64, check (64+i.val) := by decide +kernel
theorem cap_check_2 : ∀ i : Fin 64, check (128+i.val) := by decide +kernel
theorem cap_check_3 : ∀ i : Fin 64, check (192+i.val) := by decide +kernel
theorem cap_check_4 : ∀ i : Fin 64, check (256+i.val) := by decide +kernel
theorem cap_check_5 : ∀ i : Fin 64, check (320+i.val) := by decide +kernel
theorem cap_check_6 : ∀ i : Fin 64, check (384+i.val) := by decide +kernel
theorem cap_check_7 : ∀ i : Fin 64, check (448+i.val) := by decide +kernel
theorem cap_check_8 : ∀ i : Fin 64, check (512+i.val) := by decide +kernel
theorem cap_check_9 : ∀ i : Fin 64, check (576+i.val) := by decide +kernel
theorem cap_check_10 : ∀ i : Fin 64, check (640+i.val) := by decide +kernel
theorem cap_check_11 : ∀ i : Fin 64, check (704+i.val) := by decide +kernel
theorem cap_check_12 : ∀ i : Fin 64, check (768+i.val) := by decide +kernel
theorem cap_check_13 : ∀ i : Fin 64, check (832+i.val) := by decide +kernel
theorem cap_check_14 : ∀ i : Fin 64, check (896+i.val) := by decide +kernel
theorem cap_check_15 : ∀ i : Fin 64, check (960+i.val) := by decide +kernel
theorem cap_check_16 : ∀ i : Fin 64, check (1024+i.val) := by decide +kernel
theorem cap_check_17 : ∀ i : Fin 64, check (1088+i.val) := by decide +kernel
theorem cap_check_18 : ∀ i : Fin 64, check (1152+i.val) := by decide +kernel
theorem cap_check_19 : ∀ i : Fin 64, check (1216+i.val) := by decide +kernel
theorem cap_check_20 : ∀ i : Fin 64, check (1280+i.val) := by decide +kernel
theorem cap_check_21 : ∀ i : Fin 64, check (1344+i.val) := by decide +kernel
theorem cap_check_22 : ∀ i : Fin 64, check (1408+i.val) := by decide +kernel
theorem cap_check_23 : ∀ i : Fin 64, check (1472+i.val) := by decide +kernel
theorem cap_check_24 : ∀ i : Fin 64, check (1536+i.val) := by decide +kernel
theorem cap_check_25 : ∀ i : Fin 64, check (1600+i.val) := by decide +kernel
theorem cap_check_26 : ∀ i : Fin 64, check (1664+i.val) := by decide +kernel
theorem cap_check_27 : ∀ i : Fin 64, check (1728+i.val) := by decide +kernel
theorem cap_check_28 : ∀ i : Fin 64, check (1792+i.val) := by decide +kernel
theorem cap_check_29 : ∀ i : Fin 64, check (1856+i.val) := by decide +kernel
theorem cap_check_30 : ∀ i : Fin 64, check (1920+i.val) := by decide +kernel
theorem cap_check_31 : ∀ i : Fin 64, check (1984+i.val) := by decide +kernel
theorem cap_check_32 : ∀ i : Fin 64, check (2048+i.val) := by decide +kernel
theorem cap_check_33 : ∀ i : Fin 64, check (2112+i.val) := by decide +kernel
theorem cap_check_34 : ∀ i : Fin 64, check (2176+i.val) := by decide +kernel
theorem cap_check_35 : ∀ i : Fin 64, check (2240+i.val) := by decide +kernel
theorem cap_check_36 : ∀ i : Fin 64, check (2304+i.val) := by decide +kernel
theorem cap_check_37 : ∀ i : Fin 64, check (2368+i.val) := by decide +kernel
theorem cap_check_38 : ∀ i : Fin 64, check (2432+i.val) := by decide +kernel
theorem cap_check_39 : ∀ i : Fin 64, check (2496+i.val) := by decide +kernel
theorem cap_check_40 : ∀ i : Fin 64, check (2560+i.val) := by decide +kernel
theorem cap_check_41 : ∀ i : Fin 64, check (2624+i.val) := by decide +kernel
theorem cap_check_42 : ∀ i : Fin 64, check (2688+i.val) := by decide +kernel
theorem cap_check_43 : ∀ i : Fin 64, check (2752+i.val) := by decide +kernel
theorem cap_check_44 : ∀ i : Fin 64, check (2816+i.val) := by decide +kernel
theorem cap_check_45 : ∀ i : Fin 64, check (2880+i.val) := by decide +kernel
theorem cap_check_46 : ∀ i : Fin 64, check (2944+i.val) := by decide +kernel
theorem cap_check_47 : ∀ i : Fin 64, check (3008+i.val) := by decide +kernel
theorem cap_check_48 : ∀ i : Fin 64, check (3072+i.val) := by decide +kernel
theorem cap_check_49 : ∀ i : Fin 64, check (3136+i.val) := by decide +kernel
theorem cap_check_50 : ∀ i : Fin 64, check (3200+i.val) := by decide +kernel
theorem cap_check_51 : ∀ i : Fin 64, check (3264+i.val) := by decide +kernel
theorem cap_check_52 : ∀ i : Fin 64, check (3328+i.val) := by decide +kernel
theorem cap_check_53 : ∀ i : Fin 64, check (3392+i.val) := by decide +kernel
theorem cap_check_54 : ∀ i : Fin 64, check (3456+i.val) := by decide +kernel
theorem cap_check_55 : ∀ i : Fin 64, check (3520+i.val) := by decide +kernel
theorem cap_check_56 : ∀ i : Fin 64, check (3584+i.val) := by decide +kernel
theorem cap_check_57 : ∀ i : Fin 64, check (3648+i.val) := by decide +kernel
theorem cap_check_58 : ∀ i : Fin 64, check (3712+i.val) := by decide +kernel
theorem cap_check_59 : ∀ i : Fin 64, check (3776+i.val) := by decide +kernel
theorem cap_check_60 : ∀ i : Fin 64, check (3840+i.val) := by decide +kernel
theorem cap_check_61 : ∀ i : Fin 64, check (3904+i.val) := by decide +kernel
theorem cap_check_62 : ∀ i : Fin 64, check (3968+i.val) := by decide +kernel
theorem cap_check_63 : ∀ i : Fin 64, check (4032+i.val) := by decide +kernel
theorem cap_check (c : Nat) (hc : c < 4096) : check c := by
  have hdiv : c / 64 < 64 := by omega
  have hmod : c % 64 < 64 := Nat.mod_lt _ (by decide)
  by_cases h : c / 64 = 0
  · have hx := cap_check_0 ⟨c % 64,hmod⟩
    have he : c = 0 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 1
  · have hx := cap_check_1 ⟨c % 64,hmod⟩
    have he : c = 64 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 2
  · have hx := cap_check_2 ⟨c % 64,hmod⟩
    have he : c = 128 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 3
  · have hx := cap_check_3 ⟨c % 64,hmod⟩
    have he : c = 192 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 4
  · have hx := cap_check_4 ⟨c % 64,hmod⟩
    have he : c = 256 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 5
  · have hx := cap_check_5 ⟨c % 64,hmod⟩
    have he : c = 320 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 6
  · have hx := cap_check_6 ⟨c % 64,hmod⟩
    have he : c = 384 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 7
  · have hx := cap_check_7 ⟨c % 64,hmod⟩
    have he : c = 448 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 8
  · have hx := cap_check_8 ⟨c % 64,hmod⟩
    have he : c = 512 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 9
  · have hx := cap_check_9 ⟨c % 64,hmod⟩
    have he : c = 576 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 10
  · have hx := cap_check_10 ⟨c % 64,hmod⟩
    have he : c = 640 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 11
  · have hx := cap_check_11 ⟨c % 64,hmod⟩
    have he : c = 704 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 12
  · have hx := cap_check_12 ⟨c % 64,hmod⟩
    have he : c = 768 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 13
  · have hx := cap_check_13 ⟨c % 64,hmod⟩
    have he : c = 832 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 14
  · have hx := cap_check_14 ⟨c % 64,hmod⟩
    have he : c = 896 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 15
  · have hx := cap_check_15 ⟨c % 64,hmod⟩
    have he : c = 960 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 16
  · have hx := cap_check_16 ⟨c % 64,hmod⟩
    have he : c = 1024 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 17
  · have hx := cap_check_17 ⟨c % 64,hmod⟩
    have he : c = 1088 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 18
  · have hx := cap_check_18 ⟨c % 64,hmod⟩
    have he : c = 1152 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 19
  · have hx := cap_check_19 ⟨c % 64,hmod⟩
    have he : c = 1216 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 20
  · have hx := cap_check_20 ⟨c % 64,hmod⟩
    have he : c = 1280 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 21
  · have hx := cap_check_21 ⟨c % 64,hmod⟩
    have he : c = 1344 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 22
  · have hx := cap_check_22 ⟨c % 64,hmod⟩
    have he : c = 1408 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 23
  · have hx := cap_check_23 ⟨c % 64,hmod⟩
    have he : c = 1472 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 24
  · have hx := cap_check_24 ⟨c % 64,hmod⟩
    have he : c = 1536 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 25
  · have hx := cap_check_25 ⟨c % 64,hmod⟩
    have he : c = 1600 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 26
  · have hx := cap_check_26 ⟨c % 64,hmod⟩
    have he : c = 1664 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 27
  · have hx := cap_check_27 ⟨c % 64,hmod⟩
    have he : c = 1728 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 28
  · have hx := cap_check_28 ⟨c % 64,hmod⟩
    have he : c = 1792 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 29
  · have hx := cap_check_29 ⟨c % 64,hmod⟩
    have he : c = 1856 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 30
  · have hx := cap_check_30 ⟨c % 64,hmod⟩
    have he : c = 1920 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 31
  · have hx := cap_check_31 ⟨c % 64,hmod⟩
    have he : c = 1984 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 32
  · have hx := cap_check_32 ⟨c % 64,hmod⟩
    have he : c = 2048 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 33
  · have hx := cap_check_33 ⟨c % 64,hmod⟩
    have he : c = 2112 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 34
  · have hx := cap_check_34 ⟨c % 64,hmod⟩
    have he : c = 2176 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 35
  · have hx := cap_check_35 ⟨c % 64,hmod⟩
    have he : c = 2240 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 36
  · have hx := cap_check_36 ⟨c % 64,hmod⟩
    have he : c = 2304 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 37
  · have hx := cap_check_37 ⟨c % 64,hmod⟩
    have he : c = 2368 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 38
  · have hx := cap_check_38 ⟨c % 64,hmod⟩
    have he : c = 2432 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 39
  · have hx := cap_check_39 ⟨c % 64,hmod⟩
    have he : c = 2496 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 40
  · have hx := cap_check_40 ⟨c % 64,hmod⟩
    have he : c = 2560 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 41
  · have hx := cap_check_41 ⟨c % 64,hmod⟩
    have he : c = 2624 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 42
  · have hx := cap_check_42 ⟨c % 64,hmod⟩
    have he : c = 2688 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 43
  · have hx := cap_check_43 ⟨c % 64,hmod⟩
    have he : c = 2752 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 44
  · have hx := cap_check_44 ⟨c % 64,hmod⟩
    have he : c = 2816 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 45
  · have hx := cap_check_45 ⟨c % 64,hmod⟩
    have he : c = 2880 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 46
  · have hx := cap_check_46 ⟨c % 64,hmod⟩
    have he : c = 2944 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 47
  · have hx := cap_check_47 ⟨c % 64,hmod⟩
    have he : c = 3008 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 48
  · have hx := cap_check_48 ⟨c % 64,hmod⟩
    have he : c = 3072 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 49
  · have hx := cap_check_49 ⟨c % 64,hmod⟩
    have he : c = 3136 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 50
  · have hx := cap_check_50 ⟨c % 64,hmod⟩
    have he : c = 3200 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 51
  · have hx := cap_check_51 ⟨c % 64,hmod⟩
    have he : c = 3264 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 52
  · have hx := cap_check_52 ⟨c % 64,hmod⟩
    have he : c = 3328 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 53
  · have hx := cap_check_53 ⟨c % 64,hmod⟩
    have he : c = 3392 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 54
  · have hx := cap_check_54 ⟨c % 64,hmod⟩
    have he : c = 3456 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 55
  · have hx := cap_check_55 ⟨c % 64,hmod⟩
    have he : c = 3520 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 56
  · have hx := cap_check_56 ⟨c % 64,hmod⟩
    have he : c = 3584 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 57
  · have hx := cap_check_57 ⟨c % 64,hmod⟩
    have he : c = 3648 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 58
  · have hx := cap_check_58 ⟨c % 64,hmod⟩
    have he : c = 3712 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 59
  · have hx := cap_check_59 ⟨c % 64,hmod⟩
    have he : c = 3776 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 60
  · have hx := cap_check_60 ⟨c % 64,hmod⟩
    have he : c = 3840 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 61
  · have hx := cap_check_61 ⟨c % 64,hmod⟩
    have he : c = 3904 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 62
  · have hx := cap_check_62 ⟨c % 64,hmod⟩
    have he : c = 3968 + c % 64 := by omega
    rw [he]
    exact hx
  by_cases h : c / 64 = 63
  · have hx := cap_check_63 ⟨c % 64,hmod⟩
    have he : c = 4032 + c % 64 := by omega
    rw [he]
    exact hx
  omega

#print axioms cap_check
end RankSixLower
