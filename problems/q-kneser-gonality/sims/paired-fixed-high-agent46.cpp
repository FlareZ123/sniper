// g++ -O3 -std=c++17 paired-fixed-high-agent46.cpp -o check && ./check
// Binary canonical paired-core fixed-high extension: exact normalized census.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int sq(int a){return mul(a,a);}
int tr(int a){return a^sq(a)^sq(sq(a))^sq(sq(sq(a)));}
int inverse(int a){assert(a);for(int b=1;b<16;++b)if(mul(a,b)==1)return b;assert(false);return 0;}
Mask allowed[128][128];
int image[128], raw[128];
long long total;
set<array<int,3>> restrictions;
vector<int> firstmap;
void dfs(int r){
 if(r==7){
  ++total;
  restrictions.insert({image[1]>>4,image[2]>>4,image[4]>>4});
  if(firstmap.empty())for(int i=0;i<7;++i)firstmap.push_back(image[1<<i]);
  return;
 }
 int s=1<<r;Mask choices=~Mask(0);
 for(int j=0;j<s&&choices;++j)choices&=allowed[s+j][image[j]];
 // A unique label translation makes y=0 at the first nonzero high input.
 if(r==0){Mask normalized=0;for(int u=0;u<128;u+=16)normalized|=Mask(1)<<u;choices&=normalized;}
 while(choices){uint64_t lo=uint64_t(choices);int z=lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(choices>>64));choices&=choices-1;
  for(int j=0;j<s;++j)image[s+j]=image[j]^z;dfs(r+1);
 }
}
int main(){
 for(int a=1;a<16;++a){set<int>s;for(int b=0;b<16;++b)s.insert(mul(a,b));assert(s.size()==16);}
 vector<int>X;for(int a=0;a<16;++a)if(!tr(a))X.push_back(a);assert(X.size()==8);
 for(int i=0;i<8;++i)for(int j=0;j<8;++j)assert(X[i^j]==(X[i]^X[j]));
 // Enumerate high z-columns first, then field w-columns. raw stores the
 // (w low 4 bits, quotient z high 3 bits) input used in the formula.
 for(int j=0;j<128;++j)raw[j]=((j&7)<<4)|(j>>3);
 int cases=0,positive=0;map<pair<long long,int>,int> hist;
 for(int c=0;c<16;++c)if(tr(c)==1){
  int nd=0;
  for(int mask=0;mask<64;++mask){
   int mat[4][4]={},pos=0,delta[16]={};
   for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)mat[i][j]=mat[j][i]=(mask>>pos++)&1;
   for(int i=0;i<4;++i){int found=0;for(int y=0;y<16;++y){bool good=true;for(int j=0;j<4;++j)if(tr(mul(y,1<<j))!=mat[i][j])good=false;if(good){delta[1<<i]=y;++found;}}assert(found==1);}
   for(int w=1;w<16;++w)if(w&(w-1))delta[w]=delta[w&-w]^delta[w&(w-1)];
   if(set<int>(delta,delta+16).size()!=16)continue;
   ++nd;++cases;for(int w=0;w<16;++w)assert(!tr(mul(w,delta[w])));
   for(int i=1;i<128;++i){
    int v=raw[i],w=v&15,t=(v>>4)*2;for(int j=0;j<128;++j)allowed[i][j]=0;
    for(int u=0;u<128;++u){
     int y=u&15,x=X[u>>4];bool good;
     if(!w)good=x!=0&&x!=mul(c,t^tr(mul(c,t)));
     else {int r=mul(w,y)^mul(c,sq(t))^mul(t,x),n=mul(w,delta[w]);good=r!=0&&r!=n&&r!=(c^x)&&r!=(c^x^n);}
     // Independent literal endpoint test, now including BOTH high endpoints.
     bool forbidden=!w&&(x==0||x==mul(c,t^tr(mul(c,t))));
     if(w)for(int a=0;a<16;++a)if((mul(a,w)>>1)==(t>>1)){
      int y0=mul(c,mul(sq(a),w))^mul(a,x);
      if(y==y0||y==(y0^delta[w]))forbidden=true;
     }
     assert(good!=forbidden);
     if(good)for(int j=0;j<128;++j)allowed[i][j]|=Mask(1)<<(u^j);
    }
   }
   total=0;restrictions.clear();firstmap.clear();dfs(0);
   ++hist[{total,(int)restrictions.size()}];
   bool norm=false;int b=delta[1];if(sq(sq(b))==b&&b){norm=true;for(int w=0;w<16;++w)if(delta[w]!=mul(b,sq(sq(w))))norm=false;}
   const bool predicted=tr(inverse(c))==0&&norm;
   assert((total>0)==predicted);
   if(total){
    ++positive;assert(total==40&&restrictions.size()==2);
    // Their INVERSE high restrictions differ by psi inverse.
    auto it=restrictions.begin();auto f=*it++;auto g=*it;
    int fi[8]={},gi[8]={};
    for(int z=0;z<8;++z){int a=0,b0=0;for(int j=0;j<3;++j)if(z>>j&1){a^=f[j];b0^=g[j];}fi[a]=z;gi[b0]=z;}
    for(int x=0;x<8;++x){int t=2*(fi[x]^gi[x]);assert(X[x]==mul(c,t^tr(mul(c,t))));}
    // Re-evaluate the first normalized witness in all 127 nonzero inputs.
    for(int i=1;i<128;++i){int u=0;for(int j=0;j<7;++j)if(i>>j&1)u^=firstmap[j];assert((allowed[i][0]>>u)&1);}
   }else assert(restrictions.empty());
  }
  assert(nd==28);
 }
 assert(cases==224&&positive==12);
 const map<pair<long long,int>,int> expected={{{0,0},212},{{40,2},12}};assert(hist==expected);
 for(auto [p,n]:hist)cout<<p.first<<" normalized maps, "<<p.second<<" high restrictions: "<<n<<" cases\n";
 cout<<"all 224 cores checked; 12 positive, exact isolate capacity 32 (see four-coset argument)\nPASS\n";
}
