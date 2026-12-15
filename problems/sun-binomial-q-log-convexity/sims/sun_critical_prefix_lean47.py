#!/usr/bin/env python3
"""Generate strict Lean kernel checks for every prefix at 1 <= n < 1024."""
from pathlib import Path
import sys

LIMIT = 1023
BLOCK = 32

def generate(out):
    out = Path(out)
    out.mkdir(parents=True, exist_ok=True)
    names = []
    spans = []
    for start in range(1, LIMIT+1, BLOCK):
        length = min(BLOCK, LIMIT-start+1)
        name = f"SunCriticalPrefix{start:04d}"
        names.append(name)
        spans.append((start,length))
        ls = [
            "import SunCriticalPrefixBase",
            "set_option maxRecDepth 100000",
            "set_option maxHeartbeats 0",
            "namespace SunCritical47",
        ]
        for n in range(start,start+length):
            ls.append(f"theorem gate{n} : checkPrefix {n} = true := by decide +kernel")
        ls.append(f"theorem span{start}_0 : checkSpan {start} 0 = true := rfl")
        for j in range(1,length+1):
            ls.append(
                f"theorem span{start}_{j} : checkSpan {start} {j} = true := "
                f"spanStep {start} {j-1} span{start}_{j-1} gate{start+j-1}"
            )
        ls += [f"#print axioms span{start}_{length}", "end SunCritical47", ""]
        (out/f"{name}.lean").write_text("\n".join(ls))
    ls = [f"import {name}" for name in names] + [
        "set_option maxRecDepth 100000",
        "set_option maxHeartbeats 0",
        "namespace SunCritical47",
        "theorem finiteCheck (n : Nat) (hn : 1 ≤ n) (hN : n < 1024) : checkPrefix n = true := by",
    ]
    for start,length in spans[:-1]:
        ls.extend([
            f"  by_cases h{start} : n < {start+length}",
            f"  · exact spanSound {start} {length} n span{start}_{length} (by omega) h{start}",
        ])
    start,length=spans[-1]
    ls += [
        f"  exact spanSound {start} {length} n span{start}_{length} (by omega) (by omega)",
        "",
        "theorem finitePrefix (n j : Nat) (hn : 1 ≤ n) (hN : n < 1024) (hj : j ≤ n) :",
        "    cumVal n j ^ 2 < cumVal (n-1) j * cumVal (n+1) j :=",
        "  checkSound n j hn hj (finiteCheck n hn hN)",
        "#print axioms finitePrefix",
        "end SunCritical47",
        "",
    ]
    (out/"SunCriticalPrefixAll.lean").write_text("\n".join(ls))
    (out/"modules.txt").write_text("\n".join(names+["SunCriticalPrefixAll"])+"\n")

if __name__ == "__main__":
    generate(sys.argv[1] if len(sys.argv)>1 else ".")
