// Literal B5 game search: exact quiet-move budget and last quiet turn.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;
const U ALL=(1u<<25)-1;
struct Game{
 vector<U>sq; int latest; unordered_map<uint64_t,bool>memo;uint64_t nodes=0;
 Game(int l):latest(l){for(int i=0;i<5;++i)for(int j=0;j<5;++j)for(int d=1;i+d<5&&j+d<5;++d)sq.push_back((1u<<(5*i+j))|(1u<<(5*(i+d)+j))|(1u<<(5*i+j+d))|(1u<<(5*(i+d)+j+d)));assert(sq.size()==30);}
 U completions(U x,U o){U c=0;for(U s:sq)if(!(s&o)){U t=s&~x;if(has_single_bit(t))c|=t;}return c;}
 bool win(U x,U o,int r,int q){++nodes;assert(!(x&o)&&popcount(x)==popcount(o));if(r<=0)return false;if(completions(x,o))return true;if(r==1)return false;U co=completions(o,x);if(co&&!has_single_bit(co))return false;
   uint64_t key=uint64_t(x)|(uint64_t(o)<<25)|(uint64_t(r)<<50)|(uint64_t(q)<<54);auto it=memo.find(key);if(it!=memo.end())return it->second;
   auto save=[&](bool v){memo.emplace(key,v);return v;};U free=ALL&~(x|o),legal=co?co:free;
   vector<pair<U,U>> forcing,quiet;while(legal){U c=legal&-legal;legal^=c;U t=completions(x|c,o);if(t&&!has_single_bit(t))return save(true);if(t)forcing.emplace_back(c,t);else quiet.emplace_back(c,t);}
   for(auto [c,t]:forcing)if(win(x|c,o|t,r-1,q))return save(true);
   if(r==2||!q||popcount(x)+1>latest)return save(false);
   for(auto [c,_]:quiet){U rest=free&~c;bool ok=rest!=0;while(rest&&ok){U d=rest&-rest;rest^=d;if(!win(x|c,o|d,r-1,q-1))ok=false;}if(ok)return save(true);}
   return save(false);
 }
 bool second(int a,int b,int c,int turns,int q){if(a==b||a==c||b==c)return false;U x=(1u<<a)|(1u<<c),o=1u<<b;U legal=ALL&~(x|o);while(legal){U d=legal&-legal;legal^=d;if(!win(x,o|d,turns-2,q))return false;}return true;}
 int solve(int turns,int q,bool menu,int fixed=-1){int total=0;for(int a=0;a<25;++a){if(fixed>=0&&a!=fixed)continue;bool ok=true;vector<int>choice;for(int b=0;b<25&&ok;++b)if(b!=a){int best=-1;for(int c=0;c<25;++c){if(menu&&!(c/5==a/5||c%5==a%5||abs(c/5-a/5)==abs(c%5-a%5)))continue;if(second(a,b,c,turns,q)){best=c;break;}}if(best<0)ok=false;else choice.push_back(best);}if(ok){++total;cout<<"WIN "<<a<<" choices";for(int c:choice)cout<<" "<<c;cout<<endl;}}
   cout<<"B5 turns "<<turns<<" quiet "<<q<<" latest "<<latest<<" menu "<<menu<<" winning openings "<<total<<" nodes "<<nodes<<" memo "<<memo.size()<<endl;return total;}
};
int main(){
  {Game g(13);assert(g.solve(13,2,false)==0);}
  {Game g(7);assert(g.solve(10,3,true,12)==1);}
  cout<<"B5 QUIET BUDGET PASS"<<endl;
}
