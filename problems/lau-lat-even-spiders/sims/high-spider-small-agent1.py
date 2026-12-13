import runpy
from pathlib import Path
x=runpy.run_path(str(Path(__file__).with_name('high-spider-agent1.py')))
coeff=x['coeff']; label=x['label']
T=[(13,[43,34,45,42,35,44,46,47,48,49,50,51],[32,40,28,30,36,26,23,21,19,17,15,13],{}),
(15,[40,52,49,46,41,50,51,53,54,55,56,57,58,59],[47,34,36,38,42,32,30,27,25,23,21,19,17,15],{}),
(17,[52,55,59,56,42,49,57,58,60,61,62,63,64,65,66,67],[47,43,38,40,53,45,36,34,31,29,27,25,23,21,19,17],{0:2,1:1,3:1,6:1,8:5})]
if __name__=='__main__':
 for tab in T:
  n,d,rows=coeff(tab)
  for t in range(4 if d else 1): label(tab,t)
  print('PASS',n,d,rows)
