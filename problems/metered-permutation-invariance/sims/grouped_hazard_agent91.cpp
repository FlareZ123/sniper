// A91 signed terminal-hazard transfer, based on grouped_cycle_agent91.cpp.
// Rank capacities are capped at t+1; physical row weights retain full capacities.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <vector>
#include <numeric>
#include <omp.h>
using U=uint64_t;
#ifdef SHORT
using S=int16_t;using I=int32_t;
static constexpr I CAP=32760;
#else
using S=int32_t;using I=int64_t;
static constexpr I CAP=2147483640;
#endif
static constexpr int GMAX=24,TMAX=16;
int G,t,n,H,sign,a,b,NS,base,firstCert;
std::array<int,GMAX> cap,rcap,stride,start;
std::vector<std::array<uint8_t,GMAX>> rem;
std::vector<uint32_t> masks;
std::vector<std::vector<U>> C;
struct Task {int k,s; U off,append; std::array<int,4> prefix; std::array<U,GMAX> cursor,lim;};
std::vector<std::vector<Task>> tasks;
struct Divider { I d; U inv; Divider(I dd):d(dd),inv((U(1)<<32)/dd){} I operator()(I x) const {
#ifdef SHORT
 U z=x<0?U(-x)+d-1:U(x),q=(z*inv)>>32; if(z-q*d>=U(d))++q; return x<0?-I(q):I(q);
#else
 return x/d-(x<0&&x%d!=0);
#endif
}};
inline I negpart(I x){return std::min<I>(0,x);}
U prefix_rank(int len,int s,const int* digits,int k){ U r=0; for(int p=0;p<k;++p){int j=digits[p];assert(rem[s][j]>0);for(int h=0;h<j;++h)if(rem[s][h])r+=C[len-1-p][s-stride[h]];s-=stride[j];}return r;}
void task_rec(int len,int k,int s,Task q,int depth){
 if(k==depth){q.k=k;q.s=s;q.off=prefix_rank(len,base,q.prefix.data(),k);q.append=prefix_rank(len+1,base,q.prefix.data(),k);
   if(len==t-1){U block=0;for(int j=0;j<G;++j){if(rem[s][j]){int sr=base-stride[j];q.cursor[j]=block+prefix_rank(len,sr,q.prefix.data(),k);q.lim[j]=q.cursor[j]+C[len-k][s-stride[j]];}else q.cursor[j]=q.lim[j]=0;block+=C[len][base-stride[j]];}assert(block==C[t][base]);}
   tasks[len].push_back(q);return;}
 for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);q.prefix[k]=j;task_rec(len,k+1,s-stride[j],q,depth);}
}
template<class F> void visit(int left,int s,F& f){if(left==0){f(s);return;}for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);visit(left-1,s-stride[j],f);}}
struct Row { int k; int j[GMAX],c[GMAX],gap[GMAX]; I w[GMAX],prev[GMAX],np[GMAX],sum;};
inline Row row(int s,const S* src){Row r;r.k=0;r.sum=0;I v=0;for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m),h=r.k++;r.j[h]=j;r.c[h]=rcap[j]-rem[s][j];r.w[h]=I(src[h]);r.prev[h]=v;r.np[h]=negpart(v-r.w[h]);r.sum+=cap[j]*r.w[h]+r.c[h]*r.np[h];if(h){r.gap[h-1]=start[j]-start[r.j[h-1]]-cap[r.j[h-1]];r.sum+=r.gap[h-1]*v;}v=r.w[h];}assert(r.k>0);int h=r.k-1;r.gap[h]=n-start[r.j[h]]-cap[r.j[h]];r.sum+=r.gap[h]*v;return r;}
inline I with_oldest(const Row& r,int h){int j=r.j[h];if(r.c[h]+1<cap[j])return r.sum+r.np[h];I delta=(cap[j]+r.gap[h])*(r.prev[h]-r.w[h])-r.c[h]*r.np[h];if(h+1<r.k)delta+=r.c[h+1]*(negpart(r.prev[h]-r.w[h+1])-r.np[h+1]);return r.sum+delta;}
I initial(int s,I scale){int j=0,R=0;while(j<G&&rem[s][j]==0){R+=cap[j];++j;}assert(j<G);if(sign>0)R+=rcap[j]-rem[s][j];assert(R<=t);return scale*sign*(a-I(b)*R);}
int main(int argc,char**argv){
 // t H sign hazard_num hazard_den firstCert cap_0 ...
 assert(argc>=8);t=atoi(argv[1]);H=atoi(argv[2]);sign=atoi(argv[3]);a=atoi(argv[4]);b=atoi(argv[5]);firstCert=atoi(argv[6]);G=argc-7;assert(G<=GMAX&&t>=1&&t<=TMAX&&H>=1&&(sign==1||sign==-1)&&a>0&&b>0&&a<=100000&&b<=100000);n=0;NS=1;
 for(int j=0;j<G;++j){cap[j]=atoi(argv[j+7]);assert(cap[j]>0);start[j]=n;n+=cap[j];stride[j]=NS;rcap[j]=std::min(t+1,cap[j]);assert(NS<=10000000/(rcap[j]+1));NS*=rcap[j]+1;}assert(n>t&&n<=5000&&NS<=10000000);base=NS-1;
 rem.resize(NS);masks.assign(NS,0);for(int s=0;s<NS;++s)for(int j=0;j<G;++j){rem[s][j]=(s/stride[j])%(rcap[j]+1);if(rem[s][j])masks[s]|=1u<<j;}
 C.assign(t+1,std::vector<U>(NS,0));for(int s=0;s<NS;++s)C[0][s]=1;for(int k=1;k<=t;++k)for(int s=0;s<NS;++s)for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);assert(C[k][s]<=UINT64_MAX-C[k-1][s-stride[j]]);C[k][s]+=C[k-1][s-stride[j]];}assert(C[t][base]<UINT64_MAX/8);
 tasks.resize(t);for(int p=0;p<t;++p){task_rec(p,0,base,Task{},std::min(3,p));U total=0,app=0;for(auto& q:tasks[p]){assert(q.off==total&&q.append==app);total+=C[p-q.k][q.s];app+=C[p+1-q.k][q.s];}assert(total==C[p][base]&&app==C[p+1][base]);}
 std::vector<std::unique_ptr<S[]>> f(t+1);for(int p=0;p<=t;++p)f[p].reset(new S[C[p][base]]);std::unique_ptr<S[]> g(new S[C[t][base]]);
 I scale=CAP/std::max<I>(a,std::abs(I(a)-I(b)*t)),mx=0;assert(scale>0);
 std::cerr<<"n="<<n<<" t="<<t<<" groups="<<G<<" state="<<C[t][base]<<" tails="<<C[t-1][base]<<" cap="<<CAP<<" tasks="<<tasks[t-1].size()<<"\n";
 for(int p=0;p<=t;++p){
   U i=0;auto fn=[&](int s){I z=initial(s,scale);assert(std::abs(z)<=CAP);f[p][i++]=S(z);mx=std::max(mx,std::abs(z));};visit(p,base,fn);assert(i==C[p][base]);
 }
 std::cout<<"h=0 min=0 max="<<mx<<" empty="<<f[0][0]<<" divisor=1 cert=0\n";
 for(int h=1;h<=H;++h){I mn=std::numeric_limits<I>::max(),newmx=0;I div=std::max<I>(1,(I(n)*mx+CAP-1)/CAP);Divider divide(div);
 for(int p=0;p<t;++p){auto& tt=tasks[p];
 #pragma omp parallel for schedule(dynamic,1) reduction(min:mn) reduction(max:newmx)
  for(size_t i=0;i<tt.size();++i){auto& q=tt[i];U u=q.off,v=q.append;auto fn=[&](int s){Row r=row(s,f[p+1].get()+v);I zz=divide(r.sum);assert(std::abs(zz)<=CAP);f[p][u++]=S(zz);v+=r.k;mn=std::min(mn,zz);newmx=std::max(newmx,std::abs(zz));};visit(p-q.k,q.s,fn);assert(u==q.off+C[p-q.k][q.s]&&v==q.append+C[p+1-q.k][q.s]);}}
 auto& tt=tasks[t-1];
 #pragma omp parallel for schedule(dynamic,1) reduction(min:mn) reduction(max:newmx)
 for(size_t i=0;i<tt.size();++i){auto& q=tt[i];U v=q.append;auto cur=q.cursor;auto fn=[&](int s){Row r=row(s,f[t].get()+v);v+=r.k;for(int k=0;k<r.k;++k){I zz=divide(with_oldest(r,k));assert(std::abs(zz)<=CAP);int j=r.j[k];assert(cur[j]<q.lim[j]);g[cur[j]++]=S(zz);mn=std::min(mn,zz);newmx=std::max(newmx,std::abs(zz));}};visit(t-1-q.k,q.s,fn);assert(v==q.append+C[t-q.k][q.s]);assert(cur==q.lim);}
 f[t].swap(g);mx=newmx;bool cert=h>=firstCert&&mn>0;std::cout<<"h="<<h<<" min="<<mn<<" max="<<mx<<" empty="<<f[0][0]<<" divisor="<<div<<" cert="<<cert<<'\n'<<std::flush;if(cert)break;
 }
}
