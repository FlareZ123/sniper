// Direct full rank-zero-class and residual-row enumeration at tight slack.
#define main rank19sym_main
#include "rank19sym-agent9.cpp"
#undef main
#include "colorprofile-exact19-load-agent9.hpp"
using H=array<int,m>;
int S,cl[m],nc,cmask[m],mins[m+1],weightsMin[m+1],orderC[m];
vector<array<int,m>> parts;H B[m],chosen[a],reqSig[a];
int from[32],to[32],sid[m][m],E;uint32_t cmixed[m],ownmask[256];
int O(const H&x,const H&y){int z=0;for(int i=0;i<m;i++)z+=min(x[i],y[i]);return z;}
void partitions(int z,int k){if(z==m){array<int,m> p;copy(cl,cl+m,p.begin());parts.push_back(p);return;}for(int c=0;c<=k;++c){cl[z]=c;partitions(z+1,max(k,c+1));}}
int omission(int v){int t=max(0,4-v);return 1+t*(t+1)/2;}
void mixedData(uint32_t used,H&hv,H&kv){hv.fill(1);kv.fill(0);for(uint32_t u=used;u;u&=u-1){int i=__builtin_ctz(u);hv[from[i]]=0;kv[to[i]]++;}}
struct CO{H h;uint32_t used,shift;int cost,aa,dlo;array<uint16_t,m> sig{};};
vector<CO> copts[256];bool ready[256],minready[256];int mincost[256],minweight[256],coverMemo[256];bool minOnly=false;int aaFloor=0,absoluteMin=0,weightCap=0;long long minCalls=0,minRootEx=0;
long long np=0,classcalls=0,classoptions=0,classnodes=0,joincalls=0,profilePrune=0,globalPrune=0,extraCalls=0,extraNodes=0,extraOptions=0;
// Exact signature costs under root color-profile domains. Indexed by owner flag, signature.
int minp[m][2][320],minload[m][2][320],mint[m][2][320];
using U128=__uint128_t;
U128 env[m][2][320][CP_MAXS+1];
long long envelopePrune=0;
void minSetup(){memset(env,0,sizeof env);for(int z=0;z<m;z++){int L=incoming[z],W=cx::ixz[z]->W,N=2*(L+1)*cx::HC;for(int t=0;t<2;t++)for(int q=0;q<N;q++){minp[z][t][q]=minload[z][t][q]=mint[z][t][q]=INF;}for(int w=0;w<W;w++)for(uint64_t u=cx::root[z][w];u;u&=u-1){auto &p=(*cx::psz[z])[w*64+__builtin_ctzll(u)];for(int r=0;r<a;r++){int H=p.h[r],q=cx::sig((p.heavy>>r)&1,p.k[r],H,L),t=!r;minp[z][t][q]=min(minp[z][t][q],int(p.p));minload[z][t][q]=min(minload[z][t][q],int(p.p)-int(p.load[H]));mint[z][t][q]=min(mint[z][t][q],int(p.load[H]));if(p.load[H]<128)env[z][t][q][p.p]|=U128(1)<<p.load[H];}}}}
// Exact attainable (total penalty,total row load) envelope, relaxing global d,f.
int rowEnvelope(int Z,const H&h,uint32_t used,int localCost){H hv,kv;mixedData(used,hv,kv);U128 dp[CP_MAXS+1]={};dp[0]=1;for(int z=0;z<m;z++){U128 next[CP_MAXS+1]={};int q=cx::sig(hv[z],kv[z],h[z],incoming[z]),t=Z>>z&1;for(int p=0;p<=S;p++){U128 v=env[z][t][q][p];while(v){uint64_t lo=uint64_t(v);int x=lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(v>>64));v&=v-1;for(int j=0;j+p<=S;j++)if(dp[j])next[j+p]|=dp[j]<<x;}}copy(next,next+S+1,dp);}
 int best=INF;for(int p=localCost;p<=S;p++){int low=109-S+p;U128 v=dp[p]&((U128(1)<<110)-1);v&=~((U128(1)<<low)-1);if(v){uint64_t hi=uint64_t(v>>64);int top=hi?127-__builtin_clzll(hi):63-__builtin_clzll(uint64_t(v));best=min(best,109-top);}}return best;}

