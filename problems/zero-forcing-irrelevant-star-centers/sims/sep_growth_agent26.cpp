#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <tuple>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
struct G{
 int n; U all; vector<U>a;
 G(int n):n(n),all((U(1)<<n)-1),a(n){assert(n<63);}
 void edge(int u,int v){assert(u!=v);a[u]|=U(1)<<v;a[v]|=U(1)<<u;}
 bool fort(U s)const{if(!s)return false;for(U q=all^s;q;q&=q-1)if(pc(a[first(q)]&s)==1)return false;return true;}
 bool forces(U white)const{
  while(white){U hit=0;for(U b=all^white;b;b&=b-1){U t=a[first(b)]&white;if(t&&!(t&(t-1))){hit=t;break;}}
   if(!hit)return false;white^=hit;
  }return true;
 }
 bool minimal(U s)const{if(!fort(s))return false;for(U q=s;q;q&=q-1)if(!forces(s^(q&-q)))return false;return true;}
};
struct Type{int k,h,e;U ports;vector<pair<int,int>> fixed,inside;};
G build(const Type&t,int m){int p=t.k+t.e;G g(p+m*t.h);for(auto [u,v]:t.fixed)g.edge(u,v);for(int i=0;i<m;i++){
 int o=p+i*t.h;for(auto[u,v]:t.inside)g.edge(o+u,o+v);for(int b=0;b<t.k;b++)for(int u=0;u<t.h;u++)if(t.ports>>(b*t.h+u)&1)g.edge(b,o+u);
 }return g;}
struct Stats{U f=0,orbits=0;int z=0;};
U C[64][64];
Stats evaluate(const Type&t,int m,bool countF){G g=build(t,m);int p=t.k+t.e,H=t.h,patterns=1<<H;Stats ans;ans.z=g.n;
 auto rec=[&](auto&& self,int pat,int rem,int pos,U mask,U weight)->void{
  if(pat==patterns){assert(rem==0&&pos==m);for(U b=0;b<(U(1)<<p);b++){
    U s=mask|b;int cost=pc(s);if(cost<ans.z&&g.forces(g.all^s))ans.z=cost;
    if(countF&&g.minimal(s))ans.f+=weight;ans.orbits++;
   }return;
  }
  U next=mask;int lo=pat==patterns-1?rem:0;
  for(int j=0;j<=rem;j++){
   if(j>=lo)self(self,pat+1,rem-j,pos+j,next,weight*C[rem][j]);
   if(j<rem)next|=U(pat)<<(p+H*(pos+j));
  }
 };rec(rec,0,m,0,0,1);return ans;}
tuple<U,U,int> local_stats(const Type&t){G g(t.h);for(auto[u,v]:t.inside)g.edge(u,v);U c=0,d=0;int z=t.h;for(U s=0;s<=g.all;s++){
  if(pc(s)<z&&g.forces(g.all^s))z=pc(s);
  if(!g.minimal(s))continue;bool bad=false;for(int b=0;b<t.k;b++)if(pc((t.ports>>(b*t.h))&s)==1)bad=true;
  (bad?d:c)++;
 }return {c,d,z};}
int cap(int k){if(k==1)return 3;return 1+min(k*(1<<(k-1)),2*k*k-k);}
struct Tot{U cases=0,zc=0,fc=0,orbits=0;array<int,5>latest{};array<Type,5>witness;array<vector<int>,5>profile;};
void check(const Type&t,Tot&tot,bool doF){int k=t.k;auto[c,d,z]=local_stats(t);vector<int> zs;
 for(int m=1;m<=2*k+2;m++){Stats s=evaluate(t,m,false);zs.push_back(s.z);tot.orbits+=s.orbits;if(m>2*k){assert(s.z-zs[m-2]==z);tot.zc++;}}
 int cutoff=1;for(int m=2;m<=int(zs.size());m++)if(zs[m-1]-zs[m-2]!=z)cutoff=m;
 if(cutoff>tot.latest[k]){tot.latest[k]=cutoff;tot.witness[k]=t;tot.profile[k]=zs;}
 if(doF){int L=cap(k);if(t.k+t.e+(L+2)*t.h<63){Stats old=evaluate(t,L,true);tot.orbits+=old.orbits;for(int m=L+1;m<=L+2;m++){
   Stats s=evaluate(t,m,true);tot.orbits+=s.orbits;assert(s.f>=old.f+c+U(m-1)*d);assert(s.z-old.z==z);tot.fc++;old=s;
  }}}
 tot.cases++;
}
void printType(const Type&t,const vector<int>&zs){cout<<" k="<<t.k<<" h="<<t.h<<" e="<<t.e<<" ports="<<t.ports<<" fixed=";for(auto[u,v]:t.fixed)cout<<u<<"-"<<v<<",";cout<<" inside=";for(auto[u,v]:t.inside)cout<<u<<"-"<<v<<",";cout<<" Z=";for(int z:zs)cout<<z<<",";cout<<"\n";}
int main(){for(int n=0;n<64;n++){C[n][0]=C[n][n]=1;for(int j=1;j<n;j++)C[n][j]=C[n-1][j-1]+C[n-1][j];}Tot tot;mt19937_64 rng(261389);
 // Exhaust all nonempty port matrices, all boundary graphs, connected branch order 1/2.
 for(int k=1;k<=3;k++)for(int h=1;h<=2;h++){
  vector<pair<int,int>> be;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)be.push_back({u,v});
  for(U pm=1;pm<(U(1)<<(k*h));pm++)for(U bm=0;bm<(U(1)<<be.size());bm++){
   Type t{k,h,0,pm,{},h==2?vector<pair<int,int>>{{0,1}}:vector<pair<int,int>>{}};
   for(int i=0;i<int(be.size());i++)if(bm>>i&1)t.fixed.push_back(be[i]);check(t,tot,true);
  }
 }
 // Seeded additional arbitrary fixed exterior, connected branch up to order 3.
 for(int rep=0;rep<180;rep++){
  int k=1+rng()%4,h=1+rng()%3,e=rng()%3;Type t{k,h,e,1+rng()%((U(1)<<(k*h))-1),{}, {}};
  for(int u=0;u<k+e;u++)for(int v=u+1;v<k+e;v++)if(rng()&1)t.fixed.push_back({u,v});
  for(int u=1;u<h;u++)t.inside.push_back({u-1,u});if(h==3&&(rng()&1))t.inside.push_back({0,2});
  // Avoid enormous orbit counts for h=3 at high cutoffs; Z tests still exact.
  check(t,tot,h<=2||k<=2);
 }
 cout<<"PASS types="<<tot.cases<<" affine_Z_checks="<<tot.zc<<" fort_increment_checks="<<tot.fc<<" labeled_orbit_representatives="<<tot.orbits<<"\n";
 for(int k=1;k<=4;k++){cout<<"latest observed stabilization="<<tot.latest[k];printType(tot.witness[k],tot.profile[k]);}
}
