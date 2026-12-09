// Exact disjointness census of maximum scattered linear sets in PG(1,4^5).
// Reuse the field setup of the LP sharp-star checker.
#define main old_lp_main
#include "lp-star-obstruction-agent23.cpp"
#undef main
#include <bit>
using Bits=array<uint64_t,16>;
static Bits masks[R];
static bool isfull(const Bits &a){uint64_t w=~uint64_t(0);for(auto x:a)w&=x;return w==~uint64_t(0);}
static vector<Vec> slope(int s,int delta){vector<Vec> v;for(Vec t:projReps()){Vec a=power(t,1<<(2*s))^prod(delta,power(t,1<<(2*(N-s))));v.push_back(prod(a,inv[t]));}sort(v.begin(),v.end());assert(v.size()==341&&adjacent_find(v.begin(),v.end())==v.end());return v;}
static void count(const vector<Vec>& A,const vector<Vec>& B,int i,int j){
  for(Vec d=0;d<R;d++){masks[d].fill(0);for(Vec a:A){Vec b=a^d;masks[d][b>>6]|=1ull<<(b&63);}}
  uint64_t pairs=0,transforms=0,coaxial=0,noncoax=0;set<vector<Vec>> distinct;
  for(int p=0;p<=R;p++){
    vector<Vec> S;S.reserve(341);bool pin=false;for(Vec b:B){if(p==R)S.push_back(b);else if(b==p)pin=true;else S.push_back(inv[b^p]);}
    for(int a=1;a<R;a++){
      pairs++;Bits covered{};bool whole=false;
      for(size_t t=0;t<S.size();t++){
        const auto &m=masks[prod(a,S[t])];for(int w=0;w<16;w++)covered[w]|=m[w];
        if((t&3)==3 && isfull(covered)){whole=true;break;}
      }
      if(whole)continue;
      for(int w=0;w<16;w++){uint64_t miss=~covered[w];while(miss){int b=64*w+countr_zero(miss);miss&=miss-1;transforms++;
        bool co=(p==R||p==0)&&b==0;if(co)coaxial++;else noncoax++;
        vector<Vec> image;for(Vec x:S)image.push_back(prod(a,x)^b);if(pin)image.push_back(R);sort(image.begin(),image.end());assert(image.size()==341);for(Vec x:image)assert(!binary_search(A.begin(),A.end(),x));distinct.insert(image);
      }}
    }
  }
  cout<<"pair "<<i<<","<<j<<" p,a="<<pairs<<" disjoint PGL maps="<<transforms<<" coaxial="<<coaxial<<" noncoaxial="<<noncoax<<" distinct images="<<distinct.size()<<endl;
  if(distinct.size()<=8)for(const auto &v:distinct){cout<<" image first:";for(int t=0;t<min(10,int(v.size()));t++)cout<<" "<<v[t];cout<<endl;}
  assert(pairs==1048575);
  if(i==0&&j==0){assert(transforms==1364&&coaxial==1364&&noncoax==0&&distinct.size()==2);for(const auto& v:distinct){auto norm=power(v[0],341);assert(norm!=1&&norm!=0);for(Vec x:v)assert(power(x,341)==norm);}}
  else assert(transforms==0&&distinct.empty());
}
int main(){init();vector<vector<Vec>> L={slope(1,0),slope(1,scalars[2]),slope(1,scalars[3]),slope(2,scalars[2]),slope(2,scalars[3])};
  for(int i:{0,1,3})for(int j=0;j<5;j++)count(L[i],L[j],i,j);
  cout<<"PASS: 15 pair classes, 16106112000 exact PGL maps"<<endl;
}
