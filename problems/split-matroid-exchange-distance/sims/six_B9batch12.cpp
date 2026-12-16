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
using Mask=unsigned; constexpr int N=6,L=13,ALL=(1<<L);
using State=array<Mask,N>;
struct Hash {template<class C> size_t operator()(const C&a)const{size_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct Label{unsigned p,q;};
vector<Label> bal[4],sh,th,tl,labels;vector<unsigned> sub;
array<int,50> caps; // 15+20+15
array<int,N> sr,tr; array<int,50> cc;
map<vector<int>,array<long long,4>> census;
set<vector<unsigned>> seen_profiles,seen_frames;
long long totalnodes=0,totalpaths=0,totalbranch=0,totalmemo=0;
long long pass=0,fail=0,common=0,frames=0;
long long nodes=0; int node_limit=100000; int startframe=0,endframe=1000000,frameidx=0;
array<Mask,3> pairs[ALL];Mask owner[ALL];bool good[ALL],bad[ALL];
State X,Y; vector<Mask> F;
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
// Deliberately separate literal replay from pair-owner implication and search.
vector<int> literal(Mask x){vector<int>v;for(int j=0;j<L;j++)if(x>>j&1)v.push_back(j);return v;}
vector<int> diff(const vector<int>&a,const vector<int>&b){vector<int>v;set_difference(a.begin(),a.end(),b.begin(),b.end(),back_inserter(v));return v;}
void replay(const Path&p){State s=p.rev?Y:X;const State&t=p.rev?X:Y;vector<Mask>unk;for(auto z:p.s){vector<int>ch;for(int i=0;i<N;i++){auto a=literal(z[i]);if(a.size()!=3||find(F.begin(),F.end(),z[i])!=F.end())abort();if(z[i]!=s[i])ch.push_back(i);bool certified=find(X.begin(),X.end(),z[i])!=X.end()||find(Y.begin(),Y.end(),z[i])!=Y.end();for(auto f:F)if(a.size()-diff(a,literal(f)).size()>=2)certified=true;if(!certified&&find(unk.begin(),unk.end(),z[i])==unk.end())unk.push_back(z[i]);}if(ch.size()!=2)abort();int i=ch[0],j=ch[1];auto a=literal(s[i]),b=literal(s[j]),c=literal(z[i]),d=literal(z[j]);auto v=diff(a,c),w=diff(b,d);if(v.size()!=1||w.size()!=1||diff(c,a)!=w||diff(d,b)!=v)abort();s=z;}int g=0,f=0;for(int i=0;i<N;i++){auto a=literal(s[i]),b=literal(t[i]);g+=a.size()-diff(a,b).size();f+=a==b;}if(!((f>0&&(int)p.s.size()<=3*f)||g>=(int)p.s.size()+3))abort();auto u=p.unk;sort(u.begin(),u.end());sort(unk.begin(),unk.end());if(u!=unk)abort();}
bool prove(){++totalnodes;if(++nodes>node_limit)return false;vector<Mask>key=F;sort(key.begin(),key.end());if(memo.contains(key)){++totalmemo;return true;}Path p=direct();if(p.s.empty())return false;replay(p);++totalpaths;for(auto t:p.unk){++totalbranch;if(!add(t))abort();bool ok=prove();pop();if(!ok)return false;}memo.insert(move(key));return true;}
// Canonicalize over all 720 simultaneous row permutations. No source/target reversal needed.
vector<unsigned> canon(){array<int,N>p{0,1,2,3,4,5};vector<unsigned>best;do{vector<unsigned>v;for(auto a:labels){unsigned x=0,y=0;for(int i=0;i<N;i++){if(a.p>>i&1)x|=1u<<p[i];if(a.q>>i&1)y|=1u<<p[i];}v.push_back(x*64+y);}sort(v.begin(),v.end());if(best.empty()||v<best)best=move(v);}while(next_permutation(p.begin(),p.end()));return best;}
void solve(const vector<int>&part){for(int i=0;i<N;i++)if(sr[i]||tr[i])abort();X={};Y={};for(int l=0;l<(int)labels.size();l++)for(int i=0;i<N;i++){if(labels[l].p>>i&1)X[i]|=1u<<l;if(labels[l].q>>i&1)Y[i]|=1u<<l;}
 for(int i=0;i<N;i++){int drop=0;for(auto a:labels)drop+=min(popcount(a.p),popcount(a.q))-min(popcount(a.p&~(1u<<i)),popcount(a.q&~(1u<<i)));if(drop<4)abort();}for(int j=0;j<50;j++){int c=0;for(auto a:labels)c+=min(popcount(a.p&sub[j]),popcount(a.q&sub[j]));if(c>caps[j])abort();}
 auto&cnt=census[part];++cnt[0];for(int i=0;i<N;i++){if(popcount(X[i])!=3||popcount(Y[i])!=3||(X[i]&Y[i]))abort();for(int j=0;j<N;j++)if(X[i]==Y[j]){++common;++cnt[1];return;}}
 ++cnt[2];
 // Keep actual labels, not canonical representative; the key only deduplicates isomorphic inputs.
 for(auto t:X)good[t]=true;for(auto t:Y)good[t]=true;memo.clear();nodes=0;bool ok=prove();if(!F.empty())abort();for(auto t:X)good[t]=false;for(auto t:Y)good[t]=false;
 if(ok){++pass;++cnt[3];}else{++fail;cerr<<"FAIL X";for(auto t:X)cerr<<" "<<t;cerr<<" Y";for(auto t:Y)cerr<<" "<<t;cerr<<" nodes "<<nodes<<"\n";}
 if((pass+fail)%50000==0)cerr<<"proofs "<<pass<<" failed "<<fail<<" nodes "<<totalnodes<<"\n";
}
bool push(Label a){for(int i=0;i<N;i++)if(((a.p>>i&1)&&sr[i]==0)||((a.q>>i&1)&&tr[i]==0))return false;for(int j=0;j<50;j++)if(cc[j]+min(popcount(a.p&sub[j]),popcount(a.q&sub[j]))>caps[j])return false;for(int i=0;i<N;i++){sr[i]-=a.p>>i&1;tr[i]-=a.q>>i&1;}for(int j=0;j<50;j++)cc[j]+=min(popcount(a.p&sub[j]),popcount(a.q&sub[j]));labels.push_back(a);return true;}
void undo(){auto a=labels.back();labels.pop_back();for(int i=0;i<N;i++){sr[i]+=a.p>>i&1;tr[i]+=a.q>>i&1;}for(int j=0;j<50;j++)cc[j]-=min(popcount(a.p&sub[j]),popcount(a.q&sub[j]));}
void fill(const vector<int>&p,int pos,int start){if(pos==(int)p.size()){solve(p);return;}int r=p[pos];for(int j=start;j<(int)bal[r].size();j++)if(push(bal[r][j])){fill(p,pos+1,pos+1<(int)p.size()&&p[pos+1]==r?j:0);undo();}}
void partitions(int rem,int mx,vector<int>&p){if(!rem){int s=0;for(int r:p)s+=r*r;if(s<=25)fill(p,0,0);return;}for(int r=min(mx,rem);r>=1;r--){p.push_back(r);partitions(rem-r,r,p);p.pop_back();}}
int main(int argc,char**argv){if(argc>1)startframe=atoi(argv[1]);if(argc>2)endframe=atoi(argv[2]);for(unsigned i=1;i<64;i++){int r=popcount(i);if(r>=2&&r<=4){caps[sub.size()]=3*r-3;sub.push_back(i);}for(unsigned j=1;j<64;j++)if(!(i&j)){int s=popcount(j);if(r==s&&r<=3)bal[r].push_back({i,j});if(r==3&&s==2)sh.push_back({i,j});if(r==2&&s==3)th.push_back({i,j});if(r==1&&s==2)tl.push_back({i,j});}}
 if(sub.size()!=50)abort();for(int i=0;i<L;i++)for(int j=i+1;j<L;j++)for(int k=j+1;k<L;k++){Mask a=1u<<i,b=1u<<j,c=1u<<k;pairs[a|b|c]={a|b,a|c,b|c};}
 sr.fill(3);tr.fill(3);if(!push({7,24}))abort();for(auto a:sh)if(push(a)){for(auto b:th)if(push(b)){for(auto c:tl)if(push(c)){bool ok=true;for(int r=0;r<N;r++){int z=0;for(int l=0;l<4;l++)z+=((l<2?labels[l].p:labels[l].q)>>r)&1;if(z>2)ok=false;}if(ok){++frames;auto key=canon();if(seen_frames.insert(key).second){if(frameidx>=startframe&&frameidx<endframe){vector<int>p;partitions(9,3,p);cerr<<"FRAME "<<frameidx<<" cumulative "<<pass<<" failed "<<fail<<" nodes "<<totalnodes<<"\n";}++frameidx;}}undo();}undo();}undo();}undo();
 cout<<"frames "<<frames<<" common "<<common<<" canonical_frames "<<seen_frames.size()<<" pass "<<pass<<" fail "<<fail<<" nodes "<<totalnodes<<" paths "<<totalpaths<<" branch "<<totalbranch<<" memo "<<totalmemo<<"\n";
 for(auto [p,c]:census){for(auto x:p)cout<<x;for(auto x:c)cout<<" "<<x;cout<<"\n";}if(fail)return 1;}
