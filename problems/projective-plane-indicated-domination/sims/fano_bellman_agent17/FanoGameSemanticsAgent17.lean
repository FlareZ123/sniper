import FanoBellmanCertificateAgent17
set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

/- This companion imports every frozen Bellman chunk; it does not reprove them. -/
theorem row_of_chunk (a k : Nat) (hk : k < 128)
    (h : checkChunk a 128 = true) : value (a+k) = bellman (a+k) := by
  have hh := List.all_eq_true.mp h k (List.mem_range.mpr hk)
  simpa [checkRow] using hh

theorem certified_bellman (u : Nat) (hu : u < 16384) : value u = bellman u := by
  by_cases h64 : u < 8192
  ·
    by_cases h32 : u < 4096
    ·
      by_cases h16 : u < 2048
      ·
        by_cases h8 : u < 1024
        ·
          by_cases h4 : u < 512
          ·
            by_cases h2 : u < 256
            ·
              by_cases h1 : u < 128
              ·
                have h := row_of_chunk 0 (u-0) (by omega) chunk_000
                have he : 0 + (u-0) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 128 (u-128) (by omega) chunk_001
                have he : 128 + (u-128) = u := by omega
                simpa only [he] using h
            ·
              by_cases h3 : u < 384
              ·
                have h := row_of_chunk 256 (u-256) (by omega) chunk_002
                have he : 256 + (u-256) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 384 (u-384) (by omega) chunk_003
                have he : 384 + (u-384) = u := by omega
                simpa only [he] using h
          ·
            by_cases h6 : u < 768
            ·
              by_cases h5 : u < 640
              ·
                have h := row_of_chunk 512 (u-512) (by omega) chunk_004
                have he : 512 + (u-512) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 640 (u-640) (by omega) chunk_005
                have he : 640 + (u-640) = u := by omega
                simpa only [he] using h
            ·
              by_cases h7 : u < 896
              ·
                have h := row_of_chunk 768 (u-768) (by omega) chunk_006
                have he : 768 + (u-768) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 896 (u-896) (by omega) chunk_007
                have he : 896 + (u-896) = u := by omega
                simpa only [he] using h
        ·
          by_cases h12 : u < 1536
          ·
            by_cases h10 : u < 1280
            ·
              by_cases h9 : u < 1152
              ·
                have h := row_of_chunk 1024 (u-1024) (by omega) chunk_008
                have he : 1024 + (u-1024) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 1152 (u-1152) (by omega) chunk_009
                have he : 1152 + (u-1152) = u := by omega
                simpa only [he] using h
            ·
              by_cases h11 : u < 1408
              ·
                have h := row_of_chunk 1280 (u-1280) (by omega) chunk_010
                have he : 1280 + (u-1280) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 1408 (u-1408) (by omega) chunk_011
                have he : 1408 + (u-1408) = u := by omega
                simpa only [he] using h
          ·
            by_cases h14 : u < 1792
            ·
              by_cases h13 : u < 1664
              ·
                have h := row_of_chunk 1536 (u-1536) (by omega) chunk_012
                have he : 1536 + (u-1536) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 1664 (u-1664) (by omega) chunk_013
                have he : 1664 + (u-1664) = u := by omega
                simpa only [he] using h
            ·
              by_cases h15 : u < 1920
              ·
                have h := row_of_chunk 1792 (u-1792) (by omega) chunk_014
                have he : 1792 + (u-1792) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 1920 (u-1920) (by omega) chunk_015
                have he : 1920 + (u-1920) = u := by omega
                simpa only [he] using h
      ·
        by_cases h24 : u < 3072
        ·
          by_cases h20 : u < 2560
          ·
            by_cases h18 : u < 2304
            ·
              by_cases h17 : u < 2176
              ·
                have h := row_of_chunk 2048 (u-2048) (by omega) chunk_016
                have he : 2048 + (u-2048) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 2176 (u-2176) (by omega) chunk_017
                have he : 2176 + (u-2176) = u := by omega
                simpa only [he] using h
            ·
              by_cases h19 : u < 2432
              ·
                have h := row_of_chunk 2304 (u-2304) (by omega) chunk_018
                have he : 2304 + (u-2304) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 2432 (u-2432) (by omega) chunk_019
                have he : 2432 + (u-2432) = u := by omega
                simpa only [he] using h
          ·
            by_cases h22 : u < 2816
            ·
              by_cases h21 : u < 2688
              ·
                have h := row_of_chunk 2560 (u-2560) (by omega) chunk_020
                have he : 2560 + (u-2560) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 2688 (u-2688) (by omega) chunk_021
                have he : 2688 + (u-2688) = u := by omega
                simpa only [he] using h
            ·
              by_cases h23 : u < 2944
              ·
                have h := row_of_chunk 2816 (u-2816) (by omega) chunk_022
                have he : 2816 + (u-2816) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 2944 (u-2944) (by omega) chunk_023
                have he : 2944 + (u-2944) = u := by omega
                simpa only [he] using h
        ·
          by_cases h28 : u < 3584
          ·
            by_cases h26 : u < 3328
            ·
              by_cases h25 : u < 3200
              ·
                have h := row_of_chunk 3072 (u-3072) (by omega) chunk_024
                have he : 3072 + (u-3072) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 3200 (u-3200) (by omega) chunk_025
                have he : 3200 + (u-3200) = u := by omega
                simpa only [he] using h
            ·
              by_cases h27 : u < 3456
              ·
                have h := row_of_chunk 3328 (u-3328) (by omega) chunk_026
                have he : 3328 + (u-3328) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 3456 (u-3456) (by omega) chunk_027
                have he : 3456 + (u-3456) = u := by omega
                simpa only [he] using h
          ·
            by_cases h30 : u < 3840
            ·
              by_cases h29 : u < 3712
              ·
                have h := row_of_chunk 3584 (u-3584) (by omega) chunk_028
                have he : 3584 + (u-3584) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 3712 (u-3712) (by omega) chunk_029
                have he : 3712 + (u-3712) = u := by omega
                simpa only [he] using h
            ·
              by_cases h31 : u < 3968
              ·
                have h := row_of_chunk 3840 (u-3840) (by omega) chunk_030
                have he : 3840 + (u-3840) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 3968 (u-3968) (by omega) chunk_031
                have he : 3968 + (u-3968) = u := by omega
                simpa only [he] using h
    ·
      by_cases h48 : u < 6144
      ·
        by_cases h40 : u < 5120
        ·
          by_cases h36 : u < 4608
          ·
            by_cases h34 : u < 4352
            ·
              by_cases h33 : u < 4224
              ·
                have h := row_of_chunk 4096 (u-4096) (by omega) chunk_032
                have he : 4096 + (u-4096) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 4224 (u-4224) (by omega) chunk_033
                have he : 4224 + (u-4224) = u := by omega
                simpa only [he] using h
            ·
              by_cases h35 : u < 4480
              ·
                have h := row_of_chunk 4352 (u-4352) (by omega) chunk_034
                have he : 4352 + (u-4352) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 4480 (u-4480) (by omega) chunk_035
                have he : 4480 + (u-4480) = u := by omega
                simpa only [he] using h
          ·
            by_cases h38 : u < 4864
            ·
              by_cases h37 : u < 4736
              ·
                have h := row_of_chunk 4608 (u-4608) (by omega) chunk_036
                have he : 4608 + (u-4608) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 4736 (u-4736) (by omega) chunk_037
                have he : 4736 + (u-4736) = u := by omega
                simpa only [he] using h
            ·
              by_cases h39 : u < 4992
              ·
                have h := row_of_chunk 4864 (u-4864) (by omega) chunk_038
                have he : 4864 + (u-4864) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 4992 (u-4992) (by omega) chunk_039
                have he : 4992 + (u-4992) = u := by omega
                simpa only [he] using h
        ·
          by_cases h44 : u < 5632
          ·
            by_cases h42 : u < 5376
            ·
              by_cases h41 : u < 5248
              ·
                have h := row_of_chunk 5120 (u-5120) (by omega) chunk_040
                have he : 5120 + (u-5120) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 5248 (u-5248) (by omega) chunk_041
                have he : 5248 + (u-5248) = u := by omega
                simpa only [he] using h
            ·
              by_cases h43 : u < 5504
              ·
                have h := row_of_chunk 5376 (u-5376) (by omega) chunk_042
                have he : 5376 + (u-5376) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 5504 (u-5504) (by omega) chunk_043
                have he : 5504 + (u-5504) = u := by omega
                simpa only [he] using h
          ·
            by_cases h46 : u < 5888
            ·
              by_cases h45 : u < 5760
              ·
                have h := row_of_chunk 5632 (u-5632) (by omega) chunk_044
                have he : 5632 + (u-5632) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 5760 (u-5760) (by omega) chunk_045
                have he : 5760 + (u-5760) = u := by omega
                simpa only [he] using h
            ·
              by_cases h47 : u < 6016
              ·
                have h := row_of_chunk 5888 (u-5888) (by omega) chunk_046
                have he : 5888 + (u-5888) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 6016 (u-6016) (by omega) chunk_047
                have he : 6016 + (u-6016) = u := by omega
                simpa only [he] using h
      ·
        by_cases h56 : u < 7168
        ·
          by_cases h52 : u < 6656
          ·
            by_cases h50 : u < 6400
            ·
              by_cases h49 : u < 6272
              ·
                have h := row_of_chunk 6144 (u-6144) (by omega) chunk_048
                have he : 6144 + (u-6144) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 6272 (u-6272) (by omega) chunk_049
                have he : 6272 + (u-6272) = u := by omega
                simpa only [he] using h
            ·
              by_cases h51 : u < 6528
              ·
                have h := row_of_chunk 6400 (u-6400) (by omega) chunk_050
                have he : 6400 + (u-6400) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 6528 (u-6528) (by omega) chunk_051
                have he : 6528 + (u-6528) = u := by omega
                simpa only [he] using h
          ·
            by_cases h54 : u < 6912
            ·
              by_cases h53 : u < 6784
              ·
                have h := row_of_chunk 6656 (u-6656) (by omega) chunk_052
                have he : 6656 + (u-6656) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 6784 (u-6784) (by omega) chunk_053
                have he : 6784 + (u-6784) = u := by omega
                simpa only [he] using h
            ·
              by_cases h55 : u < 7040
              ·
                have h := row_of_chunk 6912 (u-6912) (by omega) chunk_054
                have he : 6912 + (u-6912) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 7040 (u-7040) (by omega) chunk_055
                have he : 7040 + (u-7040) = u := by omega
                simpa only [he] using h
        ·
          by_cases h60 : u < 7680
          ·
            by_cases h58 : u < 7424
            ·
              by_cases h57 : u < 7296
              ·
                have h := row_of_chunk 7168 (u-7168) (by omega) chunk_056
                have he : 7168 + (u-7168) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 7296 (u-7296) (by omega) chunk_057
                have he : 7296 + (u-7296) = u := by omega
                simpa only [he] using h
            ·
              by_cases h59 : u < 7552
              ·
                have h := row_of_chunk 7424 (u-7424) (by omega) chunk_058
                have he : 7424 + (u-7424) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 7552 (u-7552) (by omega) chunk_059
                have he : 7552 + (u-7552) = u := by omega
                simpa only [he] using h
          ·
            by_cases h62 : u < 7936
            ·
              by_cases h61 : u < 7808
              ·
                have h := row_of_chunk 7680 (u-7680) (by omega) chunk_060
                have he : 7680 + (u-7680) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 7808 (u-7808) (by omega) chunk_061
                have he : 7808 + (u-7808) = u := by omega
                simpa only [he] using h
            ·
              by_cases h63 : u < 8064
              ·
                have h := row_of_chunk 7936 (u-7936) (by omega) chunk_062
                have he : 7936 + (u-7936) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 8064 (u-8064) (by omega) chunk_063
                have he : 8064 + (u-8064) = u := by omega
                simpa only [he] using h
  ·
    by_cases h96 : u < 12288
    ·
      by_cases h80 : u < 10240
      ·
        by_cases h72 : u < 9216
        ·
          by_cases h68 : u < 8704
          ·
            by_cases h66 : u < 8448
            ·
              by_cases h65 : u < 8320
              ·
                have h := row_of_chunk 8192 (u-8192) (by omega) chunk_064
                have he : 8192 + (u-8192) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 8320 (u-8320) (by omega) chunk_065
                have he : 8320 + (u-8320) = u := by omega
                simpa only [he] using h
            ·
              by_cases h67 : u < 8576
              ·
                have h := row_of_chunk 8448 (u-8448) (by omega) chunk_066
                have he : 8448 + (u-8448) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 8576 (u-8576) (by omega) chunk_067
                have he : 8576 + (u-8576) = u := by omega
                simpa only [he] using h
          ·
            by_cases h70 : u < 8960
            ·
              by_cases h69 : u < 8832
              ·
                have h := row_of_chunk 8704 (u-8704) (by omega) chunk_068
                have he : 8704 + (u-8704) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 8832 (u-8832) (by omega) chunk_069
                have he : 8832 + (u-8832) = u := by omega
                simpa only [he] using h
            ·
              by_cases h71 : u < 9088
              ·
                have h := row_of_chunk 8960 (u-8960) (by omega) chunk_070
                have he : 8960 + (u-8960) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 9088 (u-9088) (by omega) chunk_071
                have he : 9088 + (u-9088) = u := by omega
                simpa only [he] using h
        ·
          by_cases h76 : u < 9728
          ·
            by_cases h74 : u < 9472
            ·
              by_cases h73 : u < 9344
              ·
                have h := row_of_chunk 9216 (u-9216) (by omega) chunk_072
                have he : 9216 + (u-9216) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 9344 (u-9344) (by omega) chunk_073
                have he : 9344 + (u-9344) = u := by omega
                simpa only [he] using h
            ·
              by_cases h75 : u < 9600
              ·
                have h := row_of_chunk 9472 (u-9472) (by omega) chunk_074
                have he : 9472 + (u-9472) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 9600 (u-9600) (by omega) chunk_075
                have he : 9600 + (u-9600) = u := by omega
                simpa only [he] using h
          ·
            by_cases h78 : u < 9984
            ·
              by_cases h77 : u < 9856
              ·
                have h := row_of_chunk 9728 (u-9728) (by omega) chunk_076
                have he : 9728 + (u-9728) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 9856 (u-9856) (by omega) chunk_077
                have he : 9856 + (u-9856) = u := by omega
                simpa only [he] using h
            ·
              by_cases h79 : u < 10112
              ·
                have h := row_of_chunk 9984 (u-9984) (by omega) chunk_078
                have he : 9984 + (u-9984) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 10112 (u-10112) (by omega) chunk_079
                have he : 10112 + (u-10112) = u := by omega
                simpa only [he] using h
      ·
        by_cases h88 : u < 11264
        ·
          by_cases h84 : u < 10752
          ·
            by_cases h82 : u < 10496
            ·
              by_cases h81 : u < 10368
              ·
                have h := row_of_chunk 10240 (u-10240) (by omega) chunk_080
                have he : 10240 + (u-10240) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 10368 (u-10368) (by omega) chunk_081
                have he : 10368 + (u-10368) = u := by omega
                simpa only [he] using h
            ·
              by_cases h83 : u < 10624
              ·
                have h := row_of_chunk 10496 (u-10496) (by omega) chunk_082
                have he : 10496 + (u-10496) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 10624 (u-10624) (by omega) chunk_083
                have he : 10624 + (u-10624) = u := by omega
                simpa only [he] using h
          ·
            by_cases h86 : u < 11008
            ·
              by_cases h85 : u < 10880
              ·
                have h := row_of_chunk 10752 (u-10752) (by omega) chunk_084
                have he : 10752 + (u-10752) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 10880 (u-10880) (by omega) chunk_085
                have he : 10880 + (u-10880) = u := by omega
                simpa only [he] using h
            ·
              by_cases h87 : u < 11136
              ·
                have h := row_of_chunk 11008 (u-11008) (by omega) chunk_086
                have he : 11008 + (u-11008) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 11136 (u-11136) (by omega) chunk_087
                have he : 11136 + (u-11136) = u := by omega
                simpa only [he] using h
        ·
          by_cases h92 : u < 11776
          ·
            by_cases h90 : u < 11520
            ·
              by_cases h89 : u < 11392
              ·
                have h := row_of_chunk 11264 (u-11264) (by omega) chunk_088
                have he : 11264 + (u-11264) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 11392 (u-11392) (by omega) chunk_089
                have he : 11392 + (u-11392) = u := by omega
                simpa only [he] using h
            ·
              by_cases h91 : u < 11648
              ·
                have h := row_of_chunk 11520 (u-11520) (by omega) chunk_090
                have he : 11520 + (u-11520) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 11648 (u-11648) (by omega) chunk_091
                have he : 11648 + (u-11648) = u := by omega
                simpa only [he] using h
          ·
            by_cases h94 : u < 12032
            ·
              by_cases h93 : u < 11904
              ·
                have h := row_of_chunk 11776 (u-11776) (by omega) chunk_092
                have he : 11776 + (u-11776) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 11904 (u-11904) (by omega) chunk_093
                have he : 11904 + (u-11904) = u := by omega
                simpa only [he] using h
            ·
              by_cases h95 : u < 12160
              ·
                have h := row_of_chunk 12032 (u-12032) (by omega) chunk_094
                have he : 12032 + (u-12032) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 12160 (u-12160) (by omega) chunk_095
                have he : 12160 + (u-12160) = u := by omega
                simpa only [he] using h
    ·
      by_cases h112 : u < 14336
      ·
        by_cases h104 : u < 13312
        ·
          by_cases h100 : u < 12800
          ·
            by_cases h98 : u < 12544
            ·
              by_cases h97 : u < 12416
              ·
                have h := row_of_chunk 12288 (u-12288) (by omega) chunk_096
                have he : 12288 + (u-12288) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 12416 (u-12416) (by omega) chunk_097
                have he : 12416 + (u-12416) = u := by omega
                simpa only [he] using h
            ·
              by_cases h99 : u < 12672
              ·
                have h := row_of_chunk 12544 (u-12544) (by omega) chunk_098
                have he : 12544 + (u-12544) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 12672 (u-12672) (by omega) chunk_099
                have he : 12672 + (u-12672) = u := by omega
                simpa only [he] using h
          ·
            by_cases h102 : u < 13056
            ·
              by_cases h101 : u < 12928
              ·
                have h := row_of_chunk 12800 (u-12800) (by omega) chunk_100
                have he : 12800 + (u-12800) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 12928 (u-12928) (by omega) chunk_101
                have he : 12928 + (u-12928) = u := by omega
                simpa only [he] using h
            ·
              by_cases h103 : u < 13184
              ·
                have h := row_of_chunk 13056 (u-13056) (by omega) chunk_102
                have he : 13056 + (u-13056) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 13184 (u-13184) (by omega) chunk_103
                have he : 13184 + (u-13184) = u := by omega
                simpa only [he] using h
        ·
          by_cases h108 : u < 13824
          ·
            by_cases h106 : u < 13568
            ·
              by_cases h105 : u < 13440
              ·
                have h := row_of_chunk 13312 (u-13312) (by omega) chunk_104
                have he : 13312 + (u-13312) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 13440 (u-13440) (by omega) chunk_105
                have he : 13440 + (u-13440) = u := by omega
                simpa only [he] using h
            ·
              by_cases h107 : u < 13696
              ·
                have h := row_of_chunk 13568 (u-13568) (by omega) chunk_106
                have he : 13568 + (u-13568) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 13696 (u-13696) (by omega) chunk_107
                have he : 13696 + (u-13696) = u := by omega
                simpa only [he] using h
          ·
            by_cases h110 : u < 14080
            ·
              by_cases h109 : u < 13952
              ·
                have h := row_of_chunk 13824 (u-13824) (by omega) chunk_108
                have he : 13824 + (u-13824) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 13952 (u-13952) (by omega) chunk_109
                have he : 13952 + (u-13952) = u := by omega
                simpa only [he] using h
            ·
              by_cases h111 : u < 14208
              ·
                have h := row_of_chunk 14080 (u-14080) (by omega) chunk_110
                have he : 14080 + (u-14080) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 14208 (u-14208) (by omega) chunk_111
                have he : 14208 + (u-14208) = u := by omega
                simpa only [he] using h
      ·
        by_cases h120 : u < 15360
        ·
          by_cases h116 : u < 14848
          ·
            by_cases h114 : u < 14592
            ·
              by_cases h113 : u < 14464
              ·
                have h := row_of_chunk 14336 (u-14336) (by omega) chunk_112
                have he : 14336 + (u-14336) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 14464 (u-14464) (by omega) chunk_113
                have he : 14464 + (u-14464) = u := by omega
                simpa only [he] using h
            ·
              by_cases h115 : u < 14720
              ·
                have h := row_of_chunk 14592 (u-14592) (by omega) chunk_114
                have he : 14592 + (u-14592) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 14720 (u-14720) (by omega) chunk_115
                have he : 14720 + (u-14720) = u := by omega
                simpa only [he] using h
          ·
            by_cases h118 : u < 15104
            ·
              by_cases h117 : u < 14976
              ·
                have h := row_of_chunk 14848 (u-14848) (by omega) chunk_116
                have he : 14848 + (u-14848) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 14976 (u-14976) (by omega) chunk_117
                have he : 14976 + (u-14976) = u := by omega
                simpa only [he] using h
            ·
              by_cases h119 : u < 15232
              ·
                have h := row_of_chunk 15104 (u-15104) (by omega) chunk_118
                have he : 15104 + (u-15104) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 15232 (u-15232) (by omega) chunk_119
                have he : 15232 + (u-15232) = u := by omega
                simpa only [he] using h
        ·
          by_cases h124 : u < 15872
          ·
            by_cases h122 : u < 15616
            ·
              by_cases h121 : u < 15488
              ·
                have h := row_of_chunk 15360 (u-15360) (by omega) chunk_120
                have he : 15360 + (u-15360) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 15488 (u-15488) (by omega) chunk_121
                have he : 15488 + (u-15488) = u := by omega
                simpa only [he] using h
            ·
              by_cases h123 : u < 15744
              ·
                have h := row_of_chunk 15616 (u-15616) (by omega) chunk_122
                have he : 15616 + (u-15616) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 15744 (u-15744) (by omega) chunk_123
                have he : 15744 + (u-15744) = u := by omega
                simpa only [he] using h
          ·
            by_cases h126 : u < 16128
            ·
              by_cases h125 : u < 16000
              ·
                have h := row_of_chunk 15872 (u-15872) (by omega) chunk_124
                have he : 15872 + (u-15872) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 16000 (u-16000) (by omega) chunk_125
                have he : 16000 + (u-16000) = u := by omega
                simpa only [he] using h
            ·
              by_cases h127 : u < 16256
              ·
                have h := row_of_chunk 16128 (u-16128) (by omega) chunk_126
                have he : 16128 + (u-16128) = u := by omega
                simpa only [he] using h
              ·
                have h := row_of_chunk 16256 (u-16256) (by omega) chunk_127
                have he : 16256 + (u-16256) = u := by omega
                simpa only [he] using h