struct Val{int h,p,q,save,load=0,t=0;};
struct Domains{vector<Val> d[m];int order[m],minmass[m+1],maxmass[m+1],minp[m+1],minq[m+1],minload[m+1],mint[m+1];};
void prep(Domains&ds){iota(ds.order,ds.order+m,0);sort(ds.order,ds.order+m,[&](int x,int y){return ds.d[x].size()<ds.d[y].size();});ds.minmass[m]=ds.maxmass[m]=ds.minp[m]=ds.minq[m]=ds.minload[m]=ds.mint[m]=0;for(int i=m-1;i>=0;i--){auto&v=ds.d[ds.order[i]];int lo=INF,hi=0,p=INF,q=INF,load=INF,t=INF;for(auto x:v){lo=min(lo,x.h);hi=max(hi,x.h);p=min(p,x.p);q=min(q,x.q);load=min(load,x.load);t=min(t,x.t);}ds.minmass[i]=ds.minmass[i+1]+lo;ds.maxmass[i]=ds.maxmass[i+1]+hi;ds.minp[i]=ds.minp[i+1]+p;ds.minq[i]=ds.minq[i+1]+q;ds.minload[i]=ds.minload[i+1]+load;ds.mint[i]=ds.mint[i+1]+t;}}
int bc[m][n+1][m];
void classHist(int Z,uint32_t used,int cost,int foreign,Domains&ds,int i,int left,int p,int q,int save,int load,int t,H&h,H&ov){
 if(minOnly&&((mincost[Z]==absoluteMin&&minweight[Z]==2*absoluteMin)||(cost+q+ds.minq[i]-1>=mincost[Z]&&2*(cost+q+ds.minq[i]-1)>=minweight[Z])))return;
 if(left<ds.minmass[i]||left>ds.maxmass[i]||p+ds.minp[i]>S||cost+foreign+q+ds.minq[i]-1>S||load+ds.minload[i]>S-109||t+ds.mint[i]>109)return;
 if(i==m){if(left)return;int aa=q-save;if(cost+foreign+aa>S)return;int dlo=rowEnvelope(Z,h,used,cost+foreign+aa);if(dlo==INF){++envelopePrune;return;}if(!minOnly&&2*(cost+aa)+dlo<=weightCap){CO o{h,used,ownmask[Z]^used,cost+aa,aa,dlo};H hv,kv;mixedData(used,hv,kv);for(int z=0;z<m;z++)o.sig[z]=cx::sig(hv[z],kv[z],h[z],incoming[z]);copts[Z].push_back(o);}mincost[Z]=min(mincost[Z],cost+aa);minweight[Z]=min(minweight[Z],2*(cost+aa)+dlo);return;}
 int z=ds.order[i];for(auto v:ds.d[z]){if(v.h>left||p+v.p+ds.minp[i+1]>S)continue;bool ok=true;for(int b=0;b<m;b++)if(ov[b]+bc[z][v.h][b]>R){ok=false;break;}if(!ok)continue;h[z]=v.h;for(int b=0;b<m;b++)ov[b]+=bc[z][v.h][b];classHist(Z,used,cost,foreign,ds,i+1,left-v.h,p+v.p,q+v.q,max(save,v.save),load+v.load,t+v.t,h,ov);for(int b=0;b<m;b++)ov[b]-=bc[z][v.h][b];}
}
void genHist(int Z,uint32_t used,int cost,int foreign){H hv,kv;mixedData(used,hv,kv);Domains ds;for(int z=0;z<m;z++){int owner=Z>>z&1,base=hv[z]+kv[z];for(int h=base;h<=n;h++){int q=cx::sig(hv[z],kv[z],h,incoming[z]),p=minp[z][owner][q];if(p<=S){int v=h-base;ds.d[z].push_back({h,p,owner?omission(v):0,owner&&v>=5,minload[z][owner][q],mint[z][owner][q]});}}if(ds.d[z].empty())return;}prep(ds);H h{},ov{};classHist(Z,used,cost,foreign,ds,0,n,0,0,0,0,0,h,ov);}
void mixedopts(int Z,int b,int cost,uint32_t used,int minremain,int foreign){
 if(minOnly&&((mincost[Z]==absoluteMin&&minweight[Z]==2*absoluteMin)||(cost+minremain+aaFloor>=mincost[Z]&&2*(cost+minremain+aaFloor)>=minweight[Z])))return;
 if(cost+foreign+minremain+__builtin_popcount((unsigned)Z)-1>S)return;
 if(b==m){genHist(Z,used,cost,foreign);return;}
 int ow=__builtin_popcount((unsigned)(s[b]&Z&~(1<<b))),lo=ow-((!(Z>>b&1)&&ow)?1:0),choices=(Z>>b&1)?1<<b:s[b];
 for(int z=0;z<m;z++)if(choices>>z&1){int pay=ow-((z!=b&&(Z>>z&1))?1:0);mixedopts(Z,b+1,cost+pay,used|(z==b?0u:1u<<sid[b][z]),minremain-lo,foreign+(z!=b&&!(Z>>z&1)));}
}
int minAA(int Z){int k=__builtin_popcount((unsigned)Z);return k==1?0:k==2?1:k==3?4:9;}
int minShift(int Z){int low=0;for(int b=0;b<m;b++){int ow=__builtin_popcount((unsigned)(s[b]&Z&~(1<<b)));low+=ow-((!(Z>>b&1)&&ow)?1:0);}return low;}
int getmin(int Z){if(minready[Z])return mincost[Z];minready[Z]=true;mincost[Z]=S+1;minweight[Z]=2*S+1;++minCalls;aaFloor=minAA(Z);int low=minShift(Z);absoluteMin=low+aaFloor;if(absoluteMin>S)return mincost[Z];minOnly=true;mixedopts(Z,0,0,0,low,0);minOnly=false;return mincost[Z];}
int minCover(int mask){if(!mask)return 0;int&best=coverMemo[mask];if(best>=0)return best;best=2*S+1;int bit=mask&-mask;for(int Z=mask;Z;Z=(Z-1)&mask)if(Z&bit){int cheap=2*(minAA(Z)+minShift(Z));if(cheap>=best||cheap>2*S)continue;getmin(Z);int v=minweight[Z];if(v>=best||v>2*S)continue;best=min(best,v+minCover(mask^Z));if(!best)break;}return best;}
void getopts(int Z){if(ready[Z])return;ready[Z]=true;int old=getmin(Z),oldw=minweight[Z];copts[Z].clear();++classcalls;if(old>S)return;mincost[Z]=S+1;minweight[Z]=2*S+1;minOnly=false;weightCap=2*S-minCover(255^Z);mixedopts(Z,0,0,0,minShift(Z),0);if(mincost[Z]!=old||minweight[Z]!=oldw)abort();auto&v=copts[Z];sort(v.begin(),v.end(),[](const CO&x,const CO&y){return x.cost<y.cost;});classoptions+=v.size();}
// Rows are selected in physical order 0,...,depth-1; owner index is ownerRow[z].
int ownerRow[m];
long long loadPrune=0;
int addProfile(int depth,int Z,const H&h,uint32_t used,int budget){H hv,kv;mixedData(used,hv,kv);int p=0;for(int z=0;z<m;z++){int W=cx::ixz[z]->W,q=cx::sig(hv[z],kv[z],h[z],incoming[z]);reqSig[depth][z]=q;auto&dst=cx::states[depth+1][z];copy_n(cx::states[depth][z].begin(),W,dst.begin());if(Z>>z&1)cx::intersect(dst,cx::ownerCondition(z,q),W);else{int k=1;for(int j=0;j<depth;j++)if(j!=ownerRow[z]&&reqSig[j][z]==q)k++;cx::intersect(dst,cx::nonCondition(z,q,k),W);}int j=cx::first(dst,W);if(j<0)return INF;p+=(*cx::psz[z])[j].p;if(p>budget)return p;}
 // The sum of deficits of all pairs incident to chosen rows is
 // 109*k - sum_z sum_x load_z(H_xz) - D_selected.
 int df=S-budget,k=depth+1,score=0,loT[a]={};
 for(int z=0;z<m;z++){int best=INF,low[a]={};fill(low,low+k,INF);for(int w=0;w<cx::ixz[z]->W;w++)for(uint64_t u=cx::states[k][z][w];u;u&=u-1){auto&q=(*cx::psz[z])[w*64+__builtin_ctzll(u)];if(q.p>budget)break;int t=q.load[h[z]];low[depth]=min(low[depth],t);for(int j=0;j<depth;j++){int tt=q.load[chosen[j][z]];t+=tt;low[j]=min(low[j],tt);}best=min(best,int(q.p)-t);}score+=best;for(int j=0;j<k;j++)loT[j]+=low[j];}
 if(score>S-109*k+df){++loadPrune;return INF;}
 for(int j=0;j<k;j++){const H&hj=j==depth?h:chosen[j];int dj=0;for(int l=0;l<k;l++)if(l!=j)dj+=R-O(hj,l==depth?h:chosen[l]);if(loT[j]>109-dj){++loadPrune;return INF;}}
 return p;}
