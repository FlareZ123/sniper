// Exact, integer-only rank-local projection certificate, n=17,m=7.
// g++ -O3 -std=c++17 ranklocal61.cpp -o ranklocal61 && ./ranklocal61
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
constexpr int n=17,m=7,a=10,R=8,INF=100000;
using H=array<int,m>;
int C2(int x){return x*(x-1)/2;}
int pop(int x){return __builtin_popcount((unsigned)x);}
H g[m],B[m],e,cap,mask;
int proj[m];
vector<pair<int,int>> hall;
vector<int> options[m][m];
vector<H> perms;
map<int,long long> total,excluded;
long long profiles=0,leaves=0,orbits=0;
bool list_survivors=false;

// Enumerate every row histogram compatible with the mixed rows, including
// individual Hall constraints and exact per-coordinate possible values.
void row_hist(int j,int r,H&h,H partial){
 if(j==m-1){
  h[j]=r;
  if(r>cap[j]||(!r&&!e[j]))return;
  for(int b=0;b<m;b++){
   int ov=partial[b]+min(r,B[b][j]);
   if(ov<1||ov>R)return;
  }
  for(auto [S,k]:hall){
   int v=0;for(int z=0;z<m;z++)if(S>>z&1)v+=h[z];
   if(v<k)return;
  }
  for(int z=0;z<m;z++)proj[z]|=1<<h[z];
  return;
 }
 for(h[j]=e[j]?0:1;h[j]<=min(r,cap[j]);h[j]++){
  H q=partial;bool ok=true;
  for(int b=0;b<m;b++){
   q[b]+=min(h[j],B[b][j]);if(q[b]>R){ok=false;break;}
  }
  if(ok)row_hist(j+1,r-h[j],h,q);
 }
}
int lower_bound_cost(){
 int L=0;
 for(int z=0;z<m;z++)for(int r=0;r<a;r++){
  vector<int>w={2*(r-1)}; // diagonal cutoff lambda_d=1
  for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-5); // lambda_p=5
  for(int b=0;b<m;b++)if(g[b][z])w.push_back(2*(r-g[b][z]));
  sort(w.begin(),w.end());
  int p=0;for(int v:w)p-=min(v,0);
  int best=INF;
  for(int h=0;h<=(int)w.size();h++){
   if((proj[z]>>h&1)&&(h>0||r>=a-e[z]))best=min(best,p);
   if(h<(int)w.size())p+=w[h];
  }
  L+=best;
 }
 return L;
}
void test(int M){
 ++orbits;
 for(int b=0;b<m;b++){
  for(int z=0;z<m;z++)g[b][z]=(b==z)?a-e[b]:((mask[b]>>z)&1);
  B[b]=g[b];B[b][0]+=m;
 }
 for(int z=0;z<m;z++){
  cap[z]=a;for(int b=0;b<m;b++)cap[z]+=g[b][z]>0;
  proj[z]=0;
 }
 hall.clear();
 for(int S=1;S<(1<<m);S++){
  int k=0;for(int b=0;b<m;b++)if((mask[b]&S)==mask[b])k++;
  if(k)hall.push_back({S,k});
 }
 H h{},p{};row_hist(0,n,h,p);
 int slack=223-M,L=lower_bound_cost();
 total[slack]++;
 if(L>2*slack)excluded[slack]++;
 else if(list_survivors){
  for(int x:mask)cout<<x<<' ';cout<<"slack="<<slack<<" lower="<<L<<'\n';
 }
}
int trans(int s,const H&p){int u=0;for(int z=0;z<m;z++)if(s>>z&1)u|=1<<p[z];return u;}
bool canonical(){
 for(auto&p:perms){H q{};for(int b=0;b<m;b++)q[p[b]]=trans(mask[b],p);if(q<mask)return false;}
 return true;
}
int pairmask(int s){int b=0,k=0;for(int i=0;i<m;i++)for(int j=i+1;j<m;j++,k++)if((s>>i&1)&&(s>>j&1))b|=1<<k;return b;}
void assign(int j,int used,int M){
 if(j==m){++leaves;if(canonical())test(M);return;}
 for(int s:options[j][e[j]]){
  int b=pairmask(s);if(used&b)continue;mask[j]=s;assign(j+1,used|b,M);
 }
}
void profile(int j,int Q,int M){
 if(Q>C2(m))return;
 if(j==m){
  if(M>223)return;
  ++profiles;perms.clear();H p;iota(p.begin(),p.end(),0);
  do{bool ok=true;for(int z=0;z<m;z++)if(e[p[z]]!=e[z])ok=false;if(ok)perms.push_back(p);}while(next_permutation(p.begin()+1,p.end()));
  assign(0,0,M);return;
 }
 for(e[j]=(j<=1?0:e[j-1]);e[j]<m;e[j]++)profile(j+1,Q+C2(e[j]+1),M+C2(a-e[j]));
}
int main(int argc,char**argv){
 list_survivors=argc>1;
 // Derive the diagonal and offdiagonal cheapest-cell cutoff values.
 vector<int>w;for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)w.push_back(i+j);
 sort(w.begin(),w.end());
 int q=C2(a)/m,r=C2(a)%m,D=(m-a%m)*C2(a/m)+(a%m)*C2(a/m+1);
 int P=m*accumulate(w.begin(),w.begin()+q,0)+r*w[q];
 assert(a/m==1&&w[q]==5&&D==3&&P==134&&R*C2(a)-D-P==223);
 for(int s=1;s<(1<<m);s++)for(int b=0;b<m;b++)if(s>>b&1)options[b][pop(s)-1].push_back(s);
 profile(0,0,0);
 cerr<<"profiles="<<profiles<<" labeled="<<leaves<<" canonical="<<orbits<<'\n';
 long long sum=0;for(auto [S,k]:total){cerr<<"slack="<<S<<" excluded="<<excluded[S]<<" total="<<k<<'\n';sum+=excluded[S];}
 cerr<<"excluded="<<sum<<" remaining="<<orbits-sum<<'\n';
}
