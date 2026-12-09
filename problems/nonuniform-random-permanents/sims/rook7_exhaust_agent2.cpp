#include <array>
#include <atomic>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <vector>
#include <thread>
#include <chrono>
#include <algorithm>
using namespace std;
constexpr int N=7,S=128,P=7,K=823543;
constexpr int FULL=127,ADJ=63;
using U=uint64_t;
struct Pair {uint8_t from,to;};
vector<Pair> tr[S];
int pop[S],pw[P+1],complement_key[K];
struct Choices {uint8_t m,next;};
vector<Choices> choices[64][S];
struct Job {int row[3];int cuts,edges;};
vector<Job> jobs;
void init(){
 pw[0]=1;for(int j=1;j<=P;j++)pw[j]=pw[j-1]*P;
 for(int j=0;j<S;j++)pop[j]=__builtin_popcount(j);
 for(int x=0;x<S;x++)for(int j=0;j<S;j++){
  unsigned m=x&~j;while(m){unsigned b=m&-m;tr[x].push_back({uint8_t(j),uint8_t(j|b)});m^=b;}
 }
 for(int cuts=0;cuts<64;cuts++)for(int low=0;low<S;low++)for(int x=low;x<S;x++)if(!(((x>>1)&~x&~cuts)&ADJ))choices[cuts][low].push_back({uint8_t(x),uint8_t(cuts|((x^(x>>1))&ADJ))});
 int fact[P]={1},invf[P]={1};for(int j=1;j<P;j++){fact[j]=fact[j-1]*j%P;for(int k=1;k<P;k++)if(fact[j]*k%P==1)invf[j]=k;}
 int C[P][P]={};for(int j=0;j<P;j++){C[j][0]=C[j][j]=1;for(int i=1;i<j;i++)C[j][i]=(C[j-1][i-1]+C[j-1][i])%P;}
 // P_bar(t) = -P_B(-t-1). R coefficient is P coefficient divided by factorial.
 for(int key=0;key<K;key++){
  int z=key,a[P]={},b[P]={};for(int j=0;j<P;j++){a[j]=(z%P)*fact[j]%P;z/=P;}
  for(int j=0;j<P;j++)for(int i=0;i<=j;i++)b[i]=(b[i]+a[j]*C[j][i]*(j%2?1:P-1))%P;
  int k=0;for(int i=0;i<P;i++)k+=b[i]*invf[i]%P*pw[i];complement_key[key]=k;
 }
 for(int k=0;k<K;k++)if(complement_key[complement_key[k]]!=k)abort();
}
void gen(int d,int low,int cuts,int edges,int* row){
 if(d==3){jobs.push_back({{row[0],row[1],row[2]},cuts,edges});return;}
 for(auto [x,c]:choices[cuts][low])if(edges+pop[x]<=24){row[d]=x;gen(d+1,x,c,edges+pop[x],row);}
}
void update(const uint16_t*a,uint16_t*b,int x){memcpy(b,a,S*sizeof(uint16_t));for(auto[j,k]:tr[x])b[k]+=a[j];for(int j=0;j<S;j++)b[j]%=P;}
struct Worker{
 vector<uint8_t> seen=vector<uint8_t>(K,0);
 U nodes[8]={},leaves=0,transposed=0;
 alignas(32) uint16_t dp[8][S];int row[N];
 bool transpose_min() const{
  for(int i=0;i<N;i++){
   int x=0;for(int j=0;j<N;j++)x=2*x+((row[j]>>(N-1-i))&1);
   if(row[i]!=x)return row[i]<x;
  }
  return true;
 }
 void last(int low,int cuts,int edges){
  int base[P]={},add[N][P]={}; const auto*a=dp[6];
  for(int j=0;j<S;j++){
   int k=N-pop[j],d=a[j];if(k<P)base[k]+=d;
   if(k>=1&&k-1<P){unsigned m=FULL&~j;while(m){unsigned b=m&-m;add[__builtin_ctz(b)][k-1]+=d;m^=b;}}
  }
  U b=0,v[N]={};for(int k=0;k<P;k++){b|=U(base[k]%P)<<(8*k);for(int i=0;i<N;i++)v[i]|=U(add[i][k]%P)<<(8*k);}
  for(auto[x,c]:choices[cuts][low])if(edges+pop[x]<=24){
   leaves++;row[6]=x;
   // Both transpose representatives are double lex. Restrict to one.
   if(!transpose_min()){transposed++;continue;}
   U t=b;unsigned m=x;while(m){unsigned l=m&-m;t+=v[__builtin_ctz(l)];m^=l;}
   int k=0;for(int j=0;j<P;j++)k+=int((t>>(8*j))&255)%P*pw[j];
   seen[k]=seen[complement_key[k]]=1;
  }
 }
 void dfs(int d,int low,int cuts,int edges){nodes[d]++;if(d==6){last(low,cuts,edges);return;}
  for(auto[x,c]:choices[cuts][low])if(edges+pop[x]<=24){row[d]=x;update(dp[d],dp[d+1],x);dfs(d+1,x,c,edges+pop[x]);}
 }
 void run(const Job&j){memset(dp[0],0,sizeof dp[0]);dp[0][0]=1;for(int i=0;i<3;i++){row[i]=j.row[i];update(dp[i],dp[i+1],row[i]);}dfs(3,row[2],j.cuts,j.edges);}
};
int main(int argc,char**argv){init();int row[3];gen(0,0,0,0,row);int lo=0,hi=jobs.size(),threads=4;if(argc>2){lo=atoi(argv[1]);hi=min((int)jobs.size(),atoi(argv[2]));}if(argc>4)threads=atoi(argv[4]);string path=argc>3?argv[3]:"seen7.bin";auto start=chrono::steady_clock::now();vector<Worker> ws(threads);atomic<int> pos(lo);vector<thread> ts;
 for(int t=0;t<threads;t++)ts.emplace_back([&,t]{int j;while((j=pos.fetch_add(1))<hi)ws[t].run(jobs[j]);});for(auto&t:ts)t.join();
 vector<uint8_t> seen(K,0);{ifstream f(path,ios::binary);if(f)f.read((char*)seen.data(),K);}int s0=count(seen.begin(),seen.end(),uint8_t(1));U leaves=0,trans=0,nodes[8]={};for(auto&w:ws){leaves+=w.leaves;trans+=w.transposed;for(int k=0;k<K;k++)seen[k]|=w.seen[k];for(int d=3;d<=6;d++)nodes[d]+=w.nodes[d];}
 ofstream f(path,ios::binary);f.write((char*)seen.data(),K);f.close();int s=count(seen.begin(),seen.end(),uint8_t(1));cerr<<"jobs="<<lo<<".."<<hi<<"/"<<jobs.size()<<" leaves="<<leaves<<" transposed="<<trans<<" seen="<<s0<<"->"<<s<<" missing="<<K-s<<" nodes=";for(int d=3;d<=6;d++)cerr<<nodes[d]<<",";cerr<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(hi==(int)jobs.size()){cerr<<"first missing:";for(int k=0,j=0;k<K&&j<30;k++)if(!seen[k]){cerr<<" "<<k;j++;}cerr<<"\n";}
}
