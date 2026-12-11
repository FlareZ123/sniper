#include <array>
#include <vector>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
using namespace std;
using R=array<int,4>;
const array<pair<int,int>,6> es={{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}};
struct W{R q;int g,d,tau,credit;};
struct Phase{bool eligible;vector<W>w;};
Phase phase(int mask,R type,R ex,int a){
 R spin{1-4*a,0,0,0},B{},c{};
 for(int i=1;i<4;i++){B[i]=type[i]>>1;c[i]=type[i]&1;spin[i]=-1+4*(a^B[i]^c[i]);}
 int absweight=0;for(int x:spin)absweight+=abs(x);
 if(absweight>8)return {false,{}};
 Phase out{true,{}};
 for(int Q=1;Q<81;Q++){
  R q{},chi{};int t=Q,z=0,C=0,g=0,internal=0,excess=0,credit=0;
  for(int i=0;i<4;i++){q[i]=t%3;t/=3;chi[i]=(i==0?(1^a):(a^B[i]))^(q[i]==2);if(q[i]){z++;excess+=ex[i];C+=(q[i]==1?-1:1)*abs(spin[i]);}}
  for(int k=0;k<6;k++){auto[u,v]=es[k];if(k>=3&&!(mask>>(k-3)&1))continue;if(q[u]&&q[v]){internal++;if(chi[u]==chi[v]){g++;credit|=1<<k;}}}
  int D=3*z-2*internal+excess;
  for(int d=4;d<=8;d++)if(d>=D&&(d%2)==(z%2))for(int tau=0;tau<=d/4;tau++)if(C+2*g+d-2*tau<=-4)out.w.push_back({q,g,d,tau,credit});
 }
 return out;
}
int main(){uint64_t total=0,fail=0;array<uint64_t,8> bymask{};
 for(int mask:{0,1,3,7})for(int t1=0;t1<4;t1++)for(int t2=0;t2<4;t2++)for(int t3=0;t3<4;t3++)for(int e1=0;e1<=4;e1++)for(int e2=0;e2<=4;e2++)for(int e3=0;e3<=4;e3++){
  if(e1+e2+e3==0)continue;total++;R ty{0,t1,t2,t3},ex{0,e1,e2,e3};auto p=phase(mask,ty,ex,0),q=phase(mask,ty,ex,1);if((p.eligible&&p.w.empty())||(q.eligible&&q.w.empty()))continue;
  assert(p.eligible&&q.eligible&&!p.w.empty()&&!q.w.empty());assert(e1+e2+e3<=2);
  assert(mask==0||mask==3);
  if(mask==0){auto v=array<int,3>{t1,t2,t3};sort(v.begin(),v.end());assert((v==array<int,3>{0,1,1}));}
  else assert((ty==R{0,2,0,1}||ty==R{0,2,1,0}||ty==R{0,3,1,1}));
  auto full=[&](const Phase&x){return all_of(x.w.begin(),x.w.end(),[&](const W&w){return w.q==R{1,1,1,1}&&(mask==0?(w.g==0&&w.d==8&&w.tau==2&&w.credit==0):(w.g==1&&w.d==4&&w.tau==1&&w.credit==1));});};
  assert(full(p)||full(q));bymask[mask]++;
 }
 cout<<"boundary scalar profiles "<<total<<" residual "<<bymask[0]+bymask[3]<<" by mask 0="<<bymask[0]<<" 3="<<bymask[3]<<'\n';
 assert(total==31744&&bymask[0]==27&&bymask[3]==27);
}
