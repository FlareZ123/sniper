"""Replay the exact Lean cell blocks separately (bounded peak memory)."""
from pathlib import Path
import re, subprocess, sys, tempfile
source=Path(__file__).with_name("PrismThird32.lean").read_text()
parts=source.rsplit("end PrismThird32",1)[0].split("set_option maxHeartbeats 0 in")
base=parts[0]
lean=sys.argv[1] if len(sys.argv)>1 else "lean"
with tempfile.TemporaryDirectory() as d:
    for block in parts[1:]:
        name=re.search(r"theorem (\w+) :",block).group(1)
        p=Path(d)/("Audit_"+name+".lean")
        p.write_text(base+"set_option maxHeartbeats 0 in"+block+"\nend PrismThird32\n")
        subprocess.run([lean,"--error=hasSorry","-DwarningAsError=true",str(p)],check=True)
