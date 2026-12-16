import base64, hashlib, pathlib, sys, zlib
b = int(sys.argv[1])
a = 7 + 7 * ((b - 7) // 7)
assert 7 <= b < 28 and a in (7, 14, 21)
expected = {7:"8e7ddb210690a3b98a01b03918022bae3fba66d1975c6fd10f9116a989724ded",14:"341f38e07beb24df862936c3f6a702574582c6f605a5e28954d9cbf48fdb2b9b",21:"17958ea87ee0a35d37c5adf3c50b4d1dc26aa1cba441862ba54322bb5cf97eb3"}
p = pathlib.Path(__file__).resolve().parent.parent / "im-results" / "mask20-unknown69" / f"{a}-{a+7}.b64"
raw = zlib.decompress(base64.b64decode(p.read_text().strip(), validate=True))
assert len(raw) == 4375 and hashlib.sha256(raw).hexdigest() == expected[a]
ids = {i for i in range(5000*b,5000*(b+1)) if raw[(i-5000*a)//8] >> ((i-5000*a)%8) & 1}
if sys.argv[2] == "emit":
    for i in sorted(ids): print(i, "x")
else:
    rows = []
    for p in sys.argv[3:]:
        rows.extend(pathlib.Path(p).read_text().splitlines())
    got = [int(x.split()[0]) for x in rows]
    assert len(got) == len(set(got)) and set(got) == ids
    assert all(len(x.split()[1])==100 for x in rows)
    digest=hashlib.sha256("".join(x+"\n" for x in sorted(rows,key=lambda x:int(x.split()[0]))).encode()).hexdigest()
    print(f"EXACT_SELECTED_SET b={b} count={len(ids)} word_sha256={digest}")
