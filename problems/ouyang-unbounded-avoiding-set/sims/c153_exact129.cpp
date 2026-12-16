// Adapted from Agent92 abelian5exact92.cpp; exact source kept alongside.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <fstream>
#include <sstream>
#include <functional>
#include <string>
#include <vector>
using namespace std;
// Exact four-word masks extend A92's 128-bit implementation to 256 sites.
struct U {
 array<uint64_t,4>w{};
 U(uint64_t x=0){w[0]=x;}
 explicit operator bool()const{return w[0]||w[1]||w[2]||w[3];}
 friend bool operator==(const U&a,const U&b){return a.w==b.w;}
 friend U operator&(const U&a,const U&b){U c;for(int i=0;i<4;i++)c.w[i]=a.w[i]&b.w[i];return c;}
 friend U operator|(const U&a,const U&b){U c;for(int i=0;i<4;i++)c.w[i]=a.w[i]|b.w[i];return c;}
 friend U operator^(const U&a,const U&b){U c;for(int i=0;i<4;i++)c.w[i]=a.w[i]^b.w[i];return c;}
 friend U operator~(const U&a){U c;for(int i=0;i<4;i++)c.w[i]=~a.w[i];return c;}
 friend U operator-(const U&a,int one){assert(one==1);U c=a;for(int i=0;i<4;i++){uint64_t old=c.w[i];--c.w[i];if(old)break;}return c;}
 U& operator|=(const U&b){for(int i=0;i<4;i++)w[i]|=b.w[i];return *this;}
 U& operator&=(const U&b){for(int i=0;i<4;i++)w[i]&=b.w[i];return *this;}
};
inline U bit(int i){U x;x.w[i/64]=uint64_t(1)<<(i%64);return x;}
inline int pop(const U&b){int s=0;for(auto x:b.w)s+=__builtin_popcountll(x);return s;}
inline int low(const U&b){for(int i=0;i<4;i++)if(b.w[i])return 64*i+__builtin_ctzll(b.w[i]);assert(false);return -1;}
ofstream certificate;
struct State{U one[2],zero[2];};
int n,k,need,minrep,leftmin=0,edgemin=0,comp_p3=-1;U all,nb[2][256];vector<int>S;int addtab[256][256],negtab[256];
int sub(int a,int b){return addtab[a][negtab[b]];}long long nodes,lim=1000000000;bool aborted;State witness;auto start=chrono::steady_clock::now();
inline bool fix(State &z,int t,U one,U zero){if((one&z.zero[t])||(zero&z.one[t])||(one&zero))return false;z.one[t]|=one;z.zero[t]|=zero;return true;}
// all occupied neighbors are at most one; occupied and paired vertices force all other neighbors out.
bool prop(State&z){while(1){State old=z;for(int t=0;t<2;t++){
 U m=all&~z.zero[t];while(m){int i=low(m);m&=m-1;U p=z.one[t^1]&nb[t][i];if(p&&(p&(p-1))){if(!fix(z,t,0,bit(i)))return false;}else if(p&&(z.one[t]&bit(i))){if(!fix(z,t^1,0,nb[t][i]&~p))return false;}}
 }
 int ones=pop(z.one[0])+pop(z.one[1]);int zeros=pop(z.zero[0])+pop(z.zero[1]);if(ones>need||2*n-zeros<need||pop(z.one[0])>need/2||pop(z.zero[1])>n-(need-need/2))return false;

 // Optional analytic envelope: minimum side size and minimum matching edges.
 int avail[2]={n-pop(z.zero[0]),n-pop(z.zero[1])};
 int isol[2]={0,0};
 for(int t=0;t<2;t++){U m=z.one[t];while(m){int i=low(m);m&=m-1;if(!(nb[t][i]&~z.zero[t^1]&all))isol[t]++;}}
 int lower[2]={max(leftmin,edgemin+isol[0]),max(need-need/2,edgemin+isol[1])};
 if(lower[0]+lower[1]>need||avail[0]<lower[0]||avail[1]<lower[1]||isol[0]+isol[1]>need-2*edgemin)return false;
 for(int t=0;t<2;t++){
  if(avail[t]==lower[t]&&!fix(z,t,all&~z.zero[t],0))return false;
  if(pop(z.one[t])==need-lower[t^1]&&!fix(z,t,0,all&~z.one[t]))return false;
 }
 if(edgemin&&isol[0]+isol[1]==need-2*edgemin){
  for(int t=0;t<2;t++){U m=all&~z.zero[t];while(m){int i=low(m);m&=m-1;U p=nb[t][i]&~z.zero[t^1]&all;
   if(!p&&!(z.one[t]&bit(i))){if(!fix(z,t,0,bit(i)))return false;}
   if(p&&!(p&(p-1))&&(z.one[t]&bit(i))){if(!fix(z,t^1,p,0))return false;}
  }}
 }

 // Optional second-moment envelope for complement length-two paths.
 if(comp_p3>=0){
  int p3[2]={0,0};int zd[2][256]={};
  for(int t=0;t<2;t++){U m=all;while(m){int i=low(m);m&=m-1;zd[t][i]=pop(nb[t][i]&z.zero[t^1]);if(z.zero[t]&bit(i))p3[t]+=zd[t][i]*(zd[t][i]-1)/2;}}
  if(p3[0]>comp_p3||p3[1]>comp_p3)return false;
  for(int t=0;t<2;t++){U m=all&~(z.one[t]|z.zero[t]);while(m){int i=low(m);m&=m-1;int extra=0;U opp=nb[t][i]&z.zero[t^1];while(opp){int j=low(opp);opp&=opp-1;extra+=zd[t^1][j];}
   if(p3[t]+zd[t][i]*(zd[t][i]-1)/2>comp_p3||p3[t^1]+extra>comp_p3){if(!fix(z,t,bit(i),0))return false;}
  }}
 }
 if(ones==need){if(!fix(z,0,0,all&~z.one[0])||!fix(z,1,0,all&~z.one[1]))return false;}
 if(2*n-zeros==need){if(!fix(z,0,all&~z.zero[0],0)||!fix(z,1,all&~z.zero[1],0))return false;}
 if(pop(z.one[0])==need/2){if(!fix(z,0,0,all&~z.one[0]))return false;}
 // each label has at least minrep actual edges; test and propagate if exactly enough remain.
 for(int s:S){int poss=0;U a=0,b=0;U m=all&~z.zero[0];while(m){int i=low(m);m&=m-1;int j=sub(i,s);if(!(z.zero[1]&bit(j))){poss++;a|=bit(i);b|=bit(j);}}if(poss<minrep)return false;if(poss==minrep){if(!fix(z,0,a,0)||!fix(z,1,b,0))return false;}}
 if(z.one[0]==old.one[0]&&z.one[1]==old.one[1]&&z.zero[0]==old.zero[0]&&z.zero[1]==old.zero[1])return true;
 }}
