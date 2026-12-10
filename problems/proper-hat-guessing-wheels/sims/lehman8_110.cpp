#include <array>
#include <vector>
#include <algorithm>
#include <set>
#include <cstdint>
#include <iostream>
using namespace std;
using U=uint64_t;
vector<int> triples;int id[256],degs[8],r[8];U allcount=0;set<U> good;int countby[9];
void dfs(int i,int p,U bits){
 if(i==8){
  allcount++;
  int cnt[8]={};
  for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)for(int c=b+1;c<8;c++){
   if((r[a]|r[b]|r[c])!=255)continue;
   int rep=(r[a]&r[b])|(r[a]&r[c])|(r[b]&r[c]);
   if(__builtin_popcount((unsigned)rep)!=1)abort();
   cnt[__builtin_ctz((unsigned)rep)]++;
  }
  if(*min_element(cnt,cnt+8)==1 && *max_element(cnt,cnt+8)==1)good.insert(bits);
  else if(*min_element(cnt,cnt+8)>=1)abort(); // would contradict invertibility
  return;
 }
 int left=8-i;for(int a=0;a<8;a++)if(3-degs[a]>left)return;
 for(int j=p;j<=(int)triples.size()-left;j++){
  int x=triples[j];bool ok=true;
  for(int a=0;a<8;a++)if(((x>>a&1) && degs[a]==3)||(!(x>>a&1)&&3-degs[a]==left)){ok=false;break;}
  if(!ok)continue;r[i]=x;for(int a=0;a<8;a++)degs[a]+=x>>a&1;
  dfs(i+1,j+1,bits|(1ULL<<j));
  for(int a=0;a<8;a++)degs[a]-=x>>a&1;
 }
}
int main(){for(int m=0;m<256;m++)if(__builtin_popcount((unsigned)m)==3){id[m]=triples.size();triples.push_back(m);}r[0]=7;degs[0]=degs[1]=degs[2]=1;dfs(1,1,1);cout<<"regular labelled row-unordered hypergraphs containing 012: "<<allcount<<"; Lehman-admitting: "<<good.size()<<endl;
 while(!good.empty()){
  U z=*good.begin();vector<int> rows;for(int j=0;j<56;j++)if(z>>j&1)rows.push_back(triples[j]);array<int,8> p={0,1,2,3,4,5,6,7};set<U> orb;
  do{U w=0;for(int x:rows){int t=0;for(int a=0;a<8;a++)if(x>>a&1)t|=1<<p[a];w|=1ULL<<id[t];}orb.insert(w);}while(next_permutation(p.begin(),p.end()));
  size_t deleted=0;for(U w:orb)if(w&1)deleted+=good.erase(w);
  cout<<"orbit "<<orb.size()<<" containing first "<<deleted<<" rows";for(int x:rows)cout<<" "<<x;cout<<endl;
 }
}
