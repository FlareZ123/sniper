from pathlib import Path
s=Path('../ouyang-fourteen/histdual.cpp').read_text()
s=s.replace('void leaf(){++total;', '#include "../ouyang-fourteen/threshold24.hpp"\nvoid leaf(){++total;')
s=s.replace('if(!ok)return;++pass4;minw=min(minw,w[1]);','if(!ok)return;++pass4;if(!threshold24(aa,xx))return;minw=min(minw,w[1]);')
s=s.replace('total=pass1=pass2=pass3=pass4=0;', 'total=pass1=pass2=pass3=pass4=pass5=pass6=pass7=pass8=0;')
s=s.replace("<<pass4<<','<<minw", "<<pass4<<','<<pass5<<','<<pass6<<','<<pass7<<','<<pass8<<','<<minw")
s=s.replace('for(r=N-1;r<=min(p/2,2*N-6);r++)', 'for(r=argc>=4?atoi(argv[3]):N-1;r<=min(p/2,argc>=5?atoi(argv[4]):2*N-6);r++)')
s=s.replace('for(m=N;m<=2*N-4;m++)', 'for(m=argc>=6?atoi(argv[5]):N;m<=(argc>=7?atoi(argv[6]):2*N-4);m++)')
s=s.replace('rec(1,T,N-1,0)', 'rec(1,T,argc>=8?atoi(argv[7]):N-1,0)')
assert s.count('threshold24(aa,xx)')==1
Path('hist16.cpp').write_text(s)

s=Path("hist16.cpp").read_text()
a=s.index("void rec(");b=s.index("int main(",a)
s=s[:a]+'''// Exact upper bound for a sorted suffix of mass rem, all entries 1..last.
int pza[32],pzx[32];long long prefixReject;
int suffixUpper(int i,int rem,int last,const int *z,const int *prefix){
 int k=r-i+1,extra=rem-k,cap=last-1;if(!cap)return prefix[r]-prefix[i-1];
 int q=extra/cap,e=extra%cap;return prefix[r]-prefix[i-1]+cap*(prefix[i+q-1]-prefix[i-1])+(e?e*z[i+q]:0);
}
void rec(int i,int rem,int last,int pre,int pa=0,int px=0){
 if(i>r){if(!rem)leaf();return;}int k=r-i+1;
 if(rem<k||rem>k*last||pa+suffixUpper(i,rem,last,za,pza)<loA||px+suffixUpper(i,rem,last,zx,pzx)<loX){prefixReject++;return;}
 for(int q=min({last,rem-(k-1),wp[i]-pre});q>=max(1,(rem+k-1)/k);q--){w[i]=q;rec(i+1,rem-q,q,pre+q,pa+q*za[i],px+q*zx[i]);}
}
''' +s[b:]
s=s.replace("total=pass1=pass2=pass3=pass4=pass5=pass6=pass7=pass8=0;minw=N;","pza[0]=pzx[0]=0;for(int i=1;i<=r;i++){if(i>1){assert(za[i]<=za[i-1]);assert(zx[i]<=zx[i-1]);}pza[i]=pza[i-1]+za[i];pzx[i]=pzx[i-1]+zx[i];}prefixReject=0;total=pass1=pass2=pass3=pass4=pass5=pass6=pass7=pass8=0;minw=N;")
s=s.replace("<<minw<<'\\n'","<<minw<<','<<prefixReject<<'\\n'")
Path("hist16-prefix.cpp").write_text(s)
src=Path("../ouyang-fourteen")
s=(src/"runs24-dense.cpp").read_text().replace("constexpr int N=15,P=257","constexpr int N=16,P=257")
s=s.replace('#include "gapfilter-dense24.hpp"', '''// Detect an affine interval lift of span at most 28.
bool rectifies(int *cnt){int z[N];for(int d=1;d<=p/2;d++)if(cnt[d]>=2){for(int i=0;i<N;i++)z[i]=b[i]*inv[d]%p;sort(z,z+N);if(z[N-1]-z[0]<=28)return true;for(int i=1;i<N;i++)if(z[i]-z[i-1]>=p-28)return true;}return false;}
#include "../ouyang-fourteen/gapfilter-dense24.hpp"''')
s=s.replace('#include "shape24.hpp"','#include "../ouyang-fourteen/shape24.hpp"')
s=s.replace("int live=mMask;if(r>=21){if(r>=22||wtarget<12)return;live&=7;if(wtarget<13)live&=3;}","int live=mMask;if(p>=113&&rectifies(cnt))return;")
s=s.replace("p>=47&&p<257&&wtarget>=5&&wtarget<=14&&rcap>=14&&rcap<=23","p>=71&&p<257&&wtarget>=6&&wtarget<=15&&rcap==22")
assert "int live=mMask;if(p>=113&&rectifies(cnt))return;" in s
Path("runs16.cpp").write_text(s)
s=(src/"witness24-bit.cpp").read_text().replace("constexpr int N=15,P=128","constexpr int N=16,P=128")
Path("witness16.cpp").write_text(s)
