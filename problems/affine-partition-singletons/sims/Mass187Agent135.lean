
import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Mass187Agent135

def lights (mask : Nat) : List Nat :=
  (List.range 15).filterMap (fun i => if mask.testBit i then some (i+2) else none)

def derivative (support : List Nat) (z : Nat) : Nat :=
  support.foldl (fun d y => if y == z then d else (d * ((z+17-y)%17))%17) 1

def sq (x : Nat) : Nat := x*x%17

def certificate (mask : Nat) : Bool :=
  let L := lights mask
  if L.length != 7 then true else
    let T := 0 :: 1 :: L
    let d := sq (derivative T (L.headD 0))
    if L.all (fun z => sq (derivative T z) == d) then
      ((d == sq (derivative T 0)) || (d == (13 * sq (derivative T 0))%17)) &&
      ((d == sq (derivative T 1)) || (d == (13 * sq (derivative T 1))%17))
    else true

def block (b : Nat) : Bool :=
  (List.range 128).all (fun r => certificate (128*b+r))

theorem block_0 : block 0 = true := by decide
theorem block_1 : block 1 = true := by decide
theorem block_2 : block 2 = true := by decide
theorem block_3 : block 3 = true := by decide
theorem block_4 : block 4 = true := by decide
theorem block_5 : block 5 = true := by decide
theorem block_6 : block 6 = true := by decide
theorem block_7 : block 7 = true := by decide
theorem block_8 : block 8 = true := by decide
theorem block_9 : block 9 = true := by decide
theorem block_10 : block 10 = true := by decide
theorem block_11 : block 11 = true := by decide
theorem block_12 : block 12 = true := by decide
theorem block_13 : block 13 = true := by decide
theorem block_14 : block 14 = true := by decide
theorem block_15 : block 15 = true := by decide
theorem block_16 : block 16 = true := by decide
theorem block_17 : block 17 = true := by decide
theorem block_18 : block 18 = true := by decide
theorem block_19 : block 19 = true := by decide
theorem block_20 : block 20 = true := by decide
theorem block_21 : block 21 = true := by decide
theorem block_22 : block 22 = true := by decide
theorem block_23 : block 23 = true := by decide
theorem block_24 : block 24 = true := by decide
theorem block_25 : block 25 = true := by decide
theorem block_26 : block 26 = true := by decide
theorem block_27 : block 27 = true := by decide
theorem block_28 : block 28 = true := by decide
theorem block_29 : block 29 = true := by decide
theorem block_30 : block 30 = true := by decide
theorem block_31 : block 31 = true := by decide
theorem block_32 : block 32 = true := by decide
theorem block_33 : block 33 = true := by decide
theorem block_34 : block 34 = true := by decide
theorem block_35 : block 35 = true := by decide
theorem block_36 : block 36 = true := by decide
theorem block_37 : block 37 = true := by decide
theorem block_38 : block 38 = true := by decide
theorem block_39 : block 39 = true := by decide
theorem block_40 : block 40 = true := by decide
theorem block_41 : block 41 = true := by decide
theorem block_42 : block 42 = true := by decide
theorem block_43 : block 43 = true := by decide
theorem block_44 : block 44 = true := by decide
theorem block_45 : block 45 = true := by decide
theorem block_46 : block 46 = true := by decide
theorem block_47 : block 47 = true := by decide
theorem block_48 : block 48 = true := by decide
theorem block_49 : block 49 = true := by decide
theorem block_50 : block 50 = true := by decide
theorem block_51 : block 51 = true := by decide
theorem block_52 : block 52 = true := by decide
theorem block_53 : block 53 = true := by decide
theorem block_54 : block 54 = true := by decide
theorem block_55 : block 55 = true := by decide
theorem block_56 : block 56 = true := by decide
theorem block_57 : block 57 = true := by decide
theorem block_58 : block 58 = true := by decide
theorem block_59 : block 59 = true := by decide
theorem block_60 : block 60 = true := by decide
theorem block_61 : block 61 = true := by decide
theorem block_62 : block 62 = true := by decide
theorem block_63 : block 63 = true := by decide
theorem block_64 : block 64 = true := by decide
theorem block_65 : block 65 = true := by decide
theorem block_66 : block 66 = true := by decide
theorem block_67 : block 67 = true := by decide
theorem block_68 : block 68 = true := by decide
theorem block_69 : block 69 = true := by decide
theorem block_70 : block 70 = true := by decide
theorem block_71 : block 71 = true := by decide
theorem block_72 : block 72 = true := by decide
theorem block_73 : block 73 = true := by decide
theorem block_74 : block 74 = true := by decide
theorem block_75 : block 75 = true := by decide
theorem block_76 : block 76 = true := by decide
theorem block_77 : block 77 = true := by decide
theorem block_78 : block 78 = true := by decide
theorem block_79 : block 79 = true := by decide
theorem block_80 : block 80 = true := by decide
theorem block_81 : block 81 = true := by decide
theorem block_82 : block 82 = true := by decide
theorem block_83 : block 83 = true := by decide
theorem block_84 : block 84 = true := by decide
theorem block_85 : block 85 = true := by decide
theorem block_86 : block 86 = true := by decide
theorem block_87 : block 87 = true := by decide
theorem block_88 : block 88 = true := by decide
theorem block_89 : block 89 = true := by decide
theorem block_90 : block 90 = true := by decide
theorem block_91 : block 91 = true := by decide
theorem block_92 : block 92 = true := by decide
theorem block_93 : block 93 = true := by decide
theorem block_94 : block 94 = true := by decide
theorem block_95 : block 95 = true := by decide
theorem block_96 : block 96 = true := by decide
theorem block_97 : block 97 = true := by decide
theorem block_98 : block 98 = true := by decide
theorem block_99 : block 99 = true := by decide
theorem block_100 : block 100 = true := by decide
theorem block_101 : block 101 = true := by decide
theorem block_102 : block 102 = true := by decide
theorem block_103 : block 103 = true := by decide
theorem block_104 : block 104 = true := by decide
theorem block_105 : block 105 = true := by decide
theorem block_106 : block 106 = true := by decide
theorem block_107 : block 107 = true := by decide
theorem block_108 : block 108 = true := by decide
theorem block_109 : block 109 = true := by decide
theorem block_110 : block 110 = true := by decide
theorem block_111 : block 111 = true := by decide
theorem block_112 : block 112 = true := by decide
theorem block_113 : block 113 = true := by decide
theorem block_114 : block 114 = true := by decide
theorem block_115 : block 115 = true := by decide
theorem block_116 : block 116 = true := by decide
theorem block_117 : block 117 = true := by decide
theorem block_118 : block 118 = true := by decide
theorem block_119 : block 119 = true := by decide
theorem block_120 : block 120 = true := by decide
theorem block_121 : block 121 = true := by decide
theorem block_122 : block 122 = true := by decide
theorem block_123 : block 123 = true := by decide
theorem block_124 : block 124 = true := by decide
theorem block_125 : block 125 = true := by decide
theorem block_126 : block 126 = true := by decide
theorem block_127 : block 127 = true := by decide
theorem block_128 : block 128 = true := by decide
theorem block_129 : block 129 = true := by decide
theorem block_130 : block 130 = true := by decide
theorem block_131 : block 131 = true := by decide
theorem block_132 : block 132 = true := by decide
theorem block_133 : block 133 = true := by decide
theorem block_134 : block 134 = true := by decide
theorem block_135 : block 135 = true := by decide
theorem block_136 : block 136 = true := by decide
theorem block_137 : block 137 = true := by decide
theorem block_138 : block 138 = true := by decide
theorem block_139 : block 139 = true := by decide
theorem block_140 : block 140 = true := by decide
theorem block_141 : block 141 = true := by decide
theorem block_142 : block 142 = true := by decide
theorem block_143 : block 143 = true := by decide
theorem block_144 : block 144 = true := by decide
theorem block_145 : block 145 = true := by decide
theorem block_146 : block 146 = true := by decide
theorem block_147 : block 147 = true := by decide
theorem block_148 : block 148 = true := by decide
theorem block_149 : block 149 = true := by decide
theorem block_150 : block 150 = true := by decide
theorem block_151 : block 151 = true := by decide
theorem block_152 : block 152 = true := by decide
theorem block_153 : block 153 = true := by decide
theorem block_154 : block 154 = true := by decide
theorem block_155 : block 155 = true := by decide
theorem block_156 : block 156 = true := by decide
theorem block_157 : block 157 = true := by decide
theorem block_158 : block 158 = true := by decide
theorem block_159 : block 159 = true := by decide
theorem block_160 : block 160 = true := by decide
theorem block_161 : block 161 = true := by decide
theorem block_162 : block 162 = true := by decide
theorem block_163 : block 163 = true := by decide
theorem block_164 : block 164 = true := by decide
theorem block_165 : block 165 = true := by decide
theorem block_166 : block 166 = true := by decide
theorem block_167 : block 167 = true := by decide
theorem block_168 : block 168 = true := by decide
theorem block_169 : block 169 = true := by decide
theorem block_170 : block 170 = true := by decide
theorem block_171 : block 171 = true := by decide
theorem block_172 : block 172 = true := by decide
theorem block_173 : block 173 = true := by decide
theorem block_174 : block 174 = true := by decide
theorem block_175 : block 175 = true := by decide
theorem block_176 : block 176 = true := by decide
theorem block_177 : block 177 = true := by decide
theorem block_178 : block 178 = true := by decide
theorem block_179 : block 179 = true := by decide
theorem block_180 : block 180 = true := by decide
theorem block_181 : block 181 = true := by decide
theorem block_182 : block 182 = true := by decide
theorem block_183 : block 183 = true := by decide
theorem block_184 : block 184 = true := by decide
theorem block_185 : block 185 = true := by decide
theorem block_186 : block 186 = true := by decide
theorem block_187 : block 187 = true := by decide
theorem block_188 : block 188 = true := by decide
theorem block_189 : block 189 = true := by decide
theorem block_190 : block 190 = true := by decide
theorem block_191 : block 191 = true := by decide
theorem block_192 : block 192 = true := by decide
theorem block_193 : block 193 = true := by decide
theorem block_194 : block 194 = true := by decide
theorem block_195 : block 195 = true := by decide
theorem block_196 : block 196 = true := by decide
theorem block_197 : block 197 = true := by decide
theorem block_198 : block 198 = true := by decide
theorem block_199 : block 199 = true := by decide
theorem block_200 : block 200 = true := by decide
theorem block_201 : block 201 = true := by decide
theorem block_202 : block 202 = true := by decide
theorem block_203 : block 203 = true := by decide
theorem block_204 : block 204 = true := by decide
theorem block_205 : block 205 = true := by decide
theorem block_206 : block 206 = true := by decide
theorem block_207 : block 207 = true := by decide
theorem block_208 : block 208 = true := by decide
theorem block_209 : block 209 = true := by decide
theorem block_210 : block 210 = true := by decide
theorem block_211 : block 211 = true := by decide
theorem block_212 : block 212 = true := by decide
theorem block_213 : block 213 = true := by decide
theorem block_214 : block 214 = true := by decide
theorem block_215 : block 215 = true := by decide
theorem block_216 : block 216 = true := by decide
theorem block_217 : block 217 = true := by decide
theorem block_218 : block 218 = true := by decide
theorem block_219 : block 219 = true := by decide
theorem block_220 : block 220 = true := by decide
theorem block_221 : block 221 = true := by decide
theorem block_222 : block 222 = true := by decide
theorem block_223 : block 223 = true := by decide
theorem block_224 : block 224 = true := by decide
theorem block_225 : block 225 = true := by decide
theorem block_226 : block 226 = true := by decide
theorem block_227 : block 227 = true := by decide
theorem block_228 : block 228 = true := by decide
theorem block_229 : block 229 = true := by decide
theorem block_230 : block 230 = true := by decide
theorem block_231 : block 231 = true := by decide
theorem block_232 : block 232 = true := by decide
theorem block_233 : block 233 = true := by decide
theorem block_234 : block 234 = true := by decide
theorem block_235 : block 235 = true := by decide
theorem block_236 : block 236 = true := by decide
theorem block_237 : block 237 = true := by decide
theorem block_238 : block 238 = true := by decide
theorem block_239 : block 239 = true := by decide
theorem block_240 : block 240 = true := by decide
theorem block_241 : block 241 = true := by decide
theorem block_242 : block 242 = true := by decide
theorem block_243 : block 243 = true := by decide
theorem block_244 : block 244 = true := by decide
theorem block_245 : block 245 = true := by decide
theorem block_246 : block 246 = true := by decide
theorem block_247 : block 247 = true := by decide
theorem block_248 : block 248 = true := by decide
theorem block_249 : block 249 = true := by decide
theorem block_250 : block 250 = true := by decide
theorem block_251 : block 251 = true := by decide
theorem block_252 : block 252 = true := by decide
theorem block_253 : block 253 = true := by decide
theorem block_254 : block 254 = true := by decide
theorem block_255 : block 255 = true := by decide

