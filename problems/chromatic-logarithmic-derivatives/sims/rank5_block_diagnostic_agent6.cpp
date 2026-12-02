#define BLOCK_LIBRARY
#include "rank5_quotient_block_agent6.cpp"
#include <random>
#include <set>
using namespace block;
struct Lift {int v,len;};
// Independent activity expansion: enumerate rank-five basis subsets literally.
vector<ll> direct_tail(const vector<Lift>&v,int d){
 int p=v.size();assert(v[0].v==16&&p<=19);vector<ll> ans(d+1);
 for(int a=1;a<p;++a)for(int b=a+1;b<p;++b)for(int c=b+1;c<p;++c)for(int e=c+1;e<p;++e){
  int ids[]={0,a,b,c,e};int coord[32];fill(coord,coord+32,-1);bool dep=false;
  for(int m=0;m<32;++m){int x=0;for(int j=0;j<5;++j)if(m>>j&1)x^=v[ids[j]].v;if(coord[x]>=0){dep=true;break;}coord[x]=m;}
  if(dep)continue;int delta[]={1,1,1,1,1};int off=0;
  for(int j=1;j<p;++j){if(j==a||j==b||j==c||j==e)continue;int m=coord[v[j].v];bool active=true;assert(m>0);for(int k=0;k<5;++k)if(m>>k&1){if(ids[k]<j)active=false;else delta[k]=0;}if(!active)off+=v[j].len;}
  vector<ll> poly(1,1);for(int k=1;k<5;++k){int w=v[ids[k]].len-delta[k];if(!w){poly.clear();break;}vector<ll> q(poly.size()+w-1);for(int i=0;i<int(poly.size());++i)for(int j=0;j<w;++j)q[i+j]+=poly[i];poly.swap(q);}
  for(int i=0;i<int(poly.size());++i){assert(off+i<=d);ans[off+i]+=poly[i];}
 }
 return ans;
}
int main(int argc,char**argv){
 assert(argc>=2);load(argv[1]);int count=argc>2?stoi(argv[2]):240;mt19937 rng(61222026);ll checks=0,strictBlock=0,strictPair=0,strictParity=0,units=0,positive=0;
 for(int t=0;t<count;++t){int id=t%16;auto&C=cores[id];int L=4+rng()%10;vector<vector<Lift>> groups(C.p);vector<int> lengths(C.p);int M=0;bool simple;
  do{M=0;for(int i=0;i<C.p;++i){groups[i].clear();int q=signatures[id][i];if(rng()%2){int a=1+rng()%min(5,L),b=1+rng()%min(5,L);groups[i]={{q,a},{q+16,b}};lengths[i]=a+b;}else{int a=1+rng()%min(7,L);groups[i]={{q+16*int(rng()%2),a}};lengths[i]=a;}M+=lengths[i];}simple=true;for(int w:C.words){int q=0;for(int i=0;i<C.p;++i)if(w>>i&1)q+=lengths[i];if(q<3)simple=false;}}while(M>55-L||!simple);
  H h=poly(C,lengths,M);ll mass=0;for(int j=0;j<=h.d;++j)mass+=h.c[j];if(!mass)continue;units+=mass;
  array<ll,S> f{};for(int j=0;j<=h.d;++j)f[j]=ll(rng()%20001)-10000;
  // Half the cases use structured signed, curved costs rather than iid integers.
  if(t%2){int shift=int(rng()%16)-7;for(int j=0;j<=h.d;++j)f[j]=ll((j-shift)*(j-shift)-h.d-1)*(h.d-j+1);}
  Context rc{&C,&lengths};rc.build(h);I unitLower=0;for(auto q:rc.ranges){ll m=*min_element(f.begin()+q.lo,f.begin()+q.hi+1);unitLower+=I(q.count)*m;}
  vector<ll> prior;
  for(int ord=0;ord<3;++ord){vector<int> order(C.p);iota(order.begin(),order.end(),0);if(ord)stable_sort(order.begin(),order.end(),[&](int a,int b){return ord==1?lengths[a]<lengths[b]:lengths[a]>lengths[b];});vector<Lift> lifts{{16,L}};for(int i:order)for(auto x:groups[i])lifts.push_back(x);
   auto exact=direct_tail(lifts,h.d);assert(accumulate(exact.begin(),exact.end(),0LL)==mass);if(ord)assert(exact==prior);else prior=exact;
   I truth=0;for(int j=0;j<=h.d;++j)truth+=I(exact[j])*f[j];auto info=basis_info(signatures[id],lengths,ord);
   I b=lower(info,f,h.d,L,1,mass),p=lower(info,f,h.d,L,2,mass),e=lower(info,f,h.d,L,3,mass);
   assert(b<=p&&p<=e&&e<=truth);if(!ord){assert(b>=unitLower);strictBlock+=b>unitLower;positive+=b>unitLower&&unitLower<0&&b>=0;}strictPair+=p>b;strictParity+=e>p;++checks;
  }
 }
 cout<<"random profiles "<<count<<" order checks "<<checks<<" coefficient units "<<units<<" strict block gains "<<strictBlock<<" strict pair gains "<<strictPair<<" strict full parity gains "<<strictParity<<" block sign crossings "<<positive<<" exact parity configs "<<exactParityConfigs<<" PASS\n";
}
