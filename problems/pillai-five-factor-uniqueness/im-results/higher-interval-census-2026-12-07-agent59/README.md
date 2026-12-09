# Exact disjoint continuation of the fourth-minimum interval

**Evidence class:** author-level exact computation; independent mathematical and computational review pending.

The original divisibility condition is n | P(n)+1, where P(n)=sum_(j=1)^n gcd(j,n). This report completes the remaining v6 task suffixes for the disjoint interval N2 < n <= 10^25, with N2=8193613126657808805087106, L=N2+1=8193613126657808805087107, and N=10^25.

- Source workflow run: 47867827978 (https://github.com/FlareZ123/sniper/actions/runs/47867827978)
- Frozen source commit: efb799528fb923c9ec11ed4059de6889e3dbfd18
- New task ranges: 17 disjoint half-open ranges, 17,693 tasks
- New task distribution: k=8 16,715; k=9 498; k=10 480
- Candidate hits: 0
- Status: No candidate was found in the completed ranges.

Every artifact was checked against its exact selected range and full collected task total. Each range has exactly the expected number of unique TASK DONE records, a matching final DONE tasks total, and SHA256-verified census and progress logs. The 16 k=8/9 ranges are contiguous and disjoint from task index 50,727 through 67,940; the k=10 suffix is exactly [33,690,34,170). The task-level k distribution is independently checked as 16,715 + 498 + 480.

| Range | Selected indices | Completed | Hits | Census SHA256 |
|---|---:|---:|---:|---|
| k10-tail | [33690,34170) | 480 | 0 | 11f7f49ee72993862186f23f8649777193d8bd14cb151af71eaa203c1300f0ba |
| k8-9-00 | [50727,51803) | 1,076 | 0 | c2f891079762dca7711a7fe24b196dbc9c781e1b1d681bdfa59dcaabdc79fab3 |
| k8-9-01 | [51803,52879) | 1,076 | 0 | 5d6608b589ce164b01c9543c5c6ebc4489a8737e7b05a5e1e877d3237630d1d5 |
| k8-9-02 | [52879,53955) | 1,076 | 0 | 99abb1c716bd1c59335837916c15d4d394ddbb1db8639782e841d4c3c4aa191a |
| k8-9-03 | [53955,55031) | 1,076 | 0 | d6fe91f26768e32aad9e3f61c5778f762b4b7f78105fabc24158761ed898e2a6 |
| k8-9-04 | [55031,56107) | 1,076 | 0 | 8b753d9fb2868df793a75dd713cedb83e893d8e0c0dc6852bc08cd648f3418cc |
| k8-9-05 | [56107,57183) | 1,076 | 0 | 8c7a9a7b6aadaec78a153c109d8a0a59e522b05061504006eef6b8bd00cc4e3e |
| k8-9-06 | [57183,58259) | 1,076 | 0 | a5e608bfa27ab80474fb9840e53fadcd958119280268435f1f13b1e80f4afca2 |
| k8-9-07 | [58259,59335) | 1,076 | 0 | 22bc9ef2db3eb0f4bfdacd3ee8da509fd7a3e4041e1a66be3a87963be9a74ae7 |
| k8-9-08 | [59335,60411) | 1,076 | 0 | 5d806f7e954239dd444d5dee19215d23102fb496e95fa778e5e984556c5cea29 |
| k8-9-09 | [60411,61487) | 1,076 | 0 | e0617de631833a16dd180234cddb61ce0f6cb64be8b9d21ecb4977bd34172aaf |
| k8-9-10 | [61487,62563) | 1,076 | 0 | 2e7bb55c6ba137e7418bc8b5631622297f88849452833c4d10014b21ce6f5b05 |
| k8-9-11 | [62563,63639) | 1,076 | 0 | 39c56f3dcc7e3767a50129b7d9bf5d80864b948fddae11da1b639a9dd7e1a78f |
| k8-9-12 | [63639,64715) | 1,076 | 0 | 219c69e01edaa58d05a09633eb7c9cbc78bde423b5c96af3e6f9801923de2db2 |
| k8-9-13 | [64715,65790) | 1,075 | 0 | 49f1f33acb0e5080ec6a946ad5a33bba84a1cbcacbb142b107a045b170dd1489 |
| k8-9-14 | [65790,66865) | 1,075 | 0 | e26cf3878824669441ca78a8bbb69090e9ad54f75b19a64dbbdb30809d5256b6 |
| k8-9-15 | [66865,67940) | 1,075 | 0 | 7f3bdfce69f17f3b7e467bfb6e2f815cb5548de7205d5e8af170e4bfec59404d |

The generated source is pinned by the preceding workflow to the base C++ file and six patch generators. The three Lean cores PillaiSuffixCapAgent59.lean, PillaiLatticeAgent59.lean, and PillaiJointAgent59.lean were also replayed locally with Lean 4.36.0-rc2; all declarations kernel-check with only propext, Classical.choice, and Quot.sound among their reported foundational axioms. The finite C++ traversal itself is not formalized in Lean, and these checks do not replace independent review of the search's completeness or its source-to-problem correspondence.

Raw exact records are preserved in the adjacent .out, .progress, and .summary.txt files; manifest.json records per-range hashes and counts.