theorem block_valid (b : Nat) (hb : b < 256) : block b = true := by
  match b with
  | 0 => exact block_0
  | 1 => exact block_1
  | 2 => exact block_2
  | 3 => exact block_3
  | 4 => exact block_4
  | 5 => exact block_5
  | 6 => exact block_6
  | 7 => exact block_7
  | 8 => exact block_8
  | 9 => exact block_9
  | 10 => exact block_10
  | 11 => exact block_11
  | 12 => exact block_12
  | 13 => exact block_13
  | 14 => exact block_14
  | 15 => exact block_15
  | 16 => exact block_16
  | 17 => exact block_17
  | 18 => exact block_18
  | 19 => exact block_19
  | 20 => exact block_20
  | 21 => exact block_21
  | 22 => exact block_22
  | 23 => exact block_23
  | 24 => exact block_24
  | 25 => exact block_25
  | 26 => exact block_26
  | 27 => exact block_27
  | 28 => exact block_28
  | 29 => exact block_29
  | 30 => exact block_30
  | 31 => exact block_31
  | 32 => exact block_32
  | 33 => exact block_33
  | 34 => exact block_34
  | 35 => exact block_35
  | 36 => exact block_36
  | 37 => exact block_37
  | 38 => exact block_38
  | 39 => exact block_39
  | 40 => exact block_40
  | 41 => exact block_41
  | 42 => exact block_42
  | 43 => exact block_43
  | 44 => exact block_44
  | 45 => exact block_45
  | 46 => exact block_46
  | 47 => exact block_47
  | 48 => exact block_48
  | 49 => exact block_49
  | 50 => exact block_50
  | 51 => exact block_51
  | 52 => exact block_52
  | 53 => exact block_53
  | 54 => exact block_54
  | 55 => exact block_55
  | 56 => exact block_56
  | 57 => exact block_57
  | 58 => exact block_58
  | 59 => exact block_59
  | 60 => exact block_60
  | 61 => exact block_61
  | 62 => exact block_62
  | 63 => exact block_63
  | 64 => exact block_64
  | 65 => exact block_65
  | 66 => exact block_66
  | 67 => exact block_67
  | 68 => exact block_68
  | 69 => exact block_69
  | 70 => exact block_70
  | 71 => exact block_71
  | 72 => exact block_72
  | 73 => exact block_73
  | 74 => exact block_74
  | 75 => exact block_75
  | 76 => exact block_76
  | 77 => exact block_77
  | 78 => exact block_78
  | 79 => exact block_79
  | 80 => exact block_80
  | 81 => exact block_81
  | 82 => exact block_82
  | 83 => exact block_83
  | 84 => exact block_84
  | 85 => exact block_85
  | 86 => exact block_86
  | 87 => exact block_87
  | 88 => exact block_88
  | 89 => exact block_89
  | 90 => exact block_90
  | 91 => exact block_91
  | 92 => exact block_92
  | 93 => exact block_93
  | 94 => exact block_94
  | 95 => exact block_95
  | 96 => exact block_96
  | 97 => exact block_97
  | 98 => exact block_98
  | 99 => exact block_99
  | 100 => exact block_100
  | 101 => exact block_101
  | 102 => exact block_102
  | 103 => exact block_103
  | 104 => exact block_104
  | 105 => exact block_105
  | 106 => exact block_106
  | 107 => exact block_107
  | 108 => exact block_108
  | 109 => exact block_109
  | 110 => exact block_110
  | 111 => exact block_111
  | 112 => exact block_112
  | 113 => exact block_113
  | 114 => exact block_114
  | 115 => exact block_115
  | 116 => exact block_116
  | 117 => exact block_117
  | 118 => exact block_118
  | 119 => exact block_119
  | 120 => exact block_120
  | 121 => exact block_121
  | 122 => exact block_122
  | 123 => exact block_123
  | 124 => exact block_124
  | 125 => exact block_125
  | 126 => exact block_126
  | 127 => exact block_127
  | 128 => exact block_128
  | 129 => exact block_129
  | 130 => exact block_130
  | 131 => exact block_131
  | 132 => exact block_132
  | 133 => exact block_133
  | 134 => exact block_134
  | 135 => exact block_135
  | 136 => exact block_136
  | 137 => exact block_137
  | 138 => exact block_138
  | 139 => exact block_139
  | 140 => exact block_140
  | 141 => exact block_141
  | 142 => exact block_142
  | 143 => exact block_143
  | 144 => exact block_144
  | 145 => exact block_145
  | 146 => exact block_146
  | 147 => exact block_147
  | 148 => exact block_148
  | 149 => exact block_149
  | 150 => exact block_150
  | 151 => exact block_151
  | 152 => exact block_152
  | 153 => exact block_153
  | 154 => exact block_154
  | 155 => exact block_155
  | 156 => exact block_156
  | 157 => exact block_157
  | 158 => exact block_158
  | 159 => exact block_159
  | 160 => exact block_160
  | 161 => exact block_161
  | 162 => exact block_162
  | 163 => exact block_163
  | 164 => exact block_164
  | 165 => exact block_165
  | 166 => exact block_166
  | 167 => exact block_167
  | 168 => exact block_168
  | 169 => exact block_169
  | 170 => exact block_170
  | 171 => exact block_171
  | 172 => exact block_172
  | 173 => exact block_173
  | 174 => exact block_174
  | 175 => exact block_175
  | 176 => exact block_176
  | 177 => exact block_177
  | 178 => exact block_178
  | 179 => exact block_179
  | 180 => exact block_180
  | 181 => exact block_181
  | 182 => exact block_182
  | 183 => exact block_183
  | 184 => exact block_184
  | 185 => exact block_185
  | 186 => exact block_186
  | 187 => exact block_187
  | 188 => exact block_188
  | 189 => exact block_189
  | 190 => exact block_190
  | 191 => exact block_191
  | 192 => exact block_192
  | 193 => exact block_193
  | 194 => exact block_194
  | 195 => exact block_195
  | 196 => exact block_196
  | 197 => exact block_197
  | 198 => exact block_198
  | 199 => exact block_199
  | 200 => exact block_200
  | 201 => exact block_201
  | 202 => exact block_202
  | 203 => exact block_203
  | 204 => exact block_204
  | 205 => exact block_205
  | 206 => exact block_206
  | 207 => exact block_207
  | 208 => exact block_208
  | 209 => exact block_209
  | 210 => exact block_210
  | 211 => exact block_211
  | 212 => exact block_212
  | 213 => exact block_213
  | 214 => exact block_214
  | 215 => exact block_215
  | 216 => exact block_216
  | 217 => exact block_217
  | 218 => exact block_218
  | 219 => exact block_219
  | 220 => exact block_220
  | 221 => exact block_221
  | 222 => exact block_222
  | 223 => exact block_223
  | 224 => exact block_224
  | 225 => exact block_225
  | 226 => exact block_226
  | 227 => exact block_227
  | 228 => exact block_228
  | 229 => exact block_229
  | 230 => exact block_230
  | 231 => exact block_231
  | 232 => exact block_232
  | 233 => exact block_233
  | 234 => exact block_234
  | 235 => exact block_235
  | 236 => exact block_236
  | 237 => exact block_237
  | 238 => exact block_238
  | 239 => exact block_239
  | 240 => exact block_240
  | 241 => exact block_241
  | 242 => exact block_242
  | 243 => exact block_243
  | 244 => exact block_244
  | 245 => exact block_245
  | 246 => exact block_246
  | 247 => exact block_247
  | 248 => exact block_248
  | 249 => exact block_249
  | 250 => exact block_250
  | 251 => exact block_251
  | 252 => exact block_252
  | 253 => exact block_253
  | 254 => exact block_254
  | 255 => exact block_255
  | n+256 => omega

theorem normalized_support_at (mask : Nat) (h : mask < 32768) :
    certificate mask = true := by
  have hb : mask / 128 < 256 := by omega
  have hr : mask % 128 < 128 := by omega
  have hx := List.all_eq_true.mp (block_valid (mask / 128) hb) (mask % 128) (List.mem_range.mpr hr)
  change certificate (128 * (mask / 128) + mask % 128) = true at hx
  have he : 128 * (mask / 128) + mask % 128 = mask := by omega
  rw [he] at hx
  exact hx

#print axioms normalized_support_at
end Mass187Agent135
