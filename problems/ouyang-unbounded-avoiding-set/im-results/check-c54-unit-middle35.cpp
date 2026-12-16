// Exact bounded conditional language certificate for C54, targets0,1,3,t.
// A positive four-target occupancy58 requires W3 in58..60 and P3<=W3-33.
// Enumerate only those words using a complete64-state deBruijn recurrence.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=54,WM=60,PM=27,ST=64*61*28;
constexpr uint64_t ALL=(uint64_t(1)<<N)-1,CAP=10000000;
struct Edge{int next,w,p,b;};array<array<Edge,2>,64> edges;
vector<uint64_t>ways((N+1)*ST);uint64_t nodes=0,leaves=0,tests=0;bool aborted=false,found=false;
int root,target_w,target_p,max4=-1,maxlabel=-1;uint64_t maxmask=0;
uint64_t rot(uint64_t x,int d){return d?((x>>d)|(x<<(N-d)))&ALL:x;}
int pop(uint64_t x){return __builtin_popcountll(x);}
size_t ix(int len,int s,int w,int p){return size_t(len)*ST+(s*61+w)*28+p;}
array<int,2>score3(uint64_t x){uint64_t empty=~(x|rot(x,1)|rot(x,3))&ALL;
uint64_t priv=x&(~(rot(x,1)|rot(x,3))|~(rot(x,53)|rot(x,2))|~(rot(x,51)|rot(x,52)));
return{pop(x)+pop(empty)+pop(priv),pop(priv)};}
int score4(uint64_t x,int t){int s[4]={0,1,3,t};uint64_t empty=ALL,priv=0;
for(int f:s)empty&=~rot(x,f);for(int f:s){uint64_t hit=0;for(int g:s)if(g!=f)hit|=rot(x,(g-f+N)%N);priv|=~hit;}
return pop(x)+pop(empty&ALL)+pop(priv&x);}
void dfs(int left,int state,int w,int p,uint64_t mask){
 if(++nodes>CAP){aborted=true;return;}
 if(left==0){
  if(state!=root||w||p){cerr<<"closure failure"<<endl;exit(2);}leaves++;
  auto literal=score3(mask);if(literal[0]!=target_w||literal[1]!=target_p){cerr<<"word-weight failure"<<endl;exit(2);}
  for(int t=0;t<N;t++)if(t!=0&&t!=1&&t!=3){int val=score4(mask,t);tests++;if(val>max4){max4=val;maxmask=mask;maxlabel=t;}
   if(val>=58){found=true;cout<<"SAT t="<<t<<" mask="<<mask<<" score="<<val<<endl;return;}}
  return;
 }
 for(auto e:edges[state])if(w>=e.w&&p>=e.p&&ways[ix(left-1,e.next,w-e.w,p-e.p)]){
  dfs(left-1,e.next,w-e.w,p-e.p,mask|(uint64_t(e.b)<<(N-left)));
  if(aborted||found)return;
 }
}
int main(){auto start=chrono::steady_clock::now();
for(int s=0;s<64;s++)for(int b=0;b<2;b++){int z=s|(b<<6);auto bit=[z](int j){return(z>>j)&1;};int c=bit(3),pr=c&&(!(bit(4)||bit(6))||!(bit(2)||bit(5))||!(bit(0)||bit(1))),rw=c+!(c||bit(4)||bit(6))+pr;edges[s][b]={z>>1,rw,pr,b};}
uint64_t counts[61][28]={};
for(root=0;root<64&&!aborted&&!found;root++){
 fill(ways.begin(),ways.end(),0);ways[ix(0,root,0,0)]=1;
 for(int len=1;len<=N;len++)for(int s=0;s<64;s++)for(auto e:edges[s])
  for(int w=e.w;w<=WM;w++)for(int p=e.p;p<=PM;p++)ways[ix(len,s,w,p)]+=ways[ix(len-1,e.next,w-e.w,p-e.p)];
 for(target_w=58;target_w<=60&&!aborted&&!found;target_w++)for(target_p=0;target_p<=target_w-33&&!aborted&&!found;target_p++){
  uint64_t count=ways[ix(N,root,target_w,target_p)];counts[target_w][target_p]+=count;
  if(count)dfs(N,root,target_w,target_p,0);
 }
}
for(int w=58;w<=60;w++)for(int p=0;p<=PM;p++)if(counts[w][p])cout<<"COUNT W="<<w<<" P="<<p<<" words="<<counts[w][p]<<"\n";
cout<<"RESULT "<<(aborted?"UNKNOWN":found?"SAT":"UNSAT")<<" roots_completed="<<(aborted||found?root-1:64)<<" nodes="<<nodes<<" cap="<<CAP<<" words_checked="<<leaves<<" fourth_label_tests="<<tests<<" max_four_score="<<max4<<" max_label="<<maxlabel<<" max_mask="<<maxmask<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
return aborted?3:found?1:0;}
