#include <array>
#include <map>
#include <string>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <algorithm>
using namespace std;
constexpr int M=20;
constexpr int O[4]={0,1,1,2},T[4]={1,0,2,1};
using V=array<int,4>; using C=array<int,3>;
uint64_t nodes,hits,allzero;
map<V,uint64_t> defects;
string revword,witness;
C target;
ofstream out;
void dfs(int k,int mask,C left,V u,V d){
 ++nodes;
 if(k==M){
  if(*max_element(d.begin(),d.end())>0)return;
  ++hits;defects[d]++;if(d==V{})++allzero;
  string fw=revword;reverse(fw.begin(),fw.end());
  if(witness.empty()||fw<witness)witness=fw;
  out<<fw<<' '<<d[0]<<' '<<d[1]<<' '<<d[2]<<' '<<d[3]<<'\n';
  return;
 }
 for(int a=0;a<3;a++){
  if(!left[a])continue;
  if(target[0]==target[2]&&a==2&&!(mask&1))continue;
  int nk=k+1,nmask=mask|(1<<a);C rem=left;--rem[a];V nd=d,nu=u;
  for(int z=0;z<4;z++){
   if(a==O[z]){nd[z]-=nk;nu[z]=max(0,u[z]-1);}
   else if(a==T[z]){if(mask&(1<<a)){nd[z]+=nk;++nu[z];}}
   else nd[z]+=u[z];
  }
  if((nmask&3)==3&&nd[0]+nd[1]>0)continue;
  if((nmask&6)==6&&nd[2]+nd[3]>0)continue;
  bool possible=true;
  for(int z=0;z<4;z++){
   int p=rem[O[z]],q=rem[T[z]];
   if(!(nmask&(1<<T[z])))q=max(0,q-1);
   // Relax all future positive target turns to the earliest scores and
   // all own turns to the latest scores, discarding nonnegative lifts.
   int lower=nd[z]+q*(2*nk+q+1)/2-p*(2*M-p+1)/2;
   if(lower>0){possible=false;break;}
  }
  if(!possible)continue;
  revword.push_back(char('1'+a));dfs(nk,nmask,rem,nu,nd);revword.pop_back();
 }
}
int main(){
 C cases[]={{4,6,10},{5,6,9},{5,7,8},{5,8,7},{6,6,8},{6,7,7},{6,8,6},{7,5,8},{7,6,7}};
 uint64_t total=0,totalnodes=0;
 out.open("maximal20-canonical-words.txt");
 for(auto c:cases){target=c;nodes=hits=allzero=0;defects.clear();witness.clear();dfs(0,0,c,V{},V{});total+=hits;totalnodes+=nodes;
  cout<<"counts "<<c[0]<<','<<c[1]<<','<<c[2]<<" nodes "<<nodes<<" canonical_words "<<hits<<" all_zero "<<allzero<<" defect_vectors "<<defects.size()<<" witness "<<witness<<endl;
 }
 cout<<"TOTAL canonical "<<total<<" labeled "<<2*total<<" nodes "<<totalnodes<<endl;
}