-- Only the inexpensive table-range bound is newly evaluated; no Bellman row is rerun.
theorem values_below_cap_check :
    (List.range 16384).all (fun u => decide (value u < 14)) = true := by
  decide +kernel

theorem values_below_cap (u : Nat) (hu : u < 16384) : value u < 14 := by
  have h := List.all_eq_true.mp values_below_cap_check u (List.mem_range.mpr hu)
  simpa using h

def clearVertex (u k : Nat) : Nat := if hasBit u k then u - (1 <<< k) else u

theorem clearVertex_le (u k : Nat) : clearVertex u k ≤ u := by
  unfold clearVertex
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem clearVertex_lt (u k : Nat) (h : hasBit u k = true) : clearVertex u k < u := by
  have hu : 0 < u := by
    have hn : u ≠ 0 := by
      intro hz
      simp [hz, hasBit] at h
    omega
  have hk : 0 < (1 : Nat) <<< k := Nat.shiftLeft_pos_iff.mpr (by decide)
  simpa [clearVertex, h] using Nat.sub_lt hu hk

theorem clearList_le (xs : List Nat) (u : Nat) : xs.foldl clearVertex u ≤ u := by
  induction xs generalizing u with
  | nil => simp
  | cons k xs ih =>
    exact Nat.le_trans (ih (clearVertex u k)) (clearVertex_le u k)

