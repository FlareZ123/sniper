from pathlib import Path
from verify_intervals import check,Q
for line in Path(__file__).with_name('regular_extension_centers.txt').read_text().splitlines():
    f,w=line.split(':');check(tuple(map(int,f.split(','))),[Q(int(x),10**6) for x in w.split(',')])
