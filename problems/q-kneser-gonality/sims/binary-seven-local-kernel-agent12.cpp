// Exhaustive certificate for local binary 4x4 annihilator spaces.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <vector>
using namespace std;
using M=uint16_t;
const M I=0x8421;
int ev(M a,int x){int v=0;for(int i=0;i<4;i++)if(x>>i&1)v^=(a>>(4*i))&15;return v;}
M mul(M a,M b){M c=0;for(int i=0;i<4;i++)c|=ev(a,(b>>(4*i))&15)<<(4*i);return c;}
int gf_rank(vector<M> a){int r=0;for(int i=15;i>=0;i--){int j=r;while(j<(int)a.size()&&!(a[j]>>i&1))j++;if(j==(int)a.size())continue;swap(a[r],a[j]);for(j=r+1;j<(int)a.size();j++)if(a[j]>>i&1)a[j]^=a[r];r++;}return r;}
int main(){
 array<bool,65536> inv{}; vector<M> good;
 for(int a=0;a<65536;a++){inv[a]=true;for(int x=1;x<16;x++)if(ev(a,x)==0){inv[a]=false;break;}}
 for(int a=0;a<65536;a++)if(inv[a]&&inv[a^I])good.push_back(a);
 assert(good.size()==5824);
 // Elementary binary transvections generate GL(4,2) by row reduction.
 // BFS checks all first-generator conjugacy orbits, with no external classification.
 vector<M> trans;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j)trans.push_back(I^(1<<(4*j+i)));
 set<M> unseen(good.begin(),good.end());vector<pair<M,int>> reps;
 while(!unseen.empty()){M a=*unseen.begin();queue<M> q;q.push(a);unseen.erase(a);int sz=0;while(!q.empty()){M b=q.front();q.pop();sz++;for(M t:trans){M c=mul(t,mul(b,t));assert(inv[c]&&inv[c^I]);if(unseen.erase(c))q.push(c);}}reps.push_back({a,sz});}
 assert(reps.size()==5);
 map<array<int,4>,long long> types; long long tested=0;
 for(auto [a,sz]:reps)for(M b:good){
  if(!inv[a^b]||!inv[a^b^I])continue;
  // U=<I,a,b> nonsingular. Its eval at x has dimension 3; its annihilator is a line.
  vector<M> equations;
  for(int x=1;x<16;x++){
   int lam=0;for(int l=1;l<16;l++)if(!__builtin_parity(l&x)&&!__builtin_parity(l&ev(a,x))&&!__builtin_parity(l&ev(b,x))){assert(!lam);lam=l;}
   assert(lam);M eq=0;for(int j=0;j<4;j++)if(x>>j&1)eq|=lam<<(4*j);equations.push_back(eq);
  }
  vector<M> g;for(M c:good){bool yes=true;for(M e:equations)if(__builtin_parity(c&e)){yes=false;break;}if(yes)g.push_back(c);}
  set<M> gs(g.begin(),g.end());set<set<M>> spaces;
  for(M c:g)for(M e:g)if(c<e&&gs.count(c^e)){
    set<M> v={0,I,c,e,M(c^e),M(c^I),M(e^I),M(c^e^I)};assert(v.size()==8);spaces.insert(v);
  }
  assert(spaces.size()==1||spaces.size()==2);
  if(spaces.size()==2){vector<M> z;set_intersection(spaces.begin()->begin(),spaces.begin()->end(),next(spaces.begin())->begin(),next(spaces.begin())->end(),back_inserter(z));assert((z==vector<M>{0,I}));}
  array<int,4> k={16-gf_rank(equations),gf_rank(g),(int)g.size(),(int)spaces.size()};types[k]+=sz;tested+=sz;
 }
 for(auto [k,n]:types){for(int v:k)cout<<v<<' ';cout<<": "<<n<<'\n';}
 assert(tested==2300928);
 assert((types==map<array<int,4>,long long>{{{3,3,6,1},1104768},{{4,3,6,1},927360},{{4,4,8,1},60480},{{5,3,6,1},188160},{{6,5,12,2},20160}}));
 cout<<"PASS: every admissible plane extends with I to one of at most two 3-spaces; distinct spaces meet exactly in <I>.\n";
}
