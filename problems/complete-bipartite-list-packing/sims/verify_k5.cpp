// Sharp 5-list-packing threshold on K_{5,t}. All final checks integer.
// g++ -std=c++17 -O3 -fopenmp verify_k5.cpp -o verify_k5 && OMP_NUM_THREADS=5 ./verify_k5
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int D=5,M=(1<<D)-1,TARGET=625;
using Prof=array<unsigned char,M>;using Perm=array<unsigned char,D>;using Board=array<Perm,D>;
vector<Perm> perms;vector<array<unsigned char,M>> transforms;
vector<Prof> profiles;Prof x{};array<int,D> rem{5,5,5,5,5};uint64_t total=0;
bool canonical(){for(auto &p:transforms){for(int i=0;i<M;i++){auto a=x[p[i]],b=x[i];if(a<b)return false;if(a>b)break;}}return true;}
void enumerate(int mask){if(mask==M+1){for(int i:rem)if(i)return;total++;if(canonical())profiles.push_back(x);return;}int a=5;for(int j=0;j<D;j++)if(mask>>j&1)a=min(a,rem[j]);for(int i=0;i<=a;i++){x[mask-1]=i;for(int j=0;j<D;j++)if(mask>>j&1)rem[j]-=i;enumerate(mask+1);for(int j=0;j<D;j++)if(mask>>j&1)rem[j]+=i;}}
struct Data{Board L{};array<unsigned char,25> type{};int m;Prof p;Data(Prof q):p(q){array<int,D> len{};m=0;for(int s=1;s<=M;s++)for(int k=0;k<p[s-1];k++){type[m]=s;for(int i=0;i<D;i++)if(s>>i&1)L[i][len[i]++]=m;m++;}for(int i:len)assert(i==D);}};
int score(const Board&b,int m){unsigned char F[25]{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;unsigned char count[32]{};for(int c=0;c<m;c++)for(int j=F[c];j;j=(j-1)&F[c])count[j]++;int s=0;for(int j=1;j<=M;j++){int t=__builtin_popcount(j);int e=count[j]-(D-t);if(e>0)s+=(t==1?1:10)*e;}return s;}
uint32_t encode(const Board&b,const Data&d){Perm rel;for(int j=0;j<D;j++)rel[j]=find(d.L[0].begin(),d.L[0].end(),b[0][j])-d.L[0].begin();uint32_t r=0;for(int i=1;i<D;i++){Perm p;for(int j=0;j<D;j++)p[rel[j]]=find(d.L[i].begin(),d.L[i].end(),b[i][j])-d.L[i].begin();int idx=lower_bound(perms.begin(),perms.end(),p)-perms.begin();assert(idx<120&&perms[idx]==p);r=r*120+idx;}return r;}
Board decode(uint32_t r,const Data&d){assert(r<120u*120*120*120);Board b=d.L;for(int i=D-1;i>=1;i--){auto p=perms[r%120];r/=120;for(int j=0;j<D;j++)b[i][j]=d.L[i][p[j]];}return b;}
template<class It>void permute(It begin,It end,mt19937&rng){for(int n=end-begin;n>1;n--)swap(begin[n-1],begin[rng()%n]);}
uint32_t universal(const Data&d,int seed,int tries,int steps){mt19937 rng(seed);Board b=d.L;int sc=score(b,d.m);if(!sc)return encode(b,d);if(d.m>20)return UINT32_MAX;array<int,25> rank;for(int t=0;t<tries;t++){iota(rank.begin(),rank.end(),0);permute(rank.begin(),rank.begin()+d.m,rng);b=d.L;for(auto&r:b)sort(r.begin(),r.end(),[&](int a,int c){return rank[a]<rank[c];});sc=score(b,d.m);if(!sc)return encode(b,d);for(int step=0;step<steps;step++){int i=rng()%D,j=rng()%D,k=rng()%D;if(j==k)continue;swap(b[i][j],b[i][k]);int z=score(b,d.m);if(!z)return encode(b,d);if(z<=sc||(rng()%100)<(step%100==99?12:0))sc=z;else swap(b[i][j],b[i][k]);}}return UINT32_MAX;}
struct Pat{array<uint32_t,D> ks{};bool operator<(const Pat&x)const{return ks<x.ks;}};
// Exact Hall obstruction set: reject every multi-label violation, and list distinct full columns.
bool getpat(const Board&b,const Data&d,Pat&pat){unsigned char F[25]{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;unsigned char count[32]{};for(int c=0;c<d.m;c++)for(int j=F[c];j;j=(j-1)&F[c])count[j]++;for(int j=1;j<=M;j++){int t=__builtin_popcount(j);if(t>=2&&count[j]>D-t)return false;}int z=0;uint32_t prev[5]{};int np=0;for(int j=0;j<D;j++)if(count[1<<j]==D){uint32_t leaf=0;array<int,D> T;for(int i=0;i<D;i++){leaf|=1u<<b[i][j];T[i]=d.type[b[i][j]];}bool seen=false;for(int i=0;i<np;i++)if(prev[i]==leaf)seen=true;if(seen)continue;prev[np++]=leaf;sort(T.begin(),T.end());uint32_t key=0;for(int t:T)key=(key<<5)|t;pat.ks[z++]=key;}sort(pat.ks.begin(),pat.ks.end());return true;}
map<Pat,uint32_t> generate(const Data&d,int samples,int seed){mt19937 rng(seed);map<Pat,uint32_t> seen;Board b;auto add=[&](){Pat p;if(getpat(b,d,p)){if(!seen.count(p))seen[p]=encode(b,d);return true;}return false;};array<int,25> rank;for(int t=0;t<samples;t++){b=d.L;if(t%4==0){iota(rank.begin(),rank.end(),0);permute(rank.begin(),rank.begin()+d.m,rng);for(auto&r:b)sort(r.begin(),r.end(),[&](int a,int c){return rank[a]<rank[c];});int sc=score(b,d.m);add();for(int k=0;k<30;k++){int i=rng()%D,j=rng()%D,l=rng()%D;if(j==l)continue;swap(b[i][j],b[i][l]);int ns=score(b,d.m);if(ns<=sc||(rng()%100)<4){sc=ns;add();}else swap(b[i][j],b[i][l]);}}else{for(int j=1;j<D;j++)permute(b[j].begin(),b[j].end(),rng);add();}}return seen;}
int choose(int n,int k){if(k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int capacity(uint32_t key,const Data&d){int cnt[32]{};for(int i=0;i<D;i++){cnt[key&31]++;key>>=5;}int c=1;for(int t=1;t<=M;t++)if(cnt[t])c*=choose(d.p[t-1],cnt[t]);assert(c>0);return c;}
using Weights=vector<pair<uint32_t,int>>; // weights in units of 1/denominator
// Independent direct verification: enumerate all Hall subsets and every possible failed leaf. The discovery
// routine uses column signatures; this verifier checks from the reconstructed board.
void verify(const Data&d,const Weights&w,int den){assert(den>0);int64_t sum=0;for(auto [idx,n]:w){assert(n>0);sum+=n;assert(idx<120u*120*120*120);}assert(sum>=TARGET*den);
map<uint32_t,int64_t> counts;for(auto [idx,n]:w){Board b=decode(idx,d);unsigned char F[25]{};for(int i=0;i<D;i++){Perm row=b[i];sort(row.begin(),row.end());assert(row==d.L[i]);for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;}
for(int J=1;J<=M;J++)if(__builtin_popcount(J)>1){int c=0;for(int a=0;a<d.m;a++)c+=(F[a]&J)==J;assert(c<=D-__builtin_popcount(J));}
set<uint32_t> leaves;for(int j=0;j<D;j++){uint32_t leaf=0;for(int i=0;i<D;i++)leaf|=1u<<b[i][j];if(__builtin_popcount(leaf)==D)leaves.insert(leaf);}for(uint32_t leaf:leaves){array<int,D> t{};int i=0;for(int a=0;a<d.m;a++)if(leaf>>a&1)t[i++]=d.type[a];assert(i==D);sort(t.begin(),t.end());uint32_t key=0;for(int z:t)key=(key<<5)|z;counts[key]+=n;}}
for(auto [key,n]:counts)assert(n<=int64_t(den)*capacity(key,d));}
// Greedy discovery of integer capacity-feasible weights, with exact final verification.
Weights greedy(const Data&d,const map<Pat,uint32_t>&seen,int seed,int trials){map<uint32_t,int> ids;vector<int> cap;vector<vector<pair<int,int>>> rows;vector<uint32_t> board;for(auto&[p,idx]:seen){map<int,int> row;for(auto key:p.ks)if(key){if(!ids.count(key)){int z=ids.size();ids[key]=z;cap.push_back(capacity(key,d));}row[ids[key]]++;}if(row.empty())return {{idx,TARGET}};rows.emplace_back(row.begin(),row.end());board.push_back(idx);}mt19937 rng(seed);for(int tr=0;tr<trials;tr++){vector<int> c=cap;Weights w;int total=0;while(total<TARGET){int best=-1,bw=0;uint64_t bestval=0;for(int j=0;j<(int)rows.size();j++){int maxw=TARGET;for(auto [k,m]:rows[j])maxw=min(maxw,c[k]/m);if(maxw==0)continue;uint64_t val=uint64_t(maxw)*(1000+(tr? rng()%(tr<10?201:1001):0));if(val>bestval){bestval=val;best=j;bw=maxw;}}if(best<0)break;int z=min(bw,TARGET-total);w.emplace_back(board[best],z);total+=z;for(auto [k,m]:rows[best])c[k]-=m*z;}if(total>=TARGET)return w;}return {};}
pair<int,Weights> fallback(int i){switch(i){
case 56667:return {1,{{1461540,50},{171073202,50},{172594782,200},{181351018,100},{34484170,50},{149901447,100},{110797844,50},{202697369,100}}};
case 56690:return {1,{{178246032,192},{182752908,158},{60758436,34},{172383468,16},{126448632,64},{52861325,18},{135742865,32},{96813339,12},{103823264,36},{25885195,36},{194956980,14},{56410301,48},{60713272,34},{63801332,44},{155117081,32},{198129445,14}}};
case 56692:return {1,{{88432958,112},{156610764,32},{172085964,160},{92860668,16},{82292747,64},{125400707,64},{186754298,48},{71781303,64},{5434506,32},{50362482,16},{154083571,48},{50368304,48}}};
case 56696:return {1,{{15652508,75},{16516286,50},{138586490,150},{175263781,150},{31761026,100},{113957925,100}}};
case 56697:return {1,{{110721870,15},{92525296,20},{8132636,80},{151655827,75},{155379432,15},{111591485,50},{80051515,60},{156661133,80},{200355905,40},{97125965,20},{128130515,35},{12180001,5},{58525575,20},{1438706,40},{188945858,20},{190509196,40},{179654186,10}}};
case 56699:return {2,{{178880198,90},{102713179,420},{62620567,245},{51781109,5},{81229816,180},{16910914,25},{49398167,175},{111477660,150}}};
case 56702:return {1,{{178690381,128},{179367181,208},{111361806,80},{12433454,128},{204139923,112}}};
case 56703:return {1,{{28230852,304},{206633166,112},{193292572,16},{92000349,112},{116641984,32},{53976710,32},{77698852,48},{134734419,48}}};
case 56707:return {1,{{105611102,150},{14594682,100},{188919567,100},{18050682,75},{184491673,200}}};
case 56708:return {7,{{86796435,800},{38110231,800},{154906372,800},{106091809,2000}}};
default:return {0,{}};}}
int main(int argc,char**argv){Perm p{0,1,2,3,4};do{perms.push_back(p);array<unsigned char,M> t;for(int s=1;s<=M;s++){int a=0;for(int j=0;j<D;j++)if(s>>j&1)a|=1<<p[j];t[s-1]=a-1;}transforms.push_back(t);}while(next_permutation(p.begin(),p.end()));enumerate(1);sort(profiles.begin(),profiles.end(),[](auto&a,auto&b){int sa=accumulate(a.begin(),a.end(),0),sb=accumulate(b.begin(),b.end(),0);return sa!=sb?sa<sb:a<b;});assert(total==5442547&&profiles.size()==56712);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):profiles.size();assert(0<=lo&&lo<=hi&&hi<=(int)profiles.size());vector<int> status(hi-lo);vector<int> support(hi-lo);
#pragma omp parallel for schedule(dynamic,16)
for(int i=lo;i<hi;i++){Data d(profiles[i]);auto u=universal(d,i+18,5,100);if(u==UINT32_MAX)u=universal(d,i+18,100,2000);if(u!=UINT32_MAX){assert(score(decode(u,d),d.m)==0);verify(d,{{u,TARGET}},1);status[i-lo]=1;continue;}auto f=fallback(i);if(f.first){verify(d,f.second,f.first);status[i-lo]=3;support[i-lo]=f.second.size();continue;}auto seen=generate(d,5000,i+18);auto w=greedy(d,seen,i,60);if(w.empty()){seen=generate(d,20000,i+12345);w=greedy(d,seen,i+54321,160);}if(w.empty()){status[i-lo]=0;continue;}verify(d,w,1);status[i-lo]=2;support[i-lo]=w.size();}
int count[4]{},sup=0;for(int i=lo;i<hi;i++){count[status[i-lo]]++;sup+=support[i-lo];if(!status[i-lo])cout<<"unresolved "<<i<<'\n';}cout<<"profiles "<<total<<" canonical "<<profiles.size()<<" range "<<lo<<' '<<hi<<" universal "<<count[1]<<" greedy "<<count[2]<<" fallback "<<count[3]<<" failed "<<count[0]<<" weighted support "<<sup<<'\n';return count[0]!=0;}
