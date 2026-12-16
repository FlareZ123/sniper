// Cached rank-zero classes and complete histogram relaxation for (19,8).
#define main rank19sym_main
#include "rank19sym-agent9.cpp"
#undef main
#include "colorprofile19-agent9.hpp"
using H=array<int,m>;
#define caprank caps
#define costrank wcost
int S,cl[m],nc,mins[m+1],paid=0;
vector<array<int,m>> parts;
H B[m],selected[m],chosen[a];
vector<H> full[m];
long long np=0,extcalls=0,extnodes=0;
int baserank[m][a],rowdelta[m][n+1],Tbase;
bool classOnly=false;
int O(const H&x,const H&y){int z=0;for(int i=0;i<m;i++)z+=min(x[i],y[i]);return z;}
void partitions(int z,int k){if(z==m){array<int,m> p;copy(cl,cl+m,p.begin());parts.push_back(p);return;}for(int c=0;c<=k;++c){cl[z]=c;partitions(z+1,max(k,c+1));}}
void ranksetup(){
 fill(incoming,incoming+m,0);
 for(int b=0;b<m;b++)for(int z=0;z<m;z++)if(z!=b&&(s[b]>>z&1))incoming[z]++;
 rankcaps();weights();project();Tbase=2*S;
 for(int z=0;z<m;z++)for(int r=0;r<a;r++){
  int best=INF;for(int u=(r<heavy[z]);u<=caprank[z][r];u++)best=min(best,costrank[z][r][u]);baserank[z][r]=best;Tbase-=best;
 }
 for(int z=0;z<m;z++)for(int u=0;u<=n;u++){
  rowdelta[z][u]=INF;for(int r=1;r<a;r++)if(u>=(r<heavy[z])&&u<=caprank[z][r])rowdelta[z][u]=min(rowdelta[z][u],costrank[z][r][u]-baserank[z][r]);
 }
}
int delta(int c,int z,int u){if(cl[z]!=c)return rowdelta[z][u];return (u>=1&&u<=caprank[z][0])?costrank[z][0][u]-baserank[z][0]:INF;}
using Key=uint64_t;
unordered_map<Key,vector<H>> fullcache;
long long cachemiss=0,cachehit=0;
Key fkey(int c,const H&h){Key k=0;for(int z=0;z<m;z++)if(cl[z]==c)k|=1u<<z;for(int z=0;z<m;z++)k|=Key(h[z])<<(8+5*z);return k;}
void extend(int c,int z,int left,H&h,int d,const int*suf,vector<H>&out){
 if(d+suf[z]>Tbase)return;
 if(z==m){if(!left)out.push_back(h);return;}
 int cap=cl[z]==c?caprank[z][0]:*max_element(caprank[z]+1,caprank[z]+a);
 int lo=selected[c][z],need=0;for(int k=z+1;k<m;k++)need+=selected[c][k];
 for(int x=lo;x<=min(cap,left-need);x++){
  h[z]=x;bool ok=true;for(int b=0;b<m;b++)if(O(h,B[b])>R){ok=false;break;}
  if(ok)extend(c,z+1,left-x,h,d+delta(c,z,x),suf,out);
 }h[z]=lo;
}
const vector<H>& getfull(int c,const H&h0){
 Key key=fkey(c,h0);auto it=fullcache.find(key);if(it!=fullcache.end()){++cachehit;return it->second;}
 ++cachemiss;auto&out=fullcache[key];int suf[m+1]={};for(int z=m-1;z>=0;z--){int v=INF;for(int u=h0[z];u<=n;u++)v=min(v,delta(c,z,u));suf[z]=suf[z+1]+v;}
 H h=h0;selected[c]=h0;extend(c,0,n,h,0,suf,out);return out;
}
bool compat(int c,const H&x,int d,const H&y){if(O(x,y)>R || O(x,y)<R-(S-paid))return false;for(int z=0;z<m;++z){if(cl[z]==c&&x[z]<y[z])return false;if(cl[z]==d&&y[z]<x[z])return false;}return true;}
unordered_map<uint64_t,int> rankcache[m];
int rankDP(int z,uint64_t key){auto it=rankcache[z].find(key);if(it!=rankcache[z].end())return it->second;
 int v[a],len=0;for(int u=9;u>=0;u--)for(int k=0;k<int((key>>(4*u))&15);k++)v[len++]=u;
 int dp[12],next[12];fill(dp,dp+12,INF);dp[0]=0;
 for(int r=1;r<a;r++){copy(dp,dp+12,next);for(int i=0;i<len;i++){int u=v[i];if(u>=(r<heavy[z])&&u<=caprank[z][r])next[i+1]=min(next[i+1],dp[i]+costrank[z][r][u]-baserank[z][r]);}copy(next,next+12,dp);}
 return rankcache[z][key]=dp[len];}