struct Slot{U set;int side;bool active;};
// Free vertices adjacent to one fixed occupied vertex are in groups with at most one choice.
// A free-free edge conflicts if either endpoint has a fixed occupied neighbor.
// Disjoint complete bipartite slot conflicts give a valid upper bound.
int bound(const State&z,vector<Slot>&slots,int counts[2]){int ones=pop(z.one[0])+pop(z.one[1]);counts[0]=counts[1]=0;U free[2]={all&~(z.one[0]|z.zero[0]),all&~(z.one[1]|z.zero[1])};U active[2]={0,0};
 for(int t=0;t<2;t++){U m=z.one[t^1];while(m){int i=low(m);m&=m-1;U g=nb[t^1][i]&free[t];if(g){slots.push_back({g,t,true});active[t]|=g;counts[t]++;}}
 m=free[t]&~active[t];while(m){int i=low(m);m&=m-1;slots.push_back({bit(i),t,false});counts[t]++;}}
 int upper=ones+counts[0]+counts[1];if(upper<need)return upper;
 // Degree-sum necessary inequalities on the free induced graph. Each active
 // candidate has no further occupied free neighbors; an inactive has at most one.
 int edgecount=0;U mm=free[0];while(mm){int i=low(mm);mm&=mm-1;edgecount+=pop(nb[0][i]&free[1]);}
 int hist[2][2][7]={};for(const Slot&sl:slots){int d=7;U m=sl.set;while(m){int i=low(m);m&=m-1;d=min(d,pop(nb[sl.side][i]&free[sl.side^1]));}hist[sl.side][0][d]++;hist[sl.side][1][max(0,d-(sl.active?0:1))]++;}
 int pref[2][2][257]={};for(int t=0;t<2;t++)for(int j=0;j<2;j++){int q=0;for(int d=0;d<=6;d++)for(int h=0;h<hist[t][j][d];h++){pref[t][j][q+1]=pref[t][j][q]+d;q++;}}
 int rem=need-ones;bool feasible=false;int amin=max(0,rem-counts[1]),amax=min({counts[0],rem,need/2-pop(z.one[0])});for(int a=amin;a<=amax;a++){int b=rem-a;if(pref[0][1][a]+pref[1][0][b]<=edgecount&&pref[0][0][a]+pref[1][1][b]<=edgecount){feasible=true;break;}}if(!feasible)return need-1;
 // greedily pair slots with complete cross-conflict; any disjoint pairs yield upper bound.
 vector<U> common(slots.size());for(int i=0;i<counts[0];i++){U m=slots[i].set,cm=all;while(m){int a=low(m);m&=m-1;cm&=nb[0][a];}common[i]=cm;}
 vector<char>used(slots.size());for(int i=0;i<counts[0];i++)for(int j=counts[0];j<(int)slots.size();j++)if(!used[j]&&(slots[i].active||slots[j].active)&&!(slots[j].set&~common[i])){used[j]=1;upper--;break;}
 return upper;}
