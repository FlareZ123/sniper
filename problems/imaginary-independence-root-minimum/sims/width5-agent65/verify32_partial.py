#!/usr/bin/env python3
"""Partial exact order32 certificates, not a full exclusion. Uses exact5.cpp.
Data: per core, list of direction/size maxima, then certified count profiles.
Single-direction enumeration followed by additional exact filters is slower
than the multi-ray discovery engine, but mathematically equivalent.
"""
import base64,zlib,json,subprocess,tempfile
from pathlib import Path
from verify31 import table,dot,validate_atom,parts,prune,run
DATA="eNq9mc2O5MYRhN9lzmyg8qf+/CqLPeomyAvZOhl+d39RJHuaw17JB8MjYYdTZLOyMiMjI7P/9WH+8bdv/Dxq9OojzKNtDx91NO9tts2t1j7GzDK2h436fftWC3968TnqxvORzScfHzzbo67PzdzCvZQIK62VLb3NSBuzlPKdV3x7WDl/Nva2UebgsWKl1jH6VnhoZhs2i5fNnesZ0zuPZDTP7rbVOUtm9LStY1DNljVvb/f0HtE9+Wiz4X06BwmP0jittnGtTZ3Vq/U2+sD6Gcb7g8vhLYuH4RhLsxwFK9v9GNZ6c7NibORplQe3x+x1ZHUdZ/QcrVesxaf8X3DVFj3wDXbHhhcaXqxYavguxojZ+rztQ5hGa3WyTemjGP558OTos67jRAz3UYLjtIFbujeO05IHh/WtdsLZZ2+59W4Eh8ja3WtG5CyqYlKiRe2Vw8wWjTdqF1wxvbDqbNazd68b3soSpXJZs+LBCC47yMLdochrm29l2//L79vHj9//+O2XD1brxjqu23jN9y1K+noYV3qd7D2Ieqtc4Fi9eIuYeLzz0KN3wJVs2gllVxxLN33I8AMB0DOztDmCLWYQbjZR9EMR4nijrdeEfAf8q5zJ+/SEEGC4y4peUytvYQdyBRwameK1RHYuuhF824+4n68KxR//+OPHj7///s8PHWu/Y1ts9nr24MWcfN3h7NooP5cIahN+6uWpI2RkQI0sOMyqWTx/l09DfH/HZbsXV9dju3OJR+fYt3t5yrLuGwZZkdW2SRxqWb6Zir0sNBws0Of0ii8BQS82txaj1qldWCZsW62gp+M08EUm5PYgtgTDT6NtmX0x2i+n97j5yLzdnTR2PmhDVgf7nBfWLSexPn7zkMu62pSyxVInWmeS9x726U9bxsUX016hS2i/uPirP7HWZ9/x3azBJlhmZS54k642IbdhUPBCLhAToY4ZizHwGMfgSYMjFoM9Ui44bbStnOf/tNEufpm3kMONt5i3GnvMaykivu3R4cKZED1hw02gTXlSl5WgkBwgpsq+gZnpoz3/Xo/obDWVwlOBUA5yJoiKoMDcOsiEj3yDgnsJqgBYgltG5Hm05fyVPc+8qucd+wp0u0J4RfN1xW+Riptj4uaWPRGoRaVM6tEk5QTlbniHi3ma6isO8XOD4mZQv+PEj7SDihK2ndFxUJNnrDbq7VgVbGRvy12YEbP0Ewu7DX5zywsW8pZJ0W+JlDtaydO5lEAnoX1Mkq7OMVRQ9wvFsK0fPHFexP7zapP9uWfyFphsN9fMg5FGo+ZMymGQwuQJVY88qaLkECMvcJY2igCMfOhU9wqQzVaCP6iEEzaD9m0gdrg7PGfdfcgWHxaHRkJ28AjlzouAnTBJQZdAcZNAzELBBtVGrcxW+HfRCtULCcNf1NIWsB01O9log6aDDxM6+BAi4n3FsWsECcYt7g8qbn0jmKDPUOWe0ikT/uIsaAdhQ+c17qA6Cid11BtkhmbZEk2XKB3MheGo2eQ3lkPmRZhpb7ahtISjmtgGwka8jQ1JUa2OubapJvEEfXltvLuREURqFUIsYBuSF4HGgcjrOlRM630bvEMRlvCUogn2gexqJuKn7dtQaztwZxt4gYfN2QbNKbWKjGGZSDgKjqJE6BBP+UagPXJQ+6sEIE6DPjOIAqFDTxRBzs5ll7rIRlVCRiEag6Iv7YRq6gW8dSgoRixnxl08UWaQB1LGkoJlIPYguQ7M0G6rUDawInpcysyxC2m4SaYimwAS2Kj4FQQ0LKR+ooORVge1HDSYP5UX7+4c9HilzjzvKCf9difWPna945/sdqdbPyij7uTql5W+M83LiuWe1a9L/lfChk84nQZQeww0NvDngu4BZ66CLbXusZoVYEleowCr3tDoJ/JVF/lNhi1qkSkwzkGML0v1MPdlCf79S3Oxks6HyiANTGk8/g71M3DEC1F/0YWmrVw6chl0s6fXmz21/W/s2a0pN+GYR+Dr4t9j9+fSEsA8CL019QZSebCfhB5CnAA9xCJxKHLPZGfVDriBp6A8+HmXkmr9iNeqc/Ajd67l4x30jtrwLB8vKyTnHXztDfpi77fUQQ25TdpWXQI9wqBxkjWFLjFWezrg6lhV1xo8OI56AoHTQKifW+51cQ6i6XFc7MfIowmK2zH23K7ft3qa91yhu9nD2wd1gT4ExZrqVMgHmE9tyH6x6vBC+GMVQJ1iSHHTy5fVItHxCg8e6jT1PP0QPZTIi2Loehd/T2VXiHzaRZx/AapfgBrthtS9075C1Y+2c6jKIWxdVZuShq9j1TZRalLT9x4dwdgk8lEUKx42KarHhTbs9Kitu5qL4VKZ1Hy6NfmEBpwy+Krg7dZcvMLnjh+3O37ylPUvCVB7eZd/eck/aAuh4kIExYjSSzGjoQRKfKa3uR4xKjR1iBSpYFCRL63vH1FDfeaCvQXR3j/lSbp+AVHOG65QGf89rhxBQxZDGxPBW5dIj0Z2673U7a5JCXGhCE5FswCesXoGgvmMwht17BfDh93hX8s8xTdJBnXQOIjJojv9x9ynRofafNh58ak/1xzAZZFUx+SqqCxUWAk6G3T5ry2Uv+GYpy2fgPgEic9nyj4Xob/DtyILDFWzi3hBw+M8Cn6XqtEYZ+WpOiPNFaS8ptqoQpo6CJMq2ccUA0u7WkWHsFOTtkaBm1VDMO58nsD+HBnrBHEFS71jA5Hi/+8DLNWdh+omcTIhp9rXuIYaE4o24laylnj2RVKdZhIZkG21VShwLyBOAygYYorKRMi76jbND9MGqpuOphgGITI3F6MbdFfjHFMCiSwSgNurwBPecEZqHDlV2cZYEwQeQQOHLGuVhKhqkeBbCgYnDE0biuZEaqHYbGosBwz3rdDj0F4b162ApsSNOk1k5+CsCpGbVM7CLZKySikD/9mm+hoVLgqwq7lexKrZ5aADymOYiFm8ixNcdpKSj/VhdiJ0OE87uWNthsZrksc4D9U8p0Qz1KV2h15pqo8hyGxImDRwfSOKcc/UtAPRFCJyTVxJPnqeLuxY5yR4h1KZrpDVxiVsJ18SMMhfLkUhaBLbncMOjaGPBnnI0lAH/uq9VHRwlc4kCh7rTPQNCHFehffQ843+uapFMV6r/kizLbqqjNB8k8YOXV78EPr4Itcs5roTHsboqelvx/Uga+2Ug/rWkaHUIHoHNRCbyp1LMSQ74VU0EkV30wRsNDqtU4StYnWT5vHJ/Pbmjv1ESUoOBNV3db2+k9d17Rh1XBbt0JODuLtoM3NNqBAQk8ayqyJrDCwBQSo2YUoIwY/K76KvCuAASlezV+q/F2C0yNZURbXtMZO8rOUxBN0XT6MP/U0D/KDbWkMe0loKgYVXLrwrxsvb606GlzW62zd21OknScanIT0PNTOpSeI70BVtSV8UIx0wGgz4x5pygfE6lX2w2Wg4Ud+YRFcP76u1HvqeAhqFPSEPVTihSuM1dJuf+IifaMhjbLOmonZqlOcS4DtFbiAFAWwUMKqajeYwqSsNJcbY66Wpl5by4tEqngUKUlX6XU4+J0GlJQG2ZhINSpACo62AO08+bzufUxhoz2hqyTdBRF9QoKxXpXZ9J1M1+tAIoDelBWhaUwAKANxeoFUo/bc/fv315R99nQOlpUqD7cx9/X6JjER+aWhDtpvaDAoSyNX3IErTkOFQ3u3NGiYVfa2T+Wy+y8801z5Yrcd1nZZ79kzYZrEtpaT3XJho+gKGlLL1dUpq0rB/wwbvNFGL5ilgpMtGpQPHnis4VAghSrq26Rs12WhQ//Lzv/8DEgsvlQ=="
def main():
 data=json.loads(zlib.decompress(base64.b64decode(DATA)))
 with tempfile.TemporaryDirectory() as td:
  exe=Path(td)/'exact';subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('exact5.cpp')),'-o',str(exe)],check=True)
  for R,(rows,profiles) in data.items():
   r=int(R);z=table(r);t=tuple(-x for x in z[0][r])
   for w,B in rows:
    for p,b in enumerate(B,1):
     if b is not None:assert int(run(exe,r,w,p)[0].split()[0])==b
   for h,typ,*a in profiles:
    assert sum(p*k for p,k in enumerate(h,1))==32-r
    def slack(i):
     w,B=rows[i];return sum(k*B[p] for p,k in enumerate(h) if k)-dot(w,t)
    if typ=='support':assert slack(a[0])<0;continue
    lib,cuts=a;A={}
    for p,inds,n in lib:
     thresholds=[(rows[i][0],rows[i][1][p-1]-slack(i)) for i in inds]
     w,c=thresholds[0];lines=run(exe,r,w,p,c)
     A[p]=[]
     for line in lines[1:]:
      v=validate_atom(r,p,z,list(map(int,line.split())))
      if all(dot(u,v)>=b for u,b in thresholds):A[p].append(v)
     assert len(A[p])==n==len(set(A[p]))
    assert any(not x for x in prune(A,h,t,cuts).values())
   print('core',r,'certified profiles',len(profiles),flush=True)
if __name__=='__main__':main()
