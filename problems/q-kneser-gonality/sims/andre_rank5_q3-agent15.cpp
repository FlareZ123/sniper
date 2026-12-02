// Exact enumeration of rank-five ternary Andre spread + one extra 5-space.
// g++ -std=c++20 -O3 -march=native -fopenmp andre_rank5_q3-agent15.cpp -o andre && ./andre
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <omp.h>
using namespace std;
constexpr int Q=243;
uint16_t ad[Q][Q],mu[Q][Q],fr[5][Q],iv[Q];
int neg[Q],norm[Q],pow3[6]={1,3,9,27,81,243};
int plus3(int a,int b){int x=0; for(int j=0;j<5;j++){x+=((a%3+b%3)%3)*pow3[j];a/=3;b/=3;}return x;}
int mul3(int a,int b){int c[9]={};int x[5],y[5];for(int i=0;i<5;i++){x[i]=a%3;a/=3;y[i]=b%3;b/=3;}for(int i=0;i<5;i++)for(int j=0;j<5;j++)c[i+j]=(c[i+j]+x[i]*y[j])%3; // z^5=z+1
 for(int i=8;i>=5;i--){c[i-5]=(c[i-5]+c[i])%3;c[i-4]=(c[i-4]+c[i])%3;}int r=0;for(int i=0;i<5;i++)r+=c[i]*pow3[i];return r;}