bool dfs(State z){if(++nodes%1000000==0)cerr<<"NODES "<<nodes<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(nodes>lim){aborted=true;return false;}if(!prop(z)){if(certificate)certificate<<"P\n";return false;}U free[2]={all&~(z.one[0]|z.zero[0]),all&~(z.one[1]|z.zero[1])};if(!free[0]&&!free[1]){if(pop(z.one[0])+pop(z.one[1])==need){witness=z;return true;}return false;}
 vector<Slot>slots;int counts[2];int upper=bound(z,slots,counts);if(upper<need){if(certificate)certificate<<"B\n";return false;}
 // pick a constrained vertex, favor active candidates that exclude many free neighbors.
 int best=-1,side=-1,bscore=-1;for(int t=0;t<2;t++){U m=free[t];while(m){int i=low(m);m&=m-1;U near=nb[t][i];int o=pop(near&z.one[t^1]),f=pop(near&free[t^1]);int score=5*f+20*o+2*pop(near&z.zero[t^1]);if(o){int j=low(near&z.one[t^1]);score+=5*pop(nb[t^1][j]&free[t]);}if(score>bscore){bscore=score;best=i;side=t;}}}
 if(certificate)certificate<<"V "<<side<<" "<<best<<"\n";
 State p=z,q=z;p.one[side]|=bit(best);q.zero[side]|=bit(best);if(dfs(p))return true;if(aborted)return false;return dfs(q);}



int main(int argc,char**argv){
 // Usage: N minrep nodecap s0 s1 ...
 if(argc<6)return 2;if(const char*cp=getenv("DENSE_CERT_PATH"))certificate.open(cp);n=atoi(argv[1]);minrep=atoi(argv[2]);lim=atoll(argv[3]);assert(n>0&&n<256);for(int i=4;i<argc;i++)S.push_back(atoi(argv[i]));sort(S.begin(),S.end());assert(S[0]==0&&adjacent_find(S.begin(),S.end())==S.end());k=S.size();assert(k>=2&&k<=6);need=n+1;if(const char*x=getenv("DENSE_LEFT_MIN"))leftmin=atoi(x);if(const char*x=getenv("DENSE_EDGE_MIN"))edgemin=atoi(x);if(const char*x=getenv("DENSE_COMP_P3"))comp_p3=atoi(x);
 for(int a=0;a<n;a++){negtab[a]=(n-a)%n;for(int b=0;b<n;b++)addtab[a][b]=(a+b)%n;}
 all=bit(n)-1;nodes=0;aborted=false;start=chrono::steady_clock::now();
 for(int i=0;i<n;i++){nb[0][i]=nb[1][i]=0;for(int t:S){nb[0][i]|=bit(sub(i,t));nb[1][i]|=bit(addtab[i][t]);}}
 State z={{1,1},{0,0}};bool yes=dfs(z);
 cout<<"n="<<n<<" S=";for(int t:S)cout<<t<<",";cout<<" result="<<(yes?"SAT":aborted?"UNKNOWN":"UNSAT")<<" nodes="<<nodes<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 if(yes){assert(pop(witness.one[0])+pop(witness.one[1])==need);for(int t=0;t<2;t++)for(int i=0;i<n;i++)if(witness.one[t]&bit(i))assert(pop(nb[t][i]&witness.one[t^1])<=1);for(int t=0;t<2;t++){for(int i=0;i<n;i++)if(witness.one[t]&bit(i))cout<<i<<",";cout<<endl;}}
 return yes?1:aborted?3:0;
}
