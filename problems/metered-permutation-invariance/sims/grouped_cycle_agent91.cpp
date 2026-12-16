// A91 signed count-potential adaptation of A101 grouped_transfer101.cpp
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
using U=uint64_t;using S=uint16_t;using I=int32_t;
static constexpr I CAP=65520;
static constexpr int GMAX=24,TMAX=16;
int G,t,n,H,sign,a,b,NS,base,firstCert;
std::array<int,GMAX> cap,stride,start;
std::vector<std::array<uint8_t,GMAX>> rem;
std::vector<uint32_t> masks;
std::vector<std::vector<U>> C;
struct Task {int k,s; U off,append; std::array<int,4> prefix; std::array<U,GMAX> cursor,lim;};
std::vector<std::vector<Task>> tasks;
struct Divider { I d; U inv; Divider(I dd):d(dd),inv((U(1)<<32)/dd){} I operator()(I x) const {U z=x<0?U(-x)+d-1:U(x),q=(z*inv)>>32; if(z-q*d>=U(d))++q; return x<0?-I(q):I(q);}};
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
inline Row row(int s,const S* src){Row r;r.k=0;r.sum=0;I v=0;for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m),h=r.k++;r.j[h]=j;r.c[h]=cap[j]-rem[s][j];r.w[h]=sign*I(src[h]);r.prev[h]=v;r.np[h]=negpart(v-r.w[h]);r.sum+=cap[j]*r.w[h]+r.c[h]*r.np[h];if(h){r.gap[h-1]=start[j]-start[r.j[h-1]]-cap[r.j[h-1]];r.sum+=r.gap[h-1]*v;}v=r.w[h];}assert(r.k>0);int h=r.k-1;r.gap[h]=n-start[r.j[h]]-cap[r.j[h]];r.sum+=r.gap[h]*v;return r;}
inline I with_oldest(const Row& r,int h){int j=r.j[h];if(r.c[h]+1<cap[j])return r.sum+r.np[h];I delta=(cap[j]+r.gap[h])*(r.prev[h]-r.w[h])-r.c[h]*r.np[h];if(h+1<r.k)delta+=r.c[h+1]*(negpart(r.prev[h]-r.w[h+1])-r.np[h+1]);return r.sum+delta;}
struct Ratio {U num,den;};
inline void update(Ratio &r,U x,U y){assert(y>0);if(sign>0?x*r.den<r.num*y:x*r.den>r.num*y)r={x,y};}
int main(int argc,char**argv){
 // t H sign lambda_num lambda_den firstCert cap_0 ...
 assert(argc>=8);t=atoi(argv[1]);H=atoi(argv[2]);sign=atoi(argv[3]);a=atoi(argv[4]);b=atoi(argv[5]);firstCert=atoi(argv[6]);G=argc-7;assert(G<=GMAX&&t>=1&&t<=TMAX&&H>=1&&(sign==1||sign==-1)&&a>0&&b>0&&a<=100000&&b<=100000);n=0;NS=1;
 for(int j=0;j<G;++j){cap[j]=atoi(argv[j+7]);assert(cap[j]>0);start[j]=n;n+=cap[j];stride[j]=NS;assert(NS<=10000000/(cap[j]+1));NS*=cap[j]+1;}assert(n>t&&n<=40&&NS<=10000000);base=NS-1;
 rem.resize(NS);masks.assign(NS,0);for(int s=0;s<NS;++s)for(int j=0;j<G;++j){rem[s][j]=(s/stride[j])%(cap[j]+1);if(rem[s][j])masks[s]|=1u<<j;}
 C.assign(t+1,std::vector<U>(NS,0));for(int s=0;s<NS;++s)C[0][s]=1;for(int k=1;k<=t;++k)for(int s=0;s<NS;++s)for(uint32_t m=masks[s];m;m&=m-1){int j=__builtin_ctz(m);assert(C[k][s]<=UINT64_MAX-C[k-1][s-stride[j]]);C[k][s]+=C[k-1][s-stride[j]];}assert(C[t][base]<UINT64_MAX/8);
 tasks.resize(t);for(int p=0;p<t;++p){task_rec(p,0,base,Task{},std::min(3,p));U total=0,app=0;for(auto& q:tasks[p]){assert(q.off==total&&q.append==app);total+=C[p-q.k][q.s];app+=C[p+1-q.k][q.s];}assert(total==C[p][base]&&app==C[p+1][base]);}
 std::vector<std::unique_ptr<S[]>> f(t+1);for(int p=0;p<=t;++p)f[p].reset(new S[C[p][base]]);std::unique_ptr<S[]> g(new S[C[t][base]]);
 I scale=CAP,mx=scale;
 std::cerr<<"n="<<n<<" t="<<t<<" groups="<<G<<" state="<<C[t][base]<<" tails="<<C[t-1][base]<<" cap="<<CAP<<" tasks="<<tasks[t-1].size()<<"\n";
 for(int p=0;p<=t;++p){
 #pragma omp parallel for schedule(static)
 for(U j=0;j<C[p][base];++j)f[p][j]=scale;}
 std::cout<<"h=0 min="<<scale<<" max="<<scale<<" empty="<<scale<<" divisor=1 ratio_num=0 ratio_den=1 cert=0\n";
 for(int h=1;h<=H;++h){I mn=std::numeric_limits<I>::max(),newmx=0;I div=std::max<I>(1,(I(n)*mx+CAP-1)/CAP);Divider divide(div);Ratio ratio=sign>0?Ratio{CAP+1,1}:Ratio{0,1};
 for(int p=0;p<t;++p){auto& tt=tasks[p];
 #pragma omp parallel reduction(min:mn) reduction(max:newmx)
 {Ratio rr=ratio;
 #pragma omp for schedule(dynamic,1)
  for(size_t i=0;i<tt.size();++i){auto& q=tt[i];U u=q.off,v=q.append;auto fn=[&](int s){Row r=row(s,f[p+1].get()+v);I zz=sign*divide(r.sum);assert(zz>0&&zz<=CAP);update(rr,zz,f[p][u]);f[p][u++]=S(zz);v+=r.k;mn=std::min(mn,zz);newmx=std::max(newmx,zz);};visit(p-q.k,q.s,fn);assert(u==q.off+C[p-q.k][q.s]&&v==q.append+C[p+1-q.k][q.s]);}
 #pragma omp critical
 update(ratio,rr.num,rr.den);}}
 auto& tt=tasks[t-1];
 #pragma omp parallel reduction(min:mn) reduction(max:newmx)
 {Ratio rr=ratio;
 #pragma omp for schedule(dynamic,1)
 for(size_t i=0;i<tt.size();++i){auto& q=tt[i];U v=q.append;auto cur=q.cursor;auto fn=[&](int s){Row r=row(s,f[t].get()+v);v+=r.k;for(int k=0;k<r.k;++k){I zz=sign*divide(with_oldest(r,k));assert(zz>0&&zz<=CAP);int j=r.j[k];assert(cur[j]<q.lim[j]);update(rr,zz,f[t][cur[j]]);g[cur[j]++]=S(zz);mn=std::min(mn,zz);newmx=std::max(newmx,zz);}};visit(t-1-q.k,q.s,fn);assert(v==q.append+C[t-q.k][q.s]);assert(cur==q.lim);}
 #pragma omp critical
 update(ratio,rr.num,rr.den);}
 f[t].swap(g);mx=newmx;bool cert=h-1>=firstCert&&(sign>0?U(div)*ratio.num*b>=ratio.den*U(a):U(div)*ratio.num*b<=ratio.den*U(a));std::cout<<"h="<<h<<" min="<<mn<<" max="<<mx<<" empty="<<f[0][0]<<" divisor="<<div<<" ratio_num="<<ratio.num<<" ratio_den="<<ratio.den<<" cert="<<cert<<'\n'<<std::flush;if(cert)break;
 }
}
