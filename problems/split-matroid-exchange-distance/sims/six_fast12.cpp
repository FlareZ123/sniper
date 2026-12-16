#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=unsigned; constexpr int N=6,L=20,ALL=(1<<L);
using State=array<Mask,N>;
struct Hash {template<class C> size_t operator()(const C&a)const{size_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct Label{unsigned p,q;};
vector<Label> bal[4],types[5][5],labels;vector<pair<int,int>> contrib[4096];vector<unsigned> sub;
array<int,50> caps; // 15+20+15
array<int,N> sr,tr; array<int,50> cc;
map<vector<int>,array<long long,4>> census;
set<vector<unsigned>> seen_profiles,seen_frames;
long long totalnodes=0,totalpaths=0,totalbranch=0,totalmemo=0,totalbeam=0,purecalls=0,purecontr=0,purepairs=0,onepure=0,partial_prune=0,single_branches=0;
long long pass=0,fail=0,common=0,frames=0;
long long nodes=0; int node_limit=100000; int startframe=0,endframe=1000000,frameidx=0,B=10,capSq;bool count_only=false;array<int,6> maj{};
array<Mask,3> pairs[ALL];Mask owner[ALL];bool good[ALL],bad[ALL];
State X,Y,PX{},PY{}; vector<Mask> F;unsigned E[2]{};bool singleton_mode=false;
unordered_set<vector<Mask>,Hash> memo;
int status(Mask x){if(bad[x])return -1;if(good[x])return 1;for(auto p:pairs[x])if(owner[p])return 1;return 0;}
bool add(Mask x){if(good[x]||bad[x])return false;for(auto p:pairs[x])if(owner[p])return false;for(auto p:pairs[x])owner[p]=x;bad[x]=true;F.push_back(x);return true;}
void pop(){Mask x=F.back();F.pop_back();bad[x]=false;for(auto p:pairs[x])owner[p]=0;}
struct Path{bool rev=false;vector<State> s;vector<Mask> unk;};
int gains(const State&a,const State&b){int g=0;for(int i=0;i<N;i++)g+=popcount(a[i]&b[i]);return g;}
int fixed(const State&a,const State&b){int g=0;for(int i=0;i<N;i++)g+=(a[i]==b[i]);return g;}
int score(const State&a,const State&b){int s=0;for(int i=0;i<N;i++){int g=popcount(a[i]&b[i]);s+=100*g+g*g;}return s;}
bool saving(const State&a,const State&b,int d){return (fixed(a,b)>0&&d<=3*fixed(a,b))||gains(a,b)>=d+3;}
void unknown(vector<Mask>&u,Mask t){if(status(t)==0&&find(u.begin(),u.end(),t)==u.end())u.push_back(t);}
struct Move{int i,j;Mask x,y;int w;};
void direct_rec(State&s,const State&t,int i,int d,Path&cur,Path&best){
 if(d==3){if(s[i]!=t[i])abort();if(best.s.empty()||cur.unk.size()<best.unk.size())best=cur;return;}
 if(!best.s.empty()&&cur.unk.size()>=best.unk.size())return;
 vector<Move> moves;
 for(Mask aa=s[i]&~t[i];aa;aa&=aa-1){Mask a=aa&-aa;for(Mask bb=t[i]&~s[i];bb;bb&=bb-1){Mask b=bb&-bb,x=s[i]^a^b;int sx=status(x);if(sx<0)continue;for(int j=0;j<N;j++)if(j!=i&&(s[j]&b)&&!(s[j]&a)){Mask y=s[j]^a^b;int sy=status(y);if(sy>=0)moves.push_back({i,j,x,y,2-sx-sy});}}}
 stable_sort(moves.begin(),moves.end(),[](auto&a,auto&b){return a.w<b.w;});
 for(auto [i,j,x,y,w]:moves){int u=cur.unk.size();unknown(cur.unk,x);unknown(cur.unk,y);if(best.s.empty()||cur.unk.size()<best.unk.size()){auto a=s[i],b=s[j];s[i]=x;s[j]=y;cur.s.push_back(s);direct_rec(s,t,i,d+1,cur,best);cur.s.pop_back();s[i]=a;s[j]=b;}cur.unk.resize(u);if(!best.s.empty()&&best.unk.empty())return;}
}
Path direct(){Path best;for(int rev=0;rev<2;rev++){State s=rev?Y:X;const State&t=rev?X:Y;for(int i=0;i<N;i++){Path cur;cur.rev=rev;direct_rec(s,t,i,0,cur,best);if(!best.s.empty()&&best.unk.size()<=1)return best;}}return best;}
struct Node{State s;int parent,score;};
Path beam(bool rev,int width,int depthmax,bool guaranteed,bool mono){const State&A=rev?Y:X,&B=rev?X:Y;vector<Node>ns{{A,-1,0}};vector<int>front{0};unordered_set<State,Hash>seen{A};for(int d=1;d<=depthmax;d++){vector<int>next;for(auto idx:front){State S=ns[idx].s;int oldg=gains(S,B);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(Mask aa=S[i]&~S[j];aa;aa&=aa-1)for(Mask bb=S[j]&~S[i];bb;bb&=bb-1){Mask a=aa&-aa,b=bb&-bb,x=S[i]^a^b,y=S[j]^a^b;int sx=status(x),sy=status(y);if(sx<0||sy<0||(guaranteed&&(!sx||!sy)))continue;State T=S;T[i]=x;T[j]=y;if(mono&&gains(T,B)<=oldg)continue;if(!seen.insert(T).second)continue;int k=ns.size();ns.push_back({T,idx,score(T,B)});if(saving(T,B,d)){Path p;p.rev=rev;while(ns[k].parent>=0){p.s.push_back(ns[k].s);for(auto t:ns[k].s)unknown(p.unk,t);k=ns[k].parent;}reverse(p.s.begin(),p.s.end());return p;}next.push_back(k);}}
 if(next.empty())return {};auto cmp=[&](int a,int b){return ns[a].score>ns[b].score||(ns[a].score==ns[b].score&&a<b);};if((int)next.size()>width){partial_sort(next.begin(),next.begin()+width,next.end(),cmp);next.resize(width);}else sort(next.begin(),next.end(),cmp);front=move(next);}return {};}
// Deliberately separate literal replay from pair-owner implication and search.
void replay(const Path&p){State s=p.rev?Y:X;const State&t=p.rev?X:Y;vector<Mask>unk;for(auto z:p.s){int i=-1,j=-1;for(int k=0;k<N;k++){auto a=z[k];if(popcount(a)!=3||find(F.begin(),F.end(),a)!=F.end())abort();if(a!=s[k]){if(i==-1)i=k;else if(j==-1)j=k;else abort();}bool certified=find(X.begin(),X.end(),a)!=X.end()||find(Y.begin(),Y.end(),a)!=Y.end();for(auto f:F)if(popcount(a&f)>=2)certified=true;if(!certified&&find(unk.begin(),unk.end(),a)==unk.end())unk.push_back(a);}if(i<0||j<0)abort();auto a=s[i],b=s[j],c=z[i],d=z[j];auto v=a&~c,w=b&~d;if(popcount(v)!=1||popcount(w)!=1||(c&~a)!=w||(d&~b)!=v)abort();s=z;}int g=0,f=0;for(int i=0;i<N;i++){g+=popcount(s[i]&t[i]);f+=s[i]==t[i];}if(!((f>0&&(int)p.s.size()<=3*f)||g>=(int)p.s.size()+3))abort();auto u=p.unk;sort(u.begin(),u.end());sort(unk.begin(),unk.end());if(u!=unk)abort();}

bool prove(){++totalnodes;if(++nodes>node_limit)return false;vector<Mask>key=F;sort(key.begin(),key.end());if(memo.contains(key)){++totalmemo;return true;}Path p=direct();if(p.s.empty()){++totalbeam;for(int mode=0;mode<5&&p.s.empty();mode++)for(int rev=0;rev<2&&p.s.empty();rev++)p=beam(rev,mode==0?40:mode==1?100:mode==2?100:mode==3?400:1500,mode<3?6:9,mode<2,mode<4);}if(p.s.empty())return false;replay(p);++totalpaths;for(auto t:p.unk){++totalbranch;if(!add(t))abort();bool ok=prove();pop();if(!ok)return false;}memo.insert(move(key));return true;}
vector<vector<vector<Mask>>> choices;
bool pure_rec(int k){++purecalls;if(k==(int)choices.size())return prove();for(auto&c:choices[k]){int old=F.size();bool ok=true;for(auto a:c){if(bad[a])continue;if(!add(a)){ok=false;break;}}if(ok&&!pure_rec(k+1)){while(F.size()>(unsigned)old)pop();return false;}while(F.size()>(unsigned)old)pop();}return true;}
bool pure_prove(){choices.clear();for(int rev=0;rev<2;rev++){const State&A=rev?Y:X,&B=rev?X:Y;Mask uni=0,repeat=0;for(auto a:A){repeat|=uni&a;uni|=a;}if(!repeat){++onepure;return true;}vector<int> eligible;Mask target=0;
 for(int i=0;i<N;i++)if(!(A[i]&repeat)&&!(B[i]&~uni)){if(target&B[i]){++purecontr;return true;}target|=B[i];eligible.push_back(i);}
 for(int i:eligible){for(int j=0;j<N;j++)if(popcount(A[j]&B[i])>1){++purecontr;return true;}vector<vector<Mask>> opts;for(Mask v=A[i]&~target;v;v&=v-1){Mask a=v&-v;vector<Mask> c;for(int j=0;j<N;j++)if(auto y=A[j]&B[i])c.push_back((A[j]^y)|a);sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());bool ok=true;for(int j=0;j<(int)c.size();j++){if(good[c[j]])ok=false;for(int k=0;k<j;k++)if(popcount(c[j]&c[k])>=2)ok=false;}if(ok)opts.push_back(c);}if(opts.empty()){++purecontr;return true;}choices.push_back(opts);}
 }sort(choices.begin(),choices.end(),[](auto&a,auto&b){return a.size()<b.size();});return pure_rec(0);}
// Canonicalize over all 720 simultaneous row permutations. No source/target reversal needed.
vector<array<unsigned,64>> perms;
void initperms(){array<int,N>p{0,1,2,3,4,5};do{array<unsigned,64>a{};for(unsigned x=0;x<64;x++)for(int i=0;i<N;i++)if(x>>i&1)a[x]|=1u<<p[i];perms.push_back(a);}while(next_permutation(p.begin(),p.end()));}
vector<unsigned> canon(){vector<unsigned>best;vector<unsigned>v(labels.size());for(auto&p:perms){for(int i=0;i<(int)labels.size();i++)v[i]=p[labels[i].p]*64+p[labels[i].q];sort(v.begin(),v.end());if(best.empty()||v<best)best=v;}return best;}

void solve(const vector<int>&part){for(int i=0;i<N;i++)if(sr[i]||tr[i])abort();X={};Y={};for(int l=0;l<(int)labels.size();l++)for(int i=0;i<N;i++){if(labels[l].p>>i&1)X[i]|=1u<<l;if(labels[l].q>>i&1)Y[i]|=1u<<l;}
 auto&cnt=census[part];++cnt[0];for(int i=0;i<N;i++){if(popcount(X[i])!=3||popcount(Y[i])!=3||(X[i]&Y[i]))abort();for(int j=0;j<N;j++)if(X[i]==Y[j]){++common;++cnt[1];return;}}
 for(int i=0;i<N;i++){int drop=0;for(auto a:labels)drop+=min(popcount(a.p),popcount(a.q))-min(popcount(a.p&~(1u<<i)),popcount(a.q&~(1u<<i)));if(drop<4)abort();}for(int j=0;j<50;j++){int c=0;for(auto a:labels)c+=min(popcount(a.p&sub[j]),popcount(a.q&sub[j]));if(c>caps[j])abort();}

 ++cnt[2];
 // Keep actual labels, not canonical representative; the key only deduplicates isomorphic inputs.
 for(auto t:X)good[t]=true;for(auto t:Y)good[t]=true;memo.clear();nodes=0;bool ok=pure_prove();if(!F.empty())abort();for(auto t:X)good[t]=false;for(auto t:Y)good[t]=false;
 if(ok){++pass;++cnt[3];}else{++fail;cerr<<"FAIL X";for(auto t:X)cerr<<" "<<t;cerr<<" Y";for(auto t:Y)cerr<<" "<<t;cerr<<" nodes "<<nodes<<"\n";}
 if((pass+fail)%50000==0)cerr<<"proofs "<<pass<<" failed "<<fail<<" nodes "<<totalnodes<<"\n";
}
bool push(Label a){for(int i=0;i<N;i++)if(((a.p>>i&1)&&sr[i]==0)||((a.q>>i&1)&&tr[i]==0))return false;for(auto[j,k]:contrib[a.p*64+a.q])if(cc[j]+k>caps[j])return false;for(int i=0;i<N;i++){sr[i]-=a.p>>i&1;tr[i]-=a.q>>i&1;}for(auto[j,k]:contrib[a.p*64+a.q])cc[j]+=k;for(int i=0;i<N;i++){if(a.p>>i&1)PX[i]|=1u<<labels.size();if(a.q>>i&1)PY[i]|=1u<<labels.size();}labels.push_back(a);return true;}
void undo(){auto a=labels.back();labels.pop_back();for(int i=0;i<N;i++){if(a.p>>i&1)PX[i]^=1u<<labels.size();if(a.q>>i&1)PY[i]^=1u<<labels.size();sr[i]+=a.p>>i&1;tr[i]+=a.q>>i&1;}for(auto[j,k]:contrib[a.p*64+a.q])cc[j]-=k;}

bool singleton_consistent(){
 for(int rev=0;rev<2;rev++){
  const State&A=rev?PY:PX,&B=rev?PX:PY;const auto&as=rev?tr:sr;const auto&bs=rev?sr:tr;unsigned e=E[rev];Mask target=0;
  vector<pair<int,Mask>> residual;
  for(int i=0;i<N;i++)if(e>>i&1){if(target&B[i])return false;target|=B[i];for(int j=0;j<N;j++){Mask y=A[j]&B[i];if(popcount(y)>1)return false;if(y){Mask f=A[j]^y;for(auto[k,g]:residual){int z=popcount(f&g);if((k==i&&z==1)||(k!=i&&z==2))return false;}residual.push_back({i,f});}}}
  for(int i=0;i<N;i++)if(e>>i&1){if(!(A[i]&~target)){bool can=false;for(int j=0;j<N;j++)if(i!=j&&!(e>>j&1)&&bs[j]>0&&as[i]>0)can=true;if(!can)return false;}
   for(int j=i+1;j<N;j++)if((e>>j&1)&&(A[i]&B[j])&&(A[j]&B[i]))return false;}
 }
 return true;
}
void setup_singletons(){for(int rev=0;rev<2;rev++){const State&A=rev?PY:PX,&B=rev?PX:PY;Mask uni=0,rep=0;for(auto a:A){rep|=uni&a;uni|=a;}E[rev]=0;for(int i=0;i<N;i++)if(!(A[i]&rep)&&!(B[i]&~uni))E[rev]|=1u<<i;}}
void fill(const vector<int>&p,int pos,int start){if(pos==(int)p.size()){solve(p);return;}int r=p[pos];bool enter=r==1&&!singleton_mode;if(enter){singleton_mode=true;setup_singletons();}
 if(singleton_mode&&!singleton_consistent()){++partial_prune;if(enter)singleton_mode=false;return;}
 if(singleton_mode)++single_branches;
 unsigned first=0;if(r==1){for(int i=0;i<N;i++)if(sr[i]){first=1u<<i;break;}if(!first)abort();}
 for(int j=start;j<(int)bal[r].size();j++){if(r==1&&bal[r][j].p!=first)continue;if(push(bal[r][j])){fill(p,pos+1,pos+1<(int)p.size()&&p[pos+1]==r?j:0);undo();}}if(enter)singleton_mode=false;}

void partitions(int rem,int mx,vector<int>&p){if(!rem){int s=0;for(int r:p)s+=r*r;if(s<=capSq)fill(p,0,0);return;}for(int r=min(mx,rem);r>=1;r--){p.push_back(r);partitions(rem-r,r,p);p.pop_back();}}
using Type=pair<int,int>;
set<vector<Type>> patterns;
void side(vector<vector<Type>>&out,bool plus){for(int a=0;a<=2;a++){out.push_back({plus?Type{a+2,a}:Type{a,a+2}});for(int b=a;b<=2;b++)out.push_back({plus?Type{a+1,a}:Type{a,a+1},plus?Type{b+1,b}:Type{b,b+1}});}}
void genpatterns(){vector<vector<Type>> p,q;side(p,true);side(q,false);for(auto aa:p)for(auto b:q){auto a=aa;a.insert(a.end(),b.begin(),b.end());int m=0;for(auto[x,y]:a)m+=min(x,y);if(m==16-B){sort(a.begin(),a.end());auto v=a;for(auto&[x,y]:v)swap(x,y);sort(v.begin(),v.end());patterns.insert(min(a,v));}}}
vector<Type> ord;vector<set<vector<unsigned>>> prefix;
void frame_rec(int i){if(i==(int)ord.size()){++frames;if(frameidx>=startframe&&frameidx<endframe&&!count_only){vector<int>p;partitions(B,3,p);cerr<<"FRAME "<<frameidx<<" cumulative "<<pass<<" failed "<<fail<<" nodes "<<totalnodes<<"\n";}++frameidx;return;}
 auto [p,q]=ord[i];for(auto a:types[p][q]){Mask m=p>q?a.p:a.q;bool ok=true;for(int j=0;j<N;j++)if((m>>j&1)&&maj[j]==2)ok=false;if(!ok||!push(a))continue;auto key=canon();if(prefix[i].insert(key).second){for(int j=0;j<N;j++)maj[j]+=m>>j&1;frame_rec(i+1);for(int j=0;j<N;j++)maj[j]-=m>>j&1;}undo();}}
int main(int argc,char**argv){if(argc>1)B=atoi(argv[1]);if(argc>2)startframe=atoi(argv[2]);if(argc>3)endframe=atoi(argv[3]);if(argc>4)count_only=true;
 if(B<8||B>16)abort();initperms();genpatterns();for(unsigned i=0;i<64;i++){int r=popcount(i);if(r>=2&&r<=4){caps[sub.size()]=3*r-3;sub.push_back(i);}for(unsigned j=0;j<64;j++)if(!(i&j)){int s=popcount(j);if(r==s&&r>=1&&r<=3)bal[r].push_back({i,j});if(r<=4&&s<=4&&r!=s&&abs(r-s)<=2)types[r][s].push_back({i,j});}}
 if(sub.size()!=50)abort();for(unsigned p=0;p<64;p++)for(unsigned q=0;q<64;q++)if(!(p&q))for(int j=0;j<50;j++){int k=min(popcount(p&sub[j]),popcount(q&sub[j]));if(k)contrib[p*64+q].push_back({j,k});}for(int i=0;i<L;i++)for(int j=i+1;j<L;j++)for(int k=j+1;k<L;k++){Mask a=1u<<i,b=1u<<j,c=1u<<k;pairs[a|b|c]={a|b,a|c,b|c};}
 sr.fill(3);tr.fill(3);for(auto pat:patterns){ord=pat;sort(ord.begin(),ord.end(),[](auto a,auto b){return a.first+a.second>b.first+b.second||(a.first+a.second==b.first+b.second&&a<b);});prefix.clear();prefix.resize(ord.size());capSq=45;for(auto[p,q]:ord)capSq-=p*q;int start=frameidx;frame_rec(0);cerr<<"PATTERN ";for(auto[p,q]:ord)cerr<<p<<q<<" ";cerr<<"FRAMES "<<start<<" "<<frameidx<<"\n";}
 cout<<"B "<<B<<" frames "<<frames<<" common "<<common<<" pass "<<pass<<" fail "<<fail<<" nodes "<<totalnodes<<" paths "<<totalpaths<<" branch "<<totalbranch<<" memo "<<totalmemo<<" beam "<<totalbeam<<" purecalls "<<purecalls<<" purecontr "<<purecontr<<" onepure "<<onepure<<" partial_prune "<<partial_prune<<" single_branches "<<single_branches<<"\n";
 for(auto [p,c]:census){for(auto x:p)cout<<x;for(auto x:c)cout<<" "<<x;cout<<"\n";}if(fail)return 1;}
