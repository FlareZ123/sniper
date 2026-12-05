#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using E=uint32_t;
#ifndef QQ
#define QQ 5
#endif
#if QQ==2
constexpr int p=2,m=1,q=2,Q=64,poly=39;
#elif QQ==4
constexpr int p=2,m=2,q=4,Q=4096,poly=1+8+16+512+1024+2048;
#elif QQ==3
constexpr int p=3,m=1,q=3,Q=729;const int co[]={1,0,0,2,0,2};
#elif QQ==5
constexpr int p=5,m=1,q=5,Q=15625;const int co[]={3,1,0,0,0,0};
#elif QQ==7
constexpr int p=7,m=1,q=7,Q=117649;const int co[]={2,4,4,2,3,1};
#elif QQ==8
constexpr int p=2,m=3,q=8,Q=262144,poly=39;
#else
#error unknown QQ
#endif
constexpr int order=Q-1,h=order/(q-1),J=q*q*q+1,H=q*q+q+1;
array<E,Q> pack{},neg{},fr{},nm{};array<int,Q> lg{};array<E,2*order> ex{};
#if QQ==2 || QQ==4 || QQ==8
inline E add(E a,E b){return a^b;}
inline int idx(E a){return a;}
inline E shift(E a){a<<=1;return a&Q?a^(Q|poly):a;}
#else
array<uint16_t,4096> unpack{};array<E,p> red{};
inline E add(E a,E b){E s=a+b,m=((s+(8-p)*0x111111u)&0x888888u)>>3;return s-p*m;}
inline int idx(E a){return unpack[a&4095]+p*p*p*unpack[a>>12];}
inline E shift(E a){int lead=a>>20;a=(a<<4)&0xffffff;return add(a,red[lead]);}
#endif
inline E mul(E a,E b){return a&&b?ex[lg[idx(a)]+lg[idx(b)]]:0;}
inline E pw(E a,int n){return n==0?1:a?ex[(uint64_t(lg[idx(a)])*n)%order]:0;}
inline E frob(E a){return fr[idx(a)];}
inline E sub(E a,E b){return add(a,neg[idx(b)]);}
void init(){
#if QQ==2 || QQ==4 || QQ==8
 for(int i=0;i<Q;i++)pack[i]=i;
#else
 for(int i=0;i<4096;i++)unpack[i]=(i&15)+p*((i>>4)&15)+p*p*(i>>8);
 for(int a=0;a<p;a++)for(int j=0;j<6;j++)red[a]|=E(a*co[j]%p)<<(4*j);
 for(int i=0;i<Q;i++){int j=i;E v=0;for(int s=0;s<6;s++){v|=E(j%p)<<(4*s);j/=p;}pack[i]=v;if(idx(v)!=i)abort();}
#endif
 lg.fill(-1);E x=1;for(int i=0;i<order;i++){if(!x||idx(x)>=Q||lg[idx(x)]!=-1)abort();lg[idx(x)]=i;ex[i]=ex[i+order]=x;x=shift(x);}if(x!=1)abort();
 for(int i=0;i<Q;i++){neg[i]=mul(p-1,pack[i]);fr[i]=pw(pack[i],q);nm[i]=pw(pack[i],h);if(add(pack[i],neg[i]))abort();}
}
vector<array<E,3>> uvw;
void spaces(){
 vector<char> seen(Q);int ycount=0;
 for(E y:pack)if(y){E tr=add(y,pw(y,q*q*q));if(frob(tr)!=tr)continue;E a=pw(y,q-1);if(seen[idx(a)])continue;seen[idx(a)]=1;ycount++;
  if(a==1){for(int j=0;j<J;j++)uvw.push_back({0,0,ex[j*(q*q*q-1)]});continue;}
  E c=sub(a,1);for(int j=0;j<h;j++){E s=ex[j*(q-1)],s1=frob(s),s2=frob(s1);uvw.push_back({mul(c,s2),mul(c,mul(s1,s2)),mul(a,mul(s,mul(s1,s2)))});}
 }
 assert(ycount==q*q*q+q*q+q+1);assert(uvw.size()==uint64_t(q*q*q+q*q+q)*h+J);
 sort(uvw.begin(),uvw.end());assert(unique(uvw.begin(),uvw.end())==uvw.end());cout<<"q "<<q<<" spaces "<<uvw.size()<<"\n"<<flush;
}
vector<E> representatives(int d){int power=1;for(int i=0;i<d;i++)power*=q;int step=order/(power-1);vector<char> seen(Q);vector<E> out={0};for(int a=1;a<Q;a++){int n=idx(pw(pack[a],step));if(!seen[n]){seen[n]=1;out.push_back(pack[a]);}}if(out.size()!=size_t(power))abort();return out;}
vector<pair<E,int>> frobreps(int d){int power=1;for(int i=0;i<d;i++)power*=p;vector<char> seen(Q);vector<pair<E,int>> out;int sum=0;for(int a=0;a<Q;a++)if(!seen[a]){E x=pack[a];int len=0;do{if(seen[idx(x)])abort();seen[idx(x)]=1;len++;x=pw(x,power);}while(x!=pack[a]);if((6*m/d)%len)abort();out.push_back({pack[a],len});sum+=len;}if(sum!=Q)abort();return out;}
struct Group{E slope;vector<E> intercept;};
vector<Group> groups(E t){vector<Group> g(Q);for(int i=0;i<Q;i++)g[i].slope=pack[i];for(auto [U,V,W]:uvw)g[idx(U)].intercept.push_back(add(mul(V,t),W));for(auto& x:g){sort(x.intercept.begin(),x.intercept.end());x.intercept.erase(unique(x.intercept.begin(),x.intercept.end()),x.intercept.end());}sort(g.begin(),g.end(),[](auto& a,auto& b){return a.intercept.size()!=b.intercept.size()?a.intercept.size()>b.intercept.size():a.slope<b.slope;});return g;}
int main(){init();spaces();uint64_t total=0;vector<char> normseen(Q);uint64_t masks[16]={};
 for(E t:representatives(1))if(t){E n=nm[idx(t)];if(normseen[idx(n)])continue;int d=0;E z0=n;do{normseen[idx(z0)]=1;d++;z0=pw(z0,p);}while(z0!=n);if(m%d)abort();auto reps=frobreps(d);E A=mul(t,frob(t)),B=mul(A,frob(frob(t)));auto g=groups(t);uint64_t holes=0,extra=0;uint64_t localmask[16]={};
 #pragma omp parallel for reduction(+:holes,extra,localmask[:16]) schedule(dynamic,8)
 for(int a=0;a<(int)reps.size();a++){
  auto [z,len]=reps[a];E u=mul(A,z);bool known=(n!=1&&z==1);int left=Q-known;vector<uint8_t> seen(Q);for(auto& x:g){E c=mul(x.slope,u);for(E b:x.intercept){int v=idx(add(c,b));left-=1-seen[v];seen[v]=1;}if(left<=0)break;}
  for(int v=0;v<Q;v++)if(!seen[v]){holes+=len;if(known&&pack[v]==B)continue;extra+=len;int mask=3+(u?4:0)+(v?8:0);localmask[mask]+=len;
   if(QQ<=3){
    #pragma omp critical
    cout<<"EXTRA n "<<idx(n)<<" z "<<idx(z)<<" w "<<idx(mul(pack[v],pw(B,order-1)))<<"\n";}
  }
 }
 total+=holes*h*d;for(int i=0;i<16;i++)masks[i]+=localmask[i]*h*d;cout<<"norm "<<idx(n)<<" d "<<d<<" holes "<<holes<<" extra "<<extra<<" rows "<<reps.size()<<"\n"<<flush;
 }
 uint64_t H0=0,E0=0;for(E u:representatives(2)){vector<uint8_t> seen(Q);for(auto [U,V,W]:uvw)seen[idx(add(mul(U,u),W))]=1;uint64_t mult=u?order/(q*q-1):1;for(int v=0;v<Q;v++)if(!seen[v]){H0+=mult;bool known=!u&&(!v||nm[v]!=1);if(!known){E0+=mult;masks[1+(u?4:0)+(v?8:0)]+=mult;}}}cout<<"t zero holes "<<H0<<" extra "<<E0<<"\n"<<flush;total+=H0;
 uint64_t H1=0,H2=0;for(E u:representatives(1)){vector<uint8_t> seen(Q);for(auto [U,V,W]:uvw)seen[idx(add(mul(U,u),V))]=1;for(int v=0;v<Q;v++)if(!seen[v]){H1+=u?h:1;masks[2+(u?4:0)+(v?8:0)]+=u?h:1;}}
 vector<uint8_t> seen(Q);for(auto [U,V,W]:uvw)seen[idx(U)]=1;for(int v=0;v<Q;v++)if(!seen[v]){H2++;masks[4+(v?8:0)]++;}total+=H1+H2+1;
 cout<<"other charts holes "<<H1<<" "<<H2<<" total "<<total<<" classical "<<2+2LL*(q-2)*h<<" extra masks";for(int i=0;i<16;i++)if(masks[i])cout<<" "<<i<<":"<<masks[i];cout<<"\n";
}