theorem clearList_lt (xs : List Nat) (u i : Nat)
    (hi : i ∈ xs) (hb : hasBit u i = true) : xs.foldl clearVertex u < u := by
  induction xs generalizing u with
  | nil => simp at hi
  | cons k xs ih =>
    simp only [List.mem_cons] at hi
    simp only [List.foldl_cons]
    by_cases hc : hasBit u k = true
    · exact Nat.lt_of_le_of_lt (clearList_le xs (clearVertex u k)) (clearVertex_lt u k hc)
    · have he : clearVertex u k = u := by simp [clearVertex, hc]
      rw [he]
      rcases hi with hi | hi
      · subst k; contradiction
      · exact ih u hi hb

-- A small finite symmetry fact for the fourteen neighborhoods, not a state enumeration.
theorem reply_symmetry_check :
    (List.range 14).all (fun i => (replies i).all (fun j => (replies j).contains i)) = true := by
  decide +kernel

theorem reply_symmetric (i j : Nat) (hi : i < 14) (hj : j ∈ replies i) : i ∈ replies j := by
  have h := List.all_eq_true.mp reply_symmetry_check i (List.mem_range.mpr hi)
  have h' := List.all_eq_true.mp h j hj
  simpa using h'

theorem legal_child_lt (u i j : Nat) (hi : i < 14)
    (hb : hasBit u i = true) (hj : j ∈ replies i) : child u j < u := by
  exact clearList_lt (replies j) u i (reply_symmetric i j hi hj) hb

