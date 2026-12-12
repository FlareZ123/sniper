#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <random>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int m,N,t,ns;
int lab[8], cnt[8],dest[64][8],inv[64][8];
U nodes,limit=3000000;
bool exhausted=false;
int chosen[64];
int bsf(U x){return __builtin_ctzll(x);}
int pc(U x){return __builtin_popcountll(x);}
int mul(int a,int x){int e=a/m,f=x/m,r=a%m,y=x%m;return ((r+(e?-y:y)+e*f*t)%m+m)%m+(e^f)*m;}
int dfs(U rows,U cols){
 if(!rows)return 1;
 if(++nodes>limit)return -1;
 int best=99,which=-1,mask=0,type=0;
 // Check every nonempty label's residual capacity. If exact, force its edges.
 for(int l=0;l<ns;l++)if(cnt[l]){
  U candidates=0;for(U rr=rows;rr;rr&=rr-1){int x=bsf(rr);if(cols>>dest[x][l]&1)candidates|=1ULL<<x;}
  int n=pc(candidates);if(n<cnt[l])return 0;
  if(n==cnt[l]){ // all these edges must be selected
   U rr=rows,cc=cols;
   for(U q=candidates;q;q&=q-1){int x=bsf(q);rr^=1ULL<<x;cc^=1ULL<<dest[x][l];chosen[x]=l;}
   int old=cnt[l];cnt[l]=0;int res=dfs(rr,cc);cnt[l]=old;return res;
  }
 }
 for(U rr=rows;rr;rr&=rr-1){int x=bsf(rr),q=0;for(int l=0;l<ns;l++)if(cnt[l]&&(cols>>dest[x][l]&1))q|=1<<l;int n=pc(q);if(!n)return 0;if(n<best){best=n;which=x;mask=q;type=0;if(n==1)break;}}
 if(best>1)for(U cc=cols;cc;cc&=cc-1){int y=bsf(cc),q=0;for(int l=0;l<ns;l++)if(cnt[l]&&(rows>>inv[y][l]&1))q|=1<<l;int n=pc(q);if(!n)return 0;if(n<best){best=n;which=y;mask=q;type=1;if(n==1)break;}}
 int order[8],sz=0;for(int l=0;l<ns;l++)if(mask>>l&1)order[sz++]=l;sort(order,order+sz,[](int a,int b){return cnt[a]>cnt[b];});
 for(int j=0;j<sz;j++){int l=order[j],x=type?inv[which][l]:which,y=type?which:dest[which][l];cnt[l]--;chosen[x]=l;int r=dfs(rows^(1ULL<<x),cols^(1ULL<<y));cnt[l]++;if(r)return r;}
 return 0;
}
bool signedtest(){
 int nr=0,nc=0,sr=0,sc=0;
 for(int l=0;l<ns;l++)if(lab[l]<m){nr+=cnt[l];sr+=lab[l]*cnt[l];}else{nc+=cnt[l];sc+=(lab[l]-m)*cnt[l];}
 if(nc&1)return false;int k=nc/2;if(!k)return sr%m==0;if(k==m)return sc%m==0;
 auto subset=[&](int side,int size){vector<U> dp(size+1);dp[0]=1;U mask=(1ULL<<m)-1;int z=0;for(int l=0;l<ns;l++)if(lab[l]/m==side){int i=lab[l]%m;for(int a=0;a<cnt[l];a++){++z;for(int h=min(z,size);h>0;h--){U v=dp[h-1];dp[h]|=((v<<i)|(v>>(m-i)))&mask;}}}return dp[size];};
 U r=subset(0,m-k),c=subset(1,k);for(U q=r;q;q&=q-1){int a=bsf(q);for(U w=c;w;w&=w-1)if((sr-2*a+2*bsf(w)-sc+k*t)%m==0)return true;}return false;
}
void prep(){for(int x=0;x<N;x++)for(int l=0;l<ns;l++){dest[x][l]=mul(lab[l],x);inv[dest[x][l]][l]=x;}}
long long tested=0,skip=0,totalnodes=0,maxnodes=0;bool found=false;
void check(){if(!signedtest())return;tested++;nodes=0;int l=0;for(int j=1;j<ns;j++)if(cnt[j]>cnt[l])l=j;cnt[l]--;chosen[0]=l;U all=N==64?~0ULL:(1ULL<<N)-1;int ans=dfs(all^1ULL,all^(1ULL<<dest[0][l]));cnt[l]++;totalnodes+=nodes;maxnodes=max(maxnodes,(long long)nodes);if(ans==1){U used=0;int seen[8]={};for(int x=0;x<N;x++){int j=chosen[x];assert(j>=0&&j<ns);int y=dest[x][j];assert(!(used>>y&1));used|=1ULL<<y;seen[j]++;}for(int j=0;j<ns;j++)assert(seen[j]==cnt[j]);}if(ans<0)skip++;else if(ans==0){found=true;cout<<"COUNTEREXAMPLE m="<<m<<" t="<<t<<" labels ";for(int j=0;j<ns;j++)cout<<lab[j]<<":"<<cnt[j]<<" ";cout<<" nodes="<<nodes<<endl;}}
void compositions(int i,int rem){if(found)return;if(i==ns-1){if(rem>0){cnt[i]=rem;check();}return;}for(cnt[i]=1;cnt[i]<=rem-(ns-i-1)&&!found;cnt[i]++)compositions(i+1,rem-cnt[i]);}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):8;N=2*m;t=argc>2?atoi(argv[2]):0;limit=argc>3?atoll(argv[3]):300000;ns=4;
 // Affine automorphisms normalize one rotation to 0 and one crossing to m.
 // Enumerate all remaining nonzero differences (including redundant symmetries).
 for(int a=1;a<m&&!found;a++)for(int b=1;b<m&&!found;b++){lab[0]=0;lab[1]=a;lab[2]=m;lab[3]=m+b;prep();compositions(0,N);}
 cout<<"two-two done m="<<m<<" t="<<t<<" tested="<<tested<<" skip="<<skip<<" maxnodes="<<maxnodes<<" totalnodes="<<totalnodes<<endl;
 if(found)return 0;
 // Three rotations and one crossing; left translation reduces opposite case.
 for(int a=1;a<m&&!found;a++)for(int b=a+1;b<m&&!found;b++){lab[0]=0;lab[1]=a;lab[2]=b;lab[3]=m;prep();compositions(0,N);}
 cout<<"three-one done m="<<m<<" t="<<t<<" tested="<<tested<<" skip="<<skip<<" maxnodes="<<maxnodes<<" totalnodes="<<totalnodes<<endl;
}