int rankassign(int mask){int total=0;for(int z=0;z<m;z++){
 uint64_t key=0;for(int c=0;c<a;c++)if((mask>>c&1)&&c!=cl[z]){if(chosen[c][z]>9)return INF;key+=1ULL<<(4*chosen[c][z]);}
 if(mask>>cl[z]&1)total+=delta(cl[z],z,chosen[cl[z]][z]);
 total+=rankDP(z,key);if(total>Tbase)return total;
 }return total;}
long long completecalls=0,completenodes=0,domainsize=0,emptydomains=0;
struct Extra{H h;int df;uint64_t masks;};vector<Extra> extra;
int extraval[m][n+1],suffixcost[m+1],suffixmass[m+1],ownermax[m];
// Residual mixed allocation: one subset of the unplaced singleton labels per row.
uint32_t cmixed[m],leftover,chosenmixed[m];int sid[m][m],E,from[32],to[32];
int residualN,residualAll;vector<H> residualHist;vector<uint32_t> residualUsed;uint64_t validMasks;long long mixprune=0,mixend=0;
int aaCost[a][a+1],mixCost[m][a][2][m];
int classMixedCost[m],classCostLower=0;long long exactPrune=0;
void exactSetup(){
 for(int r=0;r<a;r++){vector<int>w{2*(r-1)};for(int u=0;u<a;u++)if(u!=r)w.push_back(r+u-5);sort(w.begin(),w.end());int cur=0;for(int x:w)cur-=min(0,x);aaCost[r][0]=cur;for(int j=1;j<=a;j++){cur+=w[j-1];aaCost[r][j]=cur;}}
 for(int z=0;z<m;z++)for(int r=0;r<a;r++)for(int h=0;h<=1;h++)for(int k=0;k<=incoming[z];k++){int hw=2*(r-heavy[z]),sw=2*(r-1);mixCost[z][r][h][k]=(h?max(0,hw):max(0,-hw))+k*max(0,sw)+(incoming[z]-k)*max(0,-sw);}
}
void mixedData(uint32_t used,H&hv,H&kv){hv.fill(1);kv.fill(0);for(uint32_t u=used;u;u&=u-1){int i=__builtin_ctz(u);hv[from[i]]=0;kv[to[i]]++;}}
H reqHeavy[m],reqSingle[m];long long profilePrune=0,profileGlobalPrune=0,profileOptionPrune=0;
int singleProfileBound(int Z,const H&h,uint32_t used){H hv,kv;mixedData(used,hv,kv);int p=0;for(int z=0;z<m;z++){const auto &cond=(Z>>z&1)?cp::ownerCondition(z,hv[z],kv[z],h[z]):cp::nonCondition(z,hv[z],kv[z],h[z],1);int j=cp::firstAnd(cp::root[z],cond,cp::ixz[z]->W);if(j<0)return INF;p+=(*cp::psz[z])[j].p;if(p>S)return p;}return p;}
int addProfileBound(int i,int c,const H&h,uint32_t used){mixedData(used,reqHeavy[c],reqSingle[c]);int p=0;for(int z=0;z<m;z++){int W=cp::ixz[z]->W,hv=reqHeavy[c][z],kv=reqSingle[c][z];auto &dst=cp::states[i+1][z];const auto &src=cp::states[i][z];copy_n(src.begin(),W,dst.begin());if(cl[z]==c)cp::intersect(dst,cp::ownerCondition(z,hv,kv,h[z]),W);else{int threshold[m],num=0;threshold[num++]=h[z];for(int j=0;j<i;j++){int d=order_[j];if(cl[z]!=d&&reqHeavy[d][z]==hv&&reqSingle[d][z]==kv&&selected[d][z]<=h[z])threshold[num++]=selected[d][z];}for(int k=0;k<num;k++){int t=threshold[k],cnt=1;for(int j=0;j<i;j++){int d=order_[j];if(cl[z]!=d&&reqHeavy[d][z]==hv&&reqSingle[d][z]==kv&&selected[d][z]>=t)cnt++;}cp::intersect(dst,cp::nonCondition(z,hv,kv,t,cnt),W);}}int j=cp::first(dst,W);if(j<0)return INF;p+=(*cp::psz[z])[j].p;if(p>S)return p;}return p;}

