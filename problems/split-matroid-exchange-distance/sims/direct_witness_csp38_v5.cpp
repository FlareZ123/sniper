#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <functional>
#include <iostream>
#include <numeric>
#include <limits>
#include <unordered_set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using M=uint64_t;
int pc(M a){return __builtin_popcountll(a);}int low(M a){return __builtin_ctzll(a);}M bit(int i){return M(1)<<i;}
struct T{int r,w,z,u,v;};
struct Prof{int a,b,q,w0,h,Q,S,D,nr,np;vector<T> ts;vector<vector<int>> patterns;vector<vector<M>> roots;};
struct Cand{int i;M mask,demand;int fex,lcount;};
struct Forced{M mask,forbid;int centers,matching;};
struct Opt{int i,j,l,ci,cj,cl;M line,forbid;int rex,matching;};
struct Kernel{
 int k,d,cap,n,b,revBudget,fwBudget,DM,qX,qY,tmin,tmax; int tightX; vector<int> tightPossible; vector<vector<int>> tightMasks; vector<int> centerMasks;M all,L,used0,saturated,rowStarts; vector<M> danger,close4cache; int nPairs; unordered_set<string> memo; long long memoHits=0;vector<M>X,XR,pool;vector<int>wX,center;vector<Cand>C;vector<vector<int>> dom,loc;vector<int> ass,answer;
 long long centersCount=0,candCount=0,gen=0,optsCount=0,nodes=0,closeCount=0,dead=0;long long nodeLimit=0;bool limit=false;
 Kernel(int k_,int d_,const Prof&p,const vector<M>&root,int b_,int revMax):k(k_),d(d_),cap(2*k-d),n(3*k),b(b_),revBudget(revMax-p.q),fwBudget(p.D-(k-d+b)),DM(p.D),qX(p.q),qY(k-d+b),tmin(max(0,p.q+k-d+b-k)),tmax(min({p.a,d-2*b,p.q,k-d+b})),X(root){
  all=bit(n)-1;L=X[0];for(int i=0;i<k;i++)XR.push_back(M(7)<<(3*i));wX.push_back(p.w0);for(auto t:p.ts)wX.push_back(t.w);
  saturated=0;for(int j=0;j<(int)X.size();j++){M P=0;for(M row:XR)if(pc(row&X[j])==2)P|=row&~X[j];pool.push_back(P);if(pc(P)==2*wX[j])saturated|=P;}
  rowStarts=0;for(int i=0;i<k;i++)rowStarts|=bit(3*i);danger.assign(X.size(),0);for(int j=0;j<(int)X.size();j++)for(int l=0;l<(int)X.size();l++)if(l!=j&&pc(X[j]&X[l])==1)danger[j]|=X[l]&~X[j];nPairs=n*(n-1)/2;close4cache.assign(size_t(nPairs)*nPairs,~M(0));center.assign(k,-1);dom.resize(k);loc.resize(n);ass.assign(k,-1);tightX=0;for(int i=0;i<k;i++)if(pc(XR[i]&L)==2)tightX|=1<<i;tightPossible.resize(k);tightMasks.resize(X.size());centerMasks.resize(X.size());
 }
 bool basis(M row){for(M line:X)if((line&row)==row)return false;return true;}
 bool close(M &v){closeCount++;int j=-1;for(int z=0;z<(int)X.size();z++)if(pc(v&X[z])>=2){if(j>=0)return false;j=z;}if(j>=0){if(j==0&&(v&~L))return false;if(v&danger[j])return false;v|=X[j];}if(pc(v)>cap)return false;return !(v&(v>>1)&(v>>2)&rowStarts);}
 int pairid(M p){int a=low(p),b=low(p^bit(a));return b*(b-1)/2+a;}
 bool close4(M p,M q,M &v){int i=pairid(p),j=pairid(q);if(i>j)swap(i,j);M &c=close4cache[size_t(i)*nPairs+j];if(c==~M(0)){c=p|q;if(!close(c))c=0;}v=c;return c!=0;}
 // Merge known equal actual lines, including equality forced by the mutual-center splice theorem.
 bool mustMerge(int a,int b,const vector<int>&as){
  for(int z=a;z;z&=z-1){int i=low(z);for(int zz=b;zz;zz&=zz-1){int j=low(zz);if(center[i]!=center[j])continue;
   M oi=XR[i]&~X[center[i]],oj=XR[j]&~X[center[j]];
   if((C[as[i]].demand&oj)&&(C[as[j]].demand&oi))return true;
  }}return false;
 }
 bool forbiddenMutual(int m,const vector<int>&as){
  for(int z=m;z;z&=z-1){int i=low(z);for(int zz=z&(z-1);zz;zz&=zz-1){int j=low(zz);if(center[i]!=center[j])continue;
   M oi=XR[i]&~X[center[i]],oj=XR[j]&~X[center[j]];
   if(!(C[as[i]].demand&oj)||!(C[as[j]].demand&oi))continue;
   M fi=C[as[i]].mask^C[as[i]].demand,fj=C[as[j]].mask^C[as[j]].demand;
   if((fi&XR[j]&X[center[j]])&&(fj&XR[i]&X[center[i]]))return true;
  }}return false;
 }
 bool lineAdd(vector<Forced>&ls,const Opt&o,const vector<int>&as){
  M v=o.line,f=o.forbid;int c=1<<o.i,m=o.matching?c:0;bool again=true;while(again){again=false;for(int j=0;j<(int)ls.size();j++)if(pc(v&ls[j].mask)>=2||mustMerge(m,ls[j].matching,as)){v|=ls[j].mask;f|=ls[j].forbid;c|=ls[j].centers;m|=ls[j].matching;ls.erase(ls.begin()+j);if(pc(c)>cap/4||v&f||!close(v)||v&f||forbiddenMutual(m,as))return false;again=true;break;}}
  ls.push_back({v,f,c,m});return true;
 }
 // Necessary matching of one distinct L demand to every tight target row.
 bool tightFeasible(int yes,int no){
  bool dp[32][32]={};dp[0][0]=true;
  for(int j=0;j<(int)X.size();j++){
   bool next[32][32]={};for(int m:tightMasks[j])if((m&yes)==(centerMasks[j]&yes)&&!(m&no)){
    int a=__builtin_popcount(unsigned(m)),t=__builtin_popcount(unsigned(m&tightX));
    for(int u=0;u+a<=qY;u++)for(int v=0;v+t<=tmax;v++)if(dp[u][v])next[u+a][v+t]=true;
   }
   for(int i=0;i<32;i++)copy(next[i],next[i]+32,dp[i]);
  }
  for(int t=tmin;t<=tmax;t++)if(dp[qY][t])return true;return false;
 }
 bool prepareTight(){
  if(tmin>tmax)return false;
  for(int j=0;j<(int)X.size();j++){
   int cm=0;for(int i=0;i<k;i++)if(center[i]==j)cm|=1<<i;centerMasks[j]=cm;tightMasks[j].clear();
   M LP=pool[j]&L;
   auto match=[&](auto&&self,int s,M used)->bool{if(!s)return true;int i=low(s);for(M v=LP&~(XR[i]|used);v;v&=v-1)if(self(self,s^(1<<i),used|bit(low(v))))return true;return false;};
   for(int m=cm;;m=(m-1)&cm){if(match(match,m,0))tightMasks[j].push_back(m);if(!m)break;}
  }
  if(!tightFeasible(0,0))return false;
  for(int i=0;i<k;i++){tightPossible[i]=0;if(tightFeasible(1<<i,0))tightPossible[i]|=1;if(tightFeasible(0,1<<i))tightPossible[i]|=2;assert(tightPossible[i]);}
  return true;
 }
 bool build(){C.clear();for(auto&v:dom)v.clear();for(auto&v:loc)v.clear();for(int i=0;i<k;i++){
   M ps=pool[center[i]]&~XR[i],srcpair=XR[i]&X[center[i]];
   for(M a=ps;a;a&=a-1)for(M bb=a&(a-1);bb;bb&=bb-1){M dp=bit(low(a))|bit(low(bb));
    for(M ff=all&~(dp|saturated|srcpair);ff;ff&=ff-1){M Ti=dp|bit(low(ff));if(!basis(Ti))continue;
     int lc=pc(Ti&L);if(!(tightPossible[i]&(lc==2?1:2)))continue;int fe=pc(dp&L)-max(0,lc-1);assert(fe>=0);if(fe>fwBudget)continue;
     bool mixed=bool(Ti&X[center[i]]);if(mixed&&(Ti&XR[i]))continue;
     if(mixed&&pc(srcpair&L)-max(0,pc(XR[i]&L)-1)>revBudget)continue;
     int ci=C.size();C.push_back({i,Ti,dp,fe,lc});dom[i].push_back(ci);for(M v=Ti;v;v&=v-1)loc[low(v)].push_back(ci);
    }
   }
   if(dom[i].empty())return false;
  }candCount+=C.size();return true;
 }
 // Check known lines and disjointness for a candidate, as well as cumulative scalar budgets.
 bool good(int ci,M used,const vector<int>&as,const vector<Forced>&ls,int fe,int zeros,int twos){const Cand&c=C[ci];if(as[c.i]>=0)return as[c.i]==ci;if(c.mask&used||fe+c.fex>fwBudget||zeros+(c.lcount==0)>b||twos+(c.lcount==2)>k-d+b)return false;for(auto l:ls)if((c.mask&l.mask)==c.mask)return false;return true;}
 bool extend(const Opt&o,const vector<int>&as,M used,const vector<Forced>&ls,int fe,int z,int twos,int re,vector<int>&next,M&nu,vector<Forced>&nl,int&nf,int&nz,int&nt){
  if(re+o.rex>revBudget)return false;next=as;nu=used;nf=fe;nz=z;nt=twos;
  for(int ci:{o.ci,o.cj,o.cl}){const Cand&c=C[ci];if(next[c.i]>=0){if(next[c.i]!=ci)return false;}else{if(!good(ci,nu,next,ls,nf,nz,nt))return false;next[c.i]=ci;nu|=c.mask;nf+=c.fex;nz+=c.lcount==0;nt+=c.lcount==2;}}
  nl=ls;if(!lineAdd(nl,o,next))return false;
  for(auto l:nl)for(int ci:next)if(ci>=0&&((C[ci].mask&l.mask)==C[ci].mask))return false;
  return true;
 }
 // Enumerate a bounded prefix of valid extensions, or every one if limit is not reached.
 bool getopts(int i,const vector<vector<int>>&active,const vector<vector<int>>&aloc,const vector<int>&as,M used,const vector<Forced>&ls,int fe,int z,int twos,int re,vector<Opt>&out,size_t lim){
  gen++;M srcpair=XR[i]&X[center[i]],srcout=XR[i]&~srcpair;int minre=max(0,pc(XR[i]&L)-1);
  vector<int> next;M nu;vector<Forced>nl;int nf,nz,nt;
  for(int ci:active[i]){const auto&c=C[ci];M Ti=c.mask,want=XR[i]&~Ti;bool mixed=bool(Ti&X[center[i]]),common=bool(Ti&XR[i]);if(mixed)want&=srcpair;
   for(M aa=want;aa;aa&=aa-1)for(M bb=aa&(aa-1);bb;bb&=bb-1){int pa=low(aa),pb=low(bb);M rev=bit(pa)|bit(pb);int rex=pc(rev&L)-minre;assert(rex>=0);if(re+rex>revBudget)continue;
    for(M u=Ti;u;u&=u-1){M pair=Ti^bit(low(u));if(mixed&&pair!=c.demand)continue;if(pair&XR[i])continue;M forbid=rev|srcpair;if(common||pair!=c.demand||rev!=srcpair)forbid|=srcout;
     for(int cj:aloc[pa]){const auto&j=C[cj];if(j.i==i||j.mask&Ti)continue;M rem=j.mask^bit(pa),A;if((pair|rem)&forbid)continue;if(!close4(pair,rem,A)||A&forbid||(A&Ti)==Ti||(A&j.mask)==j.mask)continue;
      for(int cl:aloc[pb]){const auto&l=C[cl];if(l.i==i||l.i==j.i||l.mask&(Ti|j.mask))continue;M R=A|(l.mask^bit(pb));if(R&forbid)continue;if(!close(R)||R&forbid||(R&Ti)==Ti||(R&j.mask)==j.mask||(R&l.mask)==l.mask)continue;
       Opt o={i,j.i,l.i,ci,cj,cl,R,forbid,rex,int(pair==c.demand&&rev==srcpair)};if(!extend(o,as,used,ls,fe,z,twos,re,next,nu,nl,nf,nz,nt))continue;
       out.push_back(o);optsCount++;if(out.size()>=lim)return true;
      }
     }
    }
   }
  }return false;
 }
 bool search(int left,const vector<int>&as,M used,const vector<Forced>&ls,int fe,int z,int twos,int re){
  nodes++;if(nodeLimit&&nodes>nodeLimit){limit=true;return false;}
  string ky;ky.reserve(4*k+16*ls.size()+8);auto app=[&](auto v){ky.append(reinterpret_cast<const char*>(&v),sizeof(v));};app(left);app(re);for(int v:as)app(v);vector<tuple<M,M,int,int>> fl;for(auto l:ls)fl.push_back({l.mask,l.forbid,l.centers,l.matching});sort(fl.begin(),fl.end());for(auto [m,f,c,h]:fl){app(m);app(f);app(c);app(h);}if(!memo.insert(move(ky)).second){memoHits++;return false;}
  if(!left){assert(used==all);if(z!=b)return false;int bt=0;for(int i=0;i<k;i++)bt+=(tightX>>i&1)&&C[as[i]].lcount==2;if(bt<tmin||bt>tmax)return false;answer=as;return true;}
  vector<vector<int>> active(k),aloc(n);int maxz=z,max2=twos,minz=z,min2=twos,yes=0,no=0,bt=0;for(int i=0;i<k;i++)if(as[i]>=0){if(C[as[i]].lcount==2){yes|=1<<i;bt+=tightX>>i&1;}else no|=1<<i;}if(bt>tmax)return false;M uncovered=all&~used,cover=0;
  int todo=0;for(int i=0;i<k;i++)if(as[i]<0)todo|=1<<i;
  M mustDemand=0;
  for(int j=0;j<(int)X.size();j++){
   int z=centerMasks[j]&todo,r=pc(z);M avail=pool[j]&uncovered;
   if(!r)continue;
   M usable=0;for(int zz=z;zz;zz&=zz-1)usable|=avail&~XR[low(zz)];
   if(pc(usable)<2*r)return false;
   if(pc(usable)==2*r)mustDemand|=usable;
  }
  for(int i=0;i<k;i++){
   if(as[i]>=0)active[i].push_back(as[i]);else{
    bool zz=false,nn=false,tt=false,ss=false;for(int ci:dom[i])if(good(ci,used,as,ls,fe,z,twos)&&!((C[ci].mask^C[ci].demand)&mustDemand)){active[i].push_back(ci);cover|=C[ci].mask;zz|=C[ci].lcount==0;nn|=C[ci].lcount!=0;tt|=C[ci].lcount==2;ss|=C[ci].lcount!=2;}
    maxz+=zz;minz+=!nn;max2+=tt;min2+=!ss;if(!tt)no|=1<<i;if(!ss)yes|=1<<i;
   }
   if(active[i].empty())return false;
  }
  // Every remaining center of a line needs a disjoint pair from its outsider pool.
  // Enumerate distinct pair combinations for the at-most-four centers; collect exact supported demands.
  M forcedDem=mustDemand;
  for(int j=0;j<(int)X.size();j++){
   int cm=centerMasks[j]&todo;if(!cm)continue;
   vector<int> rows;vector<vector<M>> masks;
   for(int z=cm;z;z&=z-1){int i=low(z);rows.push_back(i);vector<M> ds;for(int ci:active[i])ds.push_back(C[ci].demand);sort(ds.begin(),ds.end());ds.erase(unique(ds.begin(),ds.end()),ds.end());masks.push_back(move(ds));}
   if(rows.size()==1){M fm=~M(0);for(M p:masks[0])fm&=p;forcedDem|=fm;continue;}
   vector<vector<M>> support(rows.size());vector<M> picks(rows.size());M common=~M(0);bool found=false;
   auto rec=[&](auto&&self,int r,M u)->void{if(r==(int)rows.size()){found=true;common&=u;for(int j=0;j<r;j++)support[j].push_back(picks[j]);return;}for(M p:masks[r])if(!(p&u)){picks[r]=p;self(self,r+1,u|p);}};
   rec(rec,0,0);if(!found)return false;forcedDem|=common;
   for(int r=0;r<(int)rows.size();r++){auto&v=support[r];sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());auto&a=active[rows[r]];a.erase(remove_if(a.begin(),a.end(),[&](int ci){return !binary_search(v.begin(),v.end(),C[ci].demand);}),a.end());}
  }
  cover=0;maxz=z;max2=twos;minz=z;min2=twos;yes=0;no=0;
  for(int i=0;i<k;i++){
   auto&a=active[i];if(as[i]<0){a.erase(remove_if(a.begin(),a.end(),[&](int ci){return bool((C[ci].mask^C[ci].demand)&forcedDem);}),a.end());if(a.empty())return false;
    bool zz=false,nn=false,tt=false,ss=false;for(int ci:a){cover|=C[ci].mask;zz|=C[ci].lcount==0;nn|=C[ci].lcount!=0;tt|=C[ci].lcount==2;ss|=C[ci].lcount!=2;}maxz+=zz;minz+=!nn;max2+=tt;min2+=!ss;if(!tt)no|=1<<i;if(!ss)yes|=1<<i;
   }else if(C[as[i]].lcount==2)yes|=1<<i;else no|=1<<i;
   for(int ci:a)for(M v=C[ci].mask;v;v&=v-1)aloc[low(v)].push_back(ci);
  }
  if((cover&uncovered)!=uncovered||maxz<b||minz>b||max2<qY||min2>qY)return false;int btmin=__builtin_popcount(unsigned(yes&tightX)),btmax=__builtin_popcount(unsigned(tightX&~no));if(btmin>tmax||btmax<tmin)return false;for(int j=0;j<(int)X.size();j++){bool ok=false;for(int m:tightMasks[j])if((m&yes)==(centerMasks[j]&yes)&&!(m&no)){ok=true;break;}if(!ok)return false;}
  // Look first at those with already assigned rows or fewest candidate combinations.
  vector<pair<long long,int>> order;for(int i=0;i<k;i++)if(left>>i&1){long long c=0;for(M v=XR[i];v;v&=v-1)c+=aloc[low(v)].size();order.push_back({(long long)active[i].size()*c*c,i});}sort(order.begin(),order.end());
  int ix=-1;vector<Opt> best;
  // Geometric domains can differ by orders of magnitude. Probe all with a small prefix, then expand only if needed.
  for(size_t probe=4;;probe=min(numeric_limits<size_t>::max(),probe<=numeric_limits<size_t>::max()/4?probe*4:numeric_limits<size_t>::max())){
   for(auto [score,i]:order){vector<Opt> opts;size_t lim=ix<0?probe:best.size();bool trunc=getopts(i,active,aloc,as,used,ls,fe,z,twos,re,opts,lim);if(opts.empty())return false;if(!trunc&&(ix<0||opts.size()<best.size())){ix=i;best=move(opts);}if(ix>=0&&best.size()==1)break;}
   if(ix>=0)break;
   if(probe==numeric_limits<size_t>::max())throw runtime_error("option count overflow");
  }
  vector<int>next;M nu;vector<Forced>nl;int nf,nz,nt;for(auto&o:best)if(extend(o,as,used,ls,fe,z,twos,re,next,nu,nl,nf,nz,nt)){if(search(left^(1<<ix),next,nu,nl,nf,nz,nt,re+o.rex))return true;if(limit)return false;}
  return false;
 }
 bool centers(int i,vector<int>&w){if(i==k){int maxDL=0, touched=0;for(int j=0;j<(int)X.size();j++){M P=pool[j]&L;if(wX[j]==1)for(int r=0;r<k;r++)if(center[r]==j){P&=~XR[r];break;}maxDL+=min(pc(P),2*wX[j]);touched+=min(pc(P),wX[j]);}if(maxDL<k-d+b||touched<k-d+b)return false;if(!prepareTight())return false;centersCount++;if(!build())return false;memo.clear();return search((1<<k)-1,ass,0,{},0,0,0,0);}for(int j=0;j<(int)X.size();j++)if(w[j]&&pc(XR[i]&X[j])==2){w[j]--;center[i]=j;if(centers(i+1,w))return true;if(limit)return false;w[j]++;}return false;}
 bool solve(){if(revBudget<0||fwBudget<0||tmin>tmax)return false;auto w=wX;return centers(0,w);}
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int k,d,np;cin>>k>>d>>np;vector<Prof>P(np);for(auto&p:P){cin>>p.a>>p.b>>p.q>>p.w0>>p.h>>p.Q>>p.S>>p.D>>p.nr>>p.np;p.ts.resize(p.h);for(auto&t:p.ts)cin>>t.r>>t.w>>t.z>>t.u>>t.v;p.patterns.assign(p.np,vector<int>(p.b));for(auto&z:p.patterns)for(int&i:z)cin>>i;p.roots.assign(p.nr,vector<M>(p.h+1));for(auto&R:p.roots)for(M&l:R)cin>>l;}
 int ii=argc>1?atoi(argv[1]):-1,start=argc>2?atoi(argv[2]):1,end=argc>3?atoi(argv[3]):1000000000;long long lim=argc>4?atoll(argv[4]):0;int bmin=argc>5?atoi(argv[5]):0;
 for(int i=0;i<np;i++){if(ii>=0&&i!=ii)continue;const Prof&p=P[i];vector<int>revMax(d/2+1,-1);for(auto&q:P)if(q.b>=bmin&&q.b<=d-k+p.D&&p.b<=d-k+q.D)revMax[q.b]=max(revMax[q.b],q.D);long long nodes=0,centers=0,cands=0,gen=0,opts=0,closes=0,hits=0;int nr=0;auto tm=chrono::steady_clock::now();for(int z=start-1;z<min(p.nr,end);z++){for(int b=0;b<=d/2;b++)if(revMax[b]>=0){Kernel K(k,d,p,p.roots[z],b,revMax[b]);K.nodeLimit=lim;if(K.solve()){cout<<"SURVIVOR "<<i<<' '<<z+1<<" b "<<b;for(int ci:K.answer)cout<<' '<<K.C[ci].mask;cout<<endl;return 2;}if(K.limit){cout<<"LIMIT "<<i<<' '<<z+1<<" b "<<b<<endl;return 3;}nodes+=K.nodes;centers+=K.centersCount;cands+=K.candCount;gen+=K.gen;opts+=K.optsCount;closes+=K.closeCount;hits+=K.memoHits;}nr++;if((z+1)%10==0)cout<<"progress "<<i<<' '<<z+1<<" nodes "<<nodes<<" centers "<<centers<<" options "<<opts<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;}
 cout<<"profile "<<i<<" roots "<<nr<<" nodes "<<nodes<<" centers "<<centers<<" candidates "<<cands<<" generated "<<gen<<" options "<<opts<<" closures "<<closes<<" memo "<<hits<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-tm).count()<<endl;}
}
