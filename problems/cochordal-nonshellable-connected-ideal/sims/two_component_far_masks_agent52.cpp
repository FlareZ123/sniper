#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
int pc(unsigned x){return __builtin_popcount(x);}
int ebit[4][4]; int ep[6],eq[6];
int mark_edges(int m){int z=0; for(int e=0;e<6;e++)if((m>>ep[e]&1)&&(m>>eq[e]&1))z|=1<<e;return z;}
int comp(int E,int s){for(int old=-1;old!=s;){old=s;for(int e=0;e<6;e++)if(E>>e&1){int q=(1<<ep[e])|(1<<eq[e]);if(s&q)s|=q;}}return s;}
int nonbridge(int T){int z=0;for(int e=0;e<6;e++)if(T>>e&1)if(comp(T^(1<<e),1<<ep[e])>>eq[e]&1)z|=1<<e;return z;}
int verts(int E){int z=0;for(int e=0;e<6;e++)if(E>>e&1)z|=(1<<ep[e])|(1<<eq[e]);return z;}
struct Abstract {int T,I,V[2],good;};
// State bits: active marked vertices 0..3; active colors 4..9; active mixed states at far coordinates 10..17.
int activate(int st,int marks,int colors,int m0,int m1){return st|marks|(colors<<4)|(m0<<10)|(m1<<14);}
bool seed_search(const Abstract &a,int target,int st,unordered_map<int,bool>&memo){
 int old=st&15,co=(st>>4)&63,ms[2]={(st>>10)&15,(st>>14)&15};
 if((co&target)==target){
   // The remaining colors are bridges. Require the old labels in each marked
   // component to be joined by active colors; otherwise starting two separate
   // pieces might block a first use of an unactivated bridge.
   bool ok=true;int vv=old;while(vv){int C=comp(a.T,vv&-vv),A=C&old;vv&=~C;if((comp(co,A&-A)&A)!=A)ok=false;}if(ok)return true;
 }
 if(auto it=memo.find(st);it!=memo.end())return it->second;
 // A known good fiber can be shelled from scratch, or saturated from an active mixed state.
 for(int p=0;p<4;p++)if((a.good>>p&1)&&(!(old>>p&1)||((ms[0]|ms[1])>>p&1))){int bit=1<<p;int ns=activate(st,bit,0,bit,bit);if(ns!=st&&seed_search(a,target,ns,memo))return memo[st]=true;}
 // Every nontrivial vertical component at a far coordinate has some horizontal contact.
 for(int i=0;i<2;i++){
   int vv=verts(a.V[i]);while(vv){int C=comp(a.V[i],vv&-vv);vv&=~C;if(!(old&C)){int ns=activate(st,C,a.V[i]&mark_edges(C),i==0?C:0,i==1?C:0);if(seed_search(a,target,ns,memo))return memo[st]=true;}}
   // Ordinary legal vertical triangle steps at a coordinate.
   for(int e=0;e<6;e++)if(a.V[i]>>e&1){int M=(1<<ep[e])|(1<<eq[e]);int n=pc(M&old),m=pc(M&ms[i]);if((n==1&&m==1)||(n==2&&(m==2||((co>>e&1)&&m>=1)))){int ns=activate(st,M,1<<e,i==0?M:0,i==1?M:0);if(ns!=st&&seed_search(a,target,ns,memo))return memo[st]=true;}}
 }
 // Marked-only triangles.
 for(int p=0;p<4;p++)if(a.I>>p&1){int M=15^(1<<p),E=mark_edges(M);int n=pc(M&old),m=pc(E&co);if((n==2&&m>=1)||(n==3&&m>=2)){int ns=activate(st,M,E,0,0);if(ns!=st&&seed_search(a,target,ns,memo))return memo[st]=true;}}
 return memo[st]=false;
}
unordered_map<uint64_t,bool> cache;
bool shell_test(Abstract a){
 int F=0;for(int i=0;i<4;i++)if(a.I>>i&1)F|=mark_edges(15^(1<<i));
 int NB=nonbridge(a.T),ex=NB&~F;
 if(!ex)return true; // bridge/block (or forest) lemma
 // One good endpoint on a single uncovered cycle is enough by the rank-one seed lemma.
 if(!a.I && pc(NB)-pc(verts(NB))+1==1 && (a.good&verts(NB)))return true;
 if(pc(a.I)==1){if(a.good&a.I)return true;if(pc(ex)<=2&&(a.good&verts(ex)))return true;}
 if(pc(a.I)==2 && (a.good&verts(ex)))return true;
 if(!a.I && pc(a.good&verts(NB))>=pc(verts(NB))-2)return true;
 uint64_t key=a.T|(uint64_t(a.I)<<6)|(uint64_t(a.V[0])<<10)|(uint64_t(a.V[1])<<16)|(uint64_t(a.good)<<22);
 if(auto it=cache.find(key);it!=cache.end())return it->second;
 unordered_map<int,bool> memo;
 return cache[key]=seed_search(a,NB|F,0,memo);
}
struct Mask {int C0,single,n[2],m0,mb,mc;};
int region[2]={7,56};
int nearbit(int j){return 1<<(3*j);}
int farbit(int j,int single){return 1<<(3*j+((single>>j&1)?0:1));}
int rootmask(int v,int C0){return (v==0?1:0)|(v==3?2:0)|((C0>>v&1)?4:0);}
// Connected transversals using complete H branches as units; all such witnesses lift.
bool two_transversal(const Mask &a,const int h[7]){
 int adj[6]={2,5,10,4,0,0};int hit[6];for(int i=0;i<4;i++)hit[i]=rootmask(i,a.C0);
 for(int j=0;j<2;j++){int k=4+j;hit[k]=0;for(int i=0;i<4;i++)if(h[i]&region[j]){adj[i]|=1<<k;adj[k]|=1<<i;}for(int i=4;i<7;i++)if(h[i]&region[j])hit[k]|=1<<(i-4);}
 auto ok=[&](int M){int R=0;for(int i=0;i<6;i++)if(M>>i&1)R|=hit[i];if(R!=7)return false;int S=M&-M;for(int old=-1;old!=S;){old=S;for(int i=0;i<6;i++)if(S>>i&1)S|=adj[i]&M;}return S==M;};
 for(int M=1;M<32;M++)if(ok(M)&&ok(63^M))return true;return false;
}
// Only forced endpoint/core edges are used; no fictitious coincidence of internal attachments.
bool small_transversal(const Mask &a,const int h[7]){
 int adj[8]={2,5,10,4,0,0,0,0},hit[8]={};int n=4;for(int i=0;i<4;i++)hit[i]=rootmask(i,a.C0);
 for(int j=0;j<2;j++)for(int x=0;x<((a.single>>j&1)?1:2);x++){int bit=1<<(3*j+x);int k=n++;for(int i=0;i<4;i++)if(h[i]&bit){adj[i]|=1<<k;adj[k]|=1<<i;}for(int i=4;i<7;i++)if(h[i]&bit)hit[k]|=1<<(i-4);}
 for(int i=0;i<n;i++){if(hit[i]==7)return true;for(int j=0;j<n;j++)if(adj[i]>>j&1){if((hit[i]|hit[j])==7)return true;for(int k=j+1;k<n;k++)if((adj[i]>>k&1)&&((hit[i]|hit[j]|hit[k])==7))return true;}}return false;
}
bool admissible(int S,const int h[7],int C0,int single,int del){
 int m=0,hh=0,root=0;int adj[6]={2,5,10,4,0,0}; // P path + remaining H branches
 for(int j=0;j<2;j++){int live=region[j]&~del;if((single>>j&1)&&del==nearbit(j))continue;int q=4+j;m|=1<<q;for(int i=0;i<4;i++)if(h[i]&live){adj[i]|=1<<q;adj[q]|=1<<i;}for(int i=4;i<7;i++)if(h[i]&live)root|=1<<(i-4);}
 for(int i=0;i<4;i++)if(S>>i&1)root|=rootmask(i,C0);if(root!=7)return false;
 m|=S;hh=m&-m;for(int old=-1;old!=hh;){old=hh;for(int i=0;i<6;i++)if(hh>>i&1)hh|=adj[i]&m;}return hh==m;
}
int vertical(int del,const int h[7],const Mask &a){int E=0;for(int e=0;e<6;e++)if(admissible(15^((1<<ep[e])|(1<<eq[e])),h,a.C0,a.single,del))E|=1<<e;return E;}
// If endpoint 3 has a repeated color, exact one-private-root theorem applies.
bool endpoint3_cannot_bad(const Mask &a,const int h[7]){
 for(int j=0;j<2;j++){
 int W=(h[0]|h[1]|h[2])&region[j], R=h[5]&region[j];
 int n=nearbit(j),f=farbit(j,a.single);
 if(!((W==n&&R==f)||(W==f&&R==n)))return true;
 }return false;
}
uint64_t total=0,degpass=0,disjointpass=0,smallpass=0,repeatpass=0,tested=0,unsolved=0,unsolvedT=0;
struct Rem {Mask a;int I,V0,V1,E,T,good;};
vector<Rem> leftovers;
void test(Mask a){++total;int h[7]={a.m0,0,0,0,0,a.mb,a.mc};for(int j=0;j<2;j++){for(int p=1;p<4;p++)if(a.n[j]>>p&1)h[p]|=nearbit(j);h[4]|=farbit(j,a.single);}
 // Core-to-H degree at each forced endpoint; for an internal region we never conflate vertices.
 for(int j=0;j<2;j++)for(int x=0;x<((a.single>>j&1)?1:2);x++){int bit=1<<(3*j+x),d=(a.single>>j&1)?0:1;for(int i=0;i<7;i++)if(h[i]&bit)++d;if(d>5)return;}
 for(int p=1;p<4;p++){int d=(p==3?2:2)+(a.C0>>p&1)+pc(h[p]);if(d>5)return;}
 ++degpass;
 // Each H branch misses at least one root, and no disjoint pair of connected transversals using whole branches.
 for(int j=0;j<2;j++)if((h[5]&region[j])&&(h[6]&region[j]))return;
 if(two_transversal(a,h))return;++disjointpass;
 if(small_transversal(a,h))return;++smallpass;
 int V0=vertical(farbit(0,a.single),h,a), V1=vertical(farbit(1,a.single),h,a), E=vertical(0,h,a);
 if(!((V0&V1)&(ebit[0][1]|ebit[0][2]|ebit[0][3])))return;
 ++repeatpass;
 int I=0,F=0;for(int p=0;p<4;p++)if(admissible(1<<p,h,a.C0,a.single,0)){I|=1<<p;F|=mark_edges(15^(1<<p));}
 int T0=V0|V1|F,T1=(E&~(ebit[0][1]|ebit[0][2]|ebit[0][3]))|T0,extra=T1^T0;
 bool bad=false;
 for(int add=extra;;add=(add-1)&extra){int T=T0|add,NB=nonbridge(T);int repeated=V0&V1; // known repeats, plus unknown nonbridge uncovered colors after free collapses
 repeated|=NB&~(V0|V1|F);int good=0;if((repeated&(ebit[3][0]|ebit[3][1]|ebit[3][2]))&&endpoint3_cannot_bad(a,h))good|=8;
 ++tested;if(!shell_test({T,I,{V0,V1},good})){++unsolvedT;bad=true;leftovers.push_back({a,I,V0,V1,E,T,good});}if(add==0)break;}
 if(bad)++unsolved;
}
int main(){int e=0;for(int p=0;p<4;p++)for(int q=p+1;q<4;q++){ebit[p][q]=ebit[q][p]=1<<e;ep[e]=p;eq[e]=q;++e;}
 for(int C0=1;C0<16;C0++)if(pc(C0)<=3&&C0!=1&&C0!=8)for(int single=0;single<3;single++){
 int reg=0;for(int j=0;j<2;j++)reg|=(single>>j&1)?nearbit(j):region[j];
 vector<int> L0,Lb,Lc;for(int m=reg;;m=(m-1)&reg){if(pc(m)<=3-(C0&1))L0.push_back(m);if(pc(m)<=2)Lb.push_back(m);if(pc(m)<=3-pc(C0))Lc.push_back(m);if(!m)break;}
 for(int n0=2;n0<16;n0+=2)for(int n1=2;n1<16;n1+=2)for(int m0:L0)for(int mb:Lb)for(int mc:Lc)test({C0,single,{n0,n1},m0,mb,mc});}
 cerr<<"total "<<total<<" degree "<<degpass<<" disjoint "<<disjointpass<<" small "<<smallpass<<" repeated "<<repeatpass<<" T "<<tested<<" unsolved masks "<<unsolved<<" unresolved T "<<unsolvedT<<" cache "<<cache.size()<<"\n";
 for(const auto&r:leftovers){const auto&a=r.a;cout<<a.C0<<' '<<a.single<<' '<<a.n[0]<<' '<<a.n[1]<<' '<<a.m0<<' '<<a.mb<<' '<<a.mc<<' '<<r.I<<' '<<r.V0<<' '<<r.V1<<' '<<r.E<<' '<<r.T<<' '<<r.good<<'\n';}
}
