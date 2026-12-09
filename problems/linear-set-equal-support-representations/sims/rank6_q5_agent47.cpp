#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using E=uint32_t;
constexpr int q=5,Q=15625,h=(Q-1)/(q-1),order=Q-1;
// Six base-5 digits in six 4-bit lanes. alpha^6 = alpha + 3.
array<uint16_t,4096> unpack3{};
array<E,Q> pack{};
array<int,Q> lg{};
array<E,2*order> ex{};
array<E,Q> neg{},fr{},nm{};
inline E add(E a,E b){E s=a+b,m=((s+0x333333u)&0x888888u)>>3;return s-5*m;}
inline int idx(E a){return unpack3[a&4095]+125*unpack3[a>>12];}
inline E mul(E a,E b){return a&&b?ex[lg[idx(a)]+lg[idx(b)]]:0;}
inline E pw(E a,int n){return n==0?1:a?ex[(uint64_t(lg[idx(a)])*n)%order]:0;}
inline E frob(E a){return fr[idx(a)];}
inline E minus_(E a){return neg[idx(a)];}
inline E shift(E a){int lead=a>>20;a=(a<<4)&0xffffff;return add(a,pack[3*lead%5+5*lead]);}
void init(){
 for(int i=0;i<4096;i++)unpack3[i]=(i&15)+5*((i>>4)&15)+25*(i>>8);
 for(int i=0;i<Q;i++){int j=i;E v=0;for(int s=0;s<6;s++){v|=E(j%5)<<(4*s);j/=5;}pack[i]=v;if(idx(v)!=i)abort();}
 lg.fill(-1);E x=1;for(int i=0;i<order;i++){if(!x||idx(x)>=Q||lg[idx(x)]!=-1)abort();lg[idx(x)]=i;ex[i]=ex[i+order]=x;x=shift(x);}if(x!=1)abort();
 for(int i=0;i<Q;i++){neg[i]=mul(4,pack[i]);fr[i]=pw(pack[i],5);nm[i]=pw(pack[i],h);if(add(pack[i],neg[i]))abort();}
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)if(add(E(a)*0x111111,E(b)*0x111111)!=E((a+b)%5)*0x111111)abort();
}
vector<array<E,3>> uvw;
void spaces(){
 E B[6][5];for(int c=0;c<6;c++)for(int x=0;x<5;x++)B[c][x]=mul(ex[c],E(x));
 for(int i=0;i<4;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<6;k++){
  int pvt[3]={i,j,k};vector<pair<int,int>> cells;
  for(int a=0;a<3;a++)for(int b=pvt[a]+1;b<6;b++)if(b!=i&&b!=j&&b!=k)cells.push_back({a,b});
  int C=1;for(auto _:cells)C*=q;
  for(int code=0;code<C;code++){
   int x=code;E b[3]={B[i][1],B[j][1],B[k][1]};
   for(auto [a,c]:cells){b[a]=add(b[a],B[c][x%q]);x/=q;}
   E P[4]={1,0,0,0};
   for(int l=0;l<3;l++){E v=b[l],val=0;for(int s=0;s<=l;s++){val=add(val,mul(P[s],v));v=frob(v);}if(!val)abort();E z=pw(val,4),T[4]={};for(int s=0;s<=l;s++){T[s+1]=add(T[s+1],frob(P[s]));T[s]=add(T[s],minus_(mul(z,P[s])));}copy(T,T+4,P);}
   if(P[3]!=1||!P[0]||nm[idx(P[0])]!=1)abort();
   uvw.push_back({minus_(P[2]),minus_(P[1]),minus_(P[0])});
  }
 }
 uint64_t expect=(uint64_t(Q-1)*(Q/q-1)*(Q/q/q-1))/((q*q*q-1)*(q*q-1)*(q-1));if(uvw.size()!=expect)abort();
}
vector<E> representatives(int d){int power=1;for(int i=0;i<d;i++)power*=q;int step=order/(power-1);vector<char> seen(Q);vector<E> out={0};for(int a=1;a<Q;a++){int n=idx(pw(pack[a],step));if(!seen[n]){seen[n]=1;out.push_back(pack[a]);}}if(out.size()!=size_t(power))abort();return out;}
vector<pair<E,int>> frobreps(){vector<char> seen(Q);vector<pair<E,int>> out;int sum=0;for(int a=0;a<Q;a++)if(!seen[a]){E x=pack[a];int len=0;do{if(seen[idx(x)])abort();seen[idx(x)]=1;len++;x=frob(x);}while(x!=pack[a]);if(6%len)abort();out.push_back({pack[a],len});sum+=len;}if(sum!=Q)abort();return out;}
struct Group{E slope;vector<E> intercept;};
vector<Group> groups(E t){vector<Group> g(Q);for(int i=0;i<Q;i++)g[i].slope=pack[i];for(auto [U,V,W]:uvw)g[idx(U)].intercept.push_back(add(mul(V,t),W));for(auto& x:g){sort(x.intercept.begin(),x.intercept.end());x.intercept.erase(unique(x.intercept.begin(),x.intercept.end()),x.intercept.end());}sort(g.begin(),g.end(),[](auto& a,auto& b){return a.intercept.size()!=b.intercept.size()?a.intercept.size()>b.intercept.size():a.slope<b.slope;});return g;}
int main(){init();spaces();cout<<"q "<<q<<" spaces "<<uvw.size()<<"\n"<<flush;const auto reps=frobreps();cout<<"Frobenius orbits "<<reps.size()<<"\n"<<flush;uint64_t total=0;bool failed=false;
 for(E t:representatives(1))if(t){E n=nm[idx(t)],A=mul(t,frob(t)),B=mul(A,frob(frob(t)));auto g=groups(t);uint64_t lines=0;for(auto& x:g)lines+=x.intercept.size();uint64_t holes=0,visits=0;int maxGroups=0;
 #pragma omp parallel for reduction(+:holes,visits) reduction(max:maxGroups) schedule(dynamic,8)
 for(int a=0;a<(int)reps.size();a++){
  auto [z,len]=reps[a];E u=mul(A,z);bool known=(n!=1&&z==1);int left=Q-known;array<uint8_t,Q> seen{};int used=0;uint64_t visits0=0;
  for(auto& x:g){E c=mul(x.slope,u);for(E b:x.intercept){int v=idx(add(c,b));left-=1-seen[v];seen[v]=1;}used++;visits0+=x.intercept.size();if(left<=0)break;}
  int actual=Q-count(seen.begin(),seen.end(),uint8_t(1));bool match=(actual==known&&(!known||!seen[idx(B)]));if(!match){
   #pragma omp critical
   {cerr<<"unexpected t="<<idx(t)<<" u="<<idx(u)<<" missing="<<actual<<" known="<<known<<" values";for(int v=0;v<Q;v++)if(!seen[v])cerr<<" "<<v;cerr<<"\n";failed=true;}
  }holes+=uint64_t(actual)*len;visits+=visits0;maxGroups=max(maxGroups,used);
 }
 total+=holes*h;cout<<"t "<<idx(t)<<" norm "<<idx(n)<<" lines "<<lines<<" holes "<<holes<<" visits "<<visits<<" max_groups "<<maxGroups<<"\n"<<flush;
 }
 uint64_t H0=0;for(E u:representatives(2)){array<uint8_t,Q> seen{};for(auto [U,V,W]:uvw)seen[idx(add(mul(U,u),W))]=1;uint64_t holes=0;for(int v=0;v<Q;v++){bool expected=!u&&(!v||nm[v]!=1);if(!seen[v]!=expected){cerr<<"unexpected chart1 t0 u="<<idx(u)<<" v="<<v<<"\n";failed=true;}holes+=!seen[v];}H0+=holes*(u?order/(q*q-1):1);}cout<<"t zero holes "<<H0<<"\n"<<flush;total+=H0;
 for(E u:representatives(1)){array<uint8_t,Q> seen{};for(auto [U,V,W]:uvw)seen[idx(add(mul(U,u),V))]=1;if(count(seen.begin(),seen.end(),0)){cerr<<"unexpected chart2\n";failed=true;}}
 array<uint8_t,Q> seen{};for(auto [U,V,W]:uvw)seen[idx(U)]=1;if(count(seen.begin(),seen.end(),0)){cerr<<"unexpected chart3\n";failed=true;}total++;
 cout<<"chart2/3 no holes expected; chart4 one; total "<<total<<" expected "<<2+2LL*(q-2)*h<<"\n";
 if(failed||total!=2+2LL*(q-2)*h)return 1;cout<<"PASS\n";
}