int exactRowCost(int Z,const H&h,uint32_t used){H hv,kv;mixedData(used,hv,kv);int total=0;for(int z=0;z<m;z++){int aa=h[z]-hv[z]-kv[z];if(aa<0||aa>a)return INF;int best=INF;for(int r=(Z>>z&1)?0:1;r<((Z>>z&1)?1:a);r++)if(h[z]>=(r<heavy[z])&&h[z]<=caprank[z][r])best=min(best,aaCost[r][aa]+mixCost[z][r][hv[z]][kv[z]]-baserank[z][r]);total+=best;if(total>Tbase)return total;}return total;}
// Cache by owner bitmask, lower histogram and exact chosen singleton labels.
unordered_map<Key,int> exactCache;
int exactOptionCost(int c,const H&h,uint32_t used){Key k=fkey(c,h)|(Key(used)<<48);auto it=exactCache.find(k);if(it!=exactCache.end())return it->second;int best=INF;int Z=0;for(int z=0;z<m;z++)if(cl[z]==c)Z|=1<<z;for(auto &u:getfull(c,h)){best=min(best,exactRowCost(Z,u,used));if(!best)break;}return exactCache[k]=best;}

void residualSetup(uint32_t used){leftover=((1u<<E)-1)&~used;vector<int> ids;for(int i=0;i<E;i++)if(leftover>>i&1)ids.push_back(i);residualN=ids.size();if(residualN>S||residualN>5)abort();residualAll=(1<<residualN)-1;residualHist.assign(residualAll+1,H{});residualUsed.assign(residualAll+1,0);validMasks=0;
 for(int t=0;t<=residualAll;t++){H h;h.fill(1);int columns=0;bool ok=true;for(int i=0;i<residualN;i++)if(t>>i&1){int b=from[ids[i]],z=to[ids[i]];if(columns>>b&1){ok=false;break;}columns|=1<<b;--h[b];++h[z];}if(ok){residualHist[t]=h;for(int i=0;i<residualN;i++)if(t>>i&1)residualUsed[t]|=1u<<ids[i];validMasks|=1ULL<<t;}}
}
uint64_t compatibleMasks(const H&h){uint64_t out=0;for(uint64_t u=validMasks;u;u&=u-1){int t=__builtin_ctzll(u);bool ok=true;for(int z=0;z<m;z++)if(h[z]<residualHist[t][z]){ok=false;break;}if(ok)out|=1ULL<<t;}return out;}
uint64_t combineMasks(uint64_t state,uint64_t options){uint64_t out=0;for(uint64_t p=state;p;p&=p-1){int i=__builtin_ctzll(p);for(uint64_t q=options;q;q&=q-1){int j=__builtin_ctzll(q);if(!(i&j))out|=1ULL<<(i|j);}}return out;}
int extraCost(int z,int x){uint64_t key=1ULL<<(4*x);for(int c=0;c<nc;c++)if(c!=cl[z]){if(chosen[c][z]>9)return INF;key+=1ULL<<(4*chosen[c][z]);}return rankDP(z,key)+delta(cl[z],z,chosen[cl[z]][z]);}
void extradomain(int z,int left,H&h,int cost,int def,int budget,uint64_t masks){
 if(!masks||cost+suffixcost[z]>Tbase-2*def||left>suffixmass[z])return;
 if(z==m){if(left)return;int df=0;for(int c=0;c<nc;c++){int o=O(h,chosen[c]);if(o>R)return;df+=R-o;}if(df>budget||cost+2*(def+df)>Tbase)return;for(uint64_t u=masks;u;u&=u-1){int t=__builtin_ctzll(u);if(exactRowCost(0,h,residualUsed[t])+classCostLower+2*(def+df)>Tbase)masks&=~(1ULL<<t);}if(!masks){++exactPrune;return;}for(int b=0;b<m;b++)if(O(h,B[b])>R)return;extra.push_back({h,df,masks});return;}
 for(int x=0;x<=min(left,ownermax[z]);x++)if(extraval[z][x]+cost+suffixcost[z+1]<=Tbase-2*def){h[z]=x;bool ok=true;for(int c=0;c<nc;c++)if(O(h,chosen[c])>R){ok=false;break;}if(ok)for(int b=0;b<m;b++)if(O(h,B[b])>R){ok=false;break;}uint64_t next=masks;for(uint64_t u=masks;u;u&=u-1){int t=__builtin_ctzll(u);if(x<residualHist[t][z])next&=~(1ULL<<t);}if(ok&&next)extradomain(z+1,left-x,h,cost+extraval[z][x],def,budget,next);else if(ok&&!next)++mixprune;h[z]=0;}
}
bool completeDFS(int d,int def,const vector<int>&rem,uint64_t states){
 ++completenodes;if(d==a){++mixend;return (states>>residualAll)&1;}if((int)rem.size()<a-d)return false;
 for(int ii=0;ii<=(int)rem.size()-(a-d);ii++){int i=rem[ii];auto &q=extra[i];uint64_t nextstates=combineMasks(states,q.masks);if(!nextstates){++mixprune;continue;}int df=def+q.df;bool ok=true;for(int j=nc;j<d;j++){int ov=O(q.h,chosen[j]);if(ov>R){ok=false;break;}df+=R-ov;}if(!ok||df+paid>S)continue;chosen[d]=q.h;if(rankassign((1<<(d+1))-1)+2*df>Tbase)continue;
  vector<int> next;for(int jj=ii+1;jj<(int)rem.size();jj++){int k=rem[jj],o=O(extra[k].h,q.h);if(o<=R&&df+extra[k].df+R-o+paid<=S)next.push_back(k);}if(completeDFS(d+1,df,next,nextstates))return true;
 }return false;
}
bool completeRows(int def){++completecalls;extra.clear();int budget=S-paid-def;if(budget<0)return false;
 for(int z=0;z<m;z++){ownermax[z]=min(chosen[cl[z]][z],*max_element(caprank[z]+1,caprank[z]+a));for(int x=0;x<=ownermax[z];x++)extraval[z][x]=extraCost(z,x);}
 suffixcost[m]=suffixmass[m]=0;for(int z=m-1;z>=0;z--){int v=INF,mx=0;for(int x=0;x<=ownermax[z];x++)if(extraval[z][x]<INF){v=min(v,extraval[z][x]);mx=x;}suffixcost[z]=suffixcost[z+1]+v;suffixmass[z]=suffixmass[z+1]+mx;}
 H h{};extradomain(0,n,h,0,def,budget,validMasks);domainsize+=extra.size();if(extra.empty())++emptydomains;
 vector<int> rem(extra.size());iota(rem.begin(),rem.end(),0);return completeDFS(nc,def,rem,1);
}
bool extsearch(vector<int> rem[m],int d,int mask,int def=0){++extnodes;if(d==nc){classCostLower=0;for(int i=0;i<nc;i++)classCostLower+=classMixedCost[i];return classOnly||completeRows(def);}int c=-1;for(int i=0;i<nc;++i)if(!(mask>>i&1)&&(c<0||rem[i].size()<rem[c].size()))c=i;
 for(int j:rem[c]){chosen[c]=full[c][j];int df=def;for(int k=0;k<nc;++k)if(mask>>k&1)df+=R-O(chosen[c],chosen[k]);int newmask=mask|(1<<c);if(df+paid>S)continue;int rc=rankassign(newmask);int Z=0;for(int z=0;z<m;z++)if(cl[z]==c)Z|=1<<z;classMixedCost[c]=exactRowCost(Z,chosen[c],chosenmixed[c]);int exact=0;for(int i=0;i<nc;i++)if(newmask>>i&1)exact+=classMixedCost[i];if(max(rc,exact)+2*df>Tbase){++exactPrune;continue;}
  bool ok=true;vector<int> next[m];int minfuture=0;
  for(int k=0;k<nc;++k)if(!(newmask>>k&1)){
   int best=100;
   for(int v:rem[k])if(compat(c,full[c][j],k,full[k][v])){
    int add=0;for(int w=0;w<nc;w++)if(newmask>>w&1)add+=R-O(full[k][v],chosen[w]);
    if(df+add+paid>S||rc+2*(df+add)>Tbase)continue;
    next[k].push_back(v);best=min(best,add);
   }
   if(next[k].empty()){ok=false;break;}minfuture+=best;if(df+minfuture+paid>S||rc+2*(df+minfuture)>Tbase){ok=false;break;}
  }
  if(ok&&extsearch(next,d+1,newmask,df))return true;
 }return false;}
