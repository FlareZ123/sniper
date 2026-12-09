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
using I=__int128_t;
using H=array<int,4>;
struct Target {H low,mid;int need;};vector<Target> targets;
int S,j,m,shardK=0,shardStart=0,shardEnd=1;
int choose(int n,int k){if(k<0||k>n)return 0;int a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
int pow3(int k){int r=1;for(int i=0;i<k;i++)r*=3;return r;}
int g(int r,int k){if(k<0)return 0;if(!r)return pow3(k);int n=0;for(int v=0;v<=k;v++)n+=choose(v+r-1,r-1)*pow3(k-v);return n;}
int cost(int i,int j,int k){return i<j?g(j-i,k):(1<<(i-j))*g(0,k-i+j);}
int wc(int w){return cost(ac[w],j,S-bc[w]);}
I powi(I a,int b){assert(b>=0);I r=1;while(b--)r*=a;return r;}
constexpr int NP=9;
const int param[NP][4]={{2,3,11,32},{60,100,0,10000},{65,100,0,10000},{70,100,0,10000},{55,100,0,10000},{57,100,0,10000},{63,100,0,10000},{75,100,25,100},{50,100,50,100}};
// Load exact automaton pairs from the independently checked parameter generator.
array<array<int,4>,NP> params;
// Exact convex lower envelope of the score/mass options in each color class.
struct Seg{int ds;I dw;};
struct Hull{vector<Seg> seg;vector<int> order;array<vector<int>,256> ids;};
array<Hull,NP> hulls;
void init_hull(){if(S!=4)return;for(int p=0;p<NP;p++){auto v=params[p];auto &H=hulls[p];map<pair<int,I>,int> idx;for(int mask=1;mask<256;mask++){
 vector<pair<int,I>> pts{{0,0}};for(int i=0;i<8;i++)if(mask>>i&1){int a=i%4+1,b=i/4+3;pts.push_back({cost(a,j,S-b),powi(v[0],a)*powi(v[1],4-a)*powi(v[2],b)*powi(v[3],S-b)});}sort(pts.begin(),pts.end());pts.erase(unique(pts.begin(),pts.end(),[](auto a,auto b){return a.first==b.first;}),pts.end());vector<pair<int,I>> non;I mn=0;bool first=true;for(int k=int(pts.size())-1;k>=0;k--){auto q=pts[k];if(first||q.second<mn){non.push_back(q);mn=q.second;first=false;}}reverse(non.begin(),non.end());vector<pair<int,I>> h;for(auto q:non){while(h.size()>=2){auto a=h[h.size()-2],b=h.back();if((b.second-a.second)*(q.first-b.first)<(q.second-b.second)*(b.first-a.first))break;h.pop_back();}h.push_back(q);}assert(h.front().first==0&&h.front().second==0);for(int k=1;k<(int)h.size();k++){int ds=h[k].first-h[k-1].first;I dw=h[k].second-h[k-1].second;assert(ds>0&&dw>0);pair<int,I> key{ds,dw};auto it=idx.find(key);int id;if(it==idx.end()){id=H.seg.size();idx[key]=id;H.seg.push_back({ds,dw});}else id=it->second;H.ids[mask].push_back(id);}}
 for(int k=0;k<(int)H.seg.size();k++)H.order.push_back(k);sort(H.order.begin(),H.order.end(),[&](int a,int b){return H.seg[a].dw*H.seg[b].ds<H.seg[b].dw*H.seg[a].ds;});}}

struct X {
 vector<int> B2,BH,W;vector<Bits> jointadj;vector<int> jointw;vector<U> adj2;vector<Bits> cross,adjH;array<U,4> gm{};vector<int> coreH;
 U n2=0,nH=0,prune=0,leaves=0,coreprune=0,spprune=0,kprune=0;bool selfrev=false;
 array<array<I,NP>,5> unitw{};array<I,NP> rootK{};vector<array<I,NP>> k2,kH; vector<array<I,NP>> tk;
 struct Dual{I l,d;int p;vector<I>a;};vector<Dual> dual;
 int total(const Bits& P){int n=0;for(U u:P.v)n+=__builtin_popcountll(u);return n;}
 int core(int w){string s=dec(w);int a=s.find_first_of('a'),b=s.find_last_of('a');return enc(s.substr(a,b-a+1));}
 void count_core(const State& st,array<int,WMAX>& cnt){
  vector<int> c;for(int w:st.C)if(ac[w])c.push_back(w);
  auto go=[&](auto&&self,const string& s,int na)->void{int l=s.find_first_of('a'),r=s.find_last_of('a');string t=s.substr(l,r-l+1);int b=t.size()-na;if(b>S||na>4)return;int v=enc(t);assert(v<WMAX);++cnt[v];for(int w:c)if(na+ac[w]<=4){for(int k=0;k<=S/m;k++){string p=s+string(m*k,'b')+dec(w);self(self,p,na+ac[w]);}}};
  for(int w:c)go(go,dec(w),ac[w]);
 }
 int corebound(const State&st,Bits P){if(m>S)return 1000000;array<int,WMAX> cnt{};count_core(st,cnt);array<vector<int>,WMAX> avail;while(P.any()){int i=P.pop();avail[coreH[i]].push_back(W[i]);}int b=0;for(int i=0;i<WMAX;i++)if(!avail[i].empty()){assert(cnt[i]<=m);sort(avail[i].begin(),avail[i].end(),greater<int>());for(int k=0;k<min(int(avail[i].size()),m-cnt[i]);k++)b+=avail[i][k];}return b;}
 // Greedy independent classes. Weighted maxima and any nonnegative dual
 // correction give valid clique bounds, even if the partition is nonoptimal.
 struct Color {vector<int> order, bound;vector<array<I,NP>> kbound;array<int,5> rankclasses{};array<int,256> maskcount{};};
 Color colors(Bits P,bool withDual){Color c;int sum=0;array<I,NP> ds{};while(P.any()){Bits Q=P;int mx=0,mrank=0,mask=0;array<I,NP> dm{};while(Q.any()){int i=Q.pop();P.del(i);Q.minus(adjH[i]);mx=max(mx,W[i]);mrank=max(mrank,ac[BH[i]]);mask|=1<<((bc[BH[i]]-3)*4+ac[BH[i]]-1);if(withDual)for(int z=0;z<(int)dual.size();z++)dm[z]=max(dm[z],dual[z].a[i]);c.order.push_back(i);c.bound.push_back(sum+mx);if(withDual){array<I,NP> kk{};for(int z=0;z<(int)dual.size();z++)kk[z]=ds[z]+dm[z];c.kbound.push_back(kk);}}sum+=mx;++c.rankclasses[mrank];++c.maskcount[mask];if(withDual)for(int z=0;z<(int)dual.size();z++)ds[z]+=dm[z];}return c;}
 bool upper(const Color&c,int need,const array<I,NP>&K){if(c.bound.empty()||c.bound.back()<need){++prune;return false;}for(int z=0;z<(int)dual.size();z++){auto&d=dual[z];if(d.l*K[d.p]+c.kbound.back()[z]<d.d*need){++kprune;return false;}}return true;}
 bool exact_unit(const Color&c,int need,const array<I,NP>&K){if(S!=3)return true;int rem=need;array<int,5> take{};for(int a=4;a>=1;a--){take[a]=min(rem,c.rankclasses[a]);rem-=take[a];}if(rem)return false;for(int p=0;p<NP;p++){I val=0;for(int a=1;a<=4;a++)if(take[a])val+=I(take[a])*unitw[a][p];if(val>K[p])return false;}return true;}
 vector<array<I,NP>> envelope(const Color&c){vector<array<I,NP>> low(c.bound.empty()?1:c.bound.back()+1);if(S!=4)return low;vector<int> masks;for(int m=1;m<256;m++)if(c.maskcount[m])masks.push_back(m);for(int p=0;p<NP;p++){auto&H=hulls[p];vector<int> n(H.seg.size());for(int m:masks)for(int id:H.ids[m])n[id]+=c.maskcount[m];I mass=0;int score=0;for(int id:H.order)if(n[id]){auto z=H.seg[id];int d=z.ds*n[id];for(int t=1;t<=d;t++){assert(score+t<(int)low.size());low[score+t][p]=mass+(I(t)*z.dw+z.ds-1)/z.ds;}score+=d;mass+=I(n[id])*z.dw;}assert(score==(int)low.size()-1);}return low;}
 bool hullOK(const vector<array<I,NP>>&low,int need,const array<I,NP>&K){if(S!=4)return true;if(need<0)return true;if(need>=(int)low.size())return false;for(int p=0;p<NP;p++)if(low[need][p]>K[p])return false;return true;}
 bool searchH(const State&st,Bits P,int need,array<I,NP>K){++nH;if(nH%100000==0)cerr<<"progress high "<<nH<<" low "<<n2<<" leaves "<<leaves<<" SP "<<spcalls<<"\n";if(need<=0){cerr<<"BAD";for(int w:st.C)cerr<<" "<<dec(w);cerr<<"\n";return false;}auto pre=colors(P,true);if(!upper(pre,need,K)||!exact_unit(pre,need,K)||!hullOK(envelope(pre),need,K))return true;if(corebound(st,P)<need){++coreprune;return true;}
  Bits Q=P;while(Q.any()){int i=Q.pop();State child;if(!add(st,BH[i],child)){P.del(i);++spprune;}}
  auto c=colors(P,true);if(!upper(c,need,K)||!exact_unit(c,need,K)||!hullOK(envelope(c),need,K))return true;
  for(int z=int(c.order.size())-1;z>=0;z--){if(c.bound[z]<need)return true;bool stop=false;for(int t=0;t<(int)dual.size();t++){auto&d=dual[t];if(d.l*K[d.p]+c.kbound[z][t]<d.d*need){stop=true;break;}}if(stop)return true;int i=c.order[z];auto KK=K;bool ok=true;for(int p=0;p<NP;p++){KK[p]-=kH[i][p];if(KK[p]<0)ok=false;}State child;if(ok&&add(st,BH[i],child)){if(!searchH(child,P&adjH[i],need-W[i],KK))return false;}P.del(i);}return true;
 }
 pair<int,int> jointbound(U P2,Bits PH){Bits P;while(P2){int i=__builtin_ctzll(P2);P2&=P2-1;P.set(i);}while(PH.any())P.set(B2.size()+PH.pop());int cnt=0,score=0;while(P.any()){++cnt;Bits Q=P;int mx=0;while(Q.any()){int i=Q.pop();P.del(i);Q.minus(jointadj[i]);mx=max(mx,jointw[i]);}score+=mx;}return {cnt,score};}
 bool search2(const State&st,U P2,Bits PH,H h,const vector<int>&T,array<I,NP>K){++n2;if(n2%100000==0)cerr<<"progress low "<<n2<<" high "<<nH<<" leaves "<<leaves<<" SP "<<spcalls<<"\n";vector<int> viable;int minneed=9999;H ub=h;for(int g=0;g<4;g++)ub[g]+=__builtin_popcountll(P2&gm[g]);for(int i:T){auto&t=targets[i];bool ok=true;for(int g=0;g<4;g++)if(t.mid[g]<h[g]||t.mid[g]>ub[g])ok=false;if(ok){viable.push_back(i);minneed=min(minneed,t.need);}}
  if(viable.empty())return true;auto c=colors(PH,true);if(!upper(c,minneed,K))return true;
  vector<int> vv;minneed=9999;auto jb=jointbound(P2,PH);auto env=envelope(c);for(int i:viable){int more=0,extra=0;for(int a=1;a<=4;a++){int n=targets[i].mid[a-1]-h[a-1];more+=n;extra+=n*cost(a,j,S-2);}if(jb.second<extra+targets[i].need||(S==3&&jb.first<more+targets[i].need))continue;if(upper(c,targets[i].need,tk[i])&&exact_unit(c,targets[i].need,tk[i])&&hullOK(env,targets[i].need,tk[i])){vv.push_back(i);minneed=min(minneed,targets[i].need);}}viable.swap(vv);if(viable.empty())return true;
  if(corebound(st,PH)<minneed){++coreprune;return true;}
  for(int i:viable)if(h==targets[i].mid){if(selfrev){vector<int>A=st.C,R=A;for(int&w:R)w=revw[w];sort(A.begin(),A.end());sort(R.begin(),R.end());if(A>R)continue;}++leaves;
    // Refine all high pair edges against the complete low code. Retain the
    // original base graph for other low branches.
    Bits p=PH;vector<State> single(BH.size());Bits todo=p;while(todo.any()){int z=todo.pop();if(!add(st,BH[z],single[z]))p.del(z);}
    auto old=adjH;Bits a=p;while(a.any()){int u=a.pop();Bits b=a&adjH[u];while(b.any()){int v=b.pop();State child;if(!add(single[u],BH[v],child)){adjH[u].del(v);adjH[v].del(u);}}}
    bool ok=searchH(st,p,targets[i].need,K);adjH.swap(old);if(!ok)return false;
  }
  for(int g=0;g<4;g++){bool any=false;for(int i:viable)if(targets[i].mid[g]>h[g])any=true;if(!any)P2&=~gm[g];}if(!P2)return true;
  int i=__builtin_ctzll(P2);P2&=P2-1;State child;auto KK=K;bool ok=true;for(int p=0;p<NP;p++){KK[p]-=k2[i][p];if(KK[p]<0)ok=false;}if(ok&&add(st,B2[i],child)){H hh=h;++hh[ac[B2[i]]-1];U p2=P2&adj2[i];Bits ph=PH&cross[i];
   // Exact monotone filtering with the entire new code, not just its pairs.
   if(accumulate(hh.begin(),hh.end(),0)>=2){U q2=p2;while(q2){int k=__builtin_ctzll(q2);q2&=q2-1;State c;if(!add(child,B2[k],c))p2&=~(1ull<<k);}Bits qh=ph;while(qh.any()){int k=qh.pop();State c;if(!add(child,BH[k],c))ph.del(k);}}
   if(!search2(child,p2,ph,hh,viable,KK))return false;}return search2(st,P2,PH,h,viable,K);
 }
 bool run(const State&base,const vector<int>&T){vector<int>A=base.C,R=A;for(int&w:R)w=revw[w];sort(A.begin(),A.end());sort(R.begin(),R.end());selfrev=A==R&&shardK==0;for(int w=2;w<WMAX;w++)if(ac[w]>=1&&ac[w]<=4&&bc[w]>=2&&bc[w]<=S&&wc(w)>0){State child;if(add(base,w,child))(bc[w]==2?B2:BH).push_back(w);}assert(B2.size()<=64&&BH.size()<=MAXN);
  sort(B2.begin(),B2.end(),[](int a,int b){return ac[a]!=ac[b]?ac[a]<ac[b]:a<b;});sort(BH.begin(),BH.end(),[](int a,int b){return wc(a)!=wc(b)?wc(a)>wc(b):a<b;});adj2.assign(B2.size(),0);cross.assign(B2.size(),{});adjH.assign(BH.size(),{});vector<State>s2(B2.size()),sH(BH.size());Bits allH;U all2=0;
  k2.resize(B2.size());kH.resize(BH.size());for(int p=0;p<NP;p++){auto v=params[p];auto w=[&](int w){return powi(v[0],ac[w])*powi(v[1],4-ac[w])*powi(v[2],bc[w])*powi(v[3],S-bc[w]);};for(int a=1;a<=4;a++)unitw[a][p]=powi(v[0],a)*powi(v[1],4-a)*powi(v[2],3)*powi(v[3],S-3);rootK[p]=powi(v[1],4)*powi(v[3],S);for(int w0:base.C)rootK[p]-=w(w0);assert(rootK[p]>=0);for(int i=0;i<(int)B2.size();i++)k2[i][p]=w(B2[i]);for(int i=0;i<(int)BH.size();i++)kH[i][p]=w(BH[i]);}
  for(int i=0;i<(int)B2.size();i++){assert(add(base,B2[i],s2[i]));gm[ac[B2[i]]-1]|=1ull<<i;all2|=1ull<<i;for(int j=0;j<i;j++){State c;if(add(s2[i],B2[j],c)){adj2[i]|=1ull<<j;adj2[j]|=1ull<<i;}}}
  for(int i=0;i<(int)BH.size();i++){assert(add(base,BH[i],sH[i]));allH.set(i);coreH.push_back(core(BH[i]));W.push_back(wc(BH[i]));for(int j=0;j<i;j++){State c;if(add(sH[i],BH[j],c)){adjH[i].set(j);adjH[j].set(i);}}for(int j=0;j<(int)B2.size();j++){State c;if(add(s2[j],BH[i],c))cross[j].set(i);}}
  // One dual multiplier per parameter selected by fractional bound at the
  // smallest target mid-profile cost. It is valid at every descendant.
  jointadj.assign(B2.size()+BH.size(),{});assert(jointadj.size()<=MAXN);for(int i=0;i<(int)B2.size();i++){jointw.push_back(wc(B2[i]));for(int k=0;k<(int)B2.size();k++)if(adj2[i]>>k&1)jointadj[i].set(k);for(int k=0;k<(int)BH.size();k++)if(cross[i].has(k)){jointadj[i].set(B2.size()+k);jointadj[B2.size()+k].set(i);}}for(int i=0;i<(int)BH.size();i++){jointw.push_back(W[i]);for(int k=0;k<(int)BH.size();k++)if(adjH[i].has(k))jointadj[B2.size()+i].set(B2.size()+k);}
  for(int p=0;p<NP;p++){I bestn=0,bestd=0;Dual best{};vector<pair<I,I>> opts{{0,1}};for(int i=0;i<(int)BH.size();i++)opts.push_back({W[i],kH[i][p]});for(auto [l,d]:opts){I n=l*rootK[p];vector<I>a;for(int i=0;i<(int)BH.size();i++){I v=max(I(0),d*W[i]-l*kH[i][p]);a.push_back(v);n+=v;}if(!bestd||(long double)n/(long double)d<(long double)bestn/(long double)bestd){bestn=n;bestd=d;best={l,d,p,move(a)};}}dual.push_back(move(best));}
  tk.resize(targets.size());for(int ti:T){tk[ti]=rootK;for(int p=0;p<NP;p++){auto v=params[p];for(int a=1;a<=4;a++)tk[ti][p]-=I(targets[ti].mid[a-1])*powi(v[0],a)*powi(v[1],4-a)*powi(v[2],2)*powi(v[3],S-2);}}
  assert(shardK<=(int)B2.size());for(int mask=shardStart;mask<min(shardEnd,1<<shardK);mask++){State st=base;U p2=all2;Bits ph=allH;H h{};auto K=rootK;bool ok=true;for(int k=0;k<shardK;k++){int i=int(B2.size())-1-k;if(mask>>k&1){if(!(p2>>i&1)){ok=false;break;}State child;if(!add(st,B2[i],child)){ok=false;break;}st=move(child);++h[ac[B2[i]]-1];for(int p=0;p<NP;p++){K[p]-=k2[i][p];if(K[p]<0)ok=false;}if(!ok)break;p2&=adj2[i];ph=ph&cross[i];}p2&=~(1ull<<i);}if(ok){U q2=p2;while(q2){int k=__builtin_ctzll(q2);q2&=q2-1;State c;if(!add(st,B2[k],c))p2&=~(1ull<<k);}Bits qh=ph;while(qh.any()){int k=qh.pop();State c;if(!add(st,BH[k],c))ph.del(k);}if(!search2(st,p2,ph,h,T,K))return false;}if(shardK)cerr<<"SHARD "<<mask<<" low "<<n2<<" high "<<nH<<" leaves "<<leaves<<" SP "<<spcalls<<"\n";}return true;
 }
};
int main(int argc,char**argv){assert(argc>=6);j=stoi(argv[1]);S=stoi(argv[2]);m=stoi(argv[3]);assert(S>=3&&S<=4&&m>=3&&m<=S+1&&j>=3&&j<=4);ifstream in(argv[4]);Target t;while(in>>t.low[0]>>t.low[1]>>t.low[2]>>t.low[3]>>t.mid[0]>>t.mid[1]>>t.mid[2]>>t.mid[3]>>t.need)targets.push_back(t);assert(in.eof()&&!targets.empty());
 for(int p=0;p<NP;p++)for(int k=0;k<4;k++)params[p][k]=param[p][k];ifstream pin(argv[5]);int a,x,b,y;while(pin>>a>>x>>b>>y)for(int p=1;p<NP;p++)if(params[p][2]==0&&a==params[p][0]&&x==100&&y==10000){params[p][2]=b;params[p][3]=y;}for(auto p:params)assert(p[2]>0);
 if(argc>8){shardK=stoi(argv[8]);shardStart=stoi(argv[9]);shardEnd=stoi(argv[10]);assert(shardK>=0&&shardK<=12&&shardStart>=0&&shardEnd<=1<<shardK);}
 init();init_hull();int start=argc>6?stoi(argv[6]):0,end=argc>7?stoi(argv[7]):1000000;vector<int>P;for(int w=2;w<WMAX;w++)if(ac[w]>=1&&ac[w]<=4&&bc[w]==1)P.push_back(w);assert(P.size()==14);int bcount=0,checked=0;U n2=0,nH=0,prunes=0,corepr=0,kpr=0,leaves=0;auto begin=chrono::steady_clock::now();for(int mask=0;mask<(1<<14);mask++){
 H h{};for(int i=0;i<14;i++)if(mask>>i&1)++h[ac[P[i]]-1];vector<int>T;for(int i=0;i<(int)targets.size();i++)if(targets[i].low==h)T.push_back(i);if(T.empty())continue;State st;if(m<=S)st.C={enc(string(m,'b'))};bool ok=true;for(int i=0;i<14;i++)if(mask>>i&1){State c;if(!add(st,P[i],c)){ok=false;break;}st=move(c);}if(!ok)continue;vector<int>A=st.C,R=A;for(int&w:R)w=revw[w];sort(A.begin(),A.end());sort(R.begin(),R.end());if(A>R)continue;int idx=bcount++;if(idx<start||idx>=end)continue;
 X x;if(!x.run(st,T)){cout<<"FAIL base "<<idx<<"\n";return 1;}++checked;n2+=x.n2;nH+=x.nH;prunes+=x.prune;corepr+=x.coreprune;kpr+=x.kprune;leaves+=x.leaves;if(checked%10==0||x.n2>10000)cerr<<"base "<<idx<<" B2="<<x.B2.size()<<" BH="<<x.BH.size()<<" n2="<<x.n2<<" nH="<<x.nH<<" core="<<x.coreprune<<" dual="<<x.kprune<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }cout<<"PASS j="<<j<<" S="<<S<<" m="<<m<<" bases="<<bcount<<" checked="<<checked<<" n2="<<n2<<" nH="<<nH<<" leaves="<<leaves<<" prunes="<<prunes<<" core="<<corepr<<" dual="<<kpr<<" SP="<<spcalls<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
