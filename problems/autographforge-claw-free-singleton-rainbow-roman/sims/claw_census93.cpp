// Exact hereditary extension and individualization-refinement canonical form.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <limits>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t; using Code=uint64_t;
static constexpr int MAXN=11;
struct Graph {int n=0; array<Mask,MAXN> a{};};
static inline int pop(Mask m){return __builtin_popcount((unsigned)m);}
static inline int first(Mask m){assert(m);return __builtin_ctz((unsigned)m);}
static inline Mask low(Mask m){return m&-m;}
static inline Mask full(int n){return (1u<<n)-1;}
Graph decode(int n, Code code){Graph g;g.n=n;int bit=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,bit++)if((code>>bit)&1){g.a[u]|=1u<<v;g.a[v]|=1u<<u;}return g;}
Code encode(const Graph&g,const vector<Mask>& cells){int p[MAXN],i=0;for(Mask s:cells){assert(pop(s)==1);p[i++]=first(s);}assert(i==g.n);Code out=0;int b=0;for(int u=0;u<g.n;u++)for(int v=u+1;v<g.n;v++,b++)if(g.a[p[u]]&(1u<<p[v]))out|=1ull<<b;return out;}
vector<Mask> refine(const Graph&g, vector<Mask> p){
 bool changed=true;while(changed){changed=false;vector<Mask> q;q.reserve(g.n);
  for(Mask cell:p){if(pop(cell)==1){q.push_back(cell);continue;}
   // Signature = vector of counts of neighbors in each current cell;
   // four bits per count suffice for n<=11. Sort within each current cell.
   pair<Code,Mask> sig[MAXN];int z=0;for(Mask s=cell;s;s&=s-1){int v=first(s);Code code=0;for(Mask b:p)code=(code<<4)|pop(g.a[v]&b);sig[z++]={code,low(s)};}
   sort(sig,sig+z);int i=0;while(i<z){int j=i+1;Mask c=sig[i].second;while(j<z&&sig[j].first==sig[i].first){c|=sig[j++].second;}q.push_back(c);i=j;}
  }
  changed=q.size()!=p.size();p=move(q);
 }
 return p;
}
Code canon_rec(const Graph&g,vector<Mask> p){p=refine(g,move(p));if((int)p.size()==g.n)return encode(g,p);int index=-1,best=MAXN+1;for(int i=0;i<(int)p.size();i++){int z=pop(p[i]);if(z>1&&z<best){best=z;index=i;}}assert(index>=0);Mask c=p[index];Code ret=numeric_limits<Code>::max();Mask done=0;
 for(Mask s=c;s;s&=s-1){Mask vbit=low(s);int v=first(s);bool twin=false;for(Mask t=done;t;t&=t-1){Mask wbit=low(t);int w=first(t);if((g.a[v]&~(vbit|wbit))==(g.a[w]&~(vbit|wbit))){twin=true;break;}}if(twin)continue;done|=vbit;
  vector<Mask> q=p;q[index]=vbit;q.insert(q.begin()+index+1,c^vbit);ret=min(ret,canon_rec(g,move(q)));
 }
 return ret;
}
Code canonical(const Graph&g){Mask deg[MAXN]={};for(int v=0;v<g.n;v++)deg[pop(g.a[v])]|=1u<<v;vector<Mask> p;for(int d=0;d<g.n;d++)if(deg[d])p.push_back(deg[d]);return canon_rec(g,move(p));}
bool independent_pair(const Graph&g,Mask s){while(s){int u=first(s);s&=s-1;if(s&~g.a[u])return true;}return false;}
bool valid_extension(const Graph&g,Mask S){
 // The old graph is claw-free. A new claw either centers at the new
 // vertex or has it as one leaf. These tests are exhaustive.
 for(Mask s=S;s;s&=s-1){int u=first(s);if(independent_pair(g,S&~((1u<<u)|g.a[u])))return false;}
 for(Mask s=S;s;s&=s-1){int c=first(s);if(independent_pair(g,g.a[c]&~S))return false;}
 return true;
}
Graph extend(const Graph&g,Mask S){Graph h=g;h.n++;h.a[g.n]=S;for(Mask s=S;s;s&=s-1)h.a[first(s)]|=1u<<g.n;return h;}
bool literal_clawfree(const Graph&g){for(int c=0;c<g.n;c++)for(int a=0;a<g.n;a++)for(int b=a+1;b<g.n;b++)for(int d=b+1;d<g.n;d++)if((g.a[c]&(1u<<a))&&(g.a[c]&(1u<<b))&&(g.a[c]&(1u<<d))&&!(g.a[a]&(1u<<b))&&!(g.a[a]&(1u<<d))&&!(g.a[b]&(1u<<d)))return false;return true;}
bool connected(const Graph&g){Mask S=1;for(int i=0;i<g.n;i++){Mask T=S;for(Mask s=S;s;s&=s-1)T|=g.a[first(s)];if(S==T)break;S=T;}return S==full(g.n);}
bool two_connected(const Graph&g){if(g.n<3)return false;for(int u=0;u<g.n;u++){Mask T=full(g.n)&~(1u<<u),S=low(T);for(int i=0;i<g.n;i++){Mask Q=S;for(Mask s=S;s;s&=s-1)Q|=g.a[first(s)]&T;if(S==Q)break;S=Q;}if(S!=T)return false;}return true;}
struct Values {int r,rom,dr;};
Values values(const Graph&g){const Mask all=full(g.n);array<Mask,1<<MAXN> un{},twice{};array<uint8_t,1<<MAXN> size{};for(unsigned s=1;s<=all;s++){Mask t=s&(s-1),a=g.a[first(s)];un[s]=un[t]|a;twice[s]=twice[t]|(un[t]&a);size[s]=size[t]+1;}
 int rom=g.n,r=g.n,dr=3*g.n;
 // A Roman label is determined by its 2-set and forced uncovered 1s.
 for(unsigned a=0;a<=all;a++)rom=min(rom,2*size[a]+pop(all&~(a|un[a])));
 // For each red set, every vertex outside it and its neighborhood is
 // forced blue. Enumerate all remaining blue choices exactly.
 for(unsigned a=0;a<=all;a++){Mask need=all&~(a|un[a]);if(size[a]+size[need]>=r)continue;Mask free=all&~(a|need);for(Mask s=free;;s=(s-1)&free){Mask b=need|s;int w=size[a]+size[b];if(w<r&&(Mask)(a|b|un[b])==all)r=w;if(!s)break;}}
 // Exact double Roman optimum: choose 3-set a and disjoint 2-set b.
 // Every remaining vertex that is not zero-eligible is forced to 1;
 // such a vertex must have at least one 2/3-neighbor. No need for a
 // theorem eliminating 1s, and no search over impossible 1 choices.
 for(unsigned a=0;a<=all;a++){int ca=3*size[a];if(ca>=dr)continue;Mask free=all&~a;for(Mask b=free;;b=(b-1)&free){int cab=ca+2*size[b];if(cab<dr){Mask forced=all&~(a|b|un[a]|twice[b]);if(!(forced&~(un[a]|un[b])))dr=min(dr,cab+size[forced]);}if(!b)break;}}
 return {r,rom,dr};
}
// Independent label-by-label recursion, pruned only by weight. Used
// for every violating representative (not used to generate the census).
int literal_opt(const Graph&g,int mode){array<int,MAXN> label{};int best=(mode==2?3:1)*g.n;auto go=[&](auto&&self,int i,int w)->void{if(w>=best)return;if(i<g.n){for(int c=0;c<=(mode==2?3:2);c++){label[i]=c;self(self,i+1,w+(mode==0?(c!=0):c));}return;}for(int v=0;v<g.n;v++){if(mode!=2&&label[v]!=0)continue;if(mode==2&&label[v]>=2)continue;int cnt[4]={};for(Mask s=g.a[v];s;s&=s-1)cnt[label[first(s)]]++;if(mode==0&&(!cnt[1]||!cnt[2]))return;if(mode==1&&!cnt[2])return;if(mode==2){if(label[v]==0&&!cnt[3]&&cnt[2]<2)return;if(label[v]==1&&!cnt[2]&&!cnt[3])return;}}best=w;};go(go,0,0);return best;}
string edges(const Graph&g){string out;for(int u=0;u<g.n;u++)for(int v=u+1;v<g.n;v++)if(g.a[u]&(1u<<v))out+=to_string(u)+"-"+to_string(v)+",";return out;}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):9;assert(1<=maxn&&maxn<=MAXN);vector<Code> parents{0};for(int n=1;n<=maxn;n++){
 if(n>1){unordered_set<Code> children;children.reserve(parents.size()*10);uint64_t valid=0,all=(1ull<<(n-1))-1;for(Code c:parents){Graph g=decode(n-1,c);for(Mask S=1;S<=all;S++){if(!valid_extension(g,S))continue;valid++;Graph h=extend(g,S);assert(literal_clawfree(h));children.insert(canonical(h));}}parents.assign(children.begin(),children.end());sort(parents.begin(),parents.end());cerr<<"n="<<n<<" valid labeled extensions="<<valid<<" distinct="<<parents.size()<<"\n";}
 uint64_t badR=0,badD=0,badBoth=0,badR2=0,badD2=0;int maxR=-100,maxD=-100;for(Code c:parents){Graph g=decode(n,c);assert(connected(g)&&literal_clawfree(g));assert(canonical(g)==c);Values v=values(g);int a=v.r-v.rom-1,b=7*v.r-5*v.dr-6;maxR=max(maxR,a);maxD=max(maxD,b);if(a>0&&b>0)badBoth++;if(a>0||b>0){assert(literal_opt(g,0)==v.r&&literal_opt(g,1)==v.rom&&literal_opt(g,2)==v.dr);bool tc=two_connected(g);badR2+=(a>0&&tc);badD2+=(b>0&&tc);cout<<"bad code="<<c<<" n="<<n<<" r="<<v.r<<" R="<<v.rom<<" dR="<<v.dr<<" two_connected="<<tc<<" edges="<<edges(g)<<"\n";}if(a>0){if(!badR)cout<<"first touch191 violation n="<<n<<" code="<<c<<" edges="<<edges(g)<<" r="<<v.r<<" R="<<v.rom<<" dR="<<v.dr<<"\n";badR++;}if(b>0){if(!badD)cout<<"first touch64 violation n="<<n<<" code="<<c<<" edges="<<edges(g)<<" r="<<v.r<<" R="<<v.rom<<" dR="<<v.dr<<"\n";badD++;}}
 cout<<"n="<<n<<" count="<<parents.size()<<" max(r-R-1)="<<maxR<<" max(7r-5DR-6)="<<maxD<<" bad191="<<badR<<" bad64="<<badD<<" badBoth="<<badBoth<<" bad191_2connected="<<badR2<<" bad64_2connected="<<badD2<<"\n"<<flush;
 }
}
