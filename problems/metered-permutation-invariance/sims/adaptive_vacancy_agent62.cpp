// Adaptive first-K-vacancy abstraction for reversed-coordinate metered parking.
// Signed integer lower-envelope certification, Agent62.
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
using U=uint64_t; using I=int64_t; using S=int16_t;
constexpr int MAX=16, CAP=32763, HOLE=-1;
int n,t,K,H,sgn,a,b;
struct Layer {int p; std::vector<U> off; std::vector<std::vector<unsigned>> holes; std::vector<std::vector<U>> perm; std::vector<int> hrank; std::unique_ptr<S[]> f; U size=0;};
std::vector<Layer> L;
void perms(int p,int left,unsigned avail,U packed,int pos,std::vector<U>& out){if(!left){out.push_back(packed);return;}for(unsigned m=avail;m;m&=m-1){int j=__builtin_ctz(m);perms(p,left-1,avail^(1u<<j),packed|(U(j)<<(4*pos)),pos+1,out);}}
void build(Layer& l,int p){l.p=p;l.off.resize(p+1);l.holes.resize(p+1);l.perm.resize(p+1);l.hrank.assign(1u<<(p+K),-1);for(int V=0;V<=p;++V){int h=V+K-1;l.off[V]=l.size;for(unsigned z=0;z<(1u<<h);++z)if(__builtin_popcount(z)==K-1){unsigned m=z|(1u<<h);l.hrank[m]=l.holes[V].size();l.holes[V].push_back(m);}perms(p,V,(1u<<p)-1,0,0,l.perm[V]);l.size+=U(l.holes[V].size())*l.perm[V].size();}l.f.reset(new S[l.size]);}
// x contains all sites through the Kth vacancy; ignore all later entries.
inline U rankq(const Layer& l,const int* x){unsigned available=(1u<<l.p)-1,hm=0;U rank=0;int V=0,hc=0;for(int i=0;i<l.p+K;++i){int u=x[i];if(u==HOLE){hm|=1u<<i;if(++hc==K)break;}else{assert(u>=0&&u<l.p&&(available&(1u<<u)));rank=rank*(l.p-V)+__builtin_popcount(available&((1u<<u)-1));available^=1u<<u;++V;}}assert(hc==K&&l.hrank[hm]>=0&&rank<l.perm[V].size());return l.off[V]+rank*l.holes[V].size()+l.hrank[hm];}
inline I score(const Layer& dst,int* x){return dst.f[rankq(dst,x)];}
inline I floor_div(I x,I d){return x/d-(x<0&&x%d!=0);}
struct Eval {const Layer& dst; int z[MAX],holes[MAX],h,V,p,highCount,oldpos; unsigned unseen; int newAge; I highScore,best;
 I evaluate_known(int dlo,int dhi){I result=0,last=0;for(int j=0;j<K;++j){int i=holes[j];z[i]=newAge;I s=score(dst,z);z[i]=HOLE;if(j+1<K)result+=I(holes[j+1]-i)*s;else last=s;}I d=last>=highScore?dlo:dhi;return result+d*last+(n-h-d)*highScore;}
 void reveal(int r,unsigned avail){z[h+r+1]=HOLE;I val=evaluate_known(r+1,p==t?highCount+1:r+1);best=std::min(best,val);for(unsigned m=avail;m;m&=m-1){int j=__builtin_ctz(m);z[h+r+1]=j-(p==t);reveal(r+1,avail^(1u<<j));}z[h+r+1]=HOLE;}
 I run(const int* x,unsigned occupiedAges){int count=0;oldpos=-1;for(int i=0;i<=h;++i){if(x[i]==HOLE){holes[count++]=i;z[i]=HOLE;}else if(p==t&&x[i]==0){z[i]=HOLE;oldpos=i;}else z[i]=x[i]-(p==t);}assert(count==K);newAge=dst.p-1;highCount=p-V;unseen=((1u<<p)-1)^occupiedAges;highScore=score(dst,z); // high parking, possibly early truncation
 if(p==t&&oldpos>=0){return evaluate_known(1,highCount+1);} // oldest visible, kth hole never moves outward
 best=std::numeric_limits<I>::max();if(p==t){assert(unseen&1);unseen^=1u;}reveal(0,unseen);return best;
 }
};
int main(int argc,char**argv){assert(argc==8);n=atoi(argv[1]);t=atoi(argv[2]);K=atoi(argv[3]);H=atoi(argv[4]);sgn=atoi(argv[5]);a=atoi(argv[6]);b=atoi(argv[7]);assert(t>=1&&t<=12&&K>=1&&t+K+1<MAX&&n>=t+K+1&&n<=100&&H>0&&a>0&&b>0&&(sgn==1||sgn==-1));L.resize(t+1);for(int p=0;p<=t;++p)build(L[p],p);std::unique_ptr<S[]> next(new S[L[t].size]);I sc=CAP/std::max<I>(a,std::abs(I(a)-I(b)*t));assert(sc>0);I mx=0;for(auto& l:L){for(int V=0;V<=l.p;++V){int hc=l.holes[V].size();for(int j=0;j<hc;++j){I value=sc*sgn*(a-I(b)*__builtin_ctz(l.holes[V][j]));mx=std::max(mx,std::abs(value));for(U r=0;r<l.perm[V].size();++r)l.f[l.off[V]+r*hc+j]=S(value);}}}std::cerr<<"n="<<n<<" t="<<t<<" K="<<K<<" full="<<L[t].size<<" scale="<<sc<<"\n";
 for(int step=1;step<=H;++step){I div=std::max<I>(1,(n*mx+CAP-1)/CAP),newmx=0,allmin=CAP,fullmin=CAP,fullmax=-CAP;for(int p=0;p<=t;++p){auto& l=L[p];auto& dst=L[std::min(p+1,t)];S* out=p<t?l.f.get():next.get();I mn=CAP,hi=-CAP;for(int V=0;V<=p;++V){int hc=l.holes[V].size();U nr=l.perm[V].size();
 #pragma omp parallel for schedule(static) reduction(min:mn) reduction(max:hi)
 for(U r=0;r<nr;++r){int ag[MAX];unsigned used=0;U packed=l.perm[V][r];for(int j=0;j<V;++j){ag[j]=(packed>>(4*j))&15;used|=1u<<ag[j];}for(int j=0;j<hc;++j){unsigned hm=l.holes[V][j];int x[MAX],v=0;for(int i=0;i<V+K;++i)x[i]=hm&(1u<<i)?HOLE:ag[v++];assert(v==V);Eval e{dst};e.h=V+K-1;e.V=V;e.p=p;I val=floor_div(e.run(x,used),div);assert(std::abs(val)<=CAP);out[l.off[V]+r*hc+j]=S(val);mn=std::min(mn,val);hi=std::max(hi,val);}}
 }allmin=std::min(allmin,mn);newmx=std::max({newmx,std::abs(mn),std::abs(hi)});if(p==t){l.f.swap(next);fullmin=mn;fullmax=hi;}}
 mx=newmx;std::cout<<step<<' '<<allmin<<' '<<L[0].f[0]<<' '<<div<<' '<<mx<<' '<<fullmin<<' '<<fullmax<<'\n'<<std::flush;if(allmin>0&&step>=t)break;
 }
}
