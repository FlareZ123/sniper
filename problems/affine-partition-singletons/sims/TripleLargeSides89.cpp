#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <chrono>
using namespace std;
constexpr int P=17;constexpr unsigned ALL=(1U<<P)-1;
int mod(int a){a%=P;return a<0?a+P:a;}
int inv(int a){for(int i=1;i<P;i++)if(mod(i*a)==1)return i;assert(false);return 0;}
vector<int> elems(unsigned x){vector<int> r;while(x){int i=__builtin_ctz(x);x&=x-1;r.push_back(i);}return r;}
unsigned aff(unsigned x,int a,int b){unsigned r=0;while(x){int i=__builtin_ctz(x);x&=x-1;r|=1U<<mod(a*i+b);}return r;}
unsigned canonical(unsigned x){unsigned r=ALL;for(int a=1;a<P;a++)for(int b=0;b<P;b++)r=min(r,aff(x,a,b));return r;}
unsigned rot(unsigned x,int k){return ((x<<k)|(x>>(17-k)))&ALL;}
string fmt(unsigned x){string s="{";for(int a:elems(x))s+=to_string(a)+",";return s+"}";}
int joinid[289][289];
array<uint64_t,289> LM;array<uint64_t,33> fiber;array<int,64> coords;
vector<int> selected;
uint64_t pairCount=0,eligiblePairs=0,setCount=0,capPassed=0,coverNodes=0,found=0;
bool stopAtOne=true;
// Exact cover by at most k allowed non-side lines, without vertex avoidance.
// If <=k points remain, each can be covered individually. Otherwise among
// any k+1 points, a covering line contains at least two.
bool cover(uint64_t o,int k){
  ++coverNodes;if(!o)return true;if(!k)return false;
  int n=__builtin_popcountll(o);if(n<=k)return true;
  uint64_t best=0;int mx=0;
  for(uint64_t f:fiber){uint64_t z=o&f;int c=__builtin_popcountll(z);if(c>k)return false;if(c>mx){mx=c;best=z;}}
  if(k==1){int p=__builtin_ctzll(o);uint64_t rem=o&(o-1);if(!rem)return true;int q=__builtin_ctzll(rem);int id=joinid[coords[p]][coords[q]];if(id>=0&&(o&~LM[id])==0){selected.push_back(id);return true;}return false;}
  array<int,5> pts{};int nn=0;
  uint64_t z=best;while(z){int i=__builtin_ctzll(z);z&=z-1;pts[nn++]=i;}
  z=o&~best;while(z&&nn<k+1){int i=__builtin_ctzll(z);z&=z-1;pts[nn++]=i;}
  assert(nn==k+1);
  array<int,10> ids{};int ni=0;
  for(int i=0;i<nn;i++)for(int j=i+1;j<nn;j++){
    int id=joinid[coords[pts[i]]][coords[pts[j]]];if(id<0)continue;bool dup=false;for(int l=0;l<ni;l++)if(ids[l]==id)dup=true;if(!dup)ids[ni++]=id;
  }
  sort(ids.begin(),ids.begin()+ni,[&](int a,int b){return __builtin_popcountll(o&LM[a])>__builtin_popcountll(o&LM[b]);});
  for(int i=0;i<ni;i++){int id=ids[i];selected.push_back(id);if(cover(o&~LM[id],k-1))return true;selected.pop_back();}
  return false;
}
void prepare(unsigned A,unsigned B){
  auto X=elems(A),Y=elems(B);assert(X.size()==8&&Y.size()==8);
  LM.fill(0);fiber.fill(0);
  for(int i=0;i<8;i++)for(int j=0;j<8;j++){
    int x=X[i],y=Y[j],p=i*8+j;coords[p]=17*x+y;uint64_t b=1ULL<<p;
    fiber[i]|=b;fiber[8+j]|=b;fiber[16+mod(x+y)]|=b;
    for(int s=1;s<16;s++)LM[17*s+mod(y-s*x)]|=b;
  }
}
uint64_t makeO(unsigned S){uint64_t o=0;for(int s=0;s<17;s++)if(S>>s&1)o|=fiber[16+s];return o;}
int main(int argc,char**argv){
  assert(argc>=2);int r=atoi(argv[1]);int c=5+r;assert(r==3||r==4);
  for(int p=0;p<289;p++)for(int q=0;q<289;q++){
    int dx=mod(q/17-p/17),dy=mod(q%17-p%17);int id=-1;
    if(dx&&dy){int s=mod(dy*inv(dx));if(s!=16)id=17*s+mod(p%17-s*(p/17));}joinid[p][q]=id;
  }
  set<unsigned> aset;for(unsigned x=0;x<=ALL;x++)if(__builtin_popcount(x)==8)aset.insert(canonical(x));vector<unsigned> As(aset.begin(),aset.end());
  vector<unsigned> Bs;for(unsigned x=1;x<=ALL;x+=2)if(__builtin_popcount(x)==8)Bs.push_back(x);assert(Bs.size()==11440);
  cout<<"Aorbits "<<As.size()<<" Bnorm "<<Bs.size()<<" r "<<r<<" c "<<c<<endl;
  int first=argc>2?atoi(argv[2]):0,last=argc>3?atoi(argv[3]):As.size();if(argc>4)stopAtOne=atoi(argv[4]);
  for(int ai=first;ai<last;ai++){
    auto t0=chrono::steady_clock::now();uint64_t p0=pairCount,e0=eligiblePairs,s0=setCount,cp0=capPassed,n0=coverNodes,f0=found;
    unsigned A=As[ai];auto X=elems(A);array<unsigned,17> aplus{};for(int y=0;y<17;y++)aplus[y]=rot(A,y);
    for(unsigned B:Bs){++pairCount;unsigned negB=aff(B,-1,0),eligible=0;array<unsigned,17> bplus{};
      for(int s=0;s<17;s++)if(__builtin_popcount(A&rot(negB,s))<=r)eligible|=1U<<s;
      if(__builtin_popcount(eligible)<c)continue;
      ++eligiblePairs;
      auto Y=elems(B);for(int x:X)bplus[x]=rot(B,x);bool ready=false;
      for(unsigned S=eligible;S;S=(S-1)&eligible)if(__builtin_popcount(S)==c){
        ++setCount;bool ok=true;for(int x:X)if(__builtin_popcount(S&bplus[x])>r){ok=false;break;}if(!ok)continue;
        for(int y:Y)if(__builtin_popcount(S&aplus[y])>r){ok=false;break;}if(!ok)continue;
        ++capPassed;if(!ready){prepare(A,B);ready=true;}uint64_t O=makeO(S);
        selected.clear();if(cover(O,r)){
          ++found;cout<<"SURVIVOR ai="<<ai<<" A="<<fmt(A)<<" B="<<fmt(B)<<" C="<<fmt(aff(S,-1,0))<<" triple "<<__builtin_popcountll(O)<<" lines ";for(int id:selected)cout<<id/17<<":"<<id%17<<",";cout<<endl;
          if(stopAtOne)return 1;
        }
      }
    }
    double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();
    cout<<"ai "<<ai<<" A="<<fmt(A)<<" pairs "<<pairCount-p0<<" eligible "<<eligiblePairs-e0<<" sets "<<setCount-s0<<" cap "<<capPassed-cp0<<" covernodes "<<coverNodes-n0<<" found "<<found-f0<<" sec "<<sec<<endl;
  }
  cout<<"total pairs "<<pairCount<<" eligible "<<eligiblePairs<<" sets "<<setCount<<" cap "<<capPassed<<" covernodes "<<coverNodes<<" found "<<found<<endl;
  return found?1:0;
}
