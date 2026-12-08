#include <bits/stdc++.h>
using namespace std; using U=uint32_t;using B=uint64_t;
int M[256][256],I[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
vector<int> span(const vector<int>&b){vector<int> v(1<<b.size());for(int i=1;i<(int)v.size();i++)v[i]=v[i&(i-1)]^b[__builtin_ctz(i)];return v;}
vector<int> canon(const vector<int>&xs){int E[8]={};for(int x:xs){while(x){int i=31-__builtin_clz((unsigned)x);if(E[i])x^=E[i];else{E[i]=x;break;}}}for(int i=0;i<8;i++)if(E[i])for(int j=i+1;j<8;j++)if(E[j]>>i&1)E[j]^=E[i];vector<int> a;for(int x:E)if(x)a.push_back(x);return a;}
int key(const vector<int>&xs){auto a=canon(xs);assert(a.size()==3);return a[0]|a[1]<<8|a[2]<<16;}
vector<int> basis(const vector<int>&xs){vector<int>b,s{0};for(int x:xs){if(find(s.begin(),s.end(),x)!=s.end())continue;b.push_back(x);int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^x);}return b;}
void rref(int d,int pos,int used,vector<int>&b,set<vector<int>>& all){if(pos==d){all.insert(canon(b));return;}int st=used?32-__builtin_clz((unsigned)used):0;for(int p=st;p<=8-(d-pos);p++){
int avail=((1<<p)-1)^used;for(int v=avail;;v=(v-1)&avail){b.push_back((1<<p)|v);rref(d,pos+1,used|(1<<p),b,all);b.pop_back();if(v==0)break;}}}
vector<vector<int>> orbit_reps(int d,bool frob){set<vector<int>> all;vector<int>b;rref(d,0,0,b,all);int n=all.size();assert(n==(d==3?97155:200787));vector<vector<int>> reps;while(!all.empty()){auto t=*all.begin();auto tspan=span(t);sort(tspan.begin(),tspan.end());int scale=I[tspan[1]];for(auto& x:tspan)x=M[x][scale];sort(tspan.begin(),tspan.end());reps.push_back(basis(tspan));auto z=t;for(int j=0;j<(frob?8:1);j++){for(int k=1;k<256;k++){vector<int>a;for(int x:z)a.push_back(M[k][x]);all.erase(canon(a));}for(auto& x:z)x=M[x][x];}}
return reps;}
struct Group{vector<int> Q;vector<pair<int,int>> extensions;}; // P orbit, bottom new basis coordinate
vector<Group> groups(vector<vector<int>> Ps){
 auto Qs=orbit_reps(3,false);assert(Qs.size()==381);unordered_map<int,pair<int,int>> map3; // key, (orbit, scale actual to rep)
 for(int qi=0;qi<(int)Qs.size();qi++)for(int s=1;s<256;s++){auto a=Qs[qi];for(int&x:a)x=M[x][s];assert(map3.emplace(key(a),make_pair(qi,I[s])).second);}
 assert(map3.size()==97155); for(const auto& q:Qs) assert(q.size()==3 && q[0]==1);
 vector<map<int,int>> cover(Qs.size());
 for(int pi=0;pi<(int)Ps.size();pi++){
  auto p=span(Ps[pi]);for(int f=1;f<16;f++){
   vector<int> q;for(int i=0;i<16;i++)if(!(__builtin_popcount(f&i)&1))q.push_back(p[i]);
   auto [qi,s]=map3.at(key(q));int r=256;for(int i=0;i<16;i++)if(__builtin_popcount(f&i)&1)r=min(r,M[p[i]][s]);
   auto checkq=q;for(int &x:checkq)x=M[x][s];assert(key(checkq)==key(Qs[qi]));assert(find(checkq.begin(),checkq.end(),r)==checkq.end());assert(r<256);
   auto it=cover[qi].find(pi);if(it==cover[qi].end()||r<it->second)cover[qi][pi]=r;
  }
 }
 vector<bool> seen(Ps.size());int remain=Ps.size();vector<Group> G;
 while(remain){int best=-1,n=0;for(int qi=0;qi<(int)Qs.size();qi++){int ct=0;for(auto [pi,r]:cover[qi])ct+=!seen[pi];if(ct>n)best=qi,n=ct;}
  assert(best>=0&&n>0);Group g;g.Q=Qs[best];for(auto [pi,r]:cover[best])if(!seen[pi]){seen[pi]=true;--remain;g.extensions.push_back({pi,r});}G.push_back(g);
 }
 vector<int> counts(Ps.size());for(const auto& g:G)for(auto [pi,r]:g.extensions){counts[pi]++;auto qb=g.Q;qb.push_back(r);auto b=canon(qb);bool ok=false;for(int s=1;s<256&&!ok;s++){auto p=Ps[pi];for(int& x:p)x=M[x][s];ok=canon(p)==b;}assert(ok);}
 for(int c:counts)assert(c==1);return G;
}
void init(){for(int a=0;a<256;a++)for(int b=0;b<256;b++)M[a][b]=mul(a,b);for(int a=1;a<256;a++){for(int b=1;b<256;b++)if(M[a][b]==1)I[a]=b;assert(I[a]);}}
using u8=uint8_t;using u16=uint16_t;
inline int det(int x,int y){return M[x&255][y>>8]^M[x>>8][y&255];}
inline int scale(int x,int s){return M[x&255][s]|(M[x>>8][s]<<8);}
struct Dir {
 vector<int>E;u8 idx[256],rep[64],sm[256][64];B block[256][64];
 void init(const vector<int>&e){E=e;int n=0;map<int,int> ri;for(int a=0;a<256;a++){int mn=256;for(int q:E)mn=min(mn,a^q);if(mn==a){ri[a]=n;rep[n++]=a;}idx[a]=ri.at(mn);}assert(n==64);
  for(int a=0;a<256;a++)for(int b=0;b<256;b++)assert(idx[a^b]==(idx[a]^idx[b]));
  for(int k=0;k<256;k++)for(int j=0;j<64;j++){sm[k][j]=idx[M[k][rep[j]]];B m=0;for(int q:E)m|=1ull<<(j^idx[M[k][q]]);block[k][j]=m;}
 }
};
struct Top {
 vector<int>S;Dir D[7];array<array<u8,7>,65536> qdet;u16 canonS[65536];
 array<u16,2> pairh[7][7][4096];int A,C;
 Top(vector<int>T):A(T[1]),C(T[2]){
  S=span({1,256,A|(C<<8)});for(int x=0;x<7;x++){vector<int>e;for(int y:S)e.push_back(det(S[x+1],y));sort(e.begin(),e.end());e.erase(unique(e.begin(),e.end()),e.end());assert(e.size()==4);D[x].init(e);}
  for(int h=0;h<65536;h++){int k=65536;for(int a:S)k=min(k,h^a);canonS[h]=k;for(int x=0;x<7;x++)qdet[h][x]=D[x].idx[det(S[x+1],h)];}
  for(int x=0;x<7;x++)for(int y=x+1;y<7;y++){
   int ct[4096]={};for(int h=0;h<65536;h++)if(canonS[h]==h){int k=qdet[h][x]*64+qdet[h][y];assert(ct[k]<2);pairh[x][y][k][ct[k]++]=h;}
   for(int k:ct)assert(k==2);
  }
 }
};
struct Constraint{u8 a,s,k;};
struct Bottom {
 vector<int>P;vector<Constraint> cs[4];vector<array<int,3>> triples[4];int normS[16][8];
 Bottom(const vector<int>&basis,const vector<int>&S):P(span(basis)){
  int dep=basis.size()-1;for(int d=1;d<=dep;d++){int bit=1<<d;for(int s=1;s<bit;s++)for(int a=0;a<bit;a++)if(a<(a^s))cs[d].push_back({(u8)a,(u8)s,(u8)M[P[bit+a]][I[P[s]]]});}
  assert(cs[1].size()==1&&cs[2].size()==6&&(dep==2||cs[3].size()==28));
  for(int p=1;p<(int)P.size();p++)for(int a=0;a<8;a++)normS[p][a]=scale(S[a],I[P[p]]);
  for(int a=1;a<(int)P.size();a++)for(int b=a+1;b<(int)P.size();b++)if(b<(a^b))for(int c=b+1;c<(int)P.size();c++)if(c<(a^c)&&c<(b^c)&&c<(a^b^c)){int d=31-__builtin_clz((unsigned)c);triples[d].push_back({a,b,c});}
  assert(triples[2].size()==1&&(dep==2||triples[3].size()==14));
 }
 bool check3(int d,const int*h) const{
  for(auto [r,s,t]:triples[d]){int ur=scale(h[r],I[P[r]]),us=scale(h[s],I[P[s]]),ut=scale(h[t],I[P[t]]);for(int aa:normS[r])for(int bb:normS[s]){int ar=ur^aa,bs=us^bb,dd=ar^bs;if(!dd)return false;int z=det(dd,ar^ut);int a=det(dd,normS[t][1]),b=det(dd,normS[t][2]),c=det(dd,normS[t][4]);if(z==0||z==a||z==b||z==(a^b)||z==c||z==(a^c)||z==(b^c)||z==(a^b^c))return false;}}
  return true;
 }
};
inline B allowed(const Dir&D,const vector<Constraint>&cs,const u8*f){B v=0;for(auto [a,s,k]:cs){v|=D.block[k][f[a]^D.sm[k][f[s]]];if(v==~0ull)return 0;}return ~v;}
// Lazily cache depth-three quotient tests by the two earlier quotient basis values.
struct Extension {
 Bottom bot;int pi;array<array<B,4096>,7> memo;array<array<u8,4096>,7> known{};uint64_t tests=0,loc=0,good=0,cand=0,empty=0;int h[16];
 Extension(vector<int>q,int r,int pi,const vector<int>&S):bot([&]{q.push_back(r);return q;}(),S),pi(pi){}
 B get(const Top&T,int x,int a,int b){int k=a*64+b;if(known[x][k])return memo[x][k];known[x][k]=1;u8 f[8]={0,0,(u8)a,(u8)a,(u8)b,(u8)b,(u8)(a^b),(u8)(a^b)};return memo[x][k]=allowed(T.D[x],bot.cs[3],f);}
 bool run(const Top&T,int h1,int h2){++tests;B a[7];int best=-1,next=-1,n1=65,n2=65;
  for(int x=0;x<7;x++){a[x]=get(T,x,T.qdet[h1][x],T.qdet[h2][x]);if(!a[x]){++empty;return false;}int n=__builtin_popcountll(a[x]);if(n<n1){next=best;n2=n1;best=x;n1=n;}else if(n<n2){next=x;n2=n;}}
  if(best>next)swap(best,next);
  h[0]=h[1]=0;h[2]=h[3]=h1;h[4]=h[5]=h2;h[6]=h[7]=h1^h2;
  for(B av=a[best];av;av&=av-1){int u=__builtin_ctzll(av);for(B bv=a[next];bv;bv&=bv-1){int v=__builtin_ctzll(bv);for(int hh:T.pairh[best][next][u*64+v]){++cand;bool ok=true;for(int x=0;x<7;x++)if(!(a[x]>>T.qdet[hh][x]&1)){ok=false;break;}if(!ok)continue;++loc;for(int j=0;j<8;j++)h[8+j]=hh^h[j];if(!bot.check3(3,h))continue;++good;cout<<"WITNESS T="<<T.A<<","<<T.C<<" P="<<bot.P[2]<<","<<bot.P[4]<<","<<bot.P[8]<<" lifts="<<h1<<","<<h2<<","<<hh<<endl;return true;}}}
  return false;
 }
};
struct GroupEngine {
 const Top&T;Bottom bot;vector<unique_ptr<Extension>> ex;uint64_t h1n=0,h2c=0,h2loc=0,h2good=0;
 GroupEngine(const Top&T,const Group&g):T(T),bot(g.Q,T.S){for(auto [pi,r]:g.extensions)ex.push_back(make_unique<Extension>(g.Q,r,pi,T.S));}
 bool run(){int h[8]={};B a1[7];u8 zero[2]={};for(int x=0;x<7;x++)a1[x]=allowed(T.D[x],bot.cs[1],zero);
  // Gauge S+p1*S: enumerate canonical binary coset representatives directly.
  vector<int> shifts;for(int a:T.S)for(int b:T.S)shifts.push_back(a^scale(b,bot.P[2]));sort(shifts.begin(),shifts.end());shifts.erase(unique(shifts.begin(),shifts.end()),shifts.end());
  for(int h1=0;h1<65536;h1++){
   bool ok=true;for(int a:shifts)if((h1^a)<h1){ok=false;break;}if(!ok)continue;
   for(int x=0;x<7;x++)if(!(a1[x]>>T.qdet[h1][x]&1)){ok=false;break;}if(!ok)continue;++h1n;
   B a[7];int best=-1,next=-1,n1=65,n2=65;for(int x=0;x<7;x++){u8 f[4]={0,0,T.qdet[h1][x],T.qdet[h1][x]};a[x]=allowed(T.D[x],bot.cs[2],f);if(!a[x]){ok=false;break;}int n=__builtin_popcountll(a[x]);if(n<n1){next=best;n2=n1;best=x;n1=n;}else if(n<n2){next=x;n2=n;}}if(!ok)continue;if(best>next)swap(best,next);
   h[2]=h[3]=h1;
   for(B av=a[best];av;av&=av-1){int u=__builtin_ctzll(av);for(B bv=a[next];bv;bv&=bv-1){int v=__builtin_ctzll(bv);for(int h2:T.pairh[best][next][u*64+v]){++h2c;bool ok=true;for(int x=0;x<7;x++)if(!(a[x]>>T.qdet[h2][x]&1)){ok=false;break;}if(!ok)continue;++h2loc;for(int j=0;j<4;j++)h[4+j]=h2^h[j];if(!bot.check3(2,h))continue;++h2good;for(auto&e:ex)if(e->run(T,h1,h2))return true;}}}
  }
  return false;
 }
};
int main(int argc,char**argv){init();auto Ts=orbit_reps(3,true),Ps=orbit_reps(4,false);auto G=groups(Ps);assert(Ts.size()==53&&Ps.size()==791&&G.size()==58);cout<<"T "<<Ts.size()<<" P "<<Ps.size()<<" prefix groups "<<G.size()<<endl;int t0=argc>1?atoi(argv[1]):0,t1=argc>2?atoi(argv[2]):t0+1,g0=argc>3?atoi(argv[3]):0,g1=argc>4?atoi(argv[4]):G.size();assert(0<=t0&&t0<t1&&t1<=53&&0<=g0&&g0<g1&&g1<=58);auto start=chrono::steady_clock::now();for(int t=t0;t<t1;t++){auto T=make_unique<Top>(Ts[t]);for(int gi=g0;gi<g1;gi++){GroupEngine E(*T,G[gi]);bool yes=E.run();uint64_t tst=0,empty=0,cand=0,loc=0,good=0;for(auto&e:E.ex){tst+=e->tests;empty+=e->empty;cand+=e->cand;loc+=e->loc;good+=e->good;}cout<<"T "<<t<<" group "<<gi<<" extensions "<<E.ex.size()<<" h1 "<<E.h1n<<" h2 "<<E.h2c<<","<<E.h2loc<<","<<E.h2good<<" ext "<<tst<<","<<empty<<","<<cand<<","<<loc<<","<<good<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(yes)return 0;}}cout<<"DONE\n";}
