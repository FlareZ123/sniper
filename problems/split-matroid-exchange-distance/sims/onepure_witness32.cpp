#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using State=array<Mask,8>;
struct Hash {size_t operator()(const State&s)const{size_t h=0x9e3779b97f4a7c15ULL;for(auto x:s)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct Node {State s;int parent,gain,score;};
int n;
vector<Mask> bits(Mask x){vector<Mask>v;while(x){auto a=x&-x;v.push_back(a);x-=a;}return v;}
int gain(const State&s,const State&t){int g=0;for(int i=0;i<n;i++)g+=popcount(s[i]&t[i]);return g;}
int fixed(const State&s,const State&t){int g=0;for(int i=0;i<n;i++)g+=s[i]==t[i];return g;}
int sqgain(const State&s,const State&t){int g=0;for(int i=0;i<n;i++){int x=popcount(s[i]&t[i]);g+=x*x;}return g;}
// All searches are witness finders only. Explicit output is independently replayed.
vector<State> findpath(const State&X,const State&Y,const unordered_set<Mask>&allowed,int beam,int maxdepth,bool monotone){
 vector<Node> nodes{{X,-1,0,0}};vector<int> front{0};unordered_set<State,Hash> seen{X};
 for(int depth=1;depth<=maxdepth;depth++){
  vector<int> next;
  for(int idx:front){
   State S=nodes[idx].s;int oldg=nodes[idx].gain;
   for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
    auto ai=bits(S[i]&~S[j]),bj=bits(S[j]&~S[i]);
    for(auto a:ai)for(auto b:bj){
     Mask x=S[i]^a^b,y=S[j]^a^b;
     if(!allowed.contains(x)||!allowed.contains(y))continue;
     int g=oldg-popcount(S[i]&Y[i])-popcount(S[j]&Y[j])+popcount(x&Y[i])+popcount(y&Y[j]);
     if(monotone&&g<=oldg)continue;
     State T=S;T[i]=x;T[j]=y;if(seen.contains(T))continue;seen.insert(T);
     int f=fixed(T,Y);int k=nodes.size();nodes.push_back({T,idx,g,100*g+sqgain(T,Y)});
     if((f>0&&depth<=3*f)||g>=depth+3){vector<State>p;while(nodes[k].parent>=0){p.push_back(nodes[k].s);k=nodes[k].parent;}reverse(p.begin(),p.end());return p;}
     next.push_back(k);
    }
   }
  }
  if(next.empty())return {};
  // Deterministic score order, then discovery index. No negative conclusion from pruning.
  auto cmp=[&](int a,int b){return nodes[a].score>nodes[b].score||(nodes[a].score==nodes[b].score&&a<b);};
  if((int)next.size()>beam){partial_sort(next.begin(),next.begin()+beam,next.end(),cmp);next.resize(beam);}else sort(next.begin(),next.end(),cmp);
  front=move(next);
 }
 return {};
}
int main(){
 string line;int idx=0;
 while(getline(cin,line)){
  istringstream is(line);string tag;is>>tag;if(tag!="ROOT")continue;
  int r,h;is>>n>>r>>h;is>>tag;if(tag!="X")return 2;State X{},Y{};for(int i=0;i<n;i++)is>>X[i];is>>tag;if(tag!="Y")return 2;for(int i=0;i<n;i++)is>>Y[i];is>>tag;if(tag!="F")return 2;
  unordered_set<Mask> F,K,allowed,badpairs;Mask f,u=0;
  while(is>>f){F.insert(f);auto bs=bits(f);for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)badpairs.insert(bs[i]|bs[j]);}
  for(int i=0;i<n;i++){K.insert(X[i]);K.insert(Y[i]);u|=X[i]|Y[i];}
  auto bs=bits(u);
  for(size_t i=0;i<bs.size();i++)for(size_t j=i+1;j<bs.size();j++)for(size_t k=j+1;k<bs.size();k++){
   auto a=bs[i],b=bs[j],c=bs[k];Mask t=a|b|c;
   if(K.contains(t)||(!F.contains(t)&&(badpairs.contains(a|b)||badpairs.contains(b|c)||badpairs.contains(a|c))))allowed.insert(t);
  }
  vector<State> path;int rev=0;
  for(int mode=0;mode<4&&path.empty();mode++){
   int beam=(mode<2?100:mode==2?500:2000),depth=(mode==0?6:9);bool mono=mode<3;
   for(rev=0;rev<2;rev++){path=findpath(rev?Y:X,rev?X:Y,allowed,beam,depth,mono);if(!path.empty())break;}
  }
  if(path.empty()){cout<<"FAIL "<<idx<<"\n";}
  else{cout<<"PASS "<<idx<<" "<<rev<<" "<<path.size();for(auto&s:path)for(int i=0;i<n;i++)cout<<" "<<s[i];cout<<"\n";}
  cout.flush();idx++;
 }
}
