"""Search exact component-tail certificates for a sharper fixed-r=8 cutoff."""
from contextlib import redirect_stdout
from importlib.util import module_from_spec, spec_from_file_location
from io import StringIO
from pathlib import Path

source = Path(__file__).with_name("ordinarization-component-tail85.py")
spec = spec_from_file_location("component_tail85", source)
assert spec is not None and spec.loader is not None
module = module_from_spec(spec)
spec.loader.exec_module(module)

# Reproduce the published all-genus tail first.
module.verify(8, 137)

# The hypotheses of verify require g0 >= 86 for r=8. Search every smaller
# integer threshold, without assuming the certificate test is monotone in g0.
passing = []
for g0 in range(86, 137):
    try:
        with redirect_stdout(StringIO()):
            module.verify(8, g0)
    except AssertionError:
        continue
    passing.append(g0)

if passing:
    print("SHARPER_R8_THRESHOLDS", passing)
    print("MINIMUM_R8_THRESHOLD", min(passing))
else:
    print("NO_R8_THRESHOLD_BELOW_137_PASSES_THE_CURRENT_CERTIFICATE")
print("PASS: published r=8 threshold and complete finite threshold scan")
