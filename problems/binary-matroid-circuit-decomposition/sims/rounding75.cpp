#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// Portable splitmix64: output modulo n is deterministic across platforms.
struct RNG {uint64_t s; uint64_t next(){uint64_t z=(s+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);} unsigned pick(unsigned n){return next()%n;}};
struct Basis {unsigned b[32]={}; bool add(unsigned x){while(x){int i=31-__builtin_clz(x);if(b[i])x^=b[i];else{b[i]=x;return true;}}return false;} bool spans(unsigned x) const {while(x){int i=31-__builtin_clz(x);if(!b[i])return false;x^=b[i];}return true;}};
bool circuit(const vector<unsigned>& a){if(a.size()<3)return false;Basis b;unsigned s=0;for(size_t i=0;i<a.size();i++){if(!a[i])return false;s^=a[i];if(i+1<a.size()&&!b.add(a[i]))return false;}return s==0;}
struct Pool {
 vector<unsigned> a;vector<int> pos;
 Pool(unsigned q):pos(q,-1){for(unsigned x=1;x<q;x++){pos[x]=a.size();a.push_back(x);}}
 void erase(unsigned x){int i=pos[x];assert(i>=0);unsigned y=a.back();a[i]=y;pos[y]=i;pos[x]=-1;a.pop_back();}
 void restore(unsigned x){assert(pos[x]==-1);pos[x]=a.size();a.push_back(x);}
 bool contains(unsigned x)const{return pos[x]>=0;}
};
// Sample the binary kernel of a small residual (or subpool). Unlike random
// subset sampling, every candidate here already has zero sum.
bool kernel_find(const vector<unsigned>& pool,int k,RNG& rng,int attempts,vector<unsigned>& out,bool final_pair){
 size_t m=pool.size();assert(m<=64);unsigned b[32]={};uint64_t bm[32]={};vector<uint64_t> ker;
 for(size_t i=0;i<m;i++){unsigned x=pool[i];uint64_t mask=1ULL<<i;while(x){int j=31-__builtin_clz(x);if(b[j]){x^=b[j];mask^=bm[j];}else{b[j]=x;bm[j]=mask;break;}}if(!x)ker.push_back(mask);}
 if(ker.empty())return false;
 for(int it=0;it<attempts;it++){uint64_t bits=rng.next(),mask=0;for(size_t i=0;i<ker.size();i++)if(bits>>i&1)mask^=ker[i];if(__builtin_popcountll(mask)!=k)continue;
  out.clear();vector<unsigned> rest;for(size_t i=0;i<m;i++)(mask>>i&1?out:rest).push_back(pool[i]);
  if(circuit(out)&&(!final_pair||circuit(rest)))return true;
 }
 return false;
}
// Search a circuit of target length. If final_pair=true require remaining set also a circuit.
bool findc(Pool& P,int k,RNG& rng,int attempts,vector<unsigned>& out,bool final_pair){
 int m=P.a.size();if(m<k)return false;if(m==k){if(circuit(P.a)){out=P.a;return true;}return false;}
 if(final_pair&&m<=64)return kernel_find(P.a,k,rng,attempts,out,true);
 if(m<=max(1000,(int)P.pos.size()/512)&&2*k<=64){vector<unsigned> small;for(int tries=0;tries<min(attempts,100);tries++){small.clear();int lim=min(m,2*k);while((int)small.size()<lim){unsigned x=P.a[rng.pick(m)];if(find(small.begin(),small.end(),x)==small.end())small.push_back(x);}if(kernel_find(small,k,rng,128,out,false))return true;}}
 for(int it=0;it<attempts;it++){
  Basis b;unsigned s=0;out.clear();bool ok=true;
  for(int j=0;j<k-2;j++){bool added=false;for(int tries=0;tries<40;tries++){unsigned x=P.a[rng.pick(m)];if(b.add(x)){out.push_back(x);s^=x;added=true;break;}}if(!added){ok=false;break;}}
  if(!ok||!s)continue;
  // scan up to min(m, 32) consecutive cyclic entries starting at random position.
  int st=rng.pick(m),count=min(m,32);for(int ii=0;ii<count;ii++){
   unsigned x=P.a[(st+ii)%m],y=x^s;if(!P.contains(y)||b.spans(x))continue;
   out.push_back(x);out.push_back(y);
   if(final_pair){vector<unsigned> rest;for(unsigned z:P.a)if(find(out.begin(),out.end(),z)==out.end())rest.push_back(z);if(!circuit(rest)){out.pop_back();out.pop_back();continue;}}
   assert(circuit(out));return true;
  }
 }
 return false;
}
int main(int argc,char**argv){int r=argc>1?atoi(argv[1]):5;uint64_t seed=argc>2?strtoull(argv[2],nullptr,10):7520261212ULL;bool emit=argc>3;assert(r>=2&&r<=24);unsigned q=1u<<r,k=r+1,N=q-1,t=(N+k-1)/k;RNG rng{seed};Pool P(q);vector<int> lens(t,k);unsigned rem=N%k;
 if(rem){if(t==1){lens[0]=N;}else if(rem<3){lens[t-2]=(k+rem)/2;lens[t-1]=k+rem-lens[t-2];}else{lens[t-1]=rem;}}
 // Distribute the remainder deficit across the final two circuits, if possible, to
 // avoid a tiny final circuit during the random completion stage.
 if(t>=2&&rem){int s=lens[t-2]+lens[t-1];lens[t-2]=s/2;lens[t-1]=s-lens[t-2];}
 vector<vector<unsigned>> cs;uint64_t backtracks=0, failed=0;vector<unsigned> c;
 while(cs.size()<t){size_t i=cs.size();bool lastpair=i+2==t;int budget=(P.a.size()>100*k?100: P.a.size()>10*k?2000:15000);
  if(findc(P,lens[i],rng,budget,c,lastpair)){for(unsigned x:c)P.erase(x);cs.push_back(c);continue;}
  failed++;if(cs.empty()||failed>200000){cerr<<"FAILED rank "<<r<<" i="<<i<<" m="<<P.a.size()<<"\n";return 1;}
  // Reopen a suffix plus a handful of earlier circuits. Earlier circuit order
  // irrelevant except for their prescribed sizes, all of which are k.
  size_t undo=min<size_t>(cs.size(),2+failed%5);for(size_t j=0;j<undo;j++){for(unsigned x:cs.back())P.restore(x);cs.pop_back();}backtracks++;
 }
 assert(P.a.empty());vector<char> seen(q);uint64_t digest=14695981039346656037ULL;for(auto& C:cs){assert(circuit(C));for(unsigned x:C){assert(x<q&&!seen[x]);seen[x]=1;digest^=x;digest*=1099511628211ULL;}digest^=0;digest*=1099511628211ULL;}for(unsigned x=1;x<q;x++)assert(seen[x]);assert(cs.size()==t);
 cerr<<"PASS rank="<<r<<" seed="<<seed<<" count="<<t<<" backtracks="<<backtracks<<" digest="<<hex<<digest<<dec<<"\n";
 if(emit)for(auto& C:cs){for(size_t i=0;i<C.size();i++)cout<<(i?" ":"")<<C[i];cout<<"\n";}
}
