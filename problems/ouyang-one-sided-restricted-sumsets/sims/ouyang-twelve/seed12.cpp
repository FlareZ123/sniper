#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;const int N=12,MAXP=400;
int p,m,X,D,span,B[N],w[MAXP],C[MAXP][MAXP],W[MAXP][MAXP],K,needcorr,lowE,EU[34];
int co[MAXP],we[MAXP],corr[MAXP],ch[40],sz;bool chosen[MAXP],excluded[MAXP];vector<int> ds,order,weights;
long long cases=0,nodes=0,leaves=0,goodcorr=0,goodE=0,packchecks=0,prunec=0,prunew=0,pruneq=0,prunep=0;
int cls(int d){d=abs(d);return min(d,p-d);}
int b2(int a){return a*(a-1)/2;}
int minb2(int sum,int cnt){int a=sum/cnt,b=sum%cnt;return (cnt-b)*b2(a)+b*b2(a+1);}
vector<int> masks,mc[N];int epoch=0,seen[4096],bestneed[4096];
bool pack(int avail,int need){if(!need)return true;if(__builtin_popcount((unsigned)avail)<2*need)return false;if(seen[avail]==epoch&&bestneed[avail]<=need)return false;int choose=-1,minn=10000,used=0;for(int b=0;b<N;b++)if(avail>>b&1){int n=0;for(int z:mc[b])if((z&avail)==z)n++;if(n){used|=1<<b;if(n<minn)minn=n,choose=b;}}if(__builtin_popcount((unsigned)used)<2*need)return false;for(int z:mc[choose])if((z&avail)==z&&pack(avail^z,need-1))return true;if(pack(avail^(1<<choose),need))return true;seen[avail]=epoch;bestneed[avail]=need;return false;}
void test(int E){leaves++;for(int d:ds)if(corr[d]<needcorr)return;goodcorr++;if(E<lowE)return;goodE++;int z=0,S=0;bool have[4096]={};for(int a=0;a<p;a++){int mask=0;for(int i=0;i<N;i++)if(!chosen[(a+B[i])%p])mask|=1<<i;if(!mask)z++;else if(!(mask&(mask-1)))S|=mask;else have[mask]=true;}int t=__builtin_popcount((unsigned)S),need=m-z-t;if(need<=0){cerr<<"COUNTEREXAMPLE p="<<p<<" m="<<m<<" B";for(int b:B)cerr<<' '<<b;cerr<<" X";for(int i=0;i<p;i++)if(chosen[i])cerr<<' '<<i;cerr<<'\n';exit(2);}if(2*need>N-t)return;int lim=N-t-2*(need-1);masks.clear();for(int mask=1;mask<4096;mask++)if(have[mask]&&!(mask&S)&&__builtin_popcount((unsigned)mask)<=lim)masks.push_back(mask);if((int)masks.size()<need)return;for(auto& x:mc)x.clear();for(int mask:masks)for(int b=0;b<N;b++)if(mask>>b&1)mc[b].push_back(mask);++epoch;packchecks++;if(pack(4095^S,need)){cerr<<"COUNTEREXAMPLE p="<<p<<" m="<<m<<" B";for(int b:B)cerr<<' '<<b;cerr<<" X";for(int i=0;i<p;i++)if(chosen[i])cerr<<' '<<i;cerr<<'\n';exit(2);}}
void dfs(int start,int q,int budget,int E){nodes++;if(!q){test(E);return;}int cnt[34]={},ws[400]={},n=0;vector<int> v;v.reserve(order.size()-start);int maxw=0;for(int j=start;j<(int)order.size();j++){int x=order[j];if(co[x]>budget)continue;cnt[co[x]]++;ws[we[x]]++;maxw=max(maxw,we[x]);n++;v.push_back(j);}if(n<q){prunec++;return;}
 int need=q,mincost=0;for(int j=0;need;j++){int t=min(need,cnt[j]);mincost+=j*t;need-=t;}if(mincost>budget){prunec++;return;}int maxE=E+EU[q];need=q;for(int j=maxw;need;j--){int t=min(need,ws[j]);maxE+=j*t;need-=t;}if(maxE<lowE){prunew++;return;}
 for(int d:ds)if(corr[d]+2*q<needcorr){pruneq++;return;}
 // Exact upper bound from every point still selectable; and stronger
 // per-shift bound using at most two incident pairs per added point.
 if(q<=4||n<=q+5){bool possible[MAXP];copy(chosen,chosen+p,possible);for(int j:v)possible[order[j]]=true;for(int d:ds){int t=0;for(int x=0;x<p;x++)if(possible[x]&&possible[(x+d)%p])t++;if(t<needcorr){prunep++;return;}}}
 for(int i=0;i+q<=(int)v.size();i++){int j=v[i],x=order[j],c=co[x],e=we[x];if(c>budget)continue;for(int t=0;t<sz;t++){int d=cls(x-ch[t]);if(w[d])corr[d]++;}ch[sz++]=x;chosen[x]=true;for(int jj=i+1;jj<(int)v.size();jj++){int y=order[v[jj]];co[y]+=C[x][y];we[y]+=W[x][y];}
  // Candidates skipped at this node have cross cost > budget and remain
  // infeasible at every descendant; their cost need not be updated.
  dfs(j+1,q-1,budget-c,E+e);
  for(int jj=i+1;jj<(int)v.size();jj++){int y=order[v[jj]];co[y]-=C[x][y];we[y]-=W[x][y];}chosen[x]=false;--sz;for(int t=0;t<sz;t++){int d=cls(x-ch[t]);if(w[d])corr[d]--;}}
}
void search(bool omit){fill(chosen,chosen+p,false);fill(excluded,excluded+p,false);fill(corr,corr+p,0);sz=0;int E=0;if(omit)excluded[B[0]]=true;for(int i=omit?1:0;i<N;i++){int x=B[i];for(int j=0;j<sz;j++){int d=cls(x-ch[j]);assert(w[d]);corr[d]++;E+=w[d];}chosen[x]=true;ch[sz++]=x;}order.clear();for(int x=0;x<p;x++)if(!chosen[x]&&!excluded[x]){co[x]=we[x]=0;for(int i=0;i<sz;i++){co[x]+=C[x][ch[i]];we[x]+=W[x][ch[i]];}if(co[x]<=K)order.push_back(x);}sort(order.begin(),order.end(),[](int a,int b){return co[a]!=co[b]?co[a]>co[b]:(we[a]!=we[b]?we[a]<we[b]:a<b);});dfs(0,X-sz,K,E);}
void prep(){X=m+8;needcorr=X-10;fill(w,w+p,0);for(int i=0;i<N;i++)for(int j=0;j<i;j++)w[cls(B[i]-B[j])]++;ds.clear();weights.clear();for(int d=1;d<=p/2;d++)if(w[d]){ds.push_back(d);weights.push_back(w[d]);}assert(2*(int)ds.size()+1==D);K=b2(X)-(int)ds.size()*needcorr;assert(K>=0);sort(weights.rbegin(),weights.rend());for(int q=0;q<=X;q++){EU[q]=0;int s=min(q,p-q),base=q-s;for(int i=0;i<(int)weights.size();i++)EU[q]+=weights[i]*(base+max(0,s-i-1));}for(int x=0;x<p;x++)for(int y=0;y<p;y++){int d=cls(x-y);W[x][y]=w[d];C[x][y]=!w[d];}lowE=minb2(N*(m-1),m)+minb2(N*X-N*(m-1),p-m);}
int main(int argc,char**argv){assert(argc>=4);int pmin=atoi(argv[2]),pmax=atoi(argv[3]),unitmode=argc>4?atoi(argv[4]):0;ifstream f(argv[1]);int oldp=0;while(f>>p>>D>>m>>span){for(int& b:B)f>>b;int minspan[N];for(int& b:minspan)f>>b;if(p<pmin||p>pmax)continue;bool unit=false;for(int i=1;i<N;i++)if(minspan[i]-minspan[i-1]==1)unit=true;if(unitmode==1&&unit)continue;if(unitmode==2&&!unit)continue;if(p!=oldp){cerr<<"START p="<<p<<" after "<<cases<<" cases nodes "<<nodes<<" leaves "<<leaves<<" corr "<<goodcorr<<" E "<<goodE<<'\n';oldp=p;}prep();cases++;search(false);if(m==12)search(true);if(cases%100==0)cerr<<"p="<<p<<" cases "<<cases<<" nodes "<<nodes<<" leaves "<<leaves<<" corr "<<goodcorr<<" E "<<goodE<<'\n';}cerr<<"PASS cases "<<cases<<" nodes "<<nodes<<" leaves "<<leaves<<" corr "<<goodcorr<<" E "<<goodE<<" pack "<<packchecks<<" prunes "<<prunec<<' '<<prunew<<' '<<pruneq<<' '<<prunep<<'\n';}
