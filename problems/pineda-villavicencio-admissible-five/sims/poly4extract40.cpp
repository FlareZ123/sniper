// A112 poly4bound112.cpp 3b31c3d083a04b7673284a85b830f1955df46328,
// conservative extractor: retain every terminal boundary, even unrealizable
// ones; section/deformation tests deliberately not used to discard templates.
#include <bits/stdc++.h>
using namespace std;using Mask=uint32_t;using Face=vector<int>;constexpr int MAXN=14;
struct Poly{int n;vector<Face>F;Mask adj[MAXN]={};};vector<Poly>T[12];
struct Facet{Mask U;vector<Face> cycles;vector<Mask>faces;Mask adj[MAXN]={};};
int N,K;Mask FULL;long long nodes,leaves,pruned,limit;bool halted;
vector<Facet>stackF;int ridgeCount[1<<MAXN]={};Mask globalKnown[MAXN],globalEdge[MAXN],seenV;ofstream out;
int pc(Mask m){return __builtin_popcount(m);}int first(Mask m){return __builtin_ctz(m);}Mask mask(const Face&f){Mask m=0;for(int x:f)m|=1u<<x;return m;}
Facet transform(const Poly&p,const vector<int>&lab){Facet f;f.U=mask(lab);for(auto&c:p.F){Face d;for(int x:c)d.push_back(lab[x]);f.cycles.push_back(d);f.faces.push_back(mask(d));for(int k=0;k<(int)d.size();k++){int a=d[k],b=d[(k+1)%d.size()];f.adj[a]|=1u<<b;f.adj[b]|=1u<<a;}}return f;}
void push(Facet f){for(Mask m:f.faces)ridgeCount[m]++;stackF.push_back(move(f));}void pop(){for(Mask m:stackF.back().faces)ridgeCount[m]--;stackF.pop_back();}
bool faceOf(const Facet&f,Mask m){int c=pc(m);if(c<=1)return true;if(c==2){int a=first(m),b=first(m^(1u<<a));return f.adj[a]>>b&1;}return find(f.faces.begin(),f.faces.end(),m)!=f.faces.end();}
bool compatibleU(Mask U){for(auto&f:stackF){Mask I=f.U&U;if(I==f.U||I==U)return false;if(!faceOf(f,I))return false;if(pc(I)>=3&&ridgeCount[I]>=2)return false;}return true;}
vector<Mask> vertexMasks(int idx,Mask R,Mask seen){vector<Mask>ans;Mask O=FULL^stackF[idx].U,unused=FULL^seen;for(Mask S=O;;S=(S-1)&O){Mask U=S|R;int n=pc(U);if(n>=6&&n<=K){Mask novel=U&unused;int q=pc(novel);Mask want=0,x=unused;for(int j=0;j<q;j++){want|=x&-x;x&=x-1;}if(novel==want&&compatibleU(U))ans.push_back(U);}if(!S)break;}return ans;}
void rebuild(){fill(globalKnown,globalKnown+MAXN,0);fill(globalEdge,globalEdge+MAXN,0);seenV=0;for(auto&f:stackF){seenV|=f.U;for(Mask s=f.U;s;s&=s-1){int v=first(s);globalKnown[v]|=f.U^(1u<<v);globalEdge[v]|=f.adj[v];}}}
void report(){rebuild();if(seenV!=FULL)return;int e=0;for(int i=0;i<N;i++){int d=pc(globalEdge[i]);if(d<4)return;e+=d;}e/=2;int R=0;for(Mask m=0;m<=FULL;m++)if(ridgeCount[m]){if(ridgeCount[m]!=2)return;R++;}if(N-e+R-(int)stackF.size()!=0)return;leaves++;out<<N<<" "<<stackF.size()<<"\n";for(auto&f:stackF){out<<f.U<<" "<<f.faces.size();for(Mask m:f.faces)out<<" "<<m;out<<"\n";}out.flush();}
void dfs(){if(halted)return;nodes++;if(limit&&nodes>limit){halted=true;return;}if(nodes%1000000==0)cerr<<"progress "<<N<<" "<<K<<" "<<nodes<<" leaves "<<leaves<<" depth "<<stackF.size()<<"\n";
 rebuild();Mask seen=seenV;int best=-1,besti=-1;vector<Mask>BU;Face cycle;size_t bs=1000000;
 for(int i=0;i<(int)stackF.size();i++)for(int j=0;j<(int)stackF[i].faces.size();j++)if(ridgeCount[stackF[i].faces[j]]==1){Mask R=stackF[i].faces[j];auto U=vertexMasks(i,R,seen);if(U.empty()){pruned++;return;}if(U.size()<bs){bs=U.size();best=i;besti=j;BU=move(U);cycle=stackF[i].cycles[j];}}
 if(best<0){report();return;}Mask R=mask(cycle);int k=cycle.size();Mask known[MAXN],edge[MAXN];copy(globalKnown,globalKnown+MAXN,known);copy(globalEdge,globalEdge+MAXN,edge);
 for(Mask U:BU){if(halted)return;int n=pc(U);vector<Mask>need;for(auto&f:stackF){Mask I=f.U&U;if(pc(I)>=3)need.push_back(I);}sort(need.begin(),need.end());need.erase(unique(need.begin(),need.end()),need.end());set<vector<Mask>>dedup;
  for(const Poly&p:T[n]){if(p.F.size()<need.size())continue;int avail[MAXN+1]={},wanted[MAXN+1]={};for(auto&f:p.F)avail[f.size()]++;for(Mask m:need)wanted[pc(m)]++;bool ok=true;for(int z=3;z<=n;z++)if(wanted[z]>avail[z])ok=false;if(!ok)continue;
   for(const auto&f:p.F)if((int)f.size()==k)for(int rev=0;rev<2;rev++)for(int shift=0;shift<k;shift++){
    vector<int>lab(n,-1);Mask used=0;bool okay=true;for(int z=0;z<k;z++){int a=f[z],b=cycle[(shift+(rev?k-z:z))%k];lab[a]=b;used|=1u<<b;}for(int a=0;a<n;a++)if(lab[a]>=0)for(int b=a+1;b<n;b++)if(lab[b]>=0&&(known[lab[a]]>>lab[b]&1)&&bool(edge[lab[a]]>>lab[b]&1)!=bool(p.adj[a]>>b&1))okay=false;if(!okay)continue;
    function<void(Mask)>rec=[&](Mask used){if(halted)return;if(used==U){Facet q=transform(p,lab);for(Mask m:need)if(find(q.faces.begin(),q.faces.end(),m)==q.faces.end())return;auto key=q.faces;sort(key.begin(),key.end());if(!dedup.insert(key).second)return;for(auto&old:stackF){Mask I=old.U&q.U;if(!faceOf(q,I))return;}push(move(q));dfs();pop();return;}
      int v=-1,score=-1;for(int a=0;a<n;a++)if(lab[a]<0){int s=0;for(int b=0;b<n;b++)if(lab[b]>=0&&(p.adj[a]>>b&1))s++;if(s>score){score=s;v=a;}}
      for(Mask z=U^used;z;z&=z-1){int b=first(z);bool ok=true;for(int a=0;a<n;a++)if(lab[a]>=0&&(known[b]>>lab[a]&1)&&bool(edge[b]>>lab[a]&1)!=bool(p.adj[v]>>a&1)){ok=false;break;}if(!ok)continue;lab[v]=b;
       for(Mask m:need){bool match=false;for(auto&c:p.F)if((int)c.size()==pc(m)){bool yes=true;Mask cm=mask(c);for(int a=0;a<n;a++)if(lab[a]>=0&&bool(m>>lab[a]&1)!=bool(cm>>a&1)){yes=false;break;}if(yes){match=true;break;}}if(!match){ok=false;break;}}
       if(ok)rec(used|(1u<<b));lab[v]=-1;if(halted)return;}
    };rec(used);}
  }
 }
}
int main(int argc,char**argv){ifstream in("planar40.dat");assert(in);int n,k;while(in>>n>>k){Poly p;p.n=n;p.F.resize(k);for(auto&f:p.F){int z;in>>z;f.resize(z);for(int&x:f)in>>x;for(int i=0;i<z;i++){int a=f[i],b=f[(i+1)%z];p.adj[a]|=1u<<b;p.adj[b]|=1u<<a;}}T[n].push_back(move(p));}N=atoi(argv[1]);K=atoi(argv[2]);FULL=(1u<<N)-1;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):T[K].size();limit=argc>5?atoll(argv[5]):0;out.open("poly4-"+to_string(N)+"-"+to_string(K)+"-"+to_string(lo)+".dat");assert(out);long long total=0,L=0;for(int i=lo;i<hi;i++){nodes=leaves=pruned=0;halted=false;vector<int>lab(K);iota(lab.begin(),lab.end(),0);push(transform(T[K][i],lab));dfs();pop();total+=nodes;L+=leaves;if(halted){cerr<<"HALTED "<<N<<" "<<K<<" "<<i<<"\n";return 2;}if(i%100==0)cout<<"anchor "<<i<<" nodes "<<nodes<<" leaves "<<leaves<<"\n"<<flush;}cout<<"DONE "<<N<<" "<<K<<" anchors "<<hi-lo<<" nodes "<<total<<" leaves "<<L<<"\n";}
