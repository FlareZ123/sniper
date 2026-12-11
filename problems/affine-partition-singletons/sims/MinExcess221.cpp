// Exact finite certificate for the minimal repeated-direction case at 221 holes.
// Build: g++ -O3 -std=c++17 MinExcess221.cpp -o check
// Run ./check 8 [lambda [index]]; default runs all nine branches. Assertions required.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t;using V=vector<int>;using Mask=uint32_t;using Doms=vector<V>;
int m(int x){x%=17;return x<0?x+17:x;}
int pw(int x,int n){int a=1;while(n-->0)a=m(a*x);return a;}
int inv(int x){assert(m(x));return pw(m(x),15);}
int P[17][16],C[16][16];
using Mom=array<V,16>;
Key enc(const V& v){Key a=0;for(auto it=v.rbegin();it!=v.rend();it++)a=17*a+*it;return a;}
V dec(Key a,int n){V v(n);for(int &x:v){x=a%17;a/=17;}assert(!a);return v;}
V mul(const V& a,const V& b){V c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=m(c[i+j]+a[i]*b[j]);return c;}
Mom moments(const V& f,int l){
 V d={1};for(int a:{0,16,m(-inv(l))})d=mul(d,{m(-a),1});Mom G;
 for(int e=4;e<=8;e++){
  V w(e+1);for(int j=0;j<=e;j++){int s=0;for(int x=0;x<17;x++)s+=P[x][j]*P[f[x]][e-j];w[j]=m(s*C[e][j]*(j%2?-1:1));}
  assert(w[e]==0);w.pop_back();V g(e-3);for(int j=e-4;j>=0;j--){g[j]=w[j+3];for(int k=0;k<=3;k++)w[j+k]=m(w[j+k]-g[j]*d[k]);}for(int x:w)assert(x==0);G[e]=g;
 }return G;
}
Mom translate(const Mom& G,int a,int b){Mom out=G;V s={b,m(-a)};for(int e=5;e<=8;e++){V p={1};for(int j=e-1;j>=4;j--){p=mul(p,s);for(int i=0;i<(int)G[j].size();i++)for(int k=0;k<(int)p.size();k++)out[e][i+k]=m(out[e][i+k]+C[e][j]*G[j][i]*p[k]);}}return out;}
struct Profile{array<Key,16> g{};int idx;bool canonical;};vector<Profile> ps;
void push(const Mom &G,int idx,bool canon){Profile p;p.idx=idx;p.canonical=canon;for(int e=4;e<=8;e++)p.g[e]=enc(G[e]);ps.push_back(p);}
V canonical(V f){V best=f;for(int a=1;a<17;a++){V y(17);for(int x=0;x<17;x++)y[x]=m(f[m(x+a)]-f[a]);best=min(best,y);}return best;}
constexpr Mask ALL=(1u<<17)-1;
Mask rot(Mask u,int a){return ((u<<a)|(u>>(17-a)))&ALL;}
int ffrank(vector<V> a){if(a.empty())return 0;int r=0;for(int j=0;j<(int)a[0].size();j++){int i=r;while(i<(int)a.size()&&!a[i][j])i++;if(i==(int)a.size())continue;swap(a[r],a[i]);int u=inv(a[r][j]);for(int &x:a[r])x=m(x*u);for(i=r+1;i<(int)a.size();i++){u=a[i][j];for(int k=0;k<(int)a[i].size();k++)a[i][k]=m(a[i][k]-u*a[r][k]);}r++;}return r;}
void prepare(int l){ps.clear();array<int,9> count{};set<V> rays;V f(17);vector<Mask> pull(1u<<17);uint64_t total=0;
 for(Mask u=1;u<=ALL;u++)pull[u]=pull[u&(u-1)]|(1u<<m(inv(l)*__builtin_ctz(u)));
 function<void(Mask,Mask,Mask,Mask)> rec=[&](Mask xs,Mask ys,Mask zs,Mask ws){
  if(!xs){assert(!(ys|zs|ws));++total;bool line=true;for(int x=0;x<17;x++)line&=f[x]==m(x*f[1]);if(line||canonical(f)!=f)return;
   Mom G=moments(f,l);int idx=4;while(idx<=8&&enc(G[idx])==0)idx++;assert(idx==4||idx==5||idx==6||idx==8);++count[idx];
   if(idx==4){int s=inv(m(5*G[4][0]));Mom z=translate(G,m(s*G[5][1]),m(-s*G[5][0]));assert(enc(z[5])==0);push(z,idx,true);}
   else if(idx==8){V v=G[8];int u=inv(*find_if(v.begin(),v.end(),[](int a){return a!=0;}));for(int &x:v)x=m(x*u);rays.insert(v);push(G,idx,true);}
   else for(int a=0;a<17;a++)for(int b=0;b<17;b++)push(translate(G,a,b),idx,a==0&&b==0);
   return;
  }
  int x=-1,best=18;Mask mb=0;for(Mask t=xs;t;t&=t-1){int a=__builtin_ctz(t);Mask c=ys&rot(zs,m(-a))&pull[rot(ws,m(-a))];int b=__builtin_popcount(c);if(b<best){best=b;x=a;mb=c;if(b<=1)break;}}
  if(!best)return;xs^=1u<<x;for(Mask t=mb;t;t&=t-1){int y=__builtin_ctz(t);f[x]=y;rec(xs,ys^(1u<<y),zs^(1u<<m(x+y)),ws^(1u<<m(x+l*y)));}
 };rec(ALL^1u,ALL^1u,ALL^1u,ALL^1u);
 assert(total==uint64_t(l==2?8276:l==3?21366:8650));assert(total==14+17u*(count[4]+count[5]+count[6]+count[8]));
 vector<V> rv(rays.begin(),rays.end());int cap[6]={0,1,3,4,6,8};for(Mask u=1;u<(1u<<rv.size());u++){vector<V> a;for(int i=0;i<(int)rv.size();i++)if(u&(1u<<i))a.push_back(rv[i]);int r=ffrank(a);assert(1<=r&&r<=5&&int(a.size())<=cap[r]);}
 cout<<"lambda="<<l<<" total="<<total<<" rays="<<rv.size()<<" orbits";for(int i=4;i<=8;i++)cout<<" "<<i<<":"<<count[i];cout<<" profiles="<<ps.size()<<endl;
}

