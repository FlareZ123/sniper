#!/usr/bin/env python3
"""Exact degree-24 output pair certificate (stdlib only)."""
from pathlib import Path
import json
from verify_binary_pair_r9_agent3 import coeff
from verify_binary_pair_r11_agent3 import certify

if __name__=='__main__':
    records=json.loads(Path(__file__).with_name('binary-pair-r12-agent3.json').read_text())
    totals=[0,0,0]
    for k0,ks in [(27,range(27,30)),(30,range(30,84))]:
        rec=records[str(k0)];assert rec[-1]=='toeplitz'
        base=coeff(12,k0,*rec)[:k0+1]
        for k in ks:
            leaves,checks,mx,bad=certify(base,k0,k)
            print(k,(leaves,checks,mx,bad),flush=True)
            totals[0]+=leaves;totals[1]+=leaves*(k0+3);totals[2]+=checks
    assert totals==[150,4866,6396],totals
    print('PASS 150 closed dyadic leaves, 4866 PD coefficient matrices, 6396 trials')
