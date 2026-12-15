from pathlib import Path
s=Path('histdual.cpp').read_text()
s=s.replace('void leaf(){++total;', '#include "threshold24.hpp"\nvoid leaf(){++total;')
s=s.replace('if(!ok)return;++pass4;minw=min(minw,w[1]);','if(!ok)return;++pass4;if(!threshold24(aa,xx))return;minw=min(minw,w[1]);')
s=s.replace('total=pass1=pass2=pass3=pass4=0;', 'total=pass1=pass2=pass3=pass4=pass5=pass6=pass7=pass8=0;')
s=s.replace("<<pass4<<','<<minw", "<<pass4<<','<<pass5<<','<<pass6<<','<<pass7<<','<<pass8<<','<<minw")
s=s.replace('for(r=N-1;r<=min(p/2,2*N-6);r++)', 'for(r=argc>=4?atoi(argv[3]):N-1;r<=min(p/2,argc>=5?atoi(argv[4]):2*N-6);r++)')
assert s.count('threshold24(aa,xx)')==1
Path('histthreshold24.cpp').write_text(s)
