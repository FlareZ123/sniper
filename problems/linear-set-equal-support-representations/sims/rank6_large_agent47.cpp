#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using E=uint32_t;
#ifdef BINARY
constexpr int p=2,q=8,m=3,Q=262144,h=(Q-1)/(q-1),order=Q-1;
#else
constexpr int p=7,q=7,m=1,Q=117649,h=(Q-1)/(q-1),order=Q-1;
#endif
array<uint16_t,4096> unpack3{};
array<E,Q> pack{};
array<int,Q> lg{};
array<E,2*order> ex{};
array<E,Q> neg{},fr{},nm{};
array<E,p> red{};
#ifdef BINARY
inline E add(E a,E b){return a^b;}
inline int idx(E a){return a;}
inline E shift(E a){a<<=1;return a&Q?a^(Q|39):a;}
#else
inline E add(E a,E b){E s=a+b,m=((s+0x111111u)&0x888888u)>>3;return s-7*m;}
inline int idx(E a){return unpack3[a&4095]+343*unpack3[a>>12];}
inline E shift(E a){int lead=a>>20;a=(a<<4)&0xffffff;return add(a,red[lead]);}
#endif
inline E mul(E a,E b){return a&&b?ex[lg[idx(a)]+lg[idx(b)]]:0;}
inline E pw(E a,int n){return n==0?1:a?ex[(uint64_t(lg[idx(a)])*n)%order]:0;}
inline E frob(E a){return fr[idx(a)];}
inline E minus_(E a){return neg[idx(a)];}
void init(){
#ifndef BINARY
 for(int i=0;i<4096;i++)unpack3[i]=(i&15)+7*((i>>4)&15)+49*(i>>8);
 const int c[6]={2,4,4,2,3,1};for(int a=0;a<p;a++)for(int j=0;j<6;j++)red[a]|=E(a*c[j]%p)<<(4*j);
 for(int i=0;i<Q;i++){int j=i;E v=0;for(int s=0;s<6;s++){v|=E(j%q)<<(4*s);j/=q;}pack[i]=v;if(idx(v)!=i)abort();}
#else
 for(int i=0;i<Q;i++)pack[i]=i;
#endif
 lg.fill(-1);E x=1;for(int i=0;i<order;i++){if(!x||idx(x)>=Q||lg[idx(x)]!=-1)abort();lg[idx(x)]=i;ex[i]=ex[i+order]=x;x=shift(x);}if(x!=1)abort();
 for(int i=0;i<Q;i++){neg[i]=mul(p-1,pack[i]);fr[i]=pw(pack[i],q);nm[i]=pw(pack[i],h);if(add(pack[i],neg[i]))abort();}
#ifndef BINARY
 for(int a=0;a<p;a++)for(int b=0;b<p;b++)if(add(E(a)*0x111111,E(b)*0x111111)!=E((a+b)%p)*0x111111)abort();
#endif
}
vector<array<E,3>> uvw;
// Every enumerated object is an actual 3-space (RREF over the unique F_q).
// If cap is nonzero, use a deterministic permutation of the main cell's
// integer indices, plus all smaller cells up to cap each. Coverage is exact
// even for a subset: omissions can only leave extra uncovered points.
void spaces(uint64_t cap){
 E B[6][q],F[q]={};for(int x=1;x<q;x++)F[x]=ex[(x-1)*h];for(int c=0;c<6;c++)for(int x=0;x<q;x++)B[c][x]=mul(ex[c],F[x]);
 uint64_t expect=(uint64_t(Q-1)*(Q/q-1)*(Q/q/q-1))/((q*q*q-1)*(q*q-1)*(q-1));
 uvw.reserve(cap?min(expect,2*cap):expect);
 for(int i=0;i<4;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<6;k++){
  int pvt[3]={i,j,k};vector<pair<int,int>> cells;
  for(int a=0;a<3;a++)for(int b=pvt[a]+1;b<6;b++)if(b!=i&&b!=j&&b!=k)cells.push_back({a,b});
  uint64_t C=1;for(auto _:cells)C*=q;uint64_t N=cap?min(C,cap):C;
  uint64_t step=104729;while(gcd(step,C)!=1)step+=2;
  for(uint64_t code=0;code<N;code++){
   uint64_t x=(code*step+123457)%C;E b[3]={B[i][1],B[j][1],B[k][1]};
   for(auto [a,c]:cells){b[a]=add(b[a],B[c][x%q]);x/=q;}
   E P[4]={1,0,0,0};
   for(int l=0;l<3;l++){E v=b[l],val=0;for(int s=0;s<=l;s++){val=add(val,mul(P[s],v));v=frob(v);}if(!val)abort();E z=pw(val,q-1),T[4]={};for(int s=0;s<=l;s++){T[s+1]=add(T[s+1],frob(P[s]));T[s]=add(T[s],minus_(mul(z,P[s])));}copy(T,T+4,P);}
   if(P[3]!=1||!P[0]||nm[idx(P[0])]!=1)abort();
   uvw.push_back({minus_(P[2]),minus_(P[1]),minus_(P[0])});
  }
 }
 if(!cap&&uvw.size()!=expect)abort();
 cout<<"q "<<q<<" spaces "<<uvw.size()<<" of "<<expect<<" cap "<<cap<<"\n"<<flush;
}
vector<E> representatives(int d){int power=1;for(int i=0;i<d;i++)power*=q;int step=order/(power-1);vector<char> seen(Q);vector<E> out={0};for(int a=1;a<Q;a++){int n=idx(pw(pack[a],step));if(!seen[n]){seen[n]=1;out.push_back(pack[a]);}}if(out.size()!=size_t(power))abort();return out;}
vector<pair<E,int>> frobreps(int d){int power=1;for(int i=0;i<d;i++)power*=p;vector<char> seen(Q);vector<pair<E,int>> out;int sum=0;for(int a=0;a<Q;a++)if(!seen[a]){E x=pack[a];int len=0;do{if(seen[idx(x)])abort();seen[idx(x)]=1;len++;x=pw(x,power);}while(x!=pack[a]);if((6*m/d)%len)abort();out.push_back({pack[a],len});sum+=len;}if(sum!=Q)abort();return out;}
struct Group{E slope;vector<E> intercept;};
vector<Group> groups(E t){vector<Group> g(Q);for(int i=0;i<Q;i++)g[i].slope=pack[i];for(auto [U,V,W]:uvw)g[idx(U)].intercept.push_back(add(mul(V,t),W));for(auto& x:g){sort(x.intercept.begin(),x.intercept.end());x.intercept.erase(unique(x.intercept.begin(),x.intercept.end()),x.intercept.end());}sort(g.begin(),g.end(),[](auto& a,auto& b){return a.intercept.size()!=b.intercept.size()?a.intercept.size()>b.intercept.size():a.slope<b.slope;});return g;}
int main(int argc,char**argv){init();spaces(argc>1?strtoull(argv[1],nullptr,10):0);uint64_t total=0;bool failed=false;vector<char> normseen(Q);
 for(E t:representatives(1))if(t){E n=nm[idx(t)];if(normseen[idx(n)])continue;int d=0;E z0=n;do{normseen[idx(z0)]=1;d++;z0=pw(z0,p);}while(z0!=n);if(m%d)abort();auto reps=frobreps(d);E A=mul(t,frob(t)),B=mul(A,frob(frob(t)));auto g=groups(t);uint64_t lines=0;for(auto& x:g)lines+=x.intercept.size();cout<<"t "<<idx(t)<<" norm "<<idx(n)<<" orbit "<<d<<" rows "<<reps.size()<<" lines "<<lines<<"\n"<<flush;uint64_t holes=0,visits=0;int maxGroups=0;
 #pragma omp parallel for reduction(+:holes,visits) reduction(max:maxGroups) schedule(dynamic,8)
 for(int a=0;a<(int)reps.size();a++){
  auto [z,len]=reps[a];E u=mul(A,z);bool known=(n!=1&&z==1);int left=Q-known;vector<uint8_t> seen(Q);int used=0;uint64_t visits0=0;
  for(auto& x:g){E c=mul(x.slope,u);for(E b:x.intercept){int v=idx(add(c,b));left-=1-seen[v];seen[v]=1;}used++;visits0+=x.intercept.size();if(left<=0)break;}
  int actual=Q-count(seen.begin(),seen.end(),uint8_t(1));bool match=(actual==known&&(!known||!seen[idx(B)]));if(!match){
   #pragma omp critical
   {cerr<<"unexpected t="<<idx(t)<<" u="<<idx(u)<<" missing="<<actual<<" known="<<known<<" values";for(int v=0;v<Q;v++)if(!seen[v])cerr<<" "<<v;cerr<<"\n";failed=true;}
  }holes+=uint64_t(actual)*len;visits+=visits0;maxGroups=max(maxGroups,used);
 }
 total+=holes*h*d;cout<<"holes "<<holes<<" visits "<<visits<<" max_groups "<<maxGroups<<"\n"<<flush;
 }
 uint64_t H0=0;for(E u:representatives(2)){vector<uint8_t> seen(Q);for(auto [U,V,W]:uvw)seen[idx(add(mul(U,u),W))]=1;uint64_t holes=0;for(int v=0;v<Q;v++){bool expected=!u&&(!v||nm[v]!=1);if(!seen[v]!=expected){cerr<<"unexpected chart1 t0 u="<<idx(u)<<" v="<<v<<"\n";failed=true;}holes+=!seen[v];}H0+=holes*(u?order/(q*q-1):1);}cout<<"t zero holes "<<H0<<"\n"<<flush;total+=H0;
 for(E u:representatives(1)){vector<uint8_t> seen(Q);for(auto [U,V,W]:uvw)seen[idx(add(mul(U,u),V))]=1;if(count(seen.begin(),seen.end(),0)){cerr<<"unexpected chart2\n";failed=true;}}
 vector<uint8_t> seen(Q);for(auto [U,V,W]:uvw)seen[idx(U)]=1;if(count(seen.begin(),seen.end(),0)){cerr<<"unexpected chart3\n";failed=true;}total++;
 cout<<"chart2/3 no holes expected; chart4 one; total "<<total<<" expected "<<2+2LL*(q-2)*h<<"\n";
 if(failed||total!=2+2LL*(q-2)*h)return 1;cout<<"PASS\n";
}