int pw(int a,int b){int r=1;while(b){if(b&1)r=mu[r][a];a=mu[a][a];b>>=1;}return r;}
void setup(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=plus3(a,b);mu[a][b]=mul3(a,b);}for(int a=0;a<Q;a++){neg[a]=ad[a][a];for(int j=0;j<5;j++)fr[j][a]=pw(a,pow3[j]);norm[a]=pw(a,121);if(a){iv[a]=pw(a,241);assert(mu[a][iv[a]]==1);assert(norm[a]==1||norm[a]==2);}}}
using Bas=vector<int>;
vector<int> span(const Bas& b){vector<int> a{0};for(int u:b){size_t n=a.size();for(int j=0;j<2;j++)for(size_t i=0;i<n;i++)a.push_back(ad[a[i]][j?neg[u]:u]);}sort(a.begin(),a.end());assert(unique(a.begin(),a.end())==a.end());return a;}
vector<Bas> spaces(int a){vector<Bas> out;for(int mask=0;mask<32;mask++)if(popcount((unsigned)mask)==a){Bas b;vector<pair<int,int>> free;for(int j=0;j<5;j++)if(mask>>j&1){int i=b.size();b.push_back(pow3[j]);for(int l=j+1;l<5;l++)if(!(mask>>l&1))free.push_back({i,l});}int n=1;for(auto _ :free)n*=3;for(int z=0;z<n;z++){int c=z;Bas u=b;for(auto [i,l]:free){u[i]+=(c%3)*pow3[l];c/=3;}out.push_back(u);}}return out;}
vector<Bas> reps(const vector<Bas>& ss){set<vector<int>> seen;vector<Bas> out;for(const auto& b:ss){auto H=span(b);if(seen.count(H))continue;out.push_back(b);for(int u=1;u<Q;u++){vector<int> v;for(int x:H)v.push_back(mu[u][x]);sort(v.begin(),v.end());seen.insert(v);}}assert(seen.size()==ss.size());return out;}
vector<int> complement_reps(const Bas& h){Bas full=h,comp;auto s=span(full);for(int i=0;i<5;i++)if(!binary_search(s.begin(),s.end(),pow3[i])){full.push_back(pow3[i]);comp.push_back(pow3[i]);s=span(full);}assert(s.size()==Q);vector<int> r{0};for(int u:comp){int n=r.size();for(int j=0;j<2;j++)for(int i=0;i<n;i++)r.push_back(ad[r[i]][j?neg[u]:u]);}return r;}
struct Bits {array<uint64_t,4> v{}; void set(int i){v[i>>6]|=1ull<<(i&63);} void join(const Bits& b){for(int i=0;i<4;i++)v[i]|=b.v[i];} void meet(const Bits& b){for(int i=0;i<4;i++)v[i]&=b.v[i];} bool any()const{return v[0]||v[1]||v[2]||v[3];} int size() const {int n=0;for(auto x:v)n+=popcount(x);return n;}};
int direction(int x,int y,int r){if(!x){assert(y);return Q;}if(!y)return 0;int c=mu[norm[y]][iv[norm[x]]];int e=c==1?0:r;int a=mu[y][iv[fr[e][x]]];assert(norm[a]==c);return a;}
struct Result {int r,s,a,hid; int best=Q+1; long long total=0;array<long long,Q+2> hist{},hist_max2{}; Bas H,X,F;};
Result run(int r,int s,int a,int hid,const Bas& H,const vector<Bas>& xs){
 Result res;res.r=r;res.s=s;res.a=a;res.hid=hid;res.H=H;auto hs=span(H),cr=complement_reps(H);int R=cr.size();int loc[Q];fill(loc,loc+Q,-1);for(int i=0;i<R;i++)loc[cr[i]]=i;vector<vector<int>> ca(R,vector<int>(R));vector<int> cn(R);for(int i=0;i<R;i++){cn[i]=loc[neg[cr[i]]];assert(cn[i]>=0);for(int j=0;j<R;j++){ca[i][j]=loc[ad[cr[i]][cr[j]]];assert(ca[i][j]>=0);}}
 vector<Bits> B(Q*R);for(int t=1;t<Q;t++)for(int c=0;c<R;c++)for(int h:hs){int z=ad[cr[c]][h];int x=s?z:t, y=s?ad[z][t]:z;B[t*R+c].set(direction(x,y,r));}
 Bits high;high.set(s?1:Q);
 auto record=[&](Bits& b,const Bas& x,int u,int v,int w,bool max2=false){int t=b.size();res.hist[t]++;if(max2)res.hist_max2[t]++;res.total++;if(t<res.best){res.best=t;res.X=x;res.F={cr[u],cr[v]};if(a==2)res.F.push_back(cr[w]);}};
 for(const auto& x:xs){int t1=x[0],t2=x[1];const Bits* p1=&B[t1*R];array<const Bits*,3> p2{&B[t2*R],&B[ad[t2][t1]*R],&B[ad[t2][neg[t1]]*R]};array<const Bits*,9> p3{};if(a==2){int t3=x[2];int ts1[3]={0,t1,neg[t1]},ts2[3]={0,t2,neg[t2]};for(int i=0;i<3;i++)for(int j=0;j<3;j++)p3[3*i+j]=&B[ad[t3][ad[ts1[i]][ts2[j]]]*R];}
  for(int u=0;u<R;u++)for(int v=0;v<R;v++){Bits base=high,common=p1[u];base.join(p1[u]);base.join(p2[0][v]);base.join(p2[1][ca[v][u]]);base.join(p2[2][ca[v][cn[u]]]);common.meet(p2[0][v]);common.meet(p2[1][ca[v][u]]);common.meet(p2[2][ca[v][cn[u]]]);if(a==3){record(base,x,u,v,0);continue;}int us[3]={0,u,cn[u]},vs[3]={0,v,cn[v]};int off[9];for(int i=0;i<3;i++)for(int j=0;j<3;j++)off[3*i+j]=ca[us[i]][vs[j]];for(int w=0;w<R;w++){Bits b=base,all=common;for(int j=0;j<9;j++){const Bits& p=p3[j][ca[w][off[j]]];b.join(p);all.meet(p);}record(b,x,u,v,w,!all.any());}}
 }
 long long expect=xs.size();for(int j=0;j<5-a;j++)expect*=R;assert(res.total==expect);return res;
}
void printvec(const Bas& x){for(int u:x)cout<<" "<<u;}
int main(int argc,char** argv){setup();auto ss2=spaces(2),ss3=spaces(3);assert(ss2.size()==1210&&ss3.size()==1210);auto rr2=reps(ss2),rr3=reps(ss3);assert(rr2.size()==10&&rr3.size()==10);cerr<<"field and orbit tests PASS, 1210 spaces / 10 orbits each\n";vector<array<int,4>> jobs;for(int r=0;r<=2;r++)for(int s=0;s<=1;s++)for(int a=2;a<=3;a++)for(int hid=0;hid<10;hid++)jobs.push_back({r,s,a,hid});if(argc>1){int a=stoi(argv[1]);erase_if(jobs,[&](auto x){return x[2]!=a;});}vector<Result> results(jobs.size());
 #pragma omp parallel for schedule(dynamic)
 for(size_t j=0;j<jobs.size();j++){auto [r,s,a,hid]=jobs[j];auto z=run(r,s,a,hid,(a==2?rr2:rr3)[hid],a==2?ss3:ss2);results[j]=z;
 #pragma omp critical
 {cerr<<"done "<<r<<" "<<s<<" "<<a<<" "<<hid<<" minimum "<<z.best<<" total "<<z.total<<"\n";}}
 for(int r=0;r<=2;r++)for(int s=0;s<=1;s++)for(int a=2;a<=3;a++){long long total=0;int best=Q+1;array<long long,Q+2> hist{},hist_max2{};Result witness;for(auto z:results)if(z.r==r&&z.s==s&&z.a==a){total+=z.total;for(int i=0;i<=Q+1;i++){hist[i]+=z.hist[i];hist_max2[i]+=z.hist_max2[i];}if(z.best<best){best=z.best;witness=z;}}if(!total)continue;cout<<"r="<<r<<" high="<<(s?"diagonal":"vertical")<<" dim="<<a<<" total="<<total<<" min="<<best<<" H:";printvec(witness.H);cout<<" X:";printvec(witness.X);cout<<" F:";printvec(witness.F);cout<<"\nhist";for(int i=0;i<=Q+1;i++)if(hist[i])cout<<" "<<i<<":"<<hist[i];cout<<"\n";if(a==2){cout<<"max2";for(int i=0;i<=Q+1;i++)if(hist_max2[i])cout<<" "<<i<<":"<<hist_max2[i];cout<<"\n";}}
}
