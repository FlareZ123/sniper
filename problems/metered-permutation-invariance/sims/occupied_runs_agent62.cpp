// Exact robust lower transfer on spatial runs of age labels, Agent62.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <vector>
#include <omp.h>
using U=uint64_t;using I=int64_t;using S=int16_t;
constexpr int MAX=32,CAP=32763;
int n,t,H,sgn,a,b;
struct Layer {int p,B;U size;std::array<U,MAX> pow;std::unique_ptr<S[]> f;};
std::vector<Layer> L;
inline I floor_div(I x,I d){return x/d-(x<0&&x%d!=0);}
// All placement orders within each run are allowed. A shared split of the oldest run
// minimizes the whole weighted row, not each destination separately.
I fullrow(U id,const Layer& l){int B=l.B,j=id%B;U tail=id/B,x=tail;U D[MAX]{},su[MAX]{},base[MAX],deltas[1<<16];int cnt[MAX]{};cnt[j]=1;for(int u=1;u<t;++u){int g=x%B;x/=B;D[g]+=l.pow[u-1];++cnt[g];}assert(x==0);for(int g=B-1;g>=0;--g)su[g]=su[g+1]+D[g];U split=tail+su[j];for(int i=1;i<B;++i)base[i]=split-su[i]+U(i-1+(i>j))*l.pow[t-1];
 int k=0;deltas[0]=0;U w=D[j];for(int u=1;u<t;++u)if(w% B==1){U d=l.pow[u-1];for(int v=0;v<(1<<k);++v)deltas[(1<<k)+v]=deltas[v]+d;++k;w/=B;}else{assert(w%B==0);w/=B;}assert(w==0&&k==cnt[j]-1);
 I best=std::numeric_limits<I>::max();for(int z=0;z<(1<<k);++z){I val=0;U d=deltas[z];for(int i=1;i<B;++i){assert(base[i]>=d&&base[i]-d<l.size);val+=I(1+cnt[i])*l.f[base[i]-d];}best=std::min(best,val);}return best;
}
I partrow(U id,const Layer& l,const Layer& dst){int B=l.B;U x=id,D[MAX]{},su[MAX]{},base=0;int cnt[MAX]{};for(int u=0;u<l.p;++u){int g=x%B;x/=B;D[g]+=dst.pow[u];base+=U(g)*dst.pow[u];++cnt[g];}assert(x==0);for(int g=B-1;g>=0;--g)su[g]=su[g+1]+D[g];I val=0;for(int i=1;i<B;++i){U s=base-su[i]+U(i-1)*dst.pow[l.p];assert(s<dst.size);val+=I(1+cnt[i])*dst.f[s];}return val;}
int main(int argc,char**argv){assert(argc==7);n=atoi(argv[1]);t=atoi(argv[2]);H=atoi(argv[3]);sgn=atoi(argv[4]);a=atoi(argv[5]);b=atoi(argv[6]);assert(n>t&&n<MAX-1&&t>=1&&t<=16&&H>0&&a>0&&b>0&&(sgn==1||sgn==-1));L.resize(t+1);I sc=CAP/std::max<I>(a,std::abs(I(a)-I(b)*t));assert(sc>0);I mx=0;U sum=0;for(int p=0;p<=t;++p){auto& l=L[p];l.p=p;l.B=n-p+1;l.pow[0]=1;for(int u=1;u<=p;++u){assert(l.pow[u-1]<=UINT64_MAX/l.B);l.pow[u]=l.pow[u-1]*l.B;}l.size=l.pow[p];assert(l.size<=SIZE_MAX/sizeof(S));sum+=l.size;l.f.reset(new S[l.size]);
 #pragma omp parallel for reduction(max:mx)
 for(U id=0;id<l.size;++id){U x=id;int R=0;for(int u=0;u<p;++u){R+=x%l.B==0;x/=l.B;}I val=sc*sgn*(a-I(b)*R);l.f[id]=S(val);mx=std::max(mx,std::abs(val));}}
 std::unique_ptr<S[]> next(new S[L[t].size]);std::cerr<<"n="<<n<<" t="<<t<<" full="<<L[t].size<<" total="<<sum<<" scale="<<sc<<"\n";
 for(int step=1;step<=H;++step){I div=std::max<I>(1,(n*mx+CAP-1)/CAP),newmx=0,allmin=CAP,fullmin=CAP,fullmax=-CAP;for(int p=0;p<=t;++p){auto& l=L[p];const auto& dst=L[std::min(p+1,t)];S* out=p<t?l.f.get():next.get();I mn=CAP,hi=-CAP;
 #pragma omp parallel for schedule(static) reduction(min:mn) reduction(max:hi)
 for(U id=0;id<l.size;++id){I val=floor_div(p<t?partrow(id,l,dst):fullrow(id,l),div);assert(std::abs(val)<=CAP);out[id]=S(val);mn=std::min(mn,val);hi=std::max(hi,val);}allmin=std::min(allmin,mn);newmx=std::max({newmx,std::abs(mn),std::abs(hi)});if(p==t){l.f.swap(next);fullmin=mn;fullmax=hi;}}
 mx=newmx;std::cout<<step<<' '<<allmin<<' '<<L[0].f[0]<<' '<<div<<' '<<mx<<' '<<fullmin<<' '<<fullmax<<'\n'<<std::flush;if(allmin>0&&step>=t)break;
 }
}