def legalIndications (u : Nat) : List Nat := (List.range 14).filter (hasBit u)
def replyScore (f : Nat → Nat) (u i : Nat) : Nat :=
  (replies i).foldl (fun m j => max m (f (child u j))) 0

def moveScores (f : Nat → Nat) (u : Nat) : List Nat :=
  (legalIndications u).map (fun i => 1 + replyScore f u i)

theorem fold_congr_on {α β : Type} (xs : List α) (f g : β → α → β)
    (h : ∀ x ∈ xs, ∀ b, f b x = g b x) (b : β) : xs.foldl f b = xs.foldl g b := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [h x (by simp) b]
    apply ih
    intro y hy b
    exact h y (by simp [hy]) b

theorem moveScores_congr (f g : Nat → Nat) (u : Nat)
    (h : ∀ i ∈ legalIndications u, ∀ j ∈ replies i, f (child u j) = g (child u j)) :
    moveScores f u = moveScores g u := by
  apply List.map_congr_left
  intro i hi
  congr 1
  apply fold_congr_on
  intro j hj m
  rw [h i hi j hj]

theorem bellman_as_scores (u : Nat) :
    bellman u = if u = 0 then 0 else (moveScores value u).foldl min 14 := by
  simp [bellman, moveScores, legalIndications, replyScore, replyMaximum,
    List.foldl_map, List.foldl_filter]

