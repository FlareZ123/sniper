#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;using Mask=uint16_t;using Face=vector<int>;
struct Poly{int n;vector<Face> F;Mask adj[12]={};};
vector<Poly>T[10];
struct Facet{Mask U;vector<Face> cycles;vector<Mask> faces;Mask adj[12]={};};
int N,K,FULL;long long nodes,leaves,nonSimple,pruned,limit;bool halted;
vector<Facet> stackF;int ridgeCount[4096]={};Mask globalKnown[12],globalEdge[12];Mask seenV;int maxfacets;
int pc(Mask m){return __builtin_popcount((unsigned)m);}int first(Mask m){return __builtin_ctz((unsigned)m);}
Mask mask(const Face&f){Mask m=0;for(int x:f)m|=1<<x;return m;}
Facet transform(const Poly&p,const vector<int>&lab){Facet f;f.U=mask(lab);for(auto&c:p.F){Face d;for(int x:c)d.push_back(lab[x]);f.cycles.push_back(d);f.faces.push_back(mask(d));for(int k=0;k<(int)d.size();k++){int a=d[k],b=d[(k+1)%d.size()];f.adj[a]|=1<<b;f.adj[b]|=1<<a;}}return f;}
void push(Facet f){for(Mask m:f.faces)ridgeCount[m]++;stackF.push_back(move(f));}
void pop(){for(Mask m:stackF.back().faces)ridgeCount[m]--;stackF.pop_back();}
bool faceOf(const Facet&f,Mask m){int c=pc(m);if(c<=1)return true;if(c==2){int a=first(m),b=first(m^(1<<a));return f.adj[a]>>b&1;}return find(f.faces.begin(),f.faces.end(),m)!=f.faces.end();}
bool compatibleU(Mask U){for(auto&f:stackF){Mask I=f.U&U;if(I==f.U||I==U)return false;if(!faceOf(f,I))return false;if(pc(I)>=3&&ridgeCount[I]>=2)return false;}return true;}
vector<Mask> vertexMasks(int idx,Mask R,Mask seen){vector<Mask>ans;Mask O=FULL^stackF[idx].U,unused=FULL^seen;for(Mask S=O;;S=(S-1)&O){Mask U=S|R;int n=pc(U);if(n>=6&&n<=K){Mask novel=U&unused;int q=pc(novel);Mask want=0,x=unused;for(int j=0;j<q;j++){want|=x&-x;x&=x-1;}if(novel==want&&compatibleU(U))ans.push_back(U);}if(!S)break;}return ans;}
void rebuild(){fill(globalKnown,globalKnown+12,0);fill(globalEdge,globalEdge+12,0);seenV=0;for(auto&f:stackF){seenV|=f.U;for(Mask s=f.U;s;s&=s-1){int v=first(s);globalKnown[v]|=f.U^(1<<v);globalEdge[v]|=f.adj[v];}}}
// A completed boundary is accepted only with one of three geometric obstructions.
long long simpleCount,closureCount,sectionCount,perspectiveCount,unresolvedCount;
bool closureCertificate(){
 int h[12]={};Mask special[12]={};
 for(auto&f:stackF)for(int v=0;v<N;v++)if(f.U>>v&1)h[v]++;
 for(int v=0;v<N;v++)if(h[v]<4||h[v]>6)return false;
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(globalEdge[a]>>b&1){
  int t=0;for(auto&f:stackF)if((f.U>>a&1)&&(f.U>>b&1))t++;
  if(t==4){special[a]|=1<<b;special[b]|=1<<a;}
 }
 Mask trivial=0;for(int v=0;v<N;v++)if(h[v]==4)trivial|=1<<v;
 for(auto&f:stackF){Mask S=f.U|trivial,old=0;while(S!=old){old=S;for(int v=0;v<N;v++)if(pc(special[v]&S)>=h[v]-4)S|=1<<v;}if(S==FULL)return true;}
 return false;
}
bool complete4(Mask U){if(pc(U)!=4)return false;for(Mask m=U;m;m&=m-1){int v=first(m);if((globalEdge[v]&U)!=(U^(1<<v)))return false;}return true;}
bool sectionBlock(Mask U){if(!complete4(U))return false;for(Mask m=U;m;m&=m-1)if(ridgeCount[U^(m&-m)]!=2)return false;for(auto&f:stackF)if((f.U&U)==U)return false;return true;}
bool sectionCertificate(){if(N!=12)return false;for(Mask A=1;A<=FULL;A++)if((A&1)&&sectionBlock(A)){
 Mask R=FULL^A;for(Mask B=R;B;B=(B-1)&R)if((B&(R&-R))&&sectionBlock(B)&&sectionBlock(R^B))return true;
 }return false;}
