// Static exact grouped dual with a precomputed literal/phase residual graph.
// Adapted from A4 multi_exact.cpp. No floating bound.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <climits>
using namespace std;
using I=__int128_t;
using U=uint64_t;
using Mask=vector<U>;
const I D=(I)100000000000000LL;
I readI(){string s;cin>>s;I v=0;for(char c:s)if(c>='0'&&c<='9')v=v*10+c-'0';return s[0]=='-'?-v:v;}
int N,Q,F,V,H,W,CW,B;long long maxnodes,nodes;double maxtime;chrono::steady_clock::time_point started;
vector<int> scores,order,order2;vector<Mask>E;
vector<I> lam,red;vector<long long> rhs;vector<vector<long long>> coef;
vector<vector<int>> starts,edges;
vector<long long> stats(12); long long deferred; bool capped;
Mask emptyMask(){return Mask(W,0);}
void setb(Mask&x,int i){x[i>>6]|=1ull<<(i&63);}
void clrb(Mask&x,int i){x[i>>6]&=~(1ull<<(i&63));}
bool has(const Mask&x,int i){return (x[i>>6]>>(i&63))&1;}
int count(const Mask&x){int n=0;for(U u:x)n+=__builtin_popcountll(u);return n;}
bool any(const Mask&x){for(U u:x)if(u)return true;return false;}
Mask land(const Mask&a,const Mask&b){Mask c(W);for(int k=0;k<W;k++)c[k]=a[k]&b[k];return c;}
void sub(Mask&a,const Mask&b){for(int k=0;k<W;k++)a[k]&=~b[k];}
bool inter(const Mask&a,const Mask&b){for(int k=0;k<W;k++)if(a[k]&b[k])return true;return false;}
vector<int> bits(const Mask&a){vector<int>v;for(int k=0;k<(int)a.size();k++){U u=a[k];while(u){int x=__builtin_ctzll(u);u&=u-1;v.push_back(k*64+x);}}return v;}
bool extend(const vector<int>&C,const Mask&R,int w,Mask&out){
 out=R;vector<int>todo;
 auto push=[&](int t){if(t<0)return true;if(t==H)return false;if(!has(out,t)){setb(out,t);todo.push_back(t);}return true;};
 for(int v:C)if(!push(starts[v][w]))return false;
 for(int s:bits(R))if(!push(edges[s][w]))return false;
 for(size_t p=0;p<todo.size();++p){
  int s=todo[p];if(!push(edges[s][w]))return false;
  for(int v:C)if(!push(edges[s][v]))return false;
 }return true;
}
struct Colors{vector<Mask> masks;vector<vector<int>> list;int score=0;};
Colors colors(const Mask&P,const vector<int>&ord){
 Colors out;vector<int>maxw;
 for(int v:ord)if(has(P,v)){int c=0;for(;c<(int)out.masks.size();c++)if(!inter(E[v],out.masks[c]))break;
  if(c==(int)out.masks.size()){out.masks.push_back(emptyMask());out.list.push_back({});maxw.push_back(0);}
  setb(out.masks[c],v);out.list[c].push_back(v);maxw[c]=max(maxw[c],scores[v]);}
 out.score=accumulate(maxw.begin(),maxw.end(),0);return out;
}
struct Bound{I val;vector<long long>room;vector<I>posmax,second;vector<int>best;};
Bound bound(const Colors&cs,const vector<long long>&cap,int score){
 Bound u;u.val=(I)score*D;u.room.assign(Q,0);
 for(auto &cl:cs.list){
  I x=0,y=0;int b=-1;
  for(int v:cl){if(red[v]>x){y=x;x=red[v];b=v;}else y=max(y,red[v]);}
  u.val+=x;u.posmax.push_back(x);u.second.push_back(y);u.best.push_back(b);
  for(int i=0;i<Q;i++){long long t=0;for(int v:cl)t=max(t,coef[i][v]);u.room[i]+=t;}
 }
 for(int i=0;i<Q;i++){u.room[i]=min(u.room[i],cap[i]);u.val+=lam[i]*u.room[i];}return u;
}
int walk(Mask P,const vector<long long>&cap,int score,vector<int>&C,const Mask&R);
int selectv(int v,const Mask&P,const vector<long long>&cap,int score,vector<int>&C,const Mask&R){
 vector<long long>nc=cap;for(int i=0;i<Q;i++)if((nc[i]-=coef[i][v])<0){stats[4]++;return 1;}
 Mask T;if(!extend(C,R,F+v,T)){stats[3]++;return 1;}
 Mask pp=land(P,E[v]);C.push_back(F+v);
 if(count(pp)<=160)for(int k:bits(pp)){Mask S;if(!extend(C,T,F+k,S)){clrb(pp,k);stats[5]++;}}
 int ans=walk(move(pp),nc,score+scores[v],C,T);C.pop_back();return ans;
}
int walk(Mask P,const vector<long long>&cap,int score,vector<int>&C,const Mask&R){
 if(capped||++nodes>maxnodes||((nodes&4095)==0&&chrono::duration<double>(chrono::steady_clock::now()-started).count()>maxtime)){
  capped=true;deferred++;cout<<"DEFER "<<C.size()-F;for(int w:C)if(w>=F)cout<<' '<<w-F;
  auto ps=bits(P);cout<<' '<<ps.size();for(int w:ps)cout<<' '<<w;cout<<'\n';return 1;
 }
 if(score>B){cout<<"WITNESS "<<score<<' '<<B;for(int w:C)cout<<' '<<w;cout<<'\n'<<flush;return -1;}
 for(int v:bits(P))for(int i=0;i<Q;i++)if(coef[i][v]>cap[i]){clrb(P,v);break;}
 if(!any(P))return 1;
 Colors cs=colors(P,order);if(score+cs.score<=B){stats[0]++;return 1;}
 Bound u=bound(cs,cap,score);I target=(I)(B+1)*D,slack=u.val-target;
 if(slack<0){stats[1]++;return 1;}
 if(count(P)>16){Colors cs2=colors(P,order2);if(score+cs2.score<=B){stats[0]++;return 1;}
  Bound u2=bound(cs2,cap,score);if(u2.val<target){stats[1]++;return 1;}
  if(u2.val<u.val){cs=move(cs2);u=move(u2);slack=u.val-target;}}
 Mask out=emptyMask();int force=-1;
 for(int c=0;c<(int)cs.list.size();c++){
  if(u.best[c]>=0&&u.posmax[c]-u.second[c]>slack){force=u.best[c];break;}
  for(int v:cs.list[c])if(red[v]<0&&-red[v]+u.posmax[c]>slack)setb(out,v);
 }
 if(force>=0){stats[6]++;return selectv(force,P,cap,score,C,R);}
 if(any(out)){stats[7]+=count(out);sub(P,out);return walk(move(P),cap,score,C,R);}
 int bestrow=-1,small=INT_MAX;I bestlam=0;Mask required;
 for(int i=0;i<Q;i++)if(lam[i]*u.room[i]>slack){Mask q=emptyMask();for(int v:bits(P))if(coef[i][v])setb(q,v);
  int n=count(q);if(n&&(n<small||(n==small&&lam[i]>bestlam))){bestrow=i;small=n;bestlam=lam[i];required=move(q);}}
 if(bestrow>=0){stats[8]++;auto vs=bits(required);sort(vs.begin(),vs.end(),[&](int a,int b){return scores[a]>scores[b]||(scores[a]==scores[b]&&count(land(P,E[a]))>count(land(P,E[b])));});
  for(int v:vs){int x=selectv(v,P,cap,score,C,R);if(x!=1)return x;clrb(P,v);}return 1;}
 int v=-1,sz=count(P);long long pri=-1;for(int w:bits(P)){long long z=(long long)scores[w]*(sz-count(land(P,E[w])));if(z>pri){pri=z;v=w;}}assert(v>=0);stats[9]++;
 int a=selectv(v,P,cap,score,C,R);if(a!=1)return a;clrb(P,v);return walk(move(P),cap,score,C,R);
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
 while(cin>>F>>N>>V>>Q>>B>>maxnodes>>maxtime){
  W=(N+63)/64;CW=(V+63)/64;H=V;nodes=0;deferred=0;capped=false;stats.assign(12,0);
  assert(F>=0&&N>0&&V>=0&&Q>=0&&B>=0);
  scores.resize(N);for(int&v:scores){cin>>v;assert(v>0);}
  starts.assign(F+N,vector<int>(F+N,-1));for(int j=0;j<F+N;j++)for(int i=0;i<j;i++){int t;cin>>t;assert(t>=-1&&t<=H);starts[i][j]=starts[j][i]=t;}
  edges.assign(V,vector<int>(F+N,-1));for(auto&row:edges)for(int&t:row){cin>>t;assert(t>=-1&&t<=H);}
  E.assign(N,emptyMask());for(int i=0;i<N;i++)for(U &x:E[i])cin>>x;
  for(int i=0;i<N;i++){assert(!has(E[i],i));for(int j=0;j<i;j++)assert(has(E[i],j)==has(E[j],i));}
  lam.resize(Q);rhs.resize(Q);coef.assign(Q,vector<long long>(N));red.resize(N);
  for(int i=0;i<Q;i++){lam[i]=readI();cin>>rhs[i];assert(lam[i]>0&&rhs[i]>=0);for(auto&x:coef[i]){cin>>x;assert(x>=0);}}
  for(int v=0;v<N;v++){red[v]=(I)scores[v]*D;for(int i=0;i<Q;i++)red[v]-=lam[i]*coef[i][v];}
  vector<int>C;Mask R(CW,0),T;for(int w=0;w<F;w++){assert(extend(C,R,w,T));C.push_back(w);R=move(T);}
  order.resize(N);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return scores[a]>scores[b]||(scores[a]==scores[b]&&count(E[a])<count(E[b]));});
  order2=order;stable_sort(order2.begin(),order2.end(),[&](int a,int b){return (long long)scores[a]*(N-count(E[a]))>(long long)scores[b]*(N-count(E[b]));});
  Mask P=emptyMask();for(int i=0;i<N;i++)setb(P,i);
  started=chrono::steady_clock::now();int r=walk(move(P),rhs,0,C,R);if(r==1&&deferred)r=0;
  cout<<"RESULT "<<r<<' '<<nodes<<' '<<chrono::duration<double>(chrono::steady_clock::now()-started).count();for(auto x:stats)cout<<' '<<x;cout<<'\n'<<flush;
 }return 0;
}
