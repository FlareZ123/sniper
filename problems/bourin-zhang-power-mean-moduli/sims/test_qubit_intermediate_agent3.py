#!/usr/bin/env python3
"""Regression for the exact qubit scalar criterion at p=3/2."""
from pauli_cert142 import verify

# q=p is the ordinary Schatten p norm; q=3 is a nonclassical exact point.
# q=2 is the new intermediate point under investigation.
verify("3/2", "2")
verify("3/2", "3")
