"""Replay the exact Agent5 saddle checker with one stronger interval assertion.

Original Git blob: 4951a1e8c5cef07ac379e3fed4e48cb26b8482cb.
Usage: python rendezvous_robustness_agent13.py [start end]
Defaults to all 11 anchors. Original dependencies and environment unchanged.
"""
import inspect
import sys
import rendezvous_saddle_cert_agent5 as original

source = inspect.getsource(original.run)
old = "check(ih,'0.0000000005','0.000000006')"
new = old + "\n        check(ih,'0.000000002798','0.000000003755')"
assert source.count(old) == 1
# Compile in the original module namespace so all enclosure functions are unchanged.
exec(compile(source.replace(old, new), "<strengthened interval run>", "exec"), original.__dict__)
original.run(*map(int, sys.argv[1:]))