theorem fold_min_bridge (xs : List Nat) (a b : Nat) :
    xs.foldl min (min a b) = min a (xs.foldl min b) := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [Nat.min_assoc]
    exact ih (min b x)

theorem actual_min_of_below_cap (xs : List Nat) (h : xs.foldl min 14 < 14) :
    xs.min?.getD 0 = xs.foldl min 14 := by
  cases xs with
  | nil => simp at h
  | cons x xs =>
    simp only [List.min?_cons', Option.getD_some, List.foldl_cons]
    have he := fold_min_bridge xs 14 x
    simp only [List.foldl_cons] at h
    rw [he] at h ⊢
    omega

/-- Literal minimum over legal indications and maximum over all legal closed-neighborhood
replies, using well-founded recursion on the numeric undominated mask. The guard supplies
Lean's termination proof; legal_child_lt proves that no legal move ever takes its fallback. -/
def gameValue (u : Nat) : Nat :=
  if u = 0 then 0 else
    (moveScores (fun w => if _h : w < u then gameValue w else 0) u).min?.getD 0
termination_by u

theorem gameValue_recursion (u : Nat) :
    gameValue u = if u = 0 then 0 else (moveScores gameValue u).min?.getD 0 := by
  rw [gameValue.eq_def]
  congr 1
  apply congrArg (fun xs : List Nat => xs.min?.getD 0)
  apply moveScores_congr
  intro i hi j hj
  have hh := List.mem_filter.mp hi
  have hc := legal_child_lt u i j (List.mem_range.mp hh.1) hh.2 hj
  simp [hc]

theorem gameValue_eq_certified (u : Nat) (hu : u < 16384) : gameValue u = value u := by
  induction u using Nat.strongRecOn with
  | ind u ih =>
    by_cases hz : u = 0
    · subst u
      simpa [gameValue] using empty_value.symm
    · rw [gameValue_recursion, ite_eq_right hz]
      have hs : moveScores gameValue u = moveScores value u := by
        apply moveScores_congr
        intro i hi j hj
        have hh := List.mem_filter.mp hi
        have hc := legal_child_lt u i j (List.mem_range.mp hh.1) hh.2 hj
        exact ih (child u j) hc (by omega)
      rw [hs]
      have hr := certified_bellman u hu
      rw [bellman_as_scores, ite_eq_right hz] at hr
      have hb : (moveScores value u).foldl min 14 < 14 := by
        rw [←hr]
        exact values_below_cap u hu
      rw [actual_min_of_below_cap _ hb, ←hr]

/-- The ordinary (uncapped) legal-game minimax equation on valid masks. -/
def LegalMinimax (f : Nat → Nat) : Prop :=
  ∀ u, u < 16384 →
    f u = if u = 0 then 0 else (moveScores f u).min?.getD 0

theorem gameValue_is_legalMinimax : LegalMinimax gameValue := by
  intro u _hu
  exact gameValue_recursion u

theorem legalMinimax_unique (f : Nat → Nat) (hf : LegalMinimax f)
    (u : Nat) (hu : u < 16384) : f u = gameValue u := by
  induction u using Nat.strongRecOn with
  | ind u ih =>
    rw [hf u hu, gameValue_recursion u]
    by_cases hz : u = 0
    · simp only [hz, ite_true]
    · simp only [ite_eq_right hz]
      apply congrArg (fun xs : List Nat => xs.min?.getD 0)
      apply moveScores_congr
      intro i hi j hj
      have hh := List.mem_filter.mp hi
      have hc := legal_child_lt u i j (List.mem_range.mp hh.1) hh.2 hj
      exact ih (child u j) hc (by omega)

theorem legalIndications_nonempty (u : Nat) (hu : u < 16384) (hne : u ≠ 0) :
    legalIndications u ≠ [] := by
  intro he
  have hr := certified_bellman u hu
  rw [bellman_as_scores, ite_eq_right hne] at hr
  have hv : value u = 14 := by simpa [moveScores, he] using hr
  have hb := values_below_cap u hu
  omega

theorem reply_self_check :
    (List.range 14).all (fun i => (replies i).contains i) = true := by
  decide +kernel

theorem reply_self (i : Nat) (hi : i < 14) : i ∈ replies i := by
  have h := List.all_eq_true.mp reply_self_check i (List.mem_range.mpr hi)
  simpa using h

theorem actual_full_game_value : gameValue 16383 = 8 := by
  rw [gameValue_eq_certified 16383 (by decide), full_value]

#print axioms legal_child_lt
#print axioms certified_bellman
#print axioms gameValue_recursion
#print axioms gameValue_eq_certified
#print axioms values_below_cap_check
#print axioms legalMinimax_unique
#print axioms legalIndications_nonempty
#print axioms actual_full_game_value
end FanoGameCertificateAgent17
