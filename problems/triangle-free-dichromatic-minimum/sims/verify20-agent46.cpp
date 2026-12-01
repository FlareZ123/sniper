// Exact, standalone certificate. Compile: c++ -O3 -std=c++17 verify20-agent46.cpp -o verify20
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
using namespace std;
using Mask=uint32_t;
int main(){
 constexpr int n=20;
 const int rows[5][4]={{9,3,12,6},{5,3,12,10},{6,12,9,3},{12,5,10,3},{3,9,12,6}};
 vector<Mask> out(n),in(n),adj(n);
 for(int i=0;i<5;i++)for(int x=0;x<4;x++)for(int y=0;y<4;y++){
   int a=4*i+x,b=4*((i+1)%5)+y;
   if(!(rows[i][x]>>y&1))swap(a,b);
   assert(a!=b&&!(adj[a]>>b&1));out[a]|=1u<<b;in[b]|=1u<<a;adj[a]|=1u<<b;adj[b]|=1u<<a;
 }
 for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(adj[a]>>b&1)assert(!(adj[a]&adj[b]));
 set<Mask> cycles;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(out[a]>>b&1)
 for(int c=a+1;c<n;c++)if(c!=b&&(out[b]>>c&1))
 for(int d=a+1;d<n;d++)if(d!=b&&d!=c&&(out[c]>>d&1)&&(out[d]>>a&1))
   cycles.insert((1u<<a)|(1u<<b)|(1u<<c)|(1u<<d));
 const Mask full=(1u<<n)-1;
 auto acyclic=[&](Mask s){while(s){Mask q=s;while(q){Mask bit=q&-q;int v=__builtin_ctz(bit);if(!(in[v]&s)){s^=bit;break;}q^=bit;}if(!q)return false;}return true;};
 unsigned tested=0,cyclefree=0,dicolourings=0;
 for(Mask s=1;s<=full;s+=2){++tested;bool mono=false;
   for(Mask c:cycles){Mask q=c&s;if(q==0||q==c){mono=true;break;}}
   cyclefree+=!mono;
   dicolourings+=acyclic(s)&&acyclic(full^s);
 }
 cout<<"directed C4 vertex sets="<<cycles.size()<<" colourings="<<tested<<" C4-free colourings="<<cyclefree<<" dicolourings="<<dicolourings<<'\n';
 assert(cycles.size()==160&&tested==524288&&cyclefree==0&&dicolourings==0);
}
