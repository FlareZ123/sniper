#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Graph{int n=0; U a[48]={};Graph(int n=0):n(n){};void edge(int x,int y){a[x]|=1ULL<<y;a[y]|=1ULL<<x;}bool path(int x,int y,int d,U seen=0)const{if(!d)return x==y;if(x==y)return false;if(d==1)return a[x]>>y&1;seen|=1ULL<<x;U q=a[x]&~seen&~(1ULL<<y);while(q){int v=__builtin_ctzll(q);q&=q-1;if(path(v,y,d-1,seen))return true;}return false;}bool c6()const{for(int i=0;i<n;i++){U q=a[i]&(~0ULL<<(i+1));while(q){int j=__builtin_ctzll(q);q&=q-1;if(path(i,j,5))return true;}}return false;}};
int b,c,r,n;Graph J;vector<pair<int,int>> edges;int e,k,p,ks[10],markc; vector<int> ps[10];vector<pair<int,int>> ports; int hue; long long records[5][20][20]={};long long partn=0,hues=0,passed=0;ofstream out;
int coredeg[10];int id;int mm[20];int markdeg[20],lowmask;int cands[10],cnt;int farMask;vector<int> F;int charges[20];
bool compatible(const Graph& g,int x,int y){return (g.a[x]>>y&1)||g.path(x,y,5);}

bool lbipartite() {
 Graph L(n+markc);
 for(auto [u,v]:edges)L.edge(u,v);
 for(auto [v,a]:ports)L.edge(v,n+a);
 vector<int> color(L.n,-1);
 for(int start=0;start<L.n;start++)if(color[start]<0){
  color[start]=0;vector<int> todo={start};
  while(!todo.empty()){int u=todo.back();todo.pop_back();U nb=L.a[u];
   while(nb){int v=__builtin_ctzll(nb);nb&=nb-1;
    if(color[v]<0){color[v]=color[u]^1;todo.push_back(v);}
    else if(color[v]==color[u])return false;
   }
  }
 }
 return true;
}
void emit(const Graph& g,int h,int leafmask,int chargedmask){
 if((c>0||leafmask)&&!lbipartite())return;

 int f=c+__builtin_popcount((unsigned)leafmask),lr=r+k-markc;
 records[e][f][lr]++;
 out<<id<<' '<<e<<' '<<b<<' '<<c<<' '<<r<<' '<<k<<' '<<markc<<' '<<h<<' '<<leafmask<<' '<<chargedmask<<' '<<hue;
 for(auto [v,a]:ports)out<<' '<<v<<' '<<a;
 out<<'\n';
}
set<int> cms;
void choosecharge(int idx,int q,int cm,int h){
 if(q==0){if(h<=e)cms.insert(cm);return;}if((int)ports.size()-idx<q)return;
 for(int i=idx;i<(int)ports.size();i++){auto [v,a]=ports[i];if(ks[v]<2 || (cm>>a&1) || (lowmask>>a&1))continue;
  choosecharge(i+1,q-1,cm|(1<<a),h-1);
 }
}
void colorpart(){
 partn++;
 // Check local adjacency parity constraints on marks.
 vector<tuple<int,int,int>> cons;
 for(int u=0;u<b;u++)for(int v=u+1;v<b;v++){
  bool near=J.a[u]>>v&1, two=(J.a[u]&J.a[v])!=0;
  for(int a:ps[u])for(int z:ps[v]){
   if(near && a!=z)cons.push_back({a,z,0});
   if(two && a!=z)cons.push_back({a,z,1});
  }
 }
 Graph base(n+markc+2+b);int X=n+markc,Y=X+1;
 for(auto [u,v]:edges)base.edge(u,v);
 for(auto [v,a]:ports)base.edge(v,n+a);
 if(base.c6())return;
 base.edge(X,Y);
 lowmask=0;int high=0;for(auto [v,a]:ports){if(coredeg[v]<3)lowmask|=1<<a;else high++;}
 if(high-p>e)return;
 // Every eligible far leaf added as isolated pendant; other choices do not affect paths.
 cnt=0;for(int u=0;u<b;u++){
  bool ok=true;for(int v=0;v<n;v++)if(J.a[u]>>v&1){if(v<b?coredeg[v]<3:__builtin_popcountll(J.a[v])<3)ok=false;}
  if(ok){cands[cnt++]=u;base.edge(u,Y+1+u);}
 }
 for(hue=0;hue<(1<<markc);hue+=2){ // global hue reversal quotient
  bool good=true;for(auto [a,z,t]:cons)if(((hue>>a^hue>>z)&1)!=t){good=false;break;}
  if(!good)continue;hues++;
  Graph g=base;for(int a=0;a<markc;a++)g.edge(n+a,(hue>>a&1)?Y:X);
  if(g.c6())continue;
  cms.clear();choosecharge(0,p,0,high);
  for(int cm:cms){
   // Individually possible marked edges and fresh marked neighbors.
   Graph opt=g;int newX=opt.n++,newY=opt.n++;opt.edge(newX,X);opt.edge(newY,Y);
   for(int a=0;a<markc;a++)if(!(cm>>a&1)){
    int hub=(hue>>a&1)?Y:X;int fresh=(hue>>a&1)?newY:newX;
    if(!g.path(n+a,hub,4))opt.edge(n+a,fresh);
    for(int z=a+1;z<markc;z++)if(!(cm>>z&1)&&((hue>>a^hue>>z)&1)==0&&!g.path(n+a,n+z,5))opt.edge(n+a,n+z);
   }
   good=true;F.clear();for(int z=b;z<n;z++)F.push_back(z);
   for(int z:F){if(!opt.path(z,X,4)||!opt.path(z,Y,4)){good=false;break;}for(int w:F)if(z<w&&!compatible(opt,z,w)){good=false;break;}}
   if(!good)continue;
   int eligible=0;
   for(int i=0;i<cnt;i++){int u=cands[i],z=Y+1+u;bool ok=opt.path(z,X,4)&&opt.path(z,Y,4);for(int w:F)if(!compatible(opt,z,w)){ok=false;break;}if(ok)eligible|=1<<u;}
   for(int l=eligible;;l=(l-1)&eligible){
    bool ok=true;for(int u=0;u<b;u++)if(l>>u&1)for(int v=u+1;v<b;v++)if(l>>v&1 && !compatible(opt,Y+1+u,Y+1+v))ok=false;
    if(ok){passed++;emit(g,high-p,l,cm);}if(!l)break;
   }
  }
 }
}
void assignport(int v,int i,int next,int last){
 if(v==b){markc=next;colorpart();return;}
 if(i==ks[v]){assignport(v+1,0,next,-1);return;}
 for(int a=last+1;a<=next;a++){ps[v].push_back(a);ports.push_back({v,a});assignport(v,i+1,next+(a==next),a);ports.pop_back();ps[v].pop_back();}
}
void dist(int v,int rem){if(v==b){if(rem)return;int high=0,mp=0;for(int u=0;u<b;u++){coredeg[u]=__builtin_popcountll(J.a[u])+ks[u];if(coredeg[u]<2)return;if(ks[u]>=2)mp+=ks[u];if(coredeg[u]>=3)high+=ks[u];}if(mp<p||high-p>e)return;assignport(0,0,0,-1);return;}
 for(int z=1;z<=rem-(b-v-1);z++){ks[v]=z;dist(v+1,rem-z);}}
