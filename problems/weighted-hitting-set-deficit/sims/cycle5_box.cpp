// Exact branch-and-bound proof for normalized weighted C5.
// A box lower bound replaces each edge and each singleton in every
// nonnegative minimal-cover monomial by its minimum over the box.
#include <array>
#include <vector>
#include <cstdint>
#include <cassert>
#include <iostream>
using namespace std;
using V=array<int,5>;
const int M=256;
vector<vector<int>> terms;
uint64_t good=0,bad=0,split=0; int deepest=0;
void init(){
 int mask[10];for(int i=0;i<5;i++){mask[i]=1<<i;mask[i+5]=(1<<i)|(1<<((i+1)%5));}
 for(int s=0;s<(1<<10);s++){
  int count[5]={};vector<int> t;for(int j=0;j<10;j++)if(s>>j&1){t.push_back(j);for(int i=0;i<5;i++)if(mask[j]>>i&1)count[i]++;}
  bool ok=true;for(int i=0;i<5;i++)if(!count[i])ok=false;
  for(int j:t){bool priv=false;for(int i=0;i<5;i++)if((mask[j]>>i&1)&&count[i]==1)priv=true;if(!priv)ok=false;}
  if(ok)terms.push_back(t);
 }
}
void go(V lo,V hi,int depth){
 deepest=max(deepest,depth);int w[10];
 for(int i=0;i<5;i++){int j=(i+4)%5;if(lo[i]+lo[j]>M){bad++;return;}w[i]=max(0,M-hi[i]-hi[j]);w[5+i]=lo[i];}
 int64_t total=0;for(auto &t:terms){int64_t prod=1;for(int j:t)prod*=w[j];for(int k=t.size();k<5;k++)prod*=M;total+=prod;}
 int64_t scale=(int64_t)M*M*M*M*M;
 if(5*total>=2*scale){good++;return;}
 int d=0;for(int i=1;i<5;i++)if(hi[i]-lo[i]>hi[d]-lo[d])d=i;
 if(hi[d]-lo[d]<=1){cerr<<"Unresolved box ";for(int i=0;i<5;i++)cerr<<lo[i]<<":"<<hi[i]<<" ";cerr<<endl;abort();}
 int m=(lo[d]+hi[d])/2; V a=hi,b=lo;a[d]=m;b[d]=m;split++;go(lo,a,depth+1);go(b,hi,depth+1);
}
int main(){init();V lo{},hi;hi.fill(M);go(lo,hi,0);cout<<"monomials="<<terms.size()<<" certified="<<good<<" infeasible="<<bad<<" splits="<<split<<" depth="<<deepest<<" PASS W>=2/5\n";assert(good+bad==split+1);}
