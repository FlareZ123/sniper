// Exact relaxation: all selected vertices must form a compatibility clique and
// satisfy integer rows. A high-score clique is only a witness to the relaxation.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include "phase_fast.hpp"
using namespace std; using I=__int128_t; using U=uint64_t; using Mask=vector<U>;
const I D=(I)1000000000000000000LL;
I parseI(const string&s){I n=0;for(char c:s)if(c>='0'&&c<='9')n=n*10+c-'0';return s[0]=='-'?-n:n;}
I readI(){string s;cin>>s;return parseI(s);}
int N,Q,K,B,M,REV;std::vector<std::string> basewords,words,code;long long phasechecks,phaseprunes;long long nodes,limit;double secs;chrono::steady_clock::time_point start;
vector<int> cost,order,order2,chosen,witness;vector<Mask> compat,rmask;vector<I> lam,red;vector<long long> rhs;vector<vector<long long>> A;
Mask zero(){return Mask(K,0);}void setb(Mask&x,int i){x[i>>6]|=1ull<<(i&63);}void clrb(Mask&x,int i){x[i>>6]&=~(1ull<<(i&63));}bool has(const Mask&x,int i){return (x[i>>6]>>(i&63))&1;}
int count(const Mask&x){int n=0;for(U u:x)n+=__builtin_popcountll(u);return n;}bool any(const Mask&x){for(U u:x)if(u)return true;return false;}
Mask land(const Mask&a,const Mask&b){Mask c(K);for(int k=0;k<K;k++)c[k]=a[k]&b[k];return c;}void sub(Mask&a,const Mask&b){for(int k=0;k<K;k++)a[k]&=~b[k];}
bool inter(const Mask&a,const Mask&b){for(int k=0;k<K;k++)if(a[k]&b[k])return true;return false;}
vector<int> bits(const Mask&a){vector<int> v;for(int k=0;k<K;k++){U u=a[k];while(u){int x=__builtin_ctzll(u);u&=u-1;v.push_back(k*64+x);}}return v;}
struct Colors{vector<Mask> masks;vector<vector<int>> list;int score=0;};
Colors colors(const Mask&P,const vector<int>&ord){Colors out;vector<int> maxw;for(int v:ord)if(has(P,v)){int c=0;for(;c<(int)out.masks.size();c++)if(!inter(compat[v],out.masks[c]))break;if(c==(int)out.masks.size()){out.masks.push_back(zero());out.list.push_back({});maxw.push_back(0);}setb(out.masks[c],v);out.list[c].push_back(v);maxw[c]=max(maxw[c],cost[v]);}out.score=accumulate(maxw.begin(),maxw.end(),0);return out;}
struct Bound{I val;vector<long long> room;vector<I> hi,second;vector<int> best;};
Bound bound(const Colors&cs,const vector<long long>&cap,int score){Bound u;u.val=(I)score*D;u.room.assign(Q,0);for(auto &cl:cs.list){I x=0,y=0;int b=-1;for(int v:cl){if(red[v]>x){y=x;x=red[v];b=v;}else y=max(y,red[v]);}u.val+=x;u.hi.push_back(x);u.second.push_back(y);u.best.push_back(b);for(int i=0;i<Q;i++)if(lam[i]){long long t=0;for(int v:cl)t=max(t,A[i][v]);u.room[i]+=t;}}for(int i=0;i<Q;i++){u.room[i]=min(u.room[i],cap[i]);u.val+=lam[i]*u.room[i];}return u;}
// 1 closed; 0 resource cap; -1 high-score clique in the relaxation.
int walk(Mask P,const vector<long long>&cap,int score);
int selectv(int v,const Mask&P,const vector<long long>&cap,int score){vector<long long> nc=cap;for(int i=0;i<Q;i++)if((nc[i]-=A[i][v])<0)return 1;code.push_back(words[v]);phasechecks++;
 if(!phase_functional(code,M,REV)){phaseprunes++;code.pop_back();return 1;}
 Mask pp=land(P,compat[v]);
 // Recheck remaining candidates against the whole basewords set, not just its pairs.
 if(count(pp)<=45){for(int w:bits(pp)){code.push_back(words[w]);phasechecks++;if(!phase_functional(code,M,REV)){phaseprunes++;clrb(pp,w);}code.pop_back();}}
 chosen.push_back(v);int out=walk(move(pp),nc,score+cost[v]);chosen.pop_back();code.pop_back();return out;}