int main(int argc,char**argv){ifstream in(argv[1]);out.open(argv[2]);int N;in>>N;for(id=0;id<N;id++){
 int ne;in>>b>>c>>r>>ne;n=b+c;J=Graph(n);edges.clear();for(int i=0,u,v;i<ne;i++){in>>u>>v;edges.push_back({u,v});J.edge(u,v);}
 for(e=0;e<=4;e++){if(b+2*r>e+2)continue;for(k=b;k<=9;k++){p=2*k-b+2*r-2-e;if(p<0||p>7||p>2*(k-b)||p>k|| (e==0&&p==0))continue;dist(0,k);}}
 }
 cerr<<"partitions "<<partn<<" hues "<<hues<<" passed "<<passed<<"\n";
 for(int e=0;e<=4;e++){long long total=0;int maxf=0,maxprofit=-99;cerr<<"e="<<e<<"\n";for(int f=0;f<20;f++)for(int lr=0;lr<20;lr++)if(records[e][f][lr]){cerr<<" f="<<f<<" localRank="<<lr<<" count="<<records[e][f][lr]<<"\n";total+=records[e][f][lr];maxf=max(maxf,f);maxprofit=max(maxprofit,f-lr-e);}cerr<<"total="<<total<<" maxf="<<maxf<<" maxprofit="<<maxprofit<<"\n";}
}
