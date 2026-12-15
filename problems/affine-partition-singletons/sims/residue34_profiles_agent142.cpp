// Independent centered-profile join for the new J<=34 residue interface.
// Exact integer row masses, moments modulo 17, no solver or random search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using A=array<int,17>;
int pw[17][17];
int mod(int x){ x%=17;return x<0?x+17:x; }
struct Entry{uint64_t key,code;};
template<int D>
uint64_t key(int total,array<int,D> s){
  uint64_t k=total;for(int a:s)k=k*17+a;return k;
}
template<int D>
void gen(vector<Entry>&v,int a,int end,int mass,array<int,D> s,uint64_t code,
         int total,bool other,int start){
  if(a==end){
    if(other){for(int&x:s)x=mod(-x);mass=total-mass;}
    v.push_back({key<D>(mass,s),code});return;
  }
  for(int x=0;x<=16 && mass+x<=total;++x){
    gen<D>(v,a+1,end,mass+x,s,code|(uint64_t(x)<<(5*(a-start))),total,other,start);
    for(int j=0;j<D;++j)s[j]=mod(s[j]+pw[a][j+1]);
  }
}
template<int D>
map<pair<int,int>,int> check(int neg,int degree){
  int total=17+neg;vector<Entry> l,r;
  gen<D>(l,1,9,0,{},0,total,false,1);
  gen<D>(r,9,17,0,{},0,total,true,9);
  auto cmp=[](Entry a,Entry b){return a.key<b.key;};
  sort(l.begin(),l.end(),cmp);sort(r.begin(),r.end(),cmp);
  map<pair<int,int>,int> hist;
  for(size_t i=0,j=0;i<l.size()&&j<r.size();){
    if(l[i].key<r[j].key){i++;continue;}
    if(l[i].key>r[j].key){j++;continue;}
    size_t ii=i+1,jj=j+1;
    while(ii<l.size()&&l[ii].key==l[i].key)ii++;
    while(jj<r.size()&&r[jj].key==r[j].key)jj++;
    for(size_t u=i;u<ii;u++)for(size_t v=j;v<jj;v++){
      A a{};a[0]=-neg;
      for(int k=1;k<=8;k++)a[k]=(l[u].code>>(5*(k-1)))&31;
      for(int k=9;k<=16;k++)a[k]=(r[v].code>>(5*(k-9)))&31;
      int cost=0,mass=0,deg=0,lead=0;
      for(int x:a){mass+=x;cost+=x*(x-1)/2;}
      assert(mass==17);
      for(int d=1;d<=16;d++){
        int s=0;for(int x=0;x<17;x++)s+=a[x]*pw[x][16-d];
        if(mod(-s)){deg=d;lead=mod(-s);}
      }
      assert(deg<=degree);
      if(deg==degree)hist[{cost,neg==1?0:lead}]++;
    }
    i=ii;j=jj;
  }
  return hist;
}
int main(){
  for(int a=0;a<17;a++){pw[a][0]=1;for(int j=1;j<=16;j++)pw[a][j]=pw[a][j-1]*a%17;}
  auto d9=check<6>(1,9), c8=check<7>(2,8);
  const map<pair<int,int>,int> e9={{{15,0},16},{{21,0},32}};
  const map<pair<int,int>,int> e8={{{21,3},8},{{21,14},8}};
  assert(d9==e9 && c8==e8);
  cout<<"degree9: cost15=16 cost21=32; C-type degree8: lead3=8 lead14=8; PASS\n";
}
