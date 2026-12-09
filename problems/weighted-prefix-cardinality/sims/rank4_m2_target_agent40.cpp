#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <set>
#include <numeric>
#include <map>
#include <tuple>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int WMAX=512,RMAX=256,MAXN=256;
int len[WMAX], ac[WMAX], bc[WMAX], revw[WMAX], dif[WMAX][WMAX];
int enc(const string&s){int w=1;for(char c:s)w=2*w+(c=='b');return w;}
string dec(int w){string s;while(w>1){s+=((w&1)?'b':'a');w>>=1;}reverse(s.begin(),s.end());return s;}
struct Bits{
 array<U,4> v{};
 bool has(int i)const{return (v[i/64]>>(i%64))&1;}
 void set(int i){v[i/64]|=1ull<<(i%64);}
 void del(int i){v[i/64]&=~(1ull<<(i%64));}
 bool any()const{return v[0]||v[1]||v[2]||v[3];}
 int first()const{for(int j=0;j<4;j++)if(v[j])return 64*j+__builtin_ctzll(v[j]);return -1;}
 int pop(){int i=first();if(i>=0)del(i);return i;}
 Bits operator&(const Bits& o)const{Bits r;for(int j=0;j<4;j++)r.v[j]=v[j]&o.v[j];return r;}
 void minus(const Bits& o){for(int j=0;j<4;j++)v[j]&=~o.v[j];}
};
void init(){for(int w=1;w<WMAX;w++){string s=dec(w);len[w]=s.size();ac[w]=count(s.begin(),s.end(),'a');bc[w]=len[w]-ac[w];reverse(s.begin(),s.end());revw[w]=enc(s);}for(int u=1;u<WMAX;u++)for(int v=1;v<WMAX;v++){int x=u,y=v;if(len[x]>len[y])swap(x,y);int d=len[y]-len[x];if((y>>d)==x)dif[u][v]=(1<<d)|(y&((1<<d)-1));}}
struct State{vector<int>C;Bits reach;};U spcalls=0;
bool add(const State&from,int w,State&to){++spcalls;to=from;Bits fresh;auto see=[&](int r){if(!r)return true;if(r==1)return false;assert(r<RMAX);if(!to.reach.has(r)){to.reach.set(r);fresh.set(r);}return true;};for(int v:from.C)if(!see(dif[w][v]))return false;for(Bits old=from.reach;old.any();)if(!see(dif[w][old.pop()]))return false;to.C.push_back(w);while(fresh.any()){int r=fresh.pop();for(int v:to.C)if(!see(dif[r][v]))return false;}return true;}
using H=array<int,4>;
struct Target {H low,mid;int need;};
vector<Target> targets;
struct X {
 vector<int> B2,B3;vector<U> adj2;vector<Bits> cross,adj3;array<U,4> gm{};vector<int> core3;
 U n2=0,n3=0,prune=0,leaves=0,coreprune=0,spprune=0;
 int total(const Bits& P){int n=0;for(U u:P.v)n+=__builtin_popcountll(u);return n;}
 int core(int w){string s=dec(w);int a=s.find_first_of('a'),b=s.find_last_of('a');return enc(s.substr(a,b-a+1));}
 void count_core(const State& st,array<int,WMAX>& cnt){
  vector<int> c;for(int w:st.C)if(ac[w])c.push_back(w);
  auto go=[&](auto&&self,const string& s,int na)->void{int l=s.find_first_of('a'),r=s.find_last_of('a');string t=s.substr(l,r-l+1);int b=t.size()-na;if(b>3||na>4)return;int v=enc(t);assert(v<WMAX);++cnt[v];for(int w:c)if(na+ac[w]<=4){for(int k=0;k<=1;k++){string p=s+string(2*k,'b')+dec(w);self(self,p,na+ac[w]);}}};
  for(int w:c)go(go,dec(w),ac[w]);
 }
 int corebound(const State&st,Bits P){array<int,WMAX> cnt{},avail{};count_core(st,cnt);while(P.any())++avail[core3[P.pop()]];int b=0;for(int i=0;i<WMAX;i++)if(avail[i]){assert(cnt[i]<=2);b+=min(avail[i],2-cnt[i]);}return b;}
 int colorbound(Bits P){int n=0;while(P.any()){++n;Bits Q=P;while(Q.any()){int i=Q.pop();P.del(i);Q.minus(adj3[i]);}}return n;}
 bool search3(const State&st,Bits P,int need){++n3;if(need<=0){cerr<<"BAD";for(int w:st.C)cerr<<" "<<dec(w);cerr<<"\n";return false;}if(total(P)<need||colorbound(P)<need){++prune;return true;}if(corebound(st,P)<need){++coreprune;return true;}
  // Recompute individual compatibility against full chosen code.
  Bits Q=P;while(Q.any()){int i=Q.pop();State child;if(!add(st,B3[i],child)){P.del(i);++spprune;}}
  if(total(P)<need||colorbound(P)<need||corebound(st,P)<need){++prune;return true;}
  // Greedy coloring, retaining the bound for every prefix.
  vector<int> order, bound;Bits R=P;int nc=0;while(R.any()){++nc;Bits T=R;while(T.any()){int i=T.pop();R.del(i);T.minus(adj3[i]);order.push_back(i);bound.push_back(nc);}}
  for(int j=int(order.size())-1;j>=0;j--){if(bound[j]<need)return true;int i=order[j];State child;if(add(st,B3[i],child)){if(!search3(child,P&adj3[i],need-1))return false;}P.del(i);}return true;
 }
 bool search2(const State&st,U P2,Bits P3,H h,const vector<int>&T){++n2;vector<int> viable;int minneed=999;H ub=h;for(int g=0;g<4;g++)ub[g]+=__builtin_popcountll(P2&gm[g]);for(int i:T){auto&t=targets[i];bool ok=true;for(int g=0;g<4;g++)if(t.mid[g]<h[g]||t.mid[g]>ub[g])ok=false;if(ok){viable.push_back(i);minneed=min(minneed,t.need);}}
  if(viable.empty())return true;
  if(total(P3)<minneed||colorbound(P3)<minneed){++prune;return true;}if(corebound(st,P3)<minneed){++coreprune;return true;}
  for(int i:viable)if(h==targets[i].mid){++leaves;if(!search3(st,P3,targets[i].need))return false;}
  // Remove candidates from ranks no viable target needs beyond the current count.
  for(int g=0;g<4;g++){bool any=false;for(int i:viable)if(targets[i].mid[g]>h[g])any=true;if(!any)P2&=~gm[g];}
  if(!P2)return true;
  int i=__builtin_ctzll(P2);P2&=P2-1;State child;if(add(st,B2[i],child)){H hh=h;++hh[ac[B2[i]]-1];if(!search2(child,P2&adj2[i],P3&cross[i],hh,viable))return false;}
  return search2(st,P2,P3,h,viable);
 }
 bool run(const State&base,const vector<int>&T){for(int w=2;w<WMAX;w++)if(ac[w]>=1&&ac[w]<=4&&(bc[w]==2||bc[w]==3)){State child;if(add(base,w,child))(bc[w]==2?B2:B3).push_back(w);}assert(B2.size()<=64&&B3.size()<=MAXN);
  // Sort B2 by rank to obtain tight profile tests early.
  sort(B2.begin(),B2.end(),[](int a,int b){return ac[a]!=ac[b]?ac[a]<ac[b]:a<b;});adj2.assign(B2.size(),0);cross.assign(B2.size(),{});adj3.assign(B3.size(),{});vector<State>s2(B2.size()),s3(B3.size());Bits all3;U all2=0;
  for(int i=0;i<(int)B2.size();i++){assert(add(base,B2[i],s2[i]));gm[ac[B2[i]]-1]|=1ull<<i;all2|=1ull<<i;for(int j=0;j<i;j++){State c;if(add(s2[i],B2[j],c)){adj2[i]|=1ull<<j;adj2[j]|=1ull<<i;}}}
  for(int i=0;i<(int)B3.size();i++){assert(add(base,B3[i],s3[i]));all3.set(i);core3.push_back(core(B3[i]));for(int j=0;j<i;j++){State c;if(add(s3[i],B3[j],c)){adj3[i].set(j);adj3[j].set(i);}}for(int j=0;j<(int)B2.size();j++){State c;if(add(s2[j],B3[i],c))cross[j].set(i);}}
  return search2(base,all2,all3,H{},T);
 }
};
int main(int argc,char**argv){assert(argc>=2);ifstream in(argv[1]);Target t;while(in>>t.low[0]>>t.low[1]>>t.low[2]>>t.low[3]>>t.mid[0]>>t.mid[1]>>t.mid[2]>>t.mid[3]>>t.need)targets.push_back(t);assert(in.eof()&&targets.size()==139);init();int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):1000000;vector<int>P;for(int w=2;w<WMAX;w++)if(ac[w]>=1&&ac[w]<=4&&bc[w]==1)P.push_back(w);assert(P.size()==14);int bcount=0,checked=0;U n2=0,n3=0,prunes=0,corepr=0,leaves=0;auto begin=chrono::steady_clock::now();for(int mask=0;mask<(1<<14);mask++){
 H h{};for(int i=0;i<14;i++)if(mask>>i&1)++h[ac[P[i]]-1];vector<int>T;for(int i=0;i<(int)targets.size();i++)if(targets[i].low==h)T.push_back(i);if(T.empty())continue;State st;st.C={enc("bb")};bool ok=true;for(int i=0;i<14;i++)if(mask>>i&1){State c;if(!add(st,P[i],c)){ok=false;break;}st=move(c);}if(!ok)continue;vector<int>A=st.C,R=A;for(int&w:R)w=revw[w];sort(A.begin(),A.end());sort(R.begin(),R.end());if(A>R)continue;int idx=bcount++;if(idx<start||idx>=end)continue;
 X x;if(!x.run(st,T)){cout<<"FAIL base "<<idx<<"\n";return 1;}++checked;n2+=x.n2;n3+=x.n3;prunes+=x.prune;corepr+=x.coreprune;leaves+=x.leaves;cerr<<"base "<<idx<<" B2="<<x.B2.size()<<" B3="<<x.B3.size()<<" n2="<<x.n2<<" n3="<<x.n3<<" core="<<x.coreprune<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }cout<<"PASS bases="<<bcount<<" checked="<<checked<<" n2="<<n2<<" n3="<<n3<<" leaves="<<leaves<<" prunes="<<prunes<<" core="<<corepr<<" SP="<<spcalls<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
