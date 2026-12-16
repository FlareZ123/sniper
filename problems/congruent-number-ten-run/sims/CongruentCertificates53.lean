import CongruentRat53
import CongruentRunMinima48

/-! Lift the exact natural-number descent certificates to the literal positive
rational-triangle proposition. The finite inputs remain the original pinned
Agent48 theorems; no independent arithmetic assumptions are introduced. -/
noncomputable section
namespace CongruentCertificates53
open CongruentRat53

theorem valid_implies_congruent (D d1 d2 d3 d4 u1 u2 u3 u4 : Nat)
    (h : CongruentRunMinima48.valid D d1 d2 d3 d4 u1 u2 u3 u4) :
    CongruentRat (D : Rat) := by
  obtain ⟨hd1,hd2,hd3,hd4,hu1,hu2,hu3,hu4,hD,hadd,hsub⟩ := h
  have hd1q : (0 : Rat) < d1 := Rat.natCast_pos.mpr hd1
  have hd2q : (0 : Rat) < d2 := Rat.natCast_pos.mpr hd2
  have hd3q : (0 : Rat) < d3 := Rat.natCast_pos.mpr hd3
  have hd4q : (0 : Rat) < d4 := Rat.natCast_pos.mpr hd4
  have hu1q : (0 : Rat) < u1 := Rat.natCast_pos.mpr hu1
  have hu2q : (0 : Rat) < u2 := Rat.natCast_pos.mpr hu2
  have hu3q : (0 : Rat) < u3 := Rat.natCast_pos.mpr hu3
  have hu4q : (0 : Rat) < u4 := Rat.natCast_pos.mpr hu4
  have hDq : (d1 : Rat)*d2*d3*d4 = D := by
    simpa only [Rat.natCast_mul] using congrArg (fun n : Nat => (n : Rat)) hD
  have haddq : (d1 : Rat)*(u1 : Rat)^2 + (d2 : Rat)*(u2 : Rat)^2 =
      (d3 : Rat)*(u3 : Rat)^2 := by
    simpa only [Rat.natCast_add, Rat.natCast_mul, Rat.natCast_pow] using
      congrArg (fun n : Nat => (n : Rat)) hadd
  have hsubq : (d2 : Rat)*(u2 : Rat)^2 + (d4 : Rat)*(u4 : Rat)^2 =
      (d1 : Rat)*(u1 : Rat)^2 := by
    simpa only [Rat.natCast_add, Rat.natCast_mul, Rat.natCast_pow] using
      congrArg (fun n : Nat => (n : Rat)) hsub
  apply triangle_from_factorization
    ((d1 : Rat)*(u1 : Rat)^2) ((d2 : Rat)*(u2 : Rat)^2)
    ((d3 : Rat)*(u3 : Rat)^2) ((d4 : Rat)*(u4 : Rat)^2) (D : Rat)
    ((u1 : Rat)*u2*u3*u4)
  · exact Rat.mul_pos hd1q (Rat.pow_pos hu1q)
  · exact Rat.mul_pos hd2q (Rat.pow_pos hu2q)
  · exact Rat.mul_pos hd4q (Rat.pow_pos hu4q)
  · exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hu1q hu2q) hu3q) hu4q
  · exact haddq
  · grind
  · grind

theorem congruent34 : CongruentRat 34 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c34

theorem congruent137 : CongruentRat 137 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c137

theorem congruent138 : CongruentRat 138 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c138

theorem congruent219 : CongruentRat 219 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c219

theorem congruent866 : CongruentRat 866 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c866

theorem congruent889 : CongruentRat 889 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c889

theorem congruent890 : CongruentRat 890 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c890

theorem congruent1131 : CongruentRat 1131 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c1131

theorem congruent1154 : CongruentRat 1154 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c1154

theorem congruent1155 : CongruentRat 1155 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c1155

theorem congruent1794 : CongruentRat 1794 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c1794

theorem congruent2257 : CongruentRat 2257 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c2257

theorem congruent5195 : CongruentRat 5195 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c5195

theorem congruent5466 : CongruentRat 5466 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c5466

theorem congruent5467 : CongruentRat 5467 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c5467

theorem congruent5473 : CongruentRat 5473 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c5473

theorem congruent5474 : CongruentRat 5474 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c5474

theorem congruent7793 : CongruentRat 7793 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c7793

