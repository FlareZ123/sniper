// Exact extension of the four k=6,n=8 cyclic-cover support types.
// No numerical linear algebra.  C++17; all masks have at most 11 bits.
#include <array>
#include <vector>
#include <string>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using M=unsigned;
using G=array<M,11>;
int pc(M x){return __builtin_popcount(x);}
int lo(M x){return __builtin_ctz(x);}
M bits(int n){return (1u<<n)-1;}
bool cyclic(const G&g,M s){
  while(s){M t=s;for(M u=s;u;u&=u-1){int i=lo(u);if(!(g[i]&s)){s^=1u<<i;break;}}
    if(t==s)return true;
  }return false;
}
bool allcyc(const G&g,int n,int k){
  for(M s=1;s<=bits(n);s++)if(pc(s)==k&&!cyclic(g,s))return false;
  return true;
}
bool triangle_free(const G&g,int n){
  for(int i=0;i<n;i++)for(M x=g[i];x;x&=x-1){
    int j=lo(x);if(g[j]&(1u<<i))return false;
    for(M y=g[j];y;y&=y-1)if(g[lo(y)]&(1u<<i))return false;
  }return true;
}
struct Reach{M s;G r;};
vector<Reach> needs(const G&g,int n){
  vector<Reach> z;
  for(M s=1;s<=bits(n);s++)if(pc(s)==6&&!cyclic(g,s)){
    G r{};for(M x=s;x;x&=x-1){int i=lo(x);r[i]=g[i]&s;}
    for(M x=s;x;x&=x-1){int k=lo(x);for(M y=s;y;y&=y-1){int i=lo(y);if(r[i]&(1u<<k))r[i]|=r[k];}}
    z.push_back({s,r});
  }return z;
}
bool closes(const vector<Reach>&req,M I,M O){
  for(const auto&v:req){bool ok=false;
    for(M x=O&v.s;x;x&=x-1)if(v.r[lo(x)]&I){ok=true;break;}
    if(!ok)return false;
  }return true;
}
bool no_tri(const G&g,M I,M O){
  for(M x=O;x;x&=x-1)if(g[lo(x)]&I)return false;
  return true;
}
G extend(const G&g,int n,M I,M O){
  G h=g;h[n]=O;for(M x=I;x;x&=x-1)h[lo(x)]|=1u<<n;return h;
}
bool degree_ok(const G&g,int n){
  for(int i=0;i<n;i++){
    M I=0;for(int j=0;j<n;j++)if(g[j]&(1u<<i))I|=1u<<j;
    int a=pc(I),b=pc(g[i]);
    if(a>4||b>4||(a>=3&&b>=3)||a+(11-n)<2||b+(11-n)<2)return false;
    if(a==4&&!cyclic(g,I))return false;
    if(b==4&&!cyclic(g,g[i]))return false;
  }return true;
}
void print(const G&g,int n){
  for(int i=0;i<n;i++){for(int j=0;j<n;j++)cout<<((g[i]>>j)&1);cout<<"\n";}
}
const array<array<string,8>,4> rows={{
  {{"00001110","00001101","00001011","00000111","00010000","00100000","01000000","10000000"}},
  {{"00001110","00001001","00000101","00000011","00110000","01010000","01100000","10000000"}},
  {{"00001110","00000101","00000011","01100001","00010000","00101000","01001000","10000000"}},
  {{"00001100","00001010","00000101","00000011","00110000","01010000","10100000","11000000"}}
}};
int main(){
  uint64_t total=0;
  for(unsigned type=0;type<4;type++){
    G q{};for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(rows[type][i][j]=='1')q[i]|=1u<<j;
    assert(triangle_free(q,8)&&allcyc(q,8,6));
    uint64_t nv=0,na=0,nb=0;
    for(M Iv=1;Iv<=bits(8);Iv++){
      if(pc(Iv)<2||pc(Iv)>4||(pc(Iv)==4&&!cyclic(q,Iv)))continue;
      G v=extend(q,8,Iv,0); // v=8 is a sink on the 9 vertices
      if(!degree_ok(v,9))continue;
      assert(triangle_free(v,9)&&allcyc(v,9,7));nv++;
      auto r=needs(v,9);
      // a=9, v->a is fixed; every disjoint (I,O) over the other 8 occurs.
      for(M Oa=0;Oa<=bits(8);Oa++){
        if(Oa&Iv)continue;
        M freeA=bits(8)^Oa;
        for(M X=freeA;;X=(X-1)&freeA){
          M Ia=X|(1u<<8);
          if(no_tri(v,Ia,Oa)&&closes(r,Ia,Oa)){
            G a=extend(v,9,Ia,Oa);
            if(degree_ok(a,10)){
              assert(triangle_free(a,10)&&allcyc(a,10,7));na++;
              auto s=needs(a,10);
              // b=10, v->b fixed.  Free bits are Q plus vertex a.
              M freebase=bits(8)|(1u<<9);
              for(M Ob=freebase;;Ob=(Ob-1)&freebase){
                if(!(Ob&Iv)){
                  M freeB=freebase^Ob;
                  for(M Y=freeB;;Y=(Y-1)&freeB){
                    M Ib=Y|(1u<<8);
                    if(no_tri(a,Ib,Ob)&&closes(s,Ib,Ob)){
                      G b=extend(a,10,Ib,Ob);
                      if(degree_ok(b,11)){
                        assert(triangle_free(b,11)&&allcyc(b,11,7));
                        nb++;if(total+nb<=20){cout<<"witness "<<type+1<<" "<<nb<<"\n";print(b,11);}
                      }
                    }
                    if(!Y)break;
                  }
                }
                if(!Ob)break;
              }
            }
          }
          if(!X)break;
        }
      }
    }
    total+=nb;cout<<"type "<<type+1<<" v "<<nv<<" a "<<na<<" b "<<nb<<"\n";
  }
  cout<<"TOTAL "<<total<<"\n";
}
