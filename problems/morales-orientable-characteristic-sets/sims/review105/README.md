# A105 independent review — reproduction

Exact uploaded sources: tar archives contain the indicated Python scripts; gzip single files expand to their original filenames. In a clean directory:

    tar xzf census105-src.tar.gz
    tar xzf sign105-src.tar.gz
    for f in *.py.gz *.lean.gz; do gzip -dk "$f"; done
    python enumerate105.py
    python classify105.py
    python realize105.py
    python witness105.py
    python generate_nofield105.py
    python generate_sign105.py
    python generate_realizations105.py
    lean Morales105.lean
    lean NoField105.lean
    lean Sign105.lean
    lean Realizations105.lean

For a short per-process time limit, split Realizations105.lean at every 50 theorem/print pairs, repeating the common header and ending each file with 'end Realizations105'. The actual local 15 batches (14x50 + 22) all exited zero. 722 witness checks, plus repeated two quadratic lemmas, give 752 printed axiom reports. NoField105 gives 44; Sign105 gives 22. All use only standard Lean axioms. The Python realization finder uses a fixed seed to find concrete witnesses; every determinant is independently checked exactly, and failure would stop rather than certify exclusion.

Python 3, Sympy 1.14.0; Lean 4.36.0-rc2. SHA256 outputs from the reviewed local run:
    8703b6b546fe88f8bc9d66f2ddc31e192db717ae4362bd5f4fdfaef150c68e08  census105.json
    0b530c6ac65c8607e8779a8fb0d8367e5cf0475c91599295a2855d2035a6193c  classify105.json
    cf1c1ea60d276c5c4761bf30922542aa9daab63bee383376b92423888d58043d  realizations105.json
    26400dfac63119802edbea8bccde6096fb71e50fd17527e2c247e045352523fe  Morales105.lean
    0c84d52180ba52173d2063bb6809203517628c397d13f1644343492fcee7ea00  NoField105.lean
    a467ebcb0bc8290f76d8df5d6bf5712da035fcfbdc7b3d5e322950c909de1f21  Sign105.lean
    c0f274fbcd708dc473a6baf2d7563f01a3201e23bc5ff032ebfc2eb082b24734  Realizations105.lean

Classification: 788 simple rank-three/four classes through eight points, 722 characteristic-zero matrices (716 rational, 6 quadratic), 44 impossible over all fields, 22 nonorientable, zero unresolved. See the [review](../../results/review-q51-b-agent105.md) for proof of completeness and normalization.
