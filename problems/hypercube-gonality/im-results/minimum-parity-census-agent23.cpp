// Independent exact class census for Q3/Q4. g++ -O3 -std=c++20 ...
#include <bits/stdc++.h>
using namespace std; using I=long long;
int n,N,d,A,mod;vector<int> W;vector<vector<int>>mat;vector<int> D,V;
struct Info {unsigned cover=0;int count=0,minex=1000;I en=LLONG_MAX;vector<int> example;int nmin=0;};
unordered_map<string,Info> H;long long total=0;
void rec(int i,int rem,int excess,unsigned cover){
 if(i==N-1){
  D[i]=rem;excess+=max(0,rem-1);if(rem)cover|=1u<<i;
  for(int j=0;j<N-1;j++)V[j]+=mat[i][j]*rem;
  string key(2*(N-1),'\0');
  for(int j=0;j<N-1;j++){int r=(V[j]%mod+mod)%mod;key[2*j]=r&255;key[2*j+1]=r>>8;}
  auto &a=H[key];a.cover|=cover;a.count++;a.minex=min(a.minex,excess);
  I e=0;for(int x=0;x<N;x++)if(D[x])for(int y=0;y<N;y++)if(D[y])e+=I(D[x])*D[y]*W[x^y];
  if(e<a.en){a.en=e;a.example=D;a.nmin=1;}else if(e==a.en)a.nmin++;
  for(int j=0;j<N-1;j++)V[j]-=mat[i][j]*rem;
  ++total;return;
 }
 for(int k=0;k<=rem;k++){D[i]=k;rec(i+1,rem-k,excess+max(0,k-1),cover|(k?(1u<<i):0));for(int j=0;j<N-1;j++)V[j]+=mat[i][j];}
 for(int j=0;j<N-1;j++)V[j]-=(rem+1)*mat[i][j];
}
int main(int argc,char**argv){
 assert(argc==2);n=atoi(argv[1]);assert(n>=1&&n<=4);N=1<<n;d=N/2;A=1;
 for(int i=1;i<=n;i++)A=lcm(A,2*i);mod=N*A;assert(N<=16&&mod<65536);
 W.resize(N);
 for(int x=0;x<N;x++)for(int s=1;s<N;s++)W[x]+=(A/(2*__builtin_popcount(s)))*(__builtin_parity(s&x)?-1:1);
 mat.assign(N,vector<int>(N-1));
 for(int i=0;i<N;i++)for(int j=1;j<N;j++)mat[i][j-1]=W[i^j]-W[i];
 D.resize(N);V.resize(N-1);rec(0,d,0,0);
 map<tuple<int,int,int>,int> counts;
 for(auto &[key,a]:H)if(a.cover==((1u<<N)-1)){
  counts[{a.count,a.minex,a.nmin}]++;
  if(a.minex){cout<<"nonbinary class "<<a.count<<' '<<a.minex<<" energy "<<a.en<<" D";for(int x:a.example)cout<<' '<<x;cout<<'\n';}
 }
 cerr<<"total="<<total<<" classes="<<H.size()<<'\n';
 for(auto &[k,c]:counts){auto [s,e,nmin]=k;cout<<"size "<<s<<" minex "<<e<<" minima "<<nmin<<" count "<<c<<'\n';}
 if(n==3){map<tuple<int,int,int>,int> expected={{{2,0,2},3},{{3,0,1},6},{{5,0,1},2}};assert(total==330&&counts==expected);}
 if(n==4){map<tuple<int,int,int>,int> expected={{{2,0,2},4},{{3,0,1},12},{{5,0,1},8},{{13,0,1},2}};assert(total==490314&&counts==expected);}
}