bool perspectivePartition(Mask A,Mask B,Mask C){
 if(!complete4(A)||!complete4(B)||!complete4(C))return false;
 int row[3][4],k=0;for(Mask s=A;s;s&=s-1){int v=first(s);Mask b=globalEdge[v]&B,c=globalEdge[v]&C;if(pc(b)!=1||pc(c)!=1)return false;row[0][k]=v;row[1][k]=first(b);row[2][k]=first(c);k++;}
 for(int g=0;g<3;g++){Mask u=0;for(int i=0;i<4;i++)u|=1<<row[g][i];if(pc(u)!=4)return false;}
 for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){
  Mask V=0;for(int j=0;j<4;j++)V|=1<<row[b][j];
  for(int i=0;i<4;i++)if((globalEdge[row[a][i]]&V)!=(1<<row[b][i]))return false;
  // Every two matching edges are contained in a quadrilateral face.
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
   Mask Q=(1<<row[a][i])|(1<<row[a][j])|(1<<row[b][i])|(1<<row[b][j]);if(ridgeCount[Q]!=2)return false;
  }
 }
 return true;
}
bool perspectiveCertificate(){if(N!=12)return false;for(Mask A=1;A<=FULL;A++)if((A&1)&&complete4(A)){
 Mask R=FULL^A;for(Mask B=R;B;B=(B-1)&R)if((B&(R&-R))&&perspectivePartition(A,B,R^B))return true;
 }return false;}
