from pathlib import Path
s=Path('symbol15high.cpp').read_text()
s=s.replace('r<22','r<18').replace('weight.size()<22','weight.size()<18').replace('q<22','q<18').replace('R=W<13?22:23','R=21').replace('mmax=r==22?17:15','mmax=r==21?19:21').replace('int bound=9*M;','int bound=(m<=N+5?9:25)*M;')
Path('symbol15mid.cpp').write_text(s)
