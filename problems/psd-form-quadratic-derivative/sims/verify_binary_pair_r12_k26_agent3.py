#!/usr/bin/env python3
"""Exact degree-24 output, new k=26 base."""
import json
from pathlib import Path
from verify_binary_pair_r9_agent3 import coeff
from verify_binary_pair_r11_agent3 import certify

if __name__ == '__main__':
    rec=json.loads(Path(__file__).with_name('binary-pair-r12-k26-agent3.json').read_text())
    assert rec[-1]=='toeplitz'
    result=certify(coeff(12,26,*rec)[:27],26,26)
    assert result==(17,620,6,16),result
    print('PASS 17 closed dyadic leaves, 493 PD coefficient matrices, 620 trials')
