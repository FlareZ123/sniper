// Exact necessary recovery/component envelopes for the fixed q=7 frontier.
// The only relaxation is collapsing each active SCC and all inactive sources
// to representatives; unsafe extra arc classes are excluded individually.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t; using V=vector<int>; constexpr int Q=7;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);}
using Adj=array<U,Q+1>;
int matching(const Adj&adj,U left,U right){array<int,Q> mate;mate.fill(-1);int out=0;
 for(U l=left;l;l&=l-1){int i=ct(l);U seen=0;auto aug=[&](auto&&self,int a)->bool{for(U z=adj[a]&right&~seen;z;z&=z-1){int j=ct(z);if(seen>>j&1)continue;seen|=1u<<j;if(mate[j]<0||self(self,mate[j])){mate[j]=a;return true;}}return false;};out+=aug(aug,i);}return out;}
struct Cut{U S;int d,c;};
struct Rec{int minE=999,maxE=-1;V demand,total;int samples=0;};
void record(Rec& z,int mn,int mx,const V&d,const V&t){z.minE=min(z.minE,mn);z.maxE=max(z.maxE,mx);if(!z.samples){z.demand=d;z.total=t;}else{for(int j=0;j<(int)d.size();j++)z.demand[j]=min(z.demand[j],d[j]);for(int j=0;j<(int)t.size();j++)z.total[j]=min(z.total[j],t[j]);}z.samples++;}
int main(int argc,char**argv){int r=argc>1?atoi(argv[1]):10,q=argc>2?atoi(argv[2]):7,N=argc>3?atoi(argv[3]):11,C=argc>4?atoi(argv[4]):2,w=argc>5?atoi(argv[5]):1,b0=argc>6?atoi(argv[6]):0;assert(1<=q&&q<=Q&&r>q&&N>=2&&C>=0&&w>=0&&w<=q);int Uc=r-q;
 using Key=array<int,Q+1>; map<Key,Rec> old,now;long long np=0,nw=0,nold=0,nnew=0,ncap=0;
 vector<array<int,3>> fields;for(int s=1;s<q;s++)for(int d=1;d<=min({w,s,q-s});d++)for(int c=d;c<=s*(q-s);c++)fields.push_back({s,d,c});
 for(int n=0;n<=q;n++){
  vector<pair<int,int>> pairs;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)pairs.emplace_back(a,b);U all=(1u<<n)-1, super=1u<<n;
  for(U code=0;code<(1u<<pairs.size());code++){
   Adj up{},cov{};for(int a=0;a<n;a++)up[a]=1u<<a;for(int j=0;j<(int)pairs.size();j++)if(code>>j&1)up[pairs[j].first]|=1u<<pairs[j].second;
   bool ok=true;for(int a=0;a<n&&ok;a++)for(int b=a+1;b<n;b++)if((up[a]>>b&1)&&(up[b]&~up[a])){ok=false;break;}if(!ok)continue;np++;
   for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(up[a]>>b&1){bool iscover=true;for(int k=a+1;k<b;k++)if((up[a]>>k&1)&&(up[k]>>b&1)){iscover=false;break;}if(iscover)cov[a]|=1u<<b;}
   vector<Cut> cuts;for(U S=0;S<=all;S++){bool closed=true;for(U z=S;z;z&=z-1)if(up[ct(z)]&~S){closed=false;break;}if(!closed)continue;int c=0;for(U z=all^S;z;z&=z-1)c+=pc(cov[ct(z)]&S);int d=matching(cov,all^S,S);if(d>w){ok=false;break;}cuts.push_back({S,d,c});}if(!ok)continue;
   // Weak components of the active block poset.
   vector<U> comps;U rest=all;while(rest){U B=rest&-rest;while(true){U E=B;for(int a=0;a<n;a++)if((B>>a&1)||(up[a]&B))E|=up[a];if(E==B)break;B=E;}comps.push_back(B);rest&=~B;}
   int k=comps.size();
   // Attachment alternatives depend only on block structure, not weights.
   // For each selected collection J, enumerate one incoming attachment target
   // per weak component.  Collapse all inactive sources to a single super-row.
   struct Shape{U targets; vector<Cut> cuts;Adj safe;};vector<vector<Shape>> shapes(1u<<k);
   for(U J=0;J<(1u<<k);J++){
    auto choose=[&](auto&&self,U pending,U targets)->void{
     if(pending){int h=ct(pending);for(U z=comps[h];z;z&=z-1)self(self,pending^(1u<<h),targets|(1u<<ct(z)));return;}
     Adj adj=cov;adj[n]=targets;vector<Cut> data;for(auto a:cuts){int d=matching(adj,(all^a.S)|super,a.S);if(d>w)return;data.push_back({a.S,d,a.c+pc(targets&a.S)});}
     // A class that alone raises the compressed cut matching past w is impossible.
     Adj safe{};for(int a=0;a<=n;a++){U poss=(a==n?all:(up[a]&~(1u<<a)));for(U z=poss;z;z&=z-1){int b=ct(z);Adj trial=adj;trial[a]|=1u<<b;bool good=true;for(auto v:data)if((v.S>>b&1)&&(a==n||!(v.S>>a&1))&&matching(trial,(all^v.S)|super,v.S)>w){good=false;break;}if(good)safe[a]|=1u<<b;}}
     shapes[J].push_back({targets,move(data),safe});
    };choose(choose,J,0);
   }
   int wt[Q]={};auto assign=[&](auto&&self,int a,int active)->void{
    if(a<n){for(int v=1;v<=q-active-(n-a-1);v++){wt[a]=v;self(self,a+1,active+v);}return;}
    nw++;int inact=q-active;Key g{};int rank[1u<<Q]={};for(U z=1;z<=all;z++)rank[z]=rank[z&(z-1)]+wt[ct(z)];for(auto v:cuts)g[rank[v.S]]++;
    V h(k),lo(k),hi(k);int base=inact;for(int j=0;j<k;j++){U B=comps[j];h[j]=rank[B];for(U z=B;z;z&=z-1){int a=ct(z);lo[j]+=(wt[a]>1?wt[a]:0)+pc(cov[a]);hi[j]+=wt[a]*(wt[a]-1);for(U y=up[a]&~(1u<<a);y;y&=y-1)hi[j]+=wt[a]*wt[ct(y)];}base+=lo[j];}
    int oldmn=999,oldmx=-1,newmn=999,newmx=-1;V newd,newt;bool got=false;
    auto add=[&](const Shape& sh,int mn,int mx){newmn=min(newmn,mn);newmx=max(newmx,mx);int hist[Q+1][Q+1][Q*Q+1]={};V totals(q+1),demand;for(auto v:sh.cuts){int s=rank[v.S];assert(v.d<=min(s,q-s)&&v.c<=s*(q-s));hist[s][v.d][v.c]++;totals[s]+=v.d+v.c;}for(auto x:fields){auto [s,d,c]=x;int val=0;for(int a=d;a<=min(s,q-s);a++)for(int b=c;b<=s*(q-s);b++)val+=hist[s][a][b];demand.push_back(val);}if(!got){newd=move(demand);newt=move(totals);got=true;}else{for(int j=0;j<(int)newd.size();j++)newd[j]=min(newd[j],demand[j]);for(int j=0;j<=q;j++)newt[j]=min(newt[j],totals[j]);}};
    // Upper bounds on optional edge classes in each weak component.
    auto safe_hi=[&](const Shape& sh,int j){int x=0;for(U z=comps[j];z;z&=z-1){int a=ct(z);x+=wt[a]*(wt[a]-1);for(U y=sh.safe[a];y;y&=y-1)x+=wt[a]*wt[ct(y)];}return x;};
    int fullhi=accumulate(hi.begin(),hi.end(),0)+inact*(inact-1+active+Uc);
    // Balanced large component. Other inactive vertices may attach elsewhere;
    // ignoring these attachments only relaxes the matching/capacity constraint.
    for(int j=0;j<k;j++)if(2*h[j]>=N&&h[j]>=b0){int x=max(lo[j],h[j]-1+C);if(x>hi[j])continue;int mn=q+base-lo[j]+x;oldmn=min(oldmn,mn);oldmx=max(oldmx,q+fullhi);const Shape& sh=shapes[0][0];if(x>safe_hi(sh,j)){ncap++;continue;}int mx=q+inact*(inact-1+Uc+rank[sh.safe[n]&~comps[j]]);for(int l=0;l<k;l++)mx+=safe_hi(sh,l);add(sh,mn,mx);}
    // Unbalanced large component; J is the set of absorbed weak components.
    for(U J=0;J<(1u<<k);J++){
     int H=0,L=0,Vv=0;for(U z=J;z;z&=z-1){int j=ct(z);H+=h[j];L+=lo[j];Vv+=hi[j];}
     for(int I=1;I<=inact;I++)for(int Z=1;Z<=Uc;Z++){
      if(I<inact&&Z==Uc)continue;int b=I+H;if(2*b+Z<N||b<b0)continue;int x=max(L+I+Z+pc(J)-1,b+Z-1+C),v=Vv+I*(I-1+H+Z);if(x>v)continue;
      int mn=q+base-L-I+x;oldmn=min(oldmn,mn);oldmx=max(oldmx,q+fullhi);
      for(const Shape& sh:shapes[J]){int cap=I*(I-1+Z);for(U z=J;z;z&=z-1){int j=ct(z);cap+=safe_hi(sh,j)+I*rank[comps[j]&sh.safe[n]];}if(x>cap){ncap++;continue;}
       // No cross-component edges.  Outside inactive sources cannot attach
       // to selected active blocks, nor vice versa.  Classes between distinct
       // selected active weak components are already impossible.
       U selected=0;for(U y=J;y;y&=y-1)selected|=comps[ct(y)];int mx=q+cap+(inact-I)*(inact-I-1+rank[sh.safe[n]&~selected]+Uc-Z);for(int j=0;j<k;j++)if(!(J>>j&1))mx+=safe_hi(sh,j);add(sh,mn,mx);
      }
     }
    }
    if(oldmn==999)return;nold++;
    // Baseline cover envelope; this recovers earlier component-only filter.
    const Shape& orig=shapes[0][0];int hist[Q+1][Q+1][Q*Q+1]={};V totals(q+1),demand;for(auto v:orig.cuts){int s=rank[v.S];hist[s][v.d][v.c]++;totals[s]+=v.d+v.c;}for(auto x:fields){auto [s,d,c]=x;int val=0;for(int a=d;a<=min(s,q-s);a++)for(int b=c;b<=s*(q-s);b++)val+=hist[s][a][b];demand.push_back(val);}record(old[g],oldmn,oldmx,demand,totals);
    if(got){nnew++;record(now[g],newmn,newmx,newd,newt);}
   };assign(assign,0,0);
  }
 }
 long long removed=0,emin=0,emax=0,dem=0,tot=0,any=0;for(auto const&[g,z]:old){auto it=now.find(g);if(it==now.end()){removed++;continue;}auto const& x=it->second;assert(x.minE>=z.minE&&x.maxE<=z.maxE);bool stronger=x.minE>z.minE||x.maxE<z.maxE;emin+=x.minE>z.minE;emax+=x.maxE<z.maxE;bool sd=false,st=false;for(int i=0;i<(int)x.demand.size();i++){assert(x.demand[i]>=z.demand[i]);sd|=x.demand[i]>z.demand[i];}for(int i=0;i<(int)x.total.size();i++){assert(x.total[i]>=z.total[i]);st|=x.total[i]>z.total[i];}dem+=sd;tot+=st;any+=stronger||sd||st;}
 cerr<<"r="<<r<<" q="<<q<<" N="<<N<<" cycles="<<C<<" w="<<w<<" b0="<<b0<<" old_signatures="<<old.size()<<" new_signatures="<<now.size()<<" removed="<<removed<<" edge_min_stronger="<<emin<<" edge_max_stronger="<<emax<<" demand_stronger="<<dem<<" total_stronger="<<tot<<" any="<<any<<" old_posets="<<nold<<" new_posets="<<nnew<<" cap_rejections="<<ncap<<"\n";
 // TSV: g[0..q], min and max |E(M)|, sample count, then previous cover fields.
 for(auto const&[g,z]:now){for(int j=0;j<=q;j++)cout<<g[j]<<' ';cout<<z.minE<<' '<<z.maxE<<' '<<z.samples;for(int a:z.demand)cout<<' '<<a;for(int a:z.total)cout<<' '<<a;cout<<'\n';}
}
