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
unsigned aff(unsigned x,int a,int b){unsigned r=0;while(x){int i=__builtin_ctz(x);x&=x-1;r|=1U<<mod(a*i+b);}return r;}
unsigned canonical(unsigned x){unsigned r=ALL;for(int a=1;a<P;a++)for(int b=0;b<P;b++)r=min(r,aff(x,a,b));return r;}
string fmt(unsigned x){string s="{";for(int a:elems(x))s+=to_string(a)+",";return s+"}";}
int main(){
  set<unsigned> As;for(unsigned x=0;x<=ALL;x++)if(__builtin_popcount(x)==4)As.insert(canonical(x));assert(As.size()==11);
  vector<unsigned> Bs;for(unsigned x=1;x<=ALL;x+=2)if(__builtin_popcount(x)==4)Bs.push_back(x);assert(Bs.size()==560);
  array<unsigned,ALL+1> ts{};vector<unsigned> seen;uint64_t cases=0,local=0;array<uint64_t,18> hist{};
  int maxT=0;
  for(int s=1;s<P-1;s++){
    int si=inv(s);
    for(unsigned A:As)for(unsigned B:Bs){++cases;
      for(int t=0;t<P;t++){
        unsigned Y=aff(B,si,mod(-si*t)),common=A&Y,delta=A^Y;
        int k=__builtin_popcount(common);if(k<2)continue;
        int need=4-__builtin_popcount(delta);
        for(unsigned W=common;;W=(W-1)&common){
          if(__builtin_popcount(W)==need){unsigned Z=delta|W;assert(__builtin_popcount(Z)==4);
            unsigned C=aff(Z,mod(-1-s),mod(-t));
            if(!ts[C])seen.push_back(C);
            ts[C]|=1U<<t;++local;
          }
          if(!W)break;
        }
      }
      for(unsigned C:seen){int n=__builtin_popcount(ts[C]);++hist[n];maxT=max(maxT,n);
        if(n>=4)cout<<"s="<<s<<" A="<<fmt(A)<<" B="<<fmt(B)<<" C="<<fmt(C)<<" T="<<fmt(ts[C])<<"\n";
        ts[C]=0;
      }
      seen.clear();
    }
  }
  cout<<"cases "<<cases<<" candidate local triples "<<local<<" maxT "<<maxT<<"\n";
  for(int i=1;i<=17;i++)if(hist[i])cout<<i<<" "<<hist[i]<<"\n";
}
