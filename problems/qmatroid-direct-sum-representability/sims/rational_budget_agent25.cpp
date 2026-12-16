#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <set>
#include <vector>
using namespace std;
using V=uint32_t;
using Basis=vector<V>;
struct Calc {
 int p,d,e,L,N; vector<int> powp; vector<vector<int>> ad,mu; vector<int> inv,ip; vector<vector<V>> ls,fs; vector<array<int,6>> digits;
 int fa(int x,int y){return p==4?x^y:(x+y)%p;}
 int fm(int x,int y){if(p!=4)return x*y%p;int v=0;for(;y;y>>=1){if(y&1)v^=x;x<<=1;if(x&4)x^=7;}return v;}
 int fn(int x){return p==4?x:(p-x)%p;}
 int conj(int x){return fa(x%p,fm(e,x/p))+p*fn(x/p);}
 Calc(int p_,int d_):p(p_),d(d_),e(p==4?1:0),L(p*p),N(L*L*L){
  powp={1};for(int i=1;i<=6;i++)powp.push_back(powp.back()*p);
  ad.assign(L,vector<int>(L));mu=ad;inv.resize(L);ip.resize(p);
  for(int x=0;x<L;x++)for(int y=0;y<L;y++){
   ad[x][y]=fa(x%p,y%p)+p*fa(x/p,y/p);
   mu[x][y]=fa(fm(x%p,y%p),fm(d,fm(x/p,y/p)))+p*fa(fa(fm(x%p,y/p),fm(x/p,y%p)),fm(e,fm(x/p,y/p)));
   if(mu[x][y]==1)inv[x]=y;
  }
  for(int x=1;x<p;x++)ip[x]=inv[x];
  ls.assign(L,vector<V>(N));digits.resize(N);
  for(V x=0;x<(V)N;x++){
   V y=x;for(int i=0;i<6;i++){digits[x][i]=y%p;y/=p;}
   for(int a=0;a<L;a++){int u=x%L,v=(x/L)%L,w=x/(L*L);ls[a][x]=mu[a][u]+L*mu[a][v]+L*L*mu[a][w];}
  }
  fs.assign(ls.begin(),ls.begin()+p);
 }
 V add(V x,V y){return ad[x%L][y%L]+L*ad[(x/L)%L][(y/L)%L]+L*L*ad[x/(L*L)][y/(L*L)];}
 int first(V x){for(int i=0;i<6;i++)if(digits[x][i])return i;return 6;}
 V reduce(V x,const Basis& B){for(V b:B){int j=first(b),v=digits[x][j];if(v)x=add(x,fs[fn(v)][b]);}return x;}
 bool insert(Basis& B,V x){x=reduce(x,B);if(!x)return false;int j=first(x);x=fs[ip[digits[x][j]]][x];for(V &b:B){int v=digits[b][j];if(v)b=add(b,fs[fn(v)][x]);}B.push_back(x);sort(B.begin(),B.end(),[&](V a,V b){return first(a)<first(b);});return true;}
 Basis span(initializer_list<V> X){Basis B;for(V x:X)insert(B,x);return B;}
 Basis scale(const Basis&B,int c){Basis C;for(V x:B)insert(C,ls[c][x]);return C;}
 Basis canon(const Basis&B){Basis C=B;for(int t=0;t<p;t++)C=min(C,scale(B,1+p*t));C=min(C,scale(B,p));return C;}
 V prod(V a,V b){int x=a%L,y=a/L,u=b%L,v=b/L;return mu[x][u]+L*ad[mu[x][v]][mu[y][u]]+L*L*mu[y][v];}
 V ell(int z,int b){int bz=mu[b][conj(z)];int c=ad[mu[p][z]][mu[conj(p)][bz]];return c+L*ad[z][bz];}
 bool deg2(V a,V b){int a2=a/(L*L),b2=b/(L*L);if(!a2&&!b2)return false;for(int t=1;t<L;t++)if(ls[t][a]==b)return false;
  auto eval=[&](V x,int t){return ad[ad[x%L][mu[(x/L)%L][t]]][mu[x/(L*L)][mu[t][t]]];};
  for(int t=0;t<L;t++)if(!eval(a,t)&&!eval(b,t))return false;return true;
 }
 vector<V> projective(int k,int field){vector<V> R;int base=1;for(int j=0;j<k;j++){int count=1;for(int i=j+1;i<k;i++)count*=field;for(int t=0;t<count;t++)R.push_back(base+base*field*t);base*=field;}return R;}
 vector<V> points(const Basis&B){vector<V> res;int k=B.size();for(int i=0;i<k;i++){int count=1;for(int j=i+1;j<k;j++)count*=p;for(int c=0;c<count;c++){int n=c;V x=B[i];for(int j=i+1;j<k;j++){x=add(x,fs[n%p][B[j]]);n/=p;}res.push_back(x);}}return res;}
 void run(int b){
  V l0=ell(1,b),l1=ell(p,b);cout<<"p "<<p<<" d "<<d<<" b "<<b<<" gamma denominator "<<l0<<" numerator "<<l1<<endl;
  for(int t=0;t<p;t++){auto ev=[&](V l){return ad[l%L][mu[l/L][t]];};assert(ev(l0)&&ev(l1));for(int c=0;c<p;c++)assert(mu[c][ev(l0)]!=ev(l1));}assert(l0/L&&l1/L);for(int c=0;c<p;c++)assert(mu[c][l0/L]!=l1/L);
  vector<pair<V,V>> gp;for(V a:projective(4,p))gp.push_back({prod(a,l0),prod(a,l1)});
  set<Basis> Ws;size_t checked=0,r3=0,r4=0;
  for(V B:projective(3,L))for(V A:projective(2,L)){
   Basis W=span({B,ls[p][B],A,A*L});
   if(W.size()==4){checked++;for(auto [u,v]:gp)if(!reduce(u,W)&&!reduce(v,W)){Ws.insert(canon(W));r4++;break;}}
   else if(W.size()==3){r3++;for(auto [u,v]:gp){Basis Z=W;insert(Z,u);insert(Z,v);if(Z.size()==4)Ws.insert(canon(Z));}}
   else assert(false);
  }
  cout<<"rank4 checked "<<checked<<" containing gamma "<<r4<<" rank3 "<<r3<<" canonical Ws "<<Ws.size()<<endl;
  // Every F-plane once, with cached L-scalar orbit labels. Encode RREF by x*N+y.
  unordered_map<uint64_t,uint64_t> ids; set<uint64_t> all,covered;
  auto key=[&](const Basis&B)->uint64_t{return uint64_t(B[0])*N+B[1];};
  auto label=[&](const Basis&B)->uint64_t{auto it=ids.find(key(B));return it==ids.end()?0:it->second;};
  auto planes=[&](int dim,auto fn){for(int i=0;i<dim;i++)for(int j=i+1;j<dim;j++){
   vector<pair<int,int>> cells;for(int k=i+1;k<dim;k++)if(k!=j)cells.push_back({0,k});for(int k=j+1;k<dim;k++)cells.push_back({1,k});int n=1;for(auto c:cells)n*=p;
   for(int z=0;z<n;z++){int a=z;V x=powp[i],y=powp[j];for(auto [r,c]:cells){(r?y:x)+=(a%p)*powp[c];a/=p;}fn(x,y);}
  }};
  planes(6,[&](V x,V y){Basis B{x,y};if(ids.count(key(B)))return;if(!deg2(x,y))return;Basis C=canon(B);uint64_t c=key(C);all.insert(c);for(int t=0;t<p;t++)ids[key(scale(B,1+p*t))]=c;ids[key(scale(B,p))]=c;});
  cout<<"all candidate orbits "<<all.size()<<" raw planes "<<ids.size()<<endl;
  for(const Basis& W:Ws){auto lift=[&](V v){V x=0;for(int i=0;i<4;i++){x=add(x,fs[v%p][W[i]]);v/=p;}return x;};planes(4,[&](V x,V y){Basis B=span({lift(x),lift(y)});uint64_t c=label(B);if(c)covered.insert(c);});}
  cout<<"covered "<<covered.size()<<endl;
  size_t cnt=all.size(),miss=0;for(uint64_t c:all)if(!covered.count(c)){miss++;if(miss<=20)cout<<"uncovered "<<c/N<<" "<<c%N<<endl;}
  cout<<"all "<<cnt<<" missing "<<miss<<endl;
 }
};
int main(int argc,char**argv){int p=argc>1?atoi(argv[1]):3,d=argc>2?atoi(argv[2]):2;Calc C(p,d);for(int x=1;x<C.L;x++)assert(C.mu[x][C.inv[x]]==1);if(argc>3)C.run(atoi(argv[3]));else for(int norm=2;norm<p;norm++){int b=1;while(b<C.L&&C.mu[b][C.conj(b)]!=norm)b++;assert(b<C.L);C.run(b);}}