bool extendall(){++extcalls;vector<int> rem[m];for(int c=0;c<nc;++c){full[c]=getfull(c,selected[c]);if(full[c].empty())return false;int Z=0;for(int z=0;z<m;z++)if(cl[z]==c)Z|=1<<z;for(int j=0;j<(int)full[c].size();j++)if(exactRowCost(Z,full[c][j],chosenmixed[c])<=Tbase)rem[c].push_back(j);if(rem[c].empty())return false;}bool changed=true;while(changed){changed=false;for(int c=0;c<nc;++c)for(int d=0;d<nc;++d)if(c!=d){vector<int> nr;for(int i:rem[c]){bool ok=false;for(int j:rem[d])if(compat(c,full[c][i],d,full[d][j])){ok=true;break;}if(ok)nr.push_back(i);}if(nr.empty())return false;if(nr.size()!=rem[c].size()){rem[c].swap(nr);changed=true;}}}return extsearch(rem,0,0);}
struct CO{H h;uint32_t used,shift;int cost,aa;};
vector<CO> copts[256];bool ready[256];int mincost[256],cmask[m];uint32_t ownmask[256];
long long classcalls=0,classoptions=0,classnodes=0,joincalls=0;
int ownercap(int Z,int z){if(Z>>z&1)return caprank[z][0];int v=0;for(int r=1;r<a;r++)v=max(v,caprank[z][r]);return v;}
bool cheapvalid(const H&h,int Z){for(int z=0;z<m;z++)if(h[z]>ownercap(Z,z))return false;for(int b=0;b<m;b++)if(O(h,B[b])>R)return false;return true;}
void aaopts(int Z,int z,int cost,int useddiag,H&h,uint32_t used,int mass,int aa,int foreign){
 if(cost+foreign>S || mass>n)return;
 if(z==m){if(!cheapvalid(h,Z))return;if(singleProfileBound(Z,h,used)>S){++profileOptionPrune;return;}copts[Z].push_back({h,used,ownmask[Z]^used,cost,aa});mincost[Z]=min(mincost[Z],cost);return;}
 if(!(Z>>z&1)){aaopts(Z,z+1,cost,useddiag,h,used,mass,aa,foreign);return;}
 for(int d=0;d<=1;d++){if(!d&&useddiag)continue;for(int t=0;t<=4;t++){int pay=d+t*(t+1)/2,add=5-d-t;if(cost+pay+foreign>S)break;h[z]+=add;if(h[z]<=ownercap(Z,z))aaopts(Z,z+1,cost+pay,useddiag+1-d,h,used,mass+add,aa+pay,foreign);h[z]-=add;}}
}
void mixedopts(int Z,int b,int cost,H&h,uint32_t used,int minremain,int foreign){
 if(cost+foreign+minremain+__builtin_popcount(Z)-1>S)return;
 if(b==m){aaopts(Z,0,cost,0,h,used,m,0,foreign);return;}
 int ow=__builtin_popcount(s[b]&Z&~(1<<b));int lo=ow-((!(Z>>b&1)&&ow)?1:0);
 int choices=(Z>>b&1)?1<<b:s[b];
 for(int z=0;z<m;z++)if(choices>>z&1){int pay=ow-((z!=b&&(Z>>z&1))?1:0);h[z]++;if(h[z]<=ownercap(Z,z))mixedopts(Z,b+1,cost+pay,h,used|(z==b?0u:1u<<sid[b][z]),minremain-lo,foreign+(z!=b&&!(Z>>z&1)));h[z]--;}
}
void getopts(int Z){if(ready[Z])return;ready[Z]=true;mincost[Z]=S+1;copts[Z].clear();++classcalls;int low=0;for(int b=0;b<m;b++){int ow=__builtin_popcount(s[b]&Z&~(1<<b));low+=ow-((!(Z>>b&1)&&ow)?1:0);}H h{};mixedopts(Z,0,0,h,0,low,0);
 auto &v=copts[Z];sort(v.begin(),v.end(),[](const CO&x,const CO&y){return tie(x.used,x.h,x.cost)<tie(y.used,y.h,y.cost);});v.erase(unique(v.begin(),v.end(),[](const CO&x,const CO&y){return x.used==y.used&&x.h==y.h;}),v.end());sort(v.begin(),v.end(),[](const CO&x,const CO&y){return x.cost<y.cost;});classoptions+=v.size();}