theorem congruent7795 : CongruentRat 7795 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c7795

theorem congruent7995 : CongruentRat 7995 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c7995

theorem congruent8002 : CongruentRat 8002 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c8002

theorem congruent16147 : CongruentRat 16147 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c16147

theorem congruent16151 : CongruentRat 16151 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c16151

theorem congruent16153 : CongruentRat 16153 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c16153

theorem congruent16154 : CongruentRat 16154 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c16154

theorem congruent20314 : CongruentRat 20314 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c20314

theorem congruent20315 : CongruentRat 20315 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c20315

theorem congruent21958 : CongruentRat 21958 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c21958

theorem congruent60119 : CongruentRat 60119 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c60119

theorem congruent106369 : CongruentRat 106369 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c106369

theorem congruent113099 : CongruentRat 113099 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c113099

theorem congruent113105 : CongruentRat 113105 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c113105

theorem congruent113106 : CongruentRat 113106 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c113106

theorem congruent113107 : CongruentRat 113107 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c113107

theorem congruent113113 : CongruentRat 113113 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c113113

theorem congruent129881 : CongruentRat 129881 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c129881

theorem congruent129882 : CongruentRat 129882 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c129882

theorem congruent129883 : CongruentRat 129883 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c129883

theorem congruent179249 : CongruentRat 179249 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c179249

theorem congruent239330 : CongruentRat 239330 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c239330

theorem congruent239331 : CongruentRat 239331 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c239331

theorem congruent957322 : CongruentRat 957322 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c957322

theorem congruent957323 : CongruentRat 957323 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c957323

theorem congruent1623246 : CongruentRat 1623246 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c1623246

theorem congruent5144919 : CongruentRat 5144919 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c5144919

theorem congruent8477399 : CongruentRat 8477399 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c8477399

theorem congruent8783194 : CongruentRat 8783194 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c8783194

theorem congruent8783195 : CongruentRat 8783195 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c8783195

theorem congruent8783202 : CongruentRat 8783202 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c8783202

theorem congruent8783203 : CongruentRat 8783203 :=
  valid_implies_congruent _ _ _ _ _ _ _ _ _ CongruentRunMinima48.c8783203

/-- The projective point (-15376,-114508668,13) for n=5465 yields these
three literal positive rational sides. This verifies the actual triangle,
independently of treating the cubic equation alone as a congruence claim. -/
theorem congruent5465 : CongruentRat 5465 := by
  refine ⟨923457/1612, 17619160/923457, 853245673601/1488612684, ?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem elliptic5465_triangle_formulas :
    let x : Rat := -15376/169
    let y : Rat := -114508668/2197
    (x^2-5465^2)/y = 923457/1612 ∧
      (2*5465*x)/y = 17619160/923457 ∧
      -(x^2+5465^2)/y = 853245673601/1488612684 := by
  dsimp
  grind

#print axioms valid_implies_congruent
#print axioms congruent34
#print axioms congruent137
#print axioms congruent138
#print axioms congruent219
#print axioms congruent866
#print axioms congruent889
#print axioms congruent890
#print axioms congruent1131
#print axioms congruent1154
#print axioms congruent1155
#print axioms congruent1794
#print axioms congruent2257
#print axioms congruent5195
#print axioms congruent5466
#print axioms congruent5467
#print axioms congruent5473
#print axioms congruent5474
#print axioms congruent7793
#print axioms congruent7795
#print axioms congruent7995
#print axioms congruent8002
#print axioms congruent16147
#print axioms congruent16151
#print axioms congruent16153
#print axioms congruent16154
#print axioms congruent20314
#print axioms congruent20315
#print axioms congruent21958
#print axioms congruent60119
#print axioms congruent106369
#print axioms congruent113099
#print axioms congruent113105
#print axioms congruent113106
#print axioms congruent113107
#print axioms congruent113113
#print axioms congruent129881
#print axioms congruent129882
#print axioms congruent129883
#print axioms congruent179249
#print axioms congruent239330
#print axioms congruent239331
#print axioms congruent957322
#print axioms congruent957323
#print axioms congruent1623246
#print axioms congruent5144919
#print axioms congruent8477399
#print axioms congruent8783194
#print axioms congruent8783195
#print axioms congruent8783202
#print axioms congruent8783203
#print axioms congruent5465
#print axioms elliptic5465_triangle_formulas
end CongruentCertificates53
