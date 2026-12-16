#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17;constexpr unsigned ALL=(1U<<P)-1;
int mod(int a){a%=P;return a<0?a+P:a;}
int inv(int a){for(int i=1;i<P;i++)if(mod(i*a)==1)return i;assert(false);return 0;}
vector<int> elems(unsigned x){vector<int> r;for(int i=0;i<P;i++)if(x>>i&1)r.push_back(i);return r;}
unsigned aff(unsigned x,int a,int b){unsigned r=0;for(int i=0;i<P;i++)if(x>>i&1)r|=1U<<mod(a*i+b);return r;}
unsigned canonical(unsigned x){unsigned r=ALL;for(int a=1;a<P;a++)for(int b=0;b<P;b++)r=min(r,aff(x,a,b));return r;}
string fmt(unsigned x){string s="{";for(int a:elems(x))s+=to_string(a)+",";return s+"}";}
uint64_t cases=0,lowGrids=0,matchings=0,survivors=0;
set<unsigned> survivingA;
void test(unsigned A,unsigned U,unsigned V,int r){
  ++lowGrids;vector<int> ts=elems(A);array<vector<int>,4> rows;
  for(int j=0;j<4;j++){
    unsigned negV=aff(V,-1,-ts[j]);assert(!(U&negV));
    rows[j]=elems(ALL^(U|negV));assert((int)rows[j].size()==r);
  }
  vector<int> second=rows[1];int ninv=inv(mod(ts[1]-ts[0]));
  do{++matchings;vector<int> slopes;bool ok=true;
    for(int i=0;i<r;i++){int a=mod((second[i]-rows[0][i])*ninv);if(a==0||a==16){ok=false;break;}slopes.push_back(a);}
    if(!ok)continue;
    for(int j=2;j<4;j++){vector<int> vals;for(int i=0;i<r;i++)vals.push_back(mod(rows[0][i]+slopes[i]*(ts[j]-ts[0])));sort(vals.begin(),vals.end());if(vals!=rows[j]){ok=false;break;}}
    if(!ok)continue;
    ++survivors;survivingA.insert(A);
    cout<<"survivor A="<<fmt(A)<<" U="<<fmt(U)<<" V="<<fmt(V)<<" graphs=";for(int i=0;i<r;i++)cout<<slopes[i]<<":"<<mod(rows[0][i]-slopes[i]*ts[0])<<",";cout<<"\n";
  }while(next_permutation(second.begin(),second.end()));
}
int main(int argc,char**argv){
  assert(argc==4);int r=atoi(argv[1]),u=atoi(argv[2]),v=atoi(argv[3]);assert(u+v==17-r&&u>0&&v>0);
  set<unsigned> As;for(unsigned x=0;x<=ALL;x++)if(__builtin_popcount(x)==4)As.insert(canonical(x));assert(As.size()==11);
  for(unsigned A:As)for(unsigned U=1;U<=ALL;U+=2)if(__builtin_popcount(U)==u){
    ++cases;unsigned forbidden=0;for(int a:elems(A))forbidden|=aff(U,-1,-a);
    unsigned allowed=ALL^forbidden;
    if(__builtin_popcount(allowed)<v)continue;
    assert(__builtin_popcount(allowed)<=v+r-3);
    for(unsigned V=allowed;V;V=(V-1)&allowed)if(__builtin_popcount(V)==v)test(A,U,V,r);
  }
  cout<<"r "<<r<<" u "<<u<<" v "<<v<<" cases "<<cases<<" grids "<<lowGrids<<" matchings "<<matchings<<" survivors "<<survivors<<" Aorbits "<<survivingA.size()<<"\n";
  for(unsigned a:survivingA)cout<<"Aorbit "<<fmt(a)<<"\n";
}
