// Static exact dual + incompatibility colors + literal SP. Input certificates
// are integer; no floating-point bound is used anywhere in this search.
#define main enum_main
#include "multi_rank5_agent4.cpp"
#undef main
#include <numeric>
#include <chrono>
#include <string>
#include <climits>
using I=__int128_t;using U=unsigned long long;using Mask=vector<U>;
const I D=(I)1000000000000000000LL;
I parseI(const string&s){I n=0;for(char c:s)if(c>='0'&&c<='9')n=n*10+c-'0';return s[0]=='-'?-n:n;}
I readI(){string s;cin>>s;return parseI(s);}
int N,Q,wordsN,rs,B,j;long long maxnodes,nodes;double maxtime;chrono::steady_clock::time_point started;
vector<W> cand;vector<int> scores,order,order2;vector<Mask>E;vector<I>lam,red;vector<long long>rhs;vector<vector<long long>>coef;vector<Mask>rmask;vector<int>stat(12);int deferred;
Mask emptyMask(){return Mask(wordsN,0);}void setb(Mask&x,int i){x[i>>6]|=1ull<<(i&63);}void clrb(Mask&x,int i){x[i>>6]&=~(1ull<<(i&63));}bool has(const Mask&x,int i){return (x[i>>6]>>(i&63))&1;}
int count(const Mask&x){int n=0;for(U u:x)n+=__builtin_popcountll(u);return n;}bool any(const Mask&x){for(U u:x)if(u)return true;return false;}
Mask land(const Mask&a,const Mask&b){Mask c(wordsN);for(int k=0;k<wordsN;k++)c[k]=a[k]&b[k];return c;}void sub(Mask&a,const Mask&b){for(int k=0;k<wordsN;k++)a[k]&=~b[k];}
bool inter(const Mask&a,const Mask&b){for(int k=0;k<wordsN;k++)if(a[k]&b[k])return true;return false;}
vector<int> bits(const Mask&a){vector<int> v;for(int k=0;k<wordsN;k++){U u=a[k];while(u){int x=__builtin_ctzll(u);u&=u-1;v.push_back(k*64+x);}}return v;}
struct Colors{vector<Mask> masks;vector<vector<int>> list;int score=0;};
Colors colors(const Mask&P,const vector<int>&ord){Colors out;vector<int> maxw;for(int v:ord)if(has(P,v)){int c=0;for(;c<(int)out.masks.size();c++)if(!inter(E[v],out.masks[c]))break;if(c==(int)out.masks.size()){out.masks.push_back(emptyMask());out.list.push_back({});maxw.push_back(0);}setb(out.masks[c],v);out.list[c].push_back(v);maxw[c]=max(maxw[c],scores[v]);}out.score=accumulate(maxw.begin(),maxw.end(),0);return out;}
struct Bound{I val;vector<long long> room;vector<I> posmax;vector<I> second;vector<int> best;};
Bound bound(const Colors&cs,const vector<long long>&cap,int score){Bound u;u.val=(I)score*D;u.room.assign(Q,0);for(auto &cl:cs.list){I x=0,y=0;int b=-1;for(int v:cl){if(red[v]>x){y=x;x=red[v];b=v;}else y=max(y,red[v]);}u.val+=x;u.posmax.push_back(x);u.second.push_back(y);u.best.push_back(b);for(int i=0;i<Q;i++){long long t=0;for(int v:cl)t=max(t,coef[i][v]);u.room[i]+=t;}}for(int i=0;i<Q;i++){u.room[i]=min(u.room[i],cap[i]);u.val+=lam[i]*u.room[i];}return u;}
// Returns 1: all completions certified <=B; 0: cap; -1: literal witness.
int walk(Mask P,const vector<long long>&cap,int score,vector<W>&C,const vector<W>&R);
int selectv(int v,const Mask&P,const vector<long long>&cap,int score,vector<W>&C,const vector<W>&R){vector<long long> nc=cap;for(int i=0;i<Q;i++)if((nc[i]-=coef[i][v])<0){stat[4]++;return 1;}vector<W>T;if(!sp.add(C,R,cand[v],&T)){stat[3]++;return 1;}Mask pp=land(P,E[v]);C.push_back(cand[v]);if(count(pp)<=160){for(int k:bits(pp))if(!sp.add(C,T,cand[k])){clrb(pp,k);stat[5]++;}}int out=walk(move(pp),nc,score+scores[v],C,T);C.pop_back();return out;}
int walk(Mask P,const vector<long long>&cap,int score,vector<W>&C,const vector<W>&R){
 if(++nodes>maxnodes||((nodes&4095)==0&&chrono::duration<double>(chrono::steady_clock::now()-started).count()>maxtime)){
    ++deferred;cout<<"DEFER "<<score<<' '<<C.size();for(W w:C)cout<<' '<<w;auto v=bits(P);cout<<' '<<v.size();for(int k:v)cout<<' '<<cand[k];cout<<'\n';return 1;
 }
 if(score>B){cout<<"WITNESS "<<score<<' '<<B;for(W w:C)cout<<' '<<w;cout<<'\n'<<flush;return -1;}
 for(int i=0;i<Q;i++)if(!cap[i])sub(P,rmask[i]);else for(int v:bits(land(P,rmask[i])))if(coef[i][v]>cap[i])clrb(P,v);
 if(!any(P))return 1;
 Colors cs=colors(P,order);if(score+cs.score<=B){stat[0]++;return 1;}Bound u=bound(cs,cap,score);I target=(I)(B+1)*D,slack=u.val-target;if(slack<0){stat[1]++;return 1;}
 if(count(P)>16){Colors cs2=colors(P,order2);if(score+cs2.score<=B){stat[0]++;return 1;}Bound u2=bound(cs2,cap,score);if(u2.val<target){stat[1]++;return 1;}if(u2.val<u.val){cs=move(cs2);u=move(u2);slack=u.val-target;}}
 Mask out=emptyMask();int force=-1;
 for(int c=0;c<(int)cs.list.size();c++){
   if(u.best[c]>=0&&u.posmax[c]-u.second[c]>slack){force=u.best[c];break;}
   for(int v:cs.list[c])if(red[v]<0&&-red[v]+u.posmax[c]>slack)setb(out,v);
 }
 if(force>=0){stat[6]++;return selectv(force,P,cap,score,C,R);}
 if(any(out)){stat[7]+=count(out);sub(P,out);return walk(move(P),cap,score,C,R);}
 int bestrow=-1,small=INT_MAX;I bestlam=0;Mask required;
 for(int i=0;i<Q;i++)if(lam[i]*u.room[i]>slack){Mask q=land(P,rmask[i]);int n=count(q);if(n&&(n<small||(n==small&&lam[i]>bestlam))){bestrow=i;small=n;bestlam=lam[i];required=move(q);}}
 if(bestrow>=0){stat[8]++;auto vs=bits(required);sort(vs.begin(),vs.end(),[&](int a,int b){return scores[a]>scores[b]||(scores[a]==scores[b]&&count(land(P,E[a]))>count(land(P,E[b])));});for(int v:vs){int x=selectv(v,P,cap,score,C,R);if(x!=1)return x;clrb(P,v);}return 1;}
 int v=-1,sz=count(P);long long pri=-1;for(int w:bits(P)){long long z=(long long)scores[w]*(sz-count(land(P,E[w])));if(z>pri){pri=z;v=w;}}assert(v>=0);stat[9]++;int a=selectv(v,P,cap,score,C,R);if(a!=1)return a;clrb(P,v);return walk(move(P),cap,score,C,R);
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int nb;while(cin>>m>>j>>S>>rs>>B>>nb>>N>>Q>>maxnodes>>maxtime){wordsN=(N+63)/64;nodes=0;deferred=0;stat.assign(12,0);base.resize(nb);for(W&w:base)cin>>w;cand.resize(N);scores.resize(N);for(int i=0;i<N;i++)cin>>cand[i]>>scores[i];lam.resize(Q);rhs.resize(Q);coef.assign(Q,vector<long long>(N));rmask.assign(Q,emptyMask());for(int i=0;i<Q;i++){lam[i]=readI();cin>>rhs[i];assert(lam[i]>0&&rhs[i]>=0);for(int v=0;v<N;v++){cin>>coef[i][v];assert(coef[i][v]>=0);if(coef[i][v])setb(rmask[i],v);}}
 red.resize(N);for(int v=0;v<N;v++){red[v]=(I)scores[v]*D;for(int i=0;i<Q;i++)red[v]-=lam[i]*coef[i][v];}
 vector<W>C,R,T;for(W w:base){assert(sp.add(C,R,w,&T));R=move(T);C.push_back(w);}E.assign(N,emptyMask());for(int u=0;u<N;u++){assert(sp.add(C,R,cand[u],&T));C.push_back(cand[u]);for(int v=0;v<u;v++)if(!(ac(cand[u])<=rs&&ac(cand[u])==ac(cand[v])&&bc(cand[u])==bc(cand[v]))&&sp.add(C,T,cand[v])){setb(E[u],v);setb(E[v],u);}C.pop_back();}
 for(int a=0;a<N;a++)for(int k=0;k<wordsN;k++){U mask;cin>>mask;E[a][k]&=mask;}
 order.resize(N);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return scores[a]>scores[b]||(scores[a]==scores[b]&&count(E[a])<count(E[b]));});order2=order;stable_sort(order2.begin(),order2.end(),[&](int a,int b){return (long long)scores[a]*(N-count(E[a]))>(long long)scores[b]*(N-count(E[b]));});Mask P=emptyMask();for(int v=0;v<N;v++)setb(P,v);
 started=chrono::steady_clock::now();int r=walk(move(P),rhs,0,C,R);cout<<"RESULT "<<(r==1&&deferred?0:r)<<' '<<nodes<<' '<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<' '<<deferred;for(int n:stat)cout<<' '<<n;cout<<'\n'<<flush;
 }return 0;}