// At the class leaf, enumerate exact full histograms for all residual row mixed choices.
struct Extra{H h;uint32_t used;int df;};vector<Extra> extra;
void extraHist(uint32_t used,Domains&ds,int i,int left,int p,int def,H&h,H&ov,int budget){
 if(left<ds.minmass[i]||left>ds.maxmass[i]||p+ds.minp[i]>budget)return;
 if(i==m){if(left)return;int df=0;for(int j=0;j<nc;j++){int o=O(h,chosen[j]);if(o>R)return;df+=R-o;}if(df>budget||p+df>budget)return;extra.push_back({h,used,df});return;}
 int z=ds.order[i];for(auto v:ds.d[z]){if(v.h>left||p+v.p+ds.minp[i+1]>budget)continue;bool ok=true;for(int b=0;b<m;b++)if(ov[b]+bc[z][v.h][b]>R){ok=false;break;}if(!ok)continue;h[z]=v.h;for(int b=0;b<m;b++)ov[b]+=bc[z][v.h][b];extraHist(used,ds,i+1,left-v.h,p+v.p,def,h,ov,budget);for(int b=0;b<m;b++)ov[b]-=bc[z][v.h][b];}
}
void genExtra(uint32_t used,int budget){H hv,kv;mixedData(used,hv,kv);Domains ds;for(int z=0;z<m;z++){int base=hv[z]+kv[z],W=cx::ixz[z]->W;for(int h=base;h<=n;h++){int q=cx::sig(hv[z],kv[z],h,incoming[z]),k=1;for(int j=0;j<nc;j++)if(j!=ownerRow[z]&&reqSig[j][z]==q)k++;int t=cx::firstAnd(cx::states[nc][z],cx::nonCondition(z,q,k),W);if(t>=0){int p=(*cx::psz[z])[t].p;if(p<=budget)ds.d[z].push_back({h,p,0,0});}}if(ds.d[z].empty())return;}prep(ds);H h{},ov{};extraHist(used,ds,0,n,0,0,h,ov,budget);}
bool extraDFS(int depth,int df,uint32_t used,uint32_t all,const vector<int>&rem){++extraNodes;if(depth==a)return used==all&&cx::globalBound(depth,S-df);if((int)rem.size()<a-depth)return false;for(int ii=0;ii<=(int)rem.size()-(a-depth);ii++){int id=rem[ii];auto&x=extra[id];if(x.used&used)continue;int nd=df+x.df;bool ok=true;for(int j=nc;j<depth;j++){int o=O(chosen[j],x.h);if(o>R){ok=false;break;}nd+=R-o;}if(!ok||nd>S)continue;if(addProfile(depth,0,x.h,x.used,S-nd)>S-nd)continue;chosen[depth]=x.h;uint32_t nu=used|x.used;vector<int> next;for(int jj=ii+1;jj<(int)rem.size();jj++){int k=rem[jj];if(extra[k].used&nu)continue;int o=O(extra[k].h,x.h);if(o<=R&&nd+extra[k].df+R-o<=S)next.push_back(k);}uint32_t cover=nu;for(int k:next)cover|=extra[k].used;if(cover!=all)continue;if(extraDFS(depth+1,nd,nu,all,next))return true;}return false;}
bool completeRows(uint32_t used,int df){++extraCalls;uint32_t all=((1u<<E)-1)&~used;extra.clear();for(uint32_t t=all;;t=(t-1)&all){int mask=0;bool ok=true;for(uint32_t q=t;q;q&=q-1){int b=from[__builtin_ctz(q)];if(mask>>b&1){ok=false;break;}mask|=1<<b;}if(ok)genExtra(t,S-df);if(!t)break;}extraOptions+=extra.size();vector<int> rem(extra.size());iota(rem.begin(),rem.end(),0);return extraDFS(nc,df,0,all,rem);}
vector<int> active[m];long long arcEx=0,arcProfiles=0,arcOptions=0;
bool augment(int c,const int*mask,int*match,int&seen){for(int q=mask[c]&~seen;q;q&=q-1){int r=__builtin_ctz((unsigned)q);if(seen>>r&1)continue;seen|=1<<r;if(match[r]<0||augment(match[r],mask,match,seen)){match[r]=c;return true;}}return false;}
bool arcPartition(int cost,int weight){
 for(int c=0;c<nc;c++){int Z=cmask[c];active[c].clear();int maxCost=S-cost+mincost[Z],maxWeight=2*S-weight+minweight[Z];for(int i=0;i<(int)copts[Z].size();i++){auto&o=copts[Z][i];if(o.cost<=maxCost&&2*o.cost+o.dlo<=maxWeight)active[c].push_back(i);}if(active[c].empty())return false;}
 for(int z=0;z<m;z++)cx::states[0][z]=cx::root[z];
 for(int it=0;it<2;it++){
  uint16_t allowed[m][320]={};for(int c=0;c<nc;c++)for(int i:active[c]){auto&o=copts[cmask[c]][i];for(int z=0;z<m;z++)allowed[z][o.sig[z]]|=1<<c;}
  int tmin[m][2][320],smin[m][2][320],lmin[m][2][320];fill(&tmin[0][0][0],&tmin[0][0][0]+m*2*320,INF);fill(&smin[0][0][0],&smin[0][0][0]+m*2*320,INF);fill(&lmin[0][0][0],&lmin[0][0][0]+m*2*320,INF);
  int total=0;
  for(int z=0;z<m;z++){int L=incoming[z],own=cl[z],others=((1<<nc)-1)^(1<<own),W=cx::ixz[z]->W;auto&bits=cx::states[0][z];for(int w=0;w<W;w++)for(uint64_t u=bits[w];u;u&=u-1){int j=w*64+__builtin_ctzll(u);auto&p=(*cx::psz[z])[j];int sig[a],ms[m]={};for(int r=0;r<a;r++)sig[r]=cx::sig((p.heavy>>r)&1,p.k[r],p.h[r],L);bool ok=allowed[z][sig[0]]>>own&1;if(ok){int cov=0;for(int r=1;r<a;r++){int cands=allowed[z][sig[r]]&others;cov|=cands;for(int c=cands;c;c&=c-1)ms[__builtin_ctz((unsigned)c)]|=1<<(r-1);}ok=cov==others;if(ok){int mat[a];fill(mat,mat+a,-1);for(int c=others;c;c&=c-1){int seen=0;if(!augment(__builtin_ctz((unsigned)c),ms,mat,seen)){ok=false;break;}}}}if(!ok){bits[w]&=~(1ULL<<(j%64));++arcProfiles;continue;}for(int r=0;r<a;r++){int t=!r,q=sig[r];tmin[z][t][q]=min(tmin[z][t][q],int(p.p));smin[z][t][q]=min(smin[z][t][q],int(p.p)-int(p.load[p.h[r]]));lmin[z][t][q]=min(lmin[z][t][q],int(p.load[p.h[r]]));}}
   int j=cx::first(bits,W);if(j<0)return false;total+=(*cx::psz[z])[j].p;if(total>S)return false;}
  if(!cx::globalBound(0,S))return false;
  bool changed=false;for(int c=0;c<nc;c++){int Z=cmask[c],k=0;for(int i:active[c]){auto&o=copts[Z][i];int p=0,load=0,t=0;for(int z=0;z<m;z++){int own=Z>>z&1,q=o.sig[z];p+=tmin[z][own][q];load+=smin[z][own][q];t+=lmin[z][own][q];}if(p>S||load>S-109||t>109){++arcOptions;changed=true;}else active[c][k++]=i;}active[c].resize(k);if(!k)return false;}if(!changed)break;
 }
 return true;
}
bool joinclass(int depth,int cost,uint32_t used,uint32_t shifted=0,int aa=0,int df=0,int weighted=0){++classnodes;if(cost+mins[depth]+df>S||aa+__builtin_popcount(shifted)+df>S||weighted+weightsMin[depth]>2*S)return false;if(depth==nc){++joincalls;for(int b=0;b<m;b++)if(__builtin_popcount(cmixed[b]&~used)>a-nc)return false;if(!cx::globalBound(depth,S-df)){++globalPrune;return false;}return completeRows(used,df);}int Z=cmask[orderC[depth]];for(int oid:active[orderC[depth]]){auto&o=copts[Z][oid];if(cost+o.cost+mins[depth+1]+df>S)break;if(o.used&used||aa+o.aa+__builtin_popcount(shifted|o.shift)+df>S||weighted+2*o.cost+o.dlo+weightsMin[depth+1]>2*S)continue;int nd=df;bool ok=true;for(int j=0;j<depth;j++){int ov=O(o.h,chosen[j]);if(ov>R){ok=false;break;}nd+=R-ov;}if(!ok||cost+o.cost+mins[depth+1]+nd>S||aa+o.aa+__builtin_popcount(shifted|o.shift)+nd>S)continue;if(addProfile(depth,Z,o.h,o.used,S-nd)>S-nd){++profilePrune;continue;}chosen[depth]=o.h;if(joinclass(depth+1,cost+o.cost,used|o.used,shifted|o.shift,aa+o.aa,nd,weighted+2*o.cost+o.dlo))return true;}return false;}
bool survives(){if(!cx::initialize(S))return false;E=0;for(int b=0;b<m;b++){B[b].fill(0);cmixed[b]=0;for(int z=0;z<m;z++)if(s[b]>>z&1){B[b][z]=z==b?heavy[b]:1;if(z!=b){sid[b][z]=E;from[E]=b;to[E]=z;cmixed[b]|=1u<<E++;}}B[b][0]+=m;}for(int z=0;z<m;z++)for(int h=0;h<=n;h++)for(int b=0;b<m;b++)bc[z][h][b]=min(h,B[b][z]);minSetup();fill(ready,ready+256,false);fill(minready,minready+256,false);fill(coverMemo,coverMemo+256,-1);for(int Z=1;Z<256;Z++){ownmask[Z]=0;for(int i=0;i<E;i++)if(Z>>to[i]&1)ownmask[Z]|=1u<<i;}
 if(minCover(255)>2*S){++minRootEx;return false;}
 for(auto&p:parts){copy(p.begin(),p.end(),cl);nc=*max_element(cl,cl+m)+1;if(m-nc>S)continue;fill(cmask,cmask+m,0);for(int z=0;z<m;z++)cmask[cl[z]]|=1<<z;int cost=0,weight=0;bool ok=true;for(int c=0;c<nc;c++){cost+=getmin(cmask[c]);weight+=minweight[cmask[c]];if(cost>S||weight>2*S){ok=false;break;}orderC[c]=c;}if(!ok)continue;for(int c=0;c<nc;c++)getopts(cmask[c]);if(!arcPartition(cost,weight)){++arcEx;continue;}++np;sort(orderC,orderC+nc,[](int i,int j){return active[i].size()<active[j].size();});mins[nc]=weightsMin[nc]=0;for(int i=nc-1;i>=0;i--){int Z=cmask[orderC[i]];mins[i]=mins[i+1]+mincost[Z];weightsMin[i]=weightsMin[i+1]+minweight[Z];for(int z=0;z<m;z++)if(Z>>z&1)ownerRow[z]=i;}if(joinclass(0,0,0))return true;}return false;}