struct Search{
 V T,R;int l;uint64_t tuples[16]={},surv[16]={};int branch;int maxe;uint64_t leaves=0;
 Search(int l_,Mask z,int br,int mx):l(l_),branch(br),maxe(mx){for(int t=0;t<17;t++)if(!(z&(1u<<t))){T.push_back(t);int r=1;for(int a=0;a<17;a++)if(z&(1u<<a))r=m(r*(t-a));R.push_back(r);}}
 // Return every vector-valued interpolation and the restricted slice domains.
 void enumerate(const Doms& dom,int e,const function<void(const Doms&,const vector<Key>&)>& visit){
  int n=T.size(),d=e-4,sz=e-3;assert(n==13&&d+1<=n);
  vector<unordered_map<Key,V>> maps(n);V order(n);for(int t=0;t<n;t++){order[t]=t;for(int j:dom[t])maps[t][ps[j].g[e]].push_back(j);if(maps[t].empty())return;}
  sort(order.begin(),order.end(),[&](int a,int b){return maps[a].size()<maps[b].size();});V anchors(order.begin(),order.begin()+d+1),others(order.begin()+d+1,order.end());
  vector<vector<pair<Key,V>>> vals;for(int t:anchors){vector<pair<Key,V>> v;for(auto &a:maps[t])v.emplace_back(a.first,dec(a.first,sz));vals.push_back(move(v));}
  vector<V> coeff(n,V(d+1));for(int t:others)for(int i=0;i<=d;i++){int a=anchors[i],w=m(R[t]*inv(R[a]));for(int b:anchors)if(b!=a)w=m(w*(T[t]-T[b])*inv(m(T[a]-T[b])));coeff[t][i]=w;}
  vector<Key> ks(n);vector<const V*> av(d+1);V v(sz);
  function<void(int)> rec=[&](int i){if(i<=d){for(auto &a:vals[i]){ks[anchors[i]]=a.first;av[i]=&a.second;rec(i+1);}return;}++tuples[e];
   for(int t:others){for(int j=0;j<sz;j++){int s=0;for(int i=0;i<=d;i++)s+=coeff[t][i]*(*av[i])[j];v[j]=m(s);}ks[t]=enc(v);if(!maps[t].count(ks[t]))return;}
   ++surv[e];Doms nd(n);for(int t=0;t<n;t++)nd[t]=maps[t].at(ks[t]);visit(nd,ks);
  };rec(0);
 }
 void advance(const Doms& dom,int e){if(e>maxe){++leaves;return;}enumerate(dom,e,[&](const Doms& nd,const vector<Key>&){advance(nd,e+1);});}
 void run4(){Doms dom(13);for(int c:{1,3,9,10}){for(int t=0;t<13;t++){dom[t].clear();int a=m(c*R[t]);for(int i=0;i<(int)ps.size();i++)if(ps[i].idx==4&&ps[i].g[4]==(Key)a)dom[t].push_back(i);}advance(dom,6);}}
 void runhigh(){int e=branch;Doms d(13);V allowed;for(int i=0;i<(int)ps.size();i++)if(ps[i].idx>=e)allowed.push_back(i);for(auto &x:d)x=allowed;
  // Deduplicate leading values for the preliminary enumeration, but recover full domains below.
  V reps;set<Key> seen;for(int i:allowed)if(seen.insert(ps[i].g[e]).second)reps.push_back(i);Doms lead(13,reps);
  enumerate(lead,e,[&](const Doms&,const vector<Key>& ks){if(all_of(ks.begin(),ks.end(),[](Key k){return k==0;}))return;Doms dom(13);int normalized=0;
   for(int t=0;t<13;t++){bool canon=ks[t]&&normalized<2;if(canon)++normalized;for(int i:allowed)if(ps[i].g[e]==ks[t]&&(!canon||ps[i].canonical))dom[t].push_back(i);assert(!dom[t].empty());}assert(normalized==2);advance(dom,e+1);
  });
 }
};
vector<Mask> zeros(){set<Mask> reps;for(Mask z=0;z<(1u<<17);z++)if(__builtin_popcount(z)==4){Mask best=z;for(int a=1;a<17;a++)for(int b=0;b<17;b++){Mask v=0;for(int t=0;t<17;t++)if(z&(1u<<t))v|=1u<<m(a*t+b);best=min(best,v);}reps.insert(best);}return {reps.begin(),reps.end()};}
int main(int argc,char**argv){for(int x=0;x<17;x++)for(int j=0;j<16;j++)P[x][j]=pw(x,j);for(int e=0;e<16;e++){C[e][0]=C[e][e]=1;for(int j=1;j<e;j++)C[e][j]=m(C[e-1][j-1]+C[e-1][j]);}int maxe=argc>1?atoi(argv[1]):8;assert(maxe==8);int only=argc>2?atoi(argv[2]):0;int br=argc>3?atoi(argv[3]):0;set<int> cross;for(int l:{2,3,4})for(int x:{l,inv(l),m(1-l),inv(m(1-l)),m(l*inv(m(l-1))),m((l-1)*inv(l))})cross.insert(x);assert(cross.size()==15&&!cross.count(0)&&!cross.count(1));auto zs=zeros();assert(zs.size()==11);for(int l:{2,3,4})if(!only||l==only){prepare(l);for(int e:{4,5,6})if(!br||e==br){uint64_t tup[16]={},sur[16]={},leaves=0;for(Mask z:zs){Search s(l,z,e,maxe);if(e==4)s.run4();else s.runhigh();leaves+=s.leaves;for(int j=4;j<=15;j++){tup[j]+=s.tuples[j];sur[j]+=s.surv[j];}cout<<" l="<<l<<" index="<<e<<" zero="<<z<<" leaves="<<s.leaves;for(int j=e;j<=maxe;j++)cout<<" d"<<j<<"="<<s.tuples[j]<<"/"<<s.surv[j];cout<<endl;}assert(leaves==0);cout<<"TOTAL l="<<l<<" index="<<e<<" leaves="<<leaves;for(int j=e;j<=maxe;j++)cout<<" d"<<j<<"="<<tup[j]<<"/"<<sur[j];cout<<endl;}}}
