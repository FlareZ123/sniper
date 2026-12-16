#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
struct Node{int l,r,u,d,c,row;};
vector<Node> a;vector<int> cnt;vector<pair<int,int>> rr;vector<int> sol;uint64_t nodes=0,limit=0;bool halted=false;
void cover(int c){a[a[c].r].l=a[c].l;a[a[c].l].r=a[c].r;for(int i=a[c].d;i!=c;i=a[i].d)for(int j=a[i].r;j!=i;j=a[j].r){a[a[j].d].u=a[j].u;a[a[j].u].d=a[j].d;--cnt[a[j].c];}}
void uncover(int c){for(int i=a[c].u;i!=c;i=a[i].u)for(int j=a[i].l;j!=i;j=a[j].l){++cnt[a[j].c];a[a[j].d].u=j;a[a[j].u].d=j;}a[a[c].r].l=c;a[a[c].l].r=c;}
bool dfs(){++nodes;if(limit&&nodes>limit){halted=true;return false;}if(!a[0].r)return true;int c=a[0].r;for(int t=a[c].r;t;t=a[t].r){if(cnt[t]<cnt[c])c=t;if(!cnt[c])return false;}if(!cnt[c])return false;cover(c);for(int i=a[c].d;i!=c;i=a[i].d){sol.push_back(a[i].row);for(int j=a[i].r;j!=i;j=a[j].r)cover(a[j].c);if(dfs())return true;for(int j=a[i].l;j!=i;j=a[j].l)uncover(a[j].c);sol.pop_back();if(halted)break;}uncover(c);return false;}
void addrow(const vector<int>& cols,int row){int first=-1;for(int c:cols){int i=a.size();a.push_back({i,i,a[c].u,c,c,row});a[a[c].u].d=i;a[c].u=i;cnt[c]++;if(first<0)first=i;else{a[i].l=a[first].l;a[i].r=first;a[a[first].l].r=i;a[first].l=i;}}}
void init(int n,int mmin,int mmax){int cols=n+mmax-mmin+1;a.assign(cols+1,{});cnt.assign(cols+1,0);sol.clear();rr.clear();nodes=0;halted=false;for(int i=0;i<=cols;i++){a[i]={i,i,i,i,i,-1};if(i<=n){a[i].l=(i+n)%(n+1);a[i].r=(i+1)%(n+1);}}for(int m=mmin;m<=mmax;m++)for(int x=1;x<=min(m,n-2*m);x++){vector<int> cs;for(int t=x;t<=n;t+=m)cs.push_back(t);cs.push_back(n+m-mmin+1);int row=rr.size();rr.push_back({x,m});addrow(cs,row);}}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);limit=argc>3?strtoull(argv[3],nullptr,10):0;for(int n=lo;n<=hi;n++){if((n-1)/2<4)continue;init(n,4,(n-1)/2);bool ok=dfs();printf("n=%d rows=%zu nodes=%llu %s\n",n,rr.size(),(unsigned long long)nodes,ok?"SAT":halted?"LIMIT":"UNSAT");if(ok){for(int r:sol)printf("%d %d\n",rr[r].first,rr[r].second);return 0;}fflush(stdout);}}