int main(int argc,char**argv){cx::setupPatterns();partitions(0,0);sort(parts.begin(),parts.end(),[](auto&x,auto&y){return *max_element(x.begin(),x.end())>*max_element(y.begin(),y.end());});int lo=argc>1?atoi(argv[1]):321-CP_MAXS;ios::sync_with_stdio(false);cin.tie(nullptr);long long total=0,ex=0;int M;while(cin>>M){for(int z=0;z<m;z++){if(!(cin>>s[z]))return 3;e[z]=__builtin_popcount((unsigned)s[z])-1;heavy[z]=a-e[z];}if(M<lo)continue;S=321-M;if(S<0||S>CP_MAXS||S>=*min_element(heavy,heavy+m)){cerr<<"not tight enough\n";return 2;}++total;if(!survives())ex++;else{cout<<M;for(int z=0;z<m;z++)cout<<' '<<s[z];cout<<'\n';}if(total%100==0)cerr<<total<<' '<<ex<<" parts "<<np<<" classcalls "<<classcalls<<" options "<<classoptions<<" nodes "<<classnodes<<" joins "<<joincalls<<'\n';}cerr<<"FINAL total="<<total<<" excluded="<<ex<<" residual="<<total-ex<<" parts="<<np<<" classcalls="<<classcalls<<" classoptions="<<classoptions<<" nodes="<<classnodes<<" joins="<<joincalls<<" profilePrune="<<profilePrune<<" globalPrune="<<globalPrune<<" loadPrune="<<loadPrune<<" envelopePrune="<<envelopePrune<<" minCalls="<<minCalls<<" minRootEx="<<minRootEx<<" arcEx="<<arcEx<<" arcProfiles="<<arcProfiles<<" arcOptions="<<arcOptions<<" extraCalls="<<extraCalls<<" extraNodes="<<extraNodes<<" extraOptions="<<extraOptions<<'\n';return 0;}
