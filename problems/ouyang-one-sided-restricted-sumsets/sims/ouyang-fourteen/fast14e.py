from pathlib import Path
s=Path('wide14d.cpp').read_text()
s=s.replace('void visit(){if(dc[1]<7)return;', 'int requiredRepeat(int r){return r>=21?12:r>=20?10:r>=17?8:7;}\nvoid visit(){if(dc[1]<requiredRepeat(r))return;')
s=s.replace('if(dc[1]+N-k<7)return;', 'if(dc[1]+N-k<requiredRepeat(r))return;').replace('if(dc[1]+N-k==7){','if(dc[1]+N-k==requiredRepeat(r)){')
s=s.replace('if(k==7){visit();return;}','if(r>=17)return;if(k==7){visit();return;}')
Path('wide14e.cpp').write_text(s)
