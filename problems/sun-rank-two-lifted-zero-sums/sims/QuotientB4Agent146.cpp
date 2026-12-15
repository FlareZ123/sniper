// Exact unordered p=17 B=4 final-branch histogram certificate.
#include <algorithm>
#include <array>
#include <cstdio>
#include <vector>
#include <cstdlib>
using namespace std;
struct Layer{int fiber,n,zero;};
// Origin pools have a virtual zero, other pools do not.
// Every successful greedy allocation is a sufficient certificate.
bool greedy(const vector<int>&v,int mode,int flip,int pairs,int M){vector<Layer>L;for(int i=0;i<(int)v.size();i++)for(int l=0;l<4;l++)if(int n=(v[i]+3-l)/4;n>0)L.push_back({i,n,0});for(int i=0;i<pairs;i++)L.push_back({-1,2,1});for(int i=0;i<M-2*pairs;i++)L.push_back({-1,1,1});int used=0;for(int side=0;side<2;side++){int need=(side^flip)?16:17;while(need>0){int best=-1,br=0,bs=0,be=0,score=-1000000;for(int i=0;i<(int)L.size();i++){auto q=L[i];for(int r=1;r<q.n+q.zero;r++){int e=min({need,16,r*(q.n+q.zero-r)}),s=r+(e+r-1)/r-q.zero;if(s>q.n||used+r>17)continue;int w=mode==0?100*(e/r)-10*r-s:mode==1?100*e-30*r-s:mode==2?100*e-5*r-s:mode==3?1000*e/(r+s)-r:1000*e/r-10*s;if(w>score){best=i;br=r;bs=s;be=e;score=w;}}}if(best<0)return false;L[best].n-=bs;need-=be;used+=br;}}
 vector<int>rem(v.size());for(auto l:L)if(!l.zero)rem[l.fiber]+=l.n;int z=17-used,c=0;for(int n:rem)c+=min(z,n);return c>=16;}
int d,k,mass,M,pairs,limits[9];long long total,gg,fail;vector<int>v;
int s(int n){return (n+3)/4;}int t(int n){return 2*(n/4)+min(2,n%4);}
bool parallel_ok(int n){int a=s(n),b=t(n);if(b+2>19||a+3>19)return false;for(int x:v)if(t(x)+a>19||s(x)+b>19)return false;if(v.size()>=2&&s(v[0])+s(v[1])+a>19)return false;if(v.size()>=1&&s(v[0])+a+2>19)return false;return true;}
void rec(int left,int cap,array<int,9>C){if(!left){++total;bool ok=false;for(int mode=0;mode<5&&!ok;mode++)for(int flip=0;flip<2&&!ok;flip++)ok=greedy(v,mode,flip,pairs,M);if(ok){++gg;return;}++fail;printf("SURVIVOR");for(int x:v)printf(" %d",x);puts("");fflush(stdout);return;}if(v.size()==16||left>cap*(16-v.size()))return;
for(int n=min(left,cap);n>=1;n--){if(left-n>n*(15-v.size()))break;array<int,9>cc=C;bool ok=true;for(int r=1;r<=8;r++)if(limits[r]){cc[r]+=min(r,n);if(cc[r]>limits[r]){ok=false;break;}}if(!ok||!parallel_ok(n))continue;v.push_back(n);rec(left-n,n,cc);v.pop_back();}}
int main(){d=7;M=23;mass=97-M;k=1+min(8,d);pairs=min(8,d);for(int r=1;2*r<=k;r++){limits[r]=15+2*r;int j=2*r;if(!limits[j]||limits[j]>32)limits[j]=32;}rec(mass,25,{});printf("d=%d M=%d k=%d mass=%d total=%lld greedy=%lld survivors=%lld\n",d,M,k,mass,total,gg,fail);return fail||total!=679||gg!=679?1:0;}