struct PairHash{size_t operator()(const pair<Key,Key>&p)const{return p.first*0x9e3779b97f4a7c15ULL ^ (p.second+(p.second>>13));}};
unordered_map<pair<Key,Key>,int,PairHash> paircache;
long long pairhits=0,pairmiss=0;
int pairdef(int c,const H&x,int d,const H&y){
 Key k1=fkey(c,x),k2=fkey(d,y);if(k1>k2)swap(k1,k2);pair<Key,Key> k{k1,k2};auto it=paircache.find(k);if(it!=paircache.end()){++pairhits;return it->second;}++pairmiss;
 auto &u=getfull(c,x);auto &v=getfull(d,y);int best=100;
 for(auto &a:u)for(auto &b:v){int o=O(a,b);if(o>R||R-o>=best)continue;bool ok=true;for(int z=0;z<m;z++){if((cl[z]==c&&a[z]<b[z])||(cl[z]==d&&b[z]<a[z])){ok=false;break;}}if(ok){best=R-o;if(best==0){paircache[k]=0;return 0;}}}
 paircache[k]=best;return best;
}
bool joinclass(int i,int cost,uint32_t used,uint32_t shifted=0,int aa=0,int pd=0,int exact=0){++classnodes;if(cost+mins[i]+pd>S||aa+__builtin_popcount(shifted)+pd>S||exact+2*pd>Tbase)return false;if(i==nc){++joincalls;for(int b=0;b<m;b++)if(__builtin_popcount(cmixed[b]&~used)>a-nc)return false;paid=cost;if(!cp::globalBound(nc,S-pd)){++profileGlobalPrune;return false;}residualSetup(used);return extendall();}int c=order_[i],Z=cmask[c];for(auto &o:copts[Z]){if(cost+o.cost+mins[i+1]+pd>S)break;if(o.used&used || aa+o.aa+__builtin_popcount(shifted|o.shift)+pd>S)continue;bool ok=true;for(int j=0;j<i;j++)if(O(o.h,selected[order_[j]])>R){ok=false;break;}if(!ok)continue;selected[c]=o.h;chosenmixed[c]=o.used;int prof=addProfileBound(i,c,o.h,o.used);if(prof+pd>S){++profilePrune;continue;}if(getfull(c,o.h).empty())continue;int ex=exact+exactOptionCost(c,o.h,o.used);if(ex+2*pd>Tbase){++exactPrune;continue;}int pp=pd;for(int j=0;j<i;j++){int d=order_[j];pp+=pairdef(c,o.h,d,selected[d]);if(cost+o.cost+mins[i+1]+pp>S||aa+o.aa+__builtin_popcount(shifted|o.shift)+pp>S||ex+2*pp>Tbase||prof+pp>S){ok=false;break;}}if(ok&&joinclass(i+1,cost+o.cost,used|o.used,shifted|o.shift,aa+o.aa,pp,ex))return true;}return false;}
bool survivesclass(){fullcache.clear();paircache.clear();exactCache.clear();for(int z=0;z<m;z++)rankcache[z].clear();ranksetup();if(Tbase<0)return false;if(!cp::initialize())return false;E=0;for(int b=0;b<m;b++){B[b].fill(0);cmixed[b]=0;for(int z=0;z<m;z++)if(s[b]>>z&1){B[b][z]=z==b?heavy[b]:1;if(z!=b){sid[b][z]=E;from[E]=b;to[E]=z;cmixed[b]|=1u<<E++;}}B[b][0]+=m;}exactSetup();fill(ready,ready+256,false);for(int Z=1;Z<256;Z++){ownmask[Z]=0;for(int b=0;b<m;b++)for(int z=0;z<m;z++)if(z!=b&&(s[b]>>z&1)&&(Z>>z&1))ownmask[Z]|=1u<<sid[b][z];}
 for(auto &p:parts){copy(p.begin(),p.end(),cl);nc=*max_element(cl,cl+m)+1;if(m-nc>S)continue;fill(cmask,cmask+m,0);for(int z=0;z<m;z++)cmask[cl[z]]|=1<<z;int cost=0;bool ok=true;for(int c=0;c<nc;c++){getopts(cmask[c]);cost+=mincost[cmask[c]];if(cost>S){ok=false;break;}order_[c]=c;}if(!ok)continue;++np;sort(order_,order_+nc,[](int i,int j){return copts[cmask[i]].size()<copts[cmask[j]].size();});mins[nc]=0;for(int i=nc-1;i>=0;i--)mins[i]=mins[i+1]+mincost[cmask[order_[i]]];if(joinclass(0,0,0))return true;}return false;}
