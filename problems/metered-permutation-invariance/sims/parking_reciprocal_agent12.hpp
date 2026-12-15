// Agent 12: reciprocal visible optimization, fixing an exact ordered-tail factor.
// Included after tail12 support definitions. All interpolation is directed exact.
namespace recip12 {
using U=uint64_t;
constexpr unsigned D=1u<<17, M=32;
struct Tri { vector<U> val; static size_t ix(unsigned i,unsigned j){assert(i+j<=M);return i*(M+1)-i*(i-1)/2+j;} U get(unsigned i,unsigned j) const{return val[ix(i,j)];} };
vector<Tri> tables;
vector<uint32_t> wmin,wmax;
uint32_t norm=0;
int rounds=0, anchorEvery=5;
int seedfd=-1;
vector<U> seedoff;
void save_full(){
 char tmp[]="/tmp/recip12-XXXXXX";seedfd=mkstemp(tmp);assert(seedfd>=0);assert(unlink(tmp)==0);
 assert(fd<0);fd=seedfd;seedoff.resize((1u<<t)+1);U pos=0;
 for(int S=0;S<(1<<t);S++){auto&v=layers[t][S];seedoff[S]=pos;if(!v.empty())io(true,v.data(),v.size()*sizeof(V),pos);pos+=v.size()*sizeof(V);}
 seedoff[1u<<t]=pos;assert(fdatasync(seedfd)==0);posix_fadvise(seedfd,0,0,POSIX_FADV_DONTNEED);fd=-1;
}
void restore_full(){
 assert(fd<0);fd=seedfd;for(int p=0;p<=t;p++)layers[p].resize(1u<<p);
 for(int S=0;S<(1<<t);S++){auto&v=layers[t][S];size_t bytes=seedoff[S+1]-seedoff[S];assert(bytes==plans[t][S].cells*sizeof(V));v.resize(bytes/sizeof(V));if(bytes){io(false,v.data(),bytes,seedoff[S]);posix_fadvise(seedfd,seedoff[S],bytes,POSIX_FADV_DONTNEED);}}
 assert(close(seedfd)==0);seedfd=-1;fd=-1;vector<U>().swap(seedoff);
}
inline U ratio_round(U a,U b){assert(b>0&&a<=(UINT64_MAX-b)/D);return (a*D+(sgn<0?b-1:0))/b;}
void build_tables(const vector<vector<uint32_t>>&w){
 int N=1<<t;tables.resize(N);wmin.resize(N);wmax.resize(N);uint32_t amin=UINT32_MAX,amax=0;size_t totalVertices=0;
 for(int S=0;S<N;S++)if(!w[S].empty()){auto mm=minmax_element(w[S].begin(),w[S].end());wmin[S]=*mm.first;wmax[S]=*mm.second;amin=min(amin,wmin[S]);amax=max(amax,wmax[S]);}
 assert(amin>0&&amax>=amin);norm=sgn>0?amax:amin;
#pragma omp parallel for reduction(+:totalVertices) schedule(dynamic,1)
 for(int S=0;S<N;S++)if(!w[S].empty()){
  int h=t-pc(S),drop=!(S&1),SV=(S>>1)|(1<<(t-1)),SH=S>>1;
  vector<map<int,int>> bins(G+1);const auto&tr=tail12::trans[h][drop];assert(tr.size()==w[S].size());
  for(size_t j=0;j<tr.size();j++){
   auto&a=tr[j];U A=w[SV].empty()?0:w[SV][a.vis],F=0;
   for(int k=0;k<a.len;k++)F+=U(a.gap[k])*w[SH][a.dst[k]];
   U x=ratio_round(A,w[S][j]),y=ratio_round(F,w[S][j]);assert(x<INT_MAX&&y<INT_MAX);
   auto&b=bins[a.r];auto it=b.find(int(x));if(it==b.end())b.emplace(int(x),int(y));else it->second=sgn>0?min(it->second,int(y)):max(it->second,int(y));
  }
  vector<tail12::Chain> hulls(G+1);
  for(int r=h==G?G:0;r<=h;r++){
   auto&v=hulls[r];auto append=[&](int a,int b){tail12::Point p{sgn*a,sgn*b};if(!v.empty()&&p.second>=v.back().second)return;while(v.size()>=2){auto x=v[v.size()-2],y=v.back();__int128 cross=__int128(y.first-x.first)*(p.second-y.second)-__int128(y.second-x.second)*(p.first-y.first);if(cross>0)break;v.pop_back();}v.push_back(p);};
   if(sgn>0)for(auto [a,b]:bins[r])append(a,b);else for(auto it=bins[r].rbegin();it!=bins[r].rend();++it)append(it->first,it->second);
   assert(!v.empty());for(auto&p:v){p.first*=sgn;p.second*=sgn;}totalVertices+=v.size();
  }
  auto&tri=tables[S];tri.val.resize((M+1)*(M+2)/2);
  for(unsigned i=0;i<=M;i++)for(unsigned j=0;i+j<=M;j++){
   U v=sgn>0?UINT64_MAX:0;
   for(int r=h==G?G:0;r<=h;r++){
    U z=tail12::evaluate(hulls[r],M-i-j,i+r*j);v=sgn>0?min(v,z):max(v,z);
   }
   assert(v<UINT64_MAX);tri.val[Tri::ix(i,j)]=v;
  }
 }
 printf("# reciprocal grids masks=%d M=%u D=%u hull_vertices=%zu wmin=%u wmax=%u norm=%u\n",N,M,D,totalVertices,amin,amax,norm);fflush(stdout);
}
inline I raw(int S,I A,I Z,I F){
 assert(sgn*A>=0&&sgn*Z>=0&&sgn*F>=0);U a=sgn*A,z=sgn*Z,f=sgn*F,X=a+z+f;if(!X)return 0;
 const Tri&g=tables[S];assert(!g.val.empty());U am=M*a,zm=M*z;unsigned i=am/X,j=zm/X;U u=am-U(i)*X,v=zm-U(j)*X;
 __uint128_t num=0;
 if(u+v<=X){if(X-u-v)num+=(__uint128_t)(X-u-v)*g.get(i,j);if(u)num+=(__uint128_t)u*g.get(i+1,j);if(v)num+=(__uint128_t)v*g.get(i,j+1);}
 else {num=(__uint128_t)(u+v-X)*g.get(i+1,j+1);if(X-v)num+=(__uint128_t)(X-v)*g.get(i+1,j);if(X-u)num+=(__uint128_t)(X-u)*g.get(i,j+1);}
 num=(num+(sgn<0?M-1:0))/M;assert(num<=INT64_MAX);return sgn*I(num);
}
inline I unscale(I z,U d){assert(d>0);return z>=0?I(U(z)/d):-I((U(-z)+d-1)/d);}
inline V roundraw(I z){return down(unscale(z,D));}
}
