"""Generate tested eleven-point sources from the committed ten-point sources.
Run in this directory; optional argv[1] = previous source directory.
"""
from pathlib import Path
import sys
here=Path(__file__).resolve().parent
prev=Path(sys.argv[1]) if len(sys.argv)>1 else here.parent/'ouyang-ten'
out=Path(sys.argv[2]) if len(sys.argv)>2 else here

def change(s,pairs):
    for a,b in pairs:
        assert a in s,a
        s=s.replace(a,b)
    return s

def put(name,s): (out/name).write_text(s)

s=change((prev/'shapesfast.cpp').read_text(), [('N=10, MAXP=1024','N=11, MAXP=2048'),('r<10','r<11'),('R=p==31?15:14','R=p==37?17:16'),('for(int i=10;i<=R','for(int i=11;i<=R')]);put('shapes.cpp',s)
put('core9.cpp',change(s,[('N=11, MAXP=2048','N=9, MAXP=2048'),('r<11','r<8'),('R=p==37?17:16','R=16'),('for(int i=11;i<=R','for(int i=8;i<=R')]))
put('residual.py',change((prev/'residual.py').read_text(),[('len(v)!=24','len(v)!=26'),('v[14:]','v[15:]'),('v[4:14]','v[4:15]'),('1+i//8','1+i//9'),('range(10,min(p-20,(p-6)//2)+1)','range(11,min(p-22,(p-7)//2)+1)'),('p-m-6,min(p-m-6,m+6)','p-m-7,min(p-m-6,m+6)'),('min(p-m-6,m+6)','min(p-m-7,m+7)'),('if p==31 and D>=25:continue','if p==37 and D>=29:continue'),('d-8','d-9'),('+16','+18'),('g*160','g*198')]))
s=change((prev/'gaps.cpp').read_text(),[('gap[8],run[8],F[10][128],cost[10],B[10]','gap[9],run[9],F[11][128],cost[11],B[11]'),('shift[10]','shift[11]'),('i<10','i<11'),('cost+10','cost+11'),('B[9]==d','B[10]==d'),('m+16','m+18'),('raw-m-6','raw-m-7'),('1024','2048'),('1023','2047'),('<=11-need','<=12-need'),('>16','>18'),('runs<=8','runs<=9')]);put('gaps.cpp',s)
s=change(s,[('U field;long long','U field,runSum[128];unsigned char E[11][128][64][64];long long'),('void test(U A){words++;U R=0,shift[11];for(int i=0;i<11;i++){shift[i]=rot(A,B[i]);R|=shift[i];}int raw=pop(R);if(raw>m+18)return;rawok++;','void test(U A,U R){words++;U shift[11];for(int i=0;i<11;i++)shift[i]=rot(A,B[i]);int raw=pop(R);assert(raw<=m+18);rawok++;')])
a=s.index('void recrun(');b=s.index('// Enumerate',a);s=s[:a]+'''void recrun(int k,int left,int pos,U A,U R){rnodes++;if(k==runs){assert(left==0&&pos==p);test(A,R);return;}int maxlen=left-(runs-k-1);int minlen=k==runs-1?maxlen:1;for(int l=minlen;l<=maxlen;l++){run[k]=l;U R2=R|rot(runSum[l],pos);if(pop(R2)>m+18)continue;int ex[11];bool ok=true;for(int i=0;i<11;i++){ex[i]=(k?E[i][gap[k-1]][run[k-1]][l]:0)+(k==runs-1?E[i][gap[k]][l][run[0]]:0);if(cost[i]+ex[i]>18){ok=false;break;}}if(!ok)continue;for(int i=0;i<11;i++)cost[i]+=ex[i];recrun(k+1,left-l,pos+l+gap[k],A|(((U(1)<<l)-1)<<pos),R2);for(int i=0;i<11;i++)cost[i]-=ex[i];}}
'''+s[b:];s=change(s,[('recrun(0,m,0,0)','recrun(0,m,0,0,0)'),('assert(p<128&&d<128','assert(p<128&&d<64&&m<64')]);ix=s.index('gnodes=rnodes=words=rawok=maskchecks=0;');s=s[:ix]+'''U bb=0;for(int b:B)bb|=U(1)<<b;runSum[0]=0;for(int l=1;l<=m;l++)runSum[l]=runSum[l-1]|rot(bb,l-1);
 for(int i=0;i<11;i++)for(int g=1;g<d;g++){uint64_t L[64]={},R[64]={};for(int l=1;l<=m;l++){L[l]=L[l-1];R[l]=R[l-1];for(int b:B){int v=b-B[i]-(l-1);if(1<=v&&v<=g)L[l]|=1ull<<v;v=b-B[i]+g+l;if(1<=v&&v<=g)R[l]|=1ull<<v;}}for(int l=1;l<=m;l++)for(int r=1;r<=m;r++){int z=__builtin_popcountll(L[l]|R[r]);assert(z>=F[i][g]);E[i][g][l][r]=z-F[i][g];}}
 '''+s[ix:];put('gapsfast.cpp',s)
put('correl.cpp',change((prev/'correl.cpp').read_text(),[('using U=uint32_t','using U=uint64_t'),('bad[32]','bad[40]'),('s-8','s-9'),('left<10','left<11'),('low>=10','low>=11'),('p/10','p/11'),('array<int,10>','array<int,11>'),('nei.size()<=30','nei.size()<=34'),('bad+32','bad+40'),('hist[32]','hist[40]'),('__builtin_ctz','__builtin_ctzll'),('__builtin_popcount','__builtin_popcountll'),('1u<<','1ull<<')]))
put('high37.cpp',change((here/'high37old.cpp').read_text(),[('m,c,s,maxbad;','m,c,s,maxbad,minbad;'),('corrok++;if(!canonical(X))','if(pop(bad)<2*minbad)return;corrok++;if(!canonical(X))'),('for(int d=1;d<=p/n;d++){if(!(good>>d&1))continue;','vector<pair<int,int>> choices;for(int d=1;d<=p/2;d++)if(good>>d&1)choices.push_back({pop(X&rot(X,d)),d});sort(choices.begin(),choices.end());int nhit=choices.size()-(18-maxbad)+1;assert(nhit>=1);for(int i=0;i<nhit;i++){int d=choices[i].second;'),('c=atoi(argv[2]);m=', 'c=atoi(argv[2]);minbad=argc>3?atoi(argv[3]):0;m=')]))
