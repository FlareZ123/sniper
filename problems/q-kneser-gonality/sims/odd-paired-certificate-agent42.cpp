// g++ -O3 -std=c++17 odd-paired-certificate-agent42.cpp -o check && ./check
// GNU/Clang unsigned 128-bit integer used only as a 128-element bitset.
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
Mask allowed[128][128];
int image[128];
long long total;
set<array<int,3>> restrictions;
void dfs(int r){
 if(r==7){++total;restrictions.insert({image[16]>>4,image[32]>>4,image[64]>>4});return;}
 int s=1<<r;Mask choices=~Mask(0);
 for(int j=0;j<s&&choices;j++)choices&=allowed[s+j][image[j]];
 while(choices){auto lo=uint64_t(choices);int z=lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(choices>>64));choices&=choices-1;
  for(int j=0;j<s;j++)image[s+j]=image[j]^z;dfs(r+1);
 }
}
int main(int argc,char**argv){
 // Optional coefficient range for partitioned replay.
 int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):15;
 for(int a=1;a<16;a++){set<int>s;for(int b=0;b<16;b++)s.insert(mul(a,b));assert(s.size()==16);}
 vector<int>X;for(int a=0;a<16;a++)if(!tr(a))X.push_back(a);assert(X.size()==8);
 for(int i=0;i<8;i++)for(int j=0;j<8;j++)assert(X[i^j]==(X[i]^X[j]));
 map<pair<long long,int>,int> hist;int cases=0;
 for(int c=lo;c<=hi;c++)if(tr(c)==1){int deltas=0;
  for(int mask=0;mask<64;mask++){
   int mat[4][4]={},pos=0,delta[16]={};
   for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)mat[i][j]=mat[j][i]=(mask>>pos++)&1;
   for(int i=0;i<4;i++){int found=0;for(int y=0;y<16;y++){bool good=true;for(int j=0;j<4;j++)if(tr(mul(y,1<<j))!=mat[i][j])good=false;if(good){delta[1<<i]=y;found++;}}assert(found==1);}
   for(int w=1;w<16;w++)if(w&(w-1))delta[w]=delta[w&-w]^delta[w&(w-1)];
   if(set<int>(delta,delta+16).size()!=16)continue;
   ++deltas;++cases;for(int w=0;w<16;w++)assert(!tr(mul(w,delta[w])));
   for(int v=1;v<128;v++){
    int w=v&15,t=(v>>4)*2;for(int j=0;j<128;j++)allowed[v][j]=0;
    for(int u=0;u<128;u++){
     int y=u&15,x=X[u>>4];bool good;
     // Only exclude the first high endpoint at w=0. This intentionally
     // enlarges the candidate set, covering every second high endpoint.
     if(!w)good=x!=0;
     else {int r=mul(w,y)^mul(c,sq(t))^mul(t,x),n=mul(w,delta[w]);good=r!=0&&r!=n&&r!=(c^x)&&r!=(c^x^n);}
     // Independent direct membership check from the paired subspace formula.
     bool forbidden=!w&&x==0;
     if(w)for(int a=0;a<16;a++)if((mul(a,w)>>1)==(t>>1)){
      int y0=mul(c,mul(sq(a),w))^mul(a,x);
      if(y==y0||y==(y0^delta[w]))forbidden=true;
     }
     assert(good!=forbidden);
     if(good)for(int j=0;j<128;j++)allowed[v][j]|=Mask(1)<<(u^j);
    }
   }
   total=0;restrictions.clear();dfs(0);
   ++hist[{total,(int)restrictions.size()}];
   // At w=0,z!=0 the 96 isolated maps would have to cover 6*16
   // different points. In particular at least 6 different x-values.
   int min_values=8;
   for(int z=1;z<8;z++){set<int> vals;for(auto a:restrictions){int x=0;for(int j=0;j<3;j++)if(z>>j&1)x^=a[j];vals.insert(x);}min_values=min(min_values,(int)vals.size());}
   assert(min_values<=3); // stronger observed bound, enough for contradiction
  }
  assert(deltas==28);
 }
 cout<<"cases "<<cases<<"\n";
 for(auto [p,n]:hist)cout<<p.first<<" maps, "<<p.second<<" restrictions: "<<n<<" cases\n";
 if(lo==0&&hi==15){assert(cases==224);const map<pair<long long,int>,int> expected={{{192,1},80},{{320,1},120},{{1024,2},12},{{1664,4},12}};assert(hist==expected);}
 cout<<"PASS\n";
}
