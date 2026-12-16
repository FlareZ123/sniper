// Exact search of all repairs obtained by replacing at most R original centers.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <cstdint>
#include <bitset>
using namespace std;
constexpr int N=729,K=72;
int p[6]={1,3,9,27,81,243};
array<array<int,13>,N> nb;
array<int,N> cnt{},state{}; // 1 original kept, -1 original removed, 2 new center, 0 unused
array<int,K> code;
bitset<N> missing;
vector<int> adds,rems;
int R;
uint64_t nodes=0;
void change(int c,int delta){for(int y:nb[c]){cnt[y]+=delta;assert(cnt[y]>=0);missing[y]=(cnt[y]==0);}}
bool dfs(int lo){
 ++nodes;
 if(missing.none()&&rems.size()>=adds.size())return true;
 int left=R-adds.size();
 if(missing.any()){
  if(left==0||missing.count()>13u*left)return false;
  bitset<N> used;int pack=0;vector<int> opts;
  for(int x=0;x<N;x++)if(missing[x]){
   bitset<N> q;vector<int> cand;
   for(int c:nb[x])if(state[c]==0){q[c]=1;cand.push_back(c);}
   if(cand.empty())return false;
   if(opts.empty()||cand.size()<opts.size())opts=cand;
   if((used&q).none()){used|=q;if(++pack>left)return false;}
  }
  sort(opts.begin(),opts.end(),[&](int a,int b){int ga=0,gb=0;for(int y:nb[a])ga+=missing[y];for(int y:nb[b])gb+=missing[y];return ga==gb?a<b:ga>gb;});
  vector<int> banned;
  for(int c:opts){assert(state[c]==0);state[c]=2;adds.push_back(c);change(c,1);
   if(dfs(lo))return true;
   change(c,-1);adds.pop_back();state[c]=-2;banned.push_back(c);
  }
  for(int c:banned)state[c]=0;
  return false;
 }
 // At a fully covered state with excess centers, remove an original center.
 // Increasing removal order suffices; fill any holes using target additions.
 if(rems.size()>=size_t(R))return false;
 for(int i=lo;i<K;i++){
  int c=code[i];assert(state[c]==1);int priv=0;for(int y:nb[c])priv+=cnt[y]==1;
  // Distinct ternary radius-one balls intersect in at most 3 points.
  if(priv>3*left)continue;
  state[c]=-1;rems.push_back(c);change(c,-1);
  if(dfs(i+1))return true;
  change(c,1);rems.pop_back();state[c]=1;
 }
 return false;
}
int main(int argc,char**argv){R=argc>1?atoi(argv[1]):3;assert(R>=1&&R<=10);for(int x=0;x<N;x++){int t=0;nb[x][t++]=x;for(int j=0;j<6;j++){int d=x/p[j]%3;for(int e=0;e<3;e++)if(e!=d)nb[x][t++]=x+(e-d)*p[j];}}
 for(int i=0;i<K;i++){cin>>code[i];assert(code[i]>=0&&code[i]<N&&state[code[i]]==0);state[code[i]]=1;for(int y:nb[code[i]])cnt[y]++;}for(int y=0;y<N;y++)missing[y]=cnt[y]==0;
 cout<<"initial holes="<<missing.count()<<" R="<<R<<endl;bool found=dfs(0);cout<<"found="<<found<<" nodes="<<nodes<<endl;if(found){for(int x=0;x<N;x++)if(state[x]>0)cout<<x<<" ";cout<<endl;} }