int main(int argc,char**argv){cp::setupPatterns();partitions(0,0);sort(parts.begin(),parts.end(),[](auto&x,auto&y){return *max_element(x.begin(),x.end())>*max_element(y.begin(),y.end());});int lo=argc>1?atoi(argv[1]):316;classOnly=argc>2&&string(argv[2])=="class-only";ios::sync_with_stdio(false);cin.tie(nullptr);long long total=0,ex=0,by[322]={},exc[322]={};int M;while(cin>>M){for(int z=0;z<m;++z){cin>>s[z];e[z]=__builtin_popcount(s[z])-1;heavy[z]=a-e[z];}if(M<lo)continue;S=321-M;if(S>=*min_element(heavy,heavy+m)||S>5){cerr<<"not tight enough\n";return 2;}++total;++by[M];if(!survivesclass()){ex++;exc[M]++;}else{cout<<M;for(int z=0;z<m;++z)cout<<' '<<s[z];cout<<'\n';}if(total%100==0)cerr<<total<<' '<<ex<<" parts "<<np<<" classcalls "<<classcalls<<" options "<<classoptions<<" nodes "<<classnodes<<" joins "<<joincalls<<'\n';}cerr<<"FINAL total="<<total<<" excluded="<<ex<<" residual="<<total-ex<<" parts="<<np<<" classcalls="<<classcalls<<" classoptions="<<classoptions<<" nodes="<<classnodes<<" joins="<<joincalls<<" extcalls="<<extcalls<<" extnodes="<<extnodes<<" completecalls="<<completecalls<<" completenodes="<<completenodes<<" domainsize="<<domainsize<<" emptydomains="<<emptydomains<<" mixprune="<<mixprune<<" mixend="<<mixend<<" exactPrune="<<exactPrune<<" profilePrune="<<profilePrune<<" profileOptionPrune="<<profileOptionPrune<<" profileGlobalPrune="<<profileGlobalPrune<<'\n';for(int M=0;M<=321;++M)if(by[M])cerr<<M<<' '<<by[M]<<' '<<exc[M]<<'\n';return 0;}
