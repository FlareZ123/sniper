#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <fstream>
#include <cstdint>
#include <cstdlib>
#include <chrono>
#ifndef PRIME
#define PRIME 7
#endif
using namespace std;
constexpr int P=PRIME,Q=P*P,T=Q-1;
struct V {int x,y;};
vector<V> vec;
int inv[P];
int mod(int x){x%=P; return x<0?x+P:x;}
int modq(int x){x%=Q; return x<0?x+Q:x;}
struct Basis{
 array<array<uint8_t,T+2>,T> rows{};
 array<bool,T> used{};
 int rank=0;
 bool add(array<uint8_t,T+2> a){for(int i=0;i<T;i++){if(!a[i])continue;if(used[i]){int c=a[i];for(int j=i;j<T+2;j++)a[j]=mod(a[j]-c*rows[i][j]);}else{int c=inv[a[i]];for(int j=i;j<T+2;j++)a[j]=mod(a[j]*c);rows[i]=a;used[i]=1;rank++;return true;}}return a[T]==0&&a[T+1]==0;}
 bool set(int k,int a,int b){array<uint8_t,T+2> r{};r[k]=1;r[T]=a;r[T+1]=b;return add(r);}
};
int counts[T], limits[T], occ[T], nocc=0;
uint64_t nodes[T+1]{}, leaves=0, fullnodes=0;
int target=5*P-3;ofstream out;
bool test_rels(int j,int len,int sx,int sy,array<uint8_t,T+2> &row,bool large,int k,int c,Basis &b){
 if(len && mod(sx+c*vec[k].x)==0 && mod(sy+c*vec[k].y)==0){
  if(large || counts[k]==P)return false;
  row[k]=c;row[T]=mod(-(sx+c*vec[k].x)/P);row[T+1]=mod(-(sy+c*vec[k].y)/P);
  if(!b.add(row))return false;
  row[k]=row[T]=row[T+1]=0;
 }
 if(len>=P-c)return true;
 for(int i=j;i<nocc;i++){
  int t=occ[i], lim=min(counts[t],P-c-len);
  for(int z=1;z<=lim;z++) {row[t]=z;if(!test_rels(i+1,len+z,sx+z*vec[t].x,sy+z*vec[t].y,row,large||counts[t]==P,k,c,b))return false;}
  row[t]=0;
 }
 return true;
}
using Caps=array<int,T>;
// DP is used only when all assigned multiplicities are < P and all virtual lifts are uniquely determined. -1 absent, -2 multiple possible lifted sums.
using DP=array<array<int,Q>,P>;
int join(int a,int b){if(a==-1)return b;if(b==-1)return a;if(a==b)return a;return -2;}
DP makeDP(const Basis& b){
 array<int,T> a{},d{};
 for(int i=T-1;i>=0;i--)if(b.used[i]){
  int x=b.rows[i][T],y=b.rows[i][T+1];
  for(int j=i+1;j<T;j++) {x-=b.rows[i][j]*a[j];y-=b.rows[i][j]*d[j];}
  a[i]=mod(x);d[i]=mod(y);
 }
 DP S;for(auto&r:S)r.fill(-1);S[0][0]=0;
 for(int k=0;k<T;k++)if(counts[k]){
  int x=vec[k].x+P*a[k],y=vec[k].y+P*d[k];
  for(int j=0;j<counts[k];j++)for(int l=P-2;l>=0;l--)for(int r=0;r<Q;r++)if(S[l][r]!=-1){
   int t=mod(r/P+x)*P+mod(r%P+y);
   int v=S[l][r];if(v>=0)v=modq(v/Q+x)*Q+modq(v%Q+y);
   S[l+1][t]=join(S[l+1][t],v);
  }
 }
 return S;
}
int capDP(int k,int hi,const Basis&b,const DP&S,array<Basis,P+1>&bs){
 bs[0]=b;
 int a=-1,d=-1; bool hasmixed=false;
 for(int c=1;c<=hi;c++){
  if(c==P){if(hasmixed)return c-1;bs[c]=b;continue;}
  int r=mod(-c*vec[k].x)*P+mod(-c*vec[k].y), s=-1;
  for(int l=1;l<=P-c;l++)s=join(s,S[l][r]);
  if(s==-2)return c-1;
  if(s>=0){hasmixed=true;int x=mod((-(s/Q+c*vec[k].x)/P)*inv[c]), y=mod((-(s%Q+c*vec[k].y)/P)*inv[c]);
   if(a!=-1&&(a!=x||d!=y))return c-1;a=x;d=y;}
  bs[c]=b;if(a!=-1&&!bs[c].set(k,a,d))return c-1;
 }
 return hi;
}
int capSlow(int k,int hi,const Basis&b,array<Basis,P+1>&bs){
 bs[0]=b;
 for(int c=1;c<=hi;c++){
  bs[c]=bs[c-1];counts[k]=c;
  if(c==P){
   for(int u=1;u<P;u++){array<uint8_t,T+2> row{};if(!test_rels(0,0,0,0,row,false,k,u,bs[c])){counts[k]=0;return c-1;}}
  }else{array<uint8_t,T+2> row{};if(!test_rels(0,0,0,0,row,false,k,c,bs[c])){counts[k]=0;return c-1;}}
 }
 counts[k]=0;return hi;
}
void dfs(int depth,int sum,const Basis& b,Caps cap){
 nodes[depth]++;
 if(sum==target){leaves++;for(int i=0;i<T;i++)out<<counts[i]<<(i==T-1?'\n':' ');out.flush();return;}
 int possible=0;for(int k=2;k<T;k++)if(cap[k]>0)possible+=cap[k];if(sum+possible<target)return;
 bool full=b.rank==nocc;for(int i=0;i<nocc;i++)if(counts[occ[i]]==P)full=false;DP S;if(full){fullnodes++;S=makeDP(b);}
 int chosen=-1,bestcap=-1,bestforced=-1;array<Basis,P+1> chosenbs;
 for(int k=2;k<T;k++)if(cap[k]>0){
  array<Basis,P+1> bs;
  int hi=min(cap[k],target-sum);
  int u=full?capDP(k,hi,b,S,bs):capSlow(k,hi,b,bs);
  possible-=cap[k]-u;cap[k]=u;
  if(sum+possible<target)return;
  // Prefer types whose inclusion determines a carry (or resolves other free carries).
  int f=u>0?bs[u].rank-b.rank:0;
  if(u>0&&(f>bestforced||(f==bestforced&&u>bestcap))){chosen=k;bestcap=u;bestforced=f;chosenbs=bs;}
 }
 if(chosen<0)return;
 int low=max(0,target-sum-(possible-bestcap));int hi=min(bestcap,target-sum);
 cap[chosen]=-1;
 for(int c=hi;c>=low;c--){counts[chosen]=c;if(c)occ[nocc++]=chosen;dfs(depth+1,sum+c,chosenbs[c],cap);if(c)nocc--;}
 counts[chosen]=0;
}
int main(int argc,char**argv){if(argc>1)target=atoi(argv[1]);out.open(argc>2?argv[2]:"profiles.txt");if(!out)return 2;for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
 vec={{1,0},{0,1},{P-1,0},{0,P-1}};
 for(int i=2;i<P-1;i++)vec.push_back({i,0});for(int i=2;i<P-1;i++)vec.push_back({0,i});
 for(int x=1;x<P;x++)for(int y=1;y<P;y++)vec.push_back({x,y});
 for(int a=P;a>=1;a--)for(int b=a;b>=1;b--){if(argc>3&&atoi(argv[3])!=a)continue;if(argc>4&&atoi(argv[4])!=b)continue;counts[0]=a;counts[1]=b;occ[0]=0;occ[1]=1;nocc=2;Caps cap;for(int i=0;i<T;i++)cap[i]=i<2?-1:vec[i].y==0?a:b;Basis q;q.set(0,0,0);q.set(1,0,0);uint64_t old=leaves;auto start=chrono::steady_clock::now();dfs(2,a+b,q,cap);cerr<<"a b "<<a<<' '<<b<<" leaves "<<leaves-old<<" total "<<leaves<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';}
 cerr<<"fullnodes "<<fullnodes<<'\n';for(int i=0;i<=T;i++)cerr<<i<<' '<<nodes[i]<<'\n';}
