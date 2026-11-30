// Exact six-row sparse-profile certificates. Compile with assertions enabled:
// g++ -std=c++17 -O3 -fopenmp verify_k6.cpp -o verify_k6
// ./verify_k6 k6-fallback.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <sstream>
#include <tuple>
#include <vector>
using namespace std;
constexpr int D=6,M=(1<<D)-1,TARGET=7776;
using Prof=array<unsigned char,M>;using Perm=array<unsigned char,D>;using Board=array<Perm,D>;
using Id=uint64_t; constexpr Id NO=UINT64_MAX;
vector<Perm> perms;
vector<Prof> profiles;
vector<vector<int>> maps;array<int,D> rowmask{};int qcur;
uint64_t labeled=0, canonical=0;
bool canon(){array<int,D>a;for(auto &p:maps){for(int i=0;i<D;i++)a[i]=p[rowmask[i]];sort(a.begin(),a.end());if(a<rowmask)return false;}return true;}
void enumerate(int r,int lo){if(r==D){int mask=0;for(int j=0;j<qcur;j++){int n=0;for(int i:rowmask)n+=(i>>j)&1;if(n<2)return;}labeled++;if(!canon())return;canonical++;Prof p{};for(int i=0;i<D;i++)p[(1<<i)-1]=D-__builtin_popcount(rowmask[i]);for(int j=0;j<qcur;j++){int m=0;for(int i=0;i<D;i++)m|=((rowmask[i]>>j)&1)<<i;p[m-1]++;}profiles.push_back(p);return;}for(int x=lo;x<(1<<qcur);x++){rowmask[r]=x;enumerate(r+1,x);}}
struct Data{Board L{};array<unsigned char,36> type{};int m;Prof p;int npairs=0;Data(Prof q):p(q){array<int,D> len{};m=0;for(int s=1;s<=M;s++)for(int k=0;k<p[s-1];k++){type[m]=s;npairs+=__builtin_popcount(s)/2;for(int i=0;i<D;i++)if(s>>i&1)L[i][len[i]++]=m;m++;}for(int i:len)assert(i==D);}};
int score(const Board&b,int m){unsigned char F[36]{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;unsigned char count[64]{};for(int c=0;c<m;c++)for(int j=F[c];j;j=(j-1)&F[c])count[j]++;int s=0;for(int j=1;j<=M;j++){int t=__builtin_popcount(j);int e=count[j]-(D-t);if(e>0)s+=(t==1?1:10)*e;}return s;}
Id encode(const Board&b,const Data&d){Perm rel;for(int j=0;j<D;j++)rel[j]=find(d.L[0].begin(),d.L[0].end(),b[0][j])-d.L[0].begin();Id r=0;for(int i=1;i<D;i++){Perm p;for(int j=0;j<D;j++)p[rel[j]]=find(d.L[i].begin(),d.L[i].end(),b[i][j])-d.L[i].begin();int idx=lower_bound(perms.begin(),perms.end(),p)-perms.begin();assert(idx<720&&perms[idx]==p);r=r*720+idx;}return r;}
Board decode(Id r,const Data&d){Board b=d.L;for(int i=D-1;i>=1;i--){auto p=perms[r%720];r/=720;for(int j=0;j<D;j++)b[i][j]=d.L[i][p[j]];}assert(r==0);return b;}
template<class It>void permute(It begin,It end,mt19937&rng){for(int n=end-begin;n>1;n--)swap(begin[n-1],begin[rng()%n]);}
Board pairboard(const Data&d,mt19937&rng){Board b;for(auto &a:b)a.fill(255);vector<array<int,3>> pairs;for(int c=0;c<d.m;c++){vector<int>rows;for(int i=0;i<D;i++)if(d.type[c]>>i&1)rows.push_back(i);permute(rows.begin(),rows.end(),rng);for(int k=1;k<(int)rows.size();k+=2)pairs.push_back({c,rows[k-1],rows[k]});}assert(pairs.size()==d.npairs);permute(pairs.begin(),pairs.end(),rng);for(int j=0;j<min((int)pairs.size(),D);j++){auto [c,u,v]=pairs[j];b[u][j]=b[v][j]=c;}for(int i=0;i<D;i++){vector<int>a;for(int c:d.L[i])if(find(b[i].begin(),b[i].end(),c)==b[i].end())a.push_back(c);permute(a.begin(),a.end(),rng);for(int j=0;j<D;j++)if(b[i][j]==255){b[i][j]=a.back();a.pop_back();}}return b;}
Id universal(const Data&d,int seed,int tries,int steps){if(d.npairs<D)return NO;mt19937 rng(seed);Board b=d.L;int sc=score(b,d.m);if(!sc)return encode(b,d);for(int t=0;t<tries;t++){b=pairboard(d,rng);sc=score(b,d.m);if(!sc)return encode(b,d);for(int step=0;step<steps;step++){int i=rng()%D,j=rng()%D,k=rng()%D;if(j==k)continue;swap(b[i][j],b[i][k]);int z=score(b,d.m);if(!z)return encode(b,d);if(z<=sc||(rng()%100)<(step%100==99?12:0))sc=z;else swap(b[i][j],b[i][k]);}}return NO;}
struct Pat{array<uint64_t,D> ks{};bool operator<(const Pat&x)const{return ks<x.ks;}};
bool getpat(const Board&b,const Data&d,Pat&pat){unsigned char F[36]{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;unsigned char count[64]{};for(int c=0;c<d.m;c++)for(int j=F[c];j;j=(j-1)&F[c])count[j]++;for(int j=1;j<=M;j++){int t=__builtin_popcount(j);if(t>=2&&count[j]>D-t)return false;}int z=0;uint64_t prev[6]{};int np=0;for(int j=0;j<D;j++)if(count[1<<j]==D){uint64_t leaf=0;array<int,D> T;for(int i=0;i<D;i++){leaf|=1ULL<<b[i][j];T[i]=d.type[b[i][j]];}bool seen=false;for(int i=0;i<np;i++)if(prev[i]==leaf)seen=true;if(seen)continue;prev[np++]=leaf;sort(T.begin(),T.end());uint64_t key=0;for(int t:T)key=(key<<D)|t;pat.ks[z++]=key;}sort(pat.ks.begin(),pat.ks.end());return true;}
map<Pat,Id> generate(const Data&d,int samples,int seed){mt19937 rng(seed);map<Pat,Id> seen;Board b;auto add=[&](){Pat p;if(getpat(b,d,p)){if(!seen.count(p))seen[p]=encode(b,d);return true;}return false;};array<int,36> rank;for(int t=0;t<samples;t++){b=d.L;if(t%4==0){b=pairboard(d,rng);int sc=score(b,d.m);add();for(int k=0;k<30;k++){int i=rng()%D,j=rng()%D,l=rng()%D;if(j==l)continue;swap(b[i][j],b[i][l]);int ns=score(b,d.m);if(ns<=sc||(rng()%100)<4){sc=ns;add();}else swap(b[i][j],b[i][l]);}}else{for(int j=1;j<D;j++)permute(b[j].begin(),b[j].end(),rng);add();}}return seen;}
int choose(int n,int k){if(k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int capacity(uint64_t key,const Data&d){int cnt[64]{};for(int i=0;i<D;i++){cnt[key&M]++;key>>=D;}int c=1;for(int t=1;t<=M;t++)if(cnt[t])c*=choose(d.p[t-1],cnt[t]);assert(c>0);return c;}
using Weights=vector<pair<Id,int>>;
void verify(const Data&d,const Weights&w,int den){assert(den>0);int64_t sum=0;for(auto [idx,n]:w){assert(n>0);sum+=n;decode(idx,d);}assert(sum>=TARGET*den);
map<uint64_t,int64_t> counts;for(auto [idx,n]:w){Board b=decode(idx,d);unsigned char F[36]{};for(int i=0;i<D;i++){Perm row=b[i];sort(row.begin(),row.end());assert(row==d.L[i]);for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;}
for(int J=1;J<=M;J++)if(__builtin_popcount(J)>1){int c=0;for(int a=0;a<d.m;a++)c+=(F[a]&J)==J;assert(c<=D-__builtin_popcount(J));}
set<uint64_t> leaves;for(int j=0;j<D;j++){uint64_t leaf=0;for(int i=0;i<D;i++)leaf|=1ULL<<b[i][j];if(__builtin_popcountll(leaf)==D)leaves.insert(leaf);}for(uint64_t leaf:leaves){array<int,D> t{};int i=0;for(int a=0;a<d.m;a++)if(leaf>>a&1)t[i++]=d.type[a];assert(i==D);sort(t.begin(),t.end());uint64_t key=0;for(int z:t)key=(key<<D)|z;counts[key]+=n;}}
for(auto [key,n]:counts)assert(n<=int64_t(den)*capacity(key,d));}
Weights greedy(const Data&d,const map<Pat,Id>&seen,int seed,int trials){map<uint64_t,int> ids;vector<int> cap;vector<vector<pair<int,int>>> rows;vector<Id> board;for(auto&[p,idx]:seen){map<int,int> row;for(auto key:p.ks)if(key){if(!ids.count(key)){int z=ids.size();ids[key]=z;cap.push_back(capacity(key,d));}row[ids[key]]++;}if(row.empty())return {{idx,TARGET}};rows.emplace_back(row.begin(),row.end());board.push_back(idx);}mt19937 rng(seed);Weights bestw;int besttotal=0;for(int tr=0;tr<trials;tr++){vector<int> c=cap;Weights w;int total=0;while(total<TARGET){int best=-1,bw=0;uint64_t bestval=0;for(int j=0;j<(int)rows.size();j++){int maxw=TARGET;for(auto [k,m]:rows[j])maxw=min(maxw,c[k]/m);if(maxw==0)continue;uint64_t val=uint64_t(maxw)*(1000+(tr? rng()%(tr<10?201:1001):0));if(val>bestval){bestval=val;best=j;bw=maxw;}}if(best<0)break;int z=min(bw,TARGET-total);w.emplace_back(board[best],z);total+=z;for(auto [k,m]:rows[best])c[k]-=m*z;}if(total>=TARGET)return w;if(total>besttotal){besttotal=total;bestw=w;}}return bestw;}
void generate_profiles(){for(qcur=0;qcur<D;qcur++){maps.clear();vector<int> p(qcur);iota(p.begin(),p.end(),0);do{vector<int> t(1<<qcur);for(int s=0;s<(1<<qcur);s++)for(int j=0;j<qcur;j++)if(s>>j&1)t[s]|=1<<p[j];maps.push_back(t);}while(next_permutation(p.begin(),p.end()));auto prev=profiles.size();enumerate(0,0);cerr<<"q="<<qcur<<" profiles "<<profiles.size()-prev<<"\n";}Perm p{0,1,2,3,4,5};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));cerr<<"total profiles "<<profiles.size()<<" raw sorted rows "<<labeled<<"\n";}
// Exact fallback certificates from a separate LP discovery pass. The verifier
// reads positive rational weights, converts to a common denominator and checks
// them using the same direct Hall/capacity inequalities as every other witness.
map<int,pair<int,Weights>> loadfallback(const char *file){
  ifstream f(file);assert(f.good());map<int,pair<int,Weights>> ans;string line;
  while(getline(f,line)){if(line.empty())continue;istringstream ss(line);int i;char type;ss>>i>>type;assert(ss&&type=='W'&&!ans.count(i));string t;vector<tuple<Id,int,int>> v;int den=1;
    while(ss>>t){size_t c=t.find(':'),s=t.find('/');assert(c!=string::npos);Id id=stoull(t.substr(0,c));int n=stoi(t.substr(c+1,s==string::npos?string::npos:s-c-1));int d=s==string::npos?1:stoi(t.substr(s+1));assert(n>0&&d>0);den=lcm(den,d);v.emplace_back(id,n,d);}
    Weights w;for(auto [id,n,d]:v)w.emplace_back(id,n*(den/d));ans.emplace(i,make_pair(den,w));
  }assert(ans.size()==36);return ans;
}
int main(int argc,char**argv){generate_profiles();assert(profiles.size()==16894&&labeled==1203791);const auto fallback=loadfallback(argc>1?argv[1]:"k6-fallback.txt");int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):profiles.size();assert(0<=lo&&lo<=hi&&hi<=(int)profiles.size());vector<int> status(hi-lo);vector<int> support(hi-lo);
#pragma omp parallel for schedule(dynamic,16)
for(int i=lo;i<hi;i++){Data d(profiles[i]);auto u=universal(d,i+18,20,500);if(u==NO&&d.npairs>=D)u=universal(d,i+18,100,2000);if(u!=NO){verify(d,{{u,TARGET}},1);status[i-lo]=1;continue;}auto f=fallback.find(i);if(f!=fallback.end()){verify(d,f->second.second,f->second.first);status[i-lo]=3;support[i-lo]=f->second.second.size();continue;}int samples=i<300?5000:3000;auto seen=generate(d,samples,i+18);auto w=greedy(d,seen,i,20);int total=0;for(auto [idx,n]:w)total+=n;if(total<TARGET){seen=generate(d,4*samples,i+12345);w=greedy(d,seen,i+54321,80);total=0;for(auto [idx,n]:w)total+=n;}if(total<TARGET){status[i-lo]=0;continue;}verify(d,w,1);status[i-lo]=2;support[i-lo]=w.size();}
int count[4]{},sup=0;for(int i=lo;i<hi;i++){count[status[i-lo]]++;sup+=support[i-lo];if(!status[i-lo])cout<<"unresolved "<<i<<'\n';}cout<<"profiles "<<profiles.size()<<" range "<<lo<<' '<<hi<<" universal "<<count[1]<<" greedy "<<count[2]<<" fallback "<<count[3]<<" failed "<<count[0]<<" weighted support "<<sup<<'\n';return count[0]!=0;}