void report(){rebuild();if(seenV!=FULL)return;int e=0;bool simple=true;for(int i=0;i<N;i++){int d=pc(globalEdge[i]);if(d<4)return;if(d!=4)simple=false;e+=d;}e/=2;int R=0;for(int m=0;m<=FULL;m++)if(ridgeCount[m]){if(ridgeCount[m]!=2)return;R++;}if(N-e+R-(int)stackF.size()!=0)return;leaves++;maxfacets=max(maxfacets,(int)stackF.size());if(simple){simpleCount++;return;}nonSimple++;
 if(closureCertificate()){closureCount++;return;}if(sectionCertificate()){sectionCount++;return;}if(perspectiveCertificate()){perspectiveCount++;return;}
 unresolvedCount++;cerr<<"UNRESOLVED n "<<N<<" K "<<K<<" facets "<<stackF.size()<<"\n";for(auto&f:stackF){cerr<<" facet "<<f.U<<":";for(Mask m:f.faces)cerr<<" "<<m;cerr<<"\n";}
}
void dfs(){if(halted)return;nodes++;if(limit&&nodes>limit){halted=true;return;}if(nodes%1000000==0)cerr<<"progress "<<nodes<<" leaves "<<leaves<<" ns "<<nonSimple<<" depth "<<stackF.size()<<"\n";
 rebuild();Mask seen=seenV;int best=-1,besti=-1;vector<Mask>BU;Face cycle;size_t bs=1000000;
 for(int i=0;i<(int)stackF.size();i++)for(int j=0;j<(int)stackF[i].faces.size();j++)if(ridgeCount[stackF[i].faces[j]]==1){Mask R=stackF[i].faces[j];auto U=vertexMasks(i,R,seen);if(U.empty()){pruned++;return;}if(U.size()<bs){bs=U.size();best=i;besti=j;BU=move(U);cycle=stackF[i].cycles[j];}}
 if(best<0){report();return;}Mask R=mask(cycle);int k=cycle.size();Mask known[12],edge[12];copy(globalKnown,globalKnown+12,known);copy(globalEdge,globalEdge+12,edge);
 for(Mask U:BU){if(halted)return;int n=pc(U);vector<Mask>need;for(auto&f:stackF){Mask I=f.U&U;if(pc(I)>=3)need.push_back(I);}sort(need.begin(),need.end());need.erase(unique(need.begin(),need.end()),need.end());
  set<vector<Mask>> dedup;
  for(const Poly&p:T[n]){
   if(p.F.size()<need.size())continue;
   int avail[13]={},wanted[13]={};for(auto&f:p.F)avail[f.size()]++;for(Mask m:need)wanted[pc(m)]++;bool ok=true;for(int z=3;z<=n;z++)if(wanted[z]>avail[z])ok=false;if(!ok)continue;
   for(const auto&f:p.F)if((int)f.size()==k)for(int rev=0;rev<2;rev++)for(int shift=0;shift<k;shift++){
    vector<int>lab(n,-1);Mask used=0;bool okay=true;for(int z=0;z<k;z++){int a=f[z],b=cycle[(shift+(rev?k-z:z))%k];lab[a]=b;used|=1<<b;}
    for(int a=0;a<n;a++)if(lab[a]>=0)for(int b=a+1;b<n;b++)if(lab[b]>=0&&(known[lab[a]]>>lab[b]&1)&&bool(edge[lab[a]]>>lab[b]&1)!=bool(p.adj[a]>>b&1))okay=false;
    if(!okay)continue;
    function<void(Mask)>rec=[&](Mask used){if(halted)return;if(used==U){Facet q=transform(p,lab);for(Mask m:need)if(find(q.faces.begin(),q.faces.end(),m)==q.faces.end())return;auto key=q.faces;sort(key.begin(),key.end());if(!dedup.insert(key).second)return;for(auto&old:stackF){Mask I=old.U&q.U;if(!faceOf(q,I))return;}
       push(move(q));dfs();pop();return;}
      int v=-1,score=-1;for(int a=0;a<n;a++)if(lab[a]<0){int s=0;for(int b=0;b<n;b++)if(lab[b]>=0&&(p.adj[a]>>b&1))s++;if(s>score){score=s;v=a;}}
      for(Mask z=U^used;z;z&=z-1){int b=first(z);bool ok=true;for(int a=0;a<n;a++)if(lab[a]>=0&&(known[b]>>lab[a]&1)&&bool(edge[b]>>lab[a]&1)!=bool(p.adj[v]>>a&1)){ok=false;break;}if(!ok)continue;lab[v]=b;
       // Every already prescribed ridge must still be compatible with some same-size template face.
       for(Mask m:need){bool match=false;for(auto&c:p.F)if((int)c.size()==pc(m)){bool yes=true;Mask cm=mask(c);for(int a=0;a<n;a++)if(lab[a]>=0&&bool(m>>lab[a]&1)!=bool(cm>>a&1)){yes=false;break;}if(yes){match=true;break;}}if(!match){ok=false;break;}}
       if(ok)rec(used|(1<<b));lab[v]=-1;if(halted)return;
      }
    };rec(used);
   }
  }
 }
}
int main(int argc,char**argv){ifstream in("planar112.dat");assert(in);int n,k;while(in>>n>>k){Poly p;p.n=n;p.F.resize(k);for(auto&f:p.F){int z;in>>z;f.resize(z);for(int&x:f)in>>x;for(int i=0;i<z;i++){int a=f[i],b=f[(i+1)%z];p.adj[a]|=1<<b;p.adj[b]|=1<<a;}}T[n].push_back(move(p));}N=atoi(argv[1]);K=atoi(argv[2]);FULL=(1<<N)-1;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):T[K].size();limit=argc>5?atoll(argv[5]):0;
 for(int i=lo;i<hi;i++){nodes=leaves=nonSimple=pruned=simpleCount=closureCount=sectionCount=perspectiveCount=unresolvedCount=0;maxfacets=0;halted=false;vector<int>lab(K);for(int j=0;j<K;j++)lab[j]=j;push(transform(T[K][i],lab));dfs();pop();cout<<"DONE "<<N<<" "<<K<<" anchor "<<i<<" nodes "<<nodes<<" leaves "<<leaves<<" nonSimple "<<nonSimple<<" pruned "<<pruned<<" maxFacets "<<maxfacets<<" simple "<<simpleCount<<" closure "<<closureCount<<" sections "<<sectionCount<<" perspective "<<perspectiveCount<<" unresolved "<<unresolvedCount<<" halted "<<halted<<"\n"<<flush;}
}