int walk(Mask P,const vector<long long>&cap,int score){
 if(++nodes>limit||((nodes&1023)==0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>secs))return 0;
 if(score>B){witness=chosen;return -1;}
 for(int i=0;i<Q;i++)if(!cap[i])sub(P,rmask[i]);else for(int v:bits(land(P,rmask[i])))if(A[i][v]>cap[i])clrb(P,v);
 if(!any(P))return 1;
 Colors cs=colors(P,order);if(score+cs.score<=B)return 1;
 Bound u=bound(cs,cap,score);I target=(I)(B+1)*D,slack=u.val-target;if(slack<0)return 1;
 if(count(P)>12){Colors cs2=colors(P,order2);if(score+cs2.score<=B)return 1;Bound u2=bound(cs2,cap,score);if(u2.val<target)return 1;if(u2.val<u.val){cs=move(cs2);u=move(u2);slack=u.val-target;}}
 Mask out=zero();int force=-1;
 for(int c=0;c<(int)cs.list.size();c++){
   if(u.best[c]>=0&&u.hi[c]-u.second[c]>slack){force=u.best[c];break;}
   for(int v:cs.list[c])if(red[v]<0&&-red[v]+u.hi[c]>slack)setb(out,v);
 }
 if(force>=0)return selectv(force,P,cap,score);
 if(any(out)){sub(P,out);return walk(move(P),cap,score);}
 int bestrow=-1,small=N+1;I bestlam=0;Mask required;
 for(int i=0;i<Q;i++)if(lam[i]*u.room[i]>slack){Mask q=land(P,rmask[i]);int n=count(q);if(n&&(n<small||(n==small&&lam[i]>bestlam))){bestrow=i;small=n;bestlam=lam[i];required=move(q);}}
 if(bestrow>=0){auto vs=bits(required);sort(vs.begin(),vs.end(),[&](int a,int b){return cost[a]>cost[b]||(cost[a]==cost[b]&&count(land(P,compat[a]))>count(land(P,compat[b])));});for(int v:vs){int x=selectv(v,P,cap,score);if(x!=1)return x;clrb(P,v);}return 1;}
 int v=-1,sz=count(P);long long pri=-1;for(int w:bits(P)){long long z=(long long)cost[w]*(sz-count(land(P,compat[w])));if(z>pri){pri=z;v=w;}}assert(v>=0);int a=selectv(v,P,cap,score);if(a!=1)return a;clrb(P,v);return walk(move(P),cap,score);
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int nb;while(cin>>N>>Q>>B>>limit>>secs>>M>>REV>>nb){basewords.resize(nb);for(auto&w:basewords)cin>>w;words.resize(N);for(auto&w:words)cin>>w;code=basewords;assert(phase_functional(code,M,REV));phasechecks=phaseprunes=0;K=(N+63)/64;cost.resize(N);for(int&i:cost)cin>>i;lam.resize(Q);rhs.resize(Q);A.assign(Q,vector<long long>(N));rmask.assign(Q,zero());for(int i=0;i<Q;i++){lam[i]=readI();cin>>rhs[i];assert(lam[i]>=0&&rhs[i]>=0);for(int v=0;v<N;v++){cin>>A[i][v];assert(A[i][v]>=0);if(A[i][v])setb(rmask[i],v);}}red.resize(N);for(int v=0;v<N;v++){red[v]=(I)cost[v]*D;for(int i=0;i<Q;i++)red[v]-=lam[i]*A[i][v];}
 compat.assign(N,zero());for(int v=0;v<N;v++)for(int k=0;k<K;k++)cin>>compat[v][k];for(int v=0;v<N;v++){assert(!has(compat[v],v));for(int w=0;w<N;w++)assert(has(compat[v],w)==has(compat[w],v));}
 order.resize(N);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return cost[a]>cost[b]||(cost[a]==cost[b]&&count(compat[a])<count(compat[b]));});order2=order;stable_sort(order2.begin(),order2.end(),[&](int a,int b){return (long long)cost[a]*(N-count(compat[a]))>(long long)cost[b]*(N-count(compat[b]));});Mask P=zero();for(int v=0;v<N;v++)setb(P,v);nodes=0;chosen.clear();witness.clear();start=chrono::steady_clock::now();int r=walk(move(P),rhs,0);cout<<r<<' '<<nodes<<' '<<phasechecks<<' '<<phaseprunes<<' '<<witness.size();for(int v:witness)cout<<' '<<v;cout<<'\n'<<flush;
 }return 0;}
