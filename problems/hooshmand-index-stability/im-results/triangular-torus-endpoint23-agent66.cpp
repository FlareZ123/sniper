// Exact normalized cyclic-row enumeration, with sound row-count and
// monotone suffix feasibility pruning. Run with p k (17 90 or 23 168).
#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
#include <vector>
#include <map>
#include <cstdlib>
using namespace std;
int p,limit,goal,N,first,maxrow;
vector<int>M,sz,rows,idx;
vector<vector<int>> E;
int cap[16][32][16],allowed[16][16];
long long total=0,all=0,states=0;
map<vector<int>,long long> types;
vector<vector<short>> bad,good;
void check(){
 total++;
 vector<pair<int,int>> A;
 for(int y=0;y<p;y++)for(int x=0;x<p;x++)if(M[rows[y]]>>x&1)A.emplace_back(x,y);
 assert((int)A.size()==goal);
 vector<char>D(p*p);
 for(auto a:A)for(auto b:A)D[((a.second-b.second+p)%p)*p+(a.first-b.first+p)%p]=1;
 vector<int> missing;
 for(int i=1;i<p*p;i++)if(!D[i])missing.push_back(i);
 types[missing]++;
 vector<int> S={1,p-1,p,2*p-1,p*(p-1),p*(p-1)+1};
 sort(S.begin(),S.end());assert(missing==S);
 // Pair {0,v} cannot be maximal: some w and w+v are both missing.
 for(int v:missing){
  bool maximal=true;
  for(int w:missing){int z=(v%p+w%p)%p+p*((v/p+w/p)%p);if(!D[z]){maximal=false;break;}}
  assert(!maximal);
 }
}
bool possible(int left,int last,int need){
 if(need>cap[maxrow][left][sz[last]])return false;
 if(left==0)return need<=0 && binary_search(E[last].begin(),E[last].end(),first);
 short &g=good[left][last],&b=bad[left][last];
 if(need<=g)return true;
 if(need>=b)return false;
 states++;
 for(int j:E[last])if(sz[j]<=maxrow&&sz[j]+cap[maxrow][left-1][sz[j]]>=need){
  if(possible(left-1,j,need-sz[j])){g=max<int>(g,need);return true;}
 }
 b=min<int>(b,need);return false;
}
void dfs(int y,int last,int s){
 if(y==p){if(s==goal)check();return;}
 int left=p-y;
 if(s+cap[maxrow][left][sz[last]]<goal)return;
 for(int n:E[last])if(sz[n]<=maxrow&&s+sz[n]<=goal&&s+sz[n]+cap[maxrow][left-1][sz[n]]>=goal&&possible(left-1,n,goal-s-sz[n])){
  rows.push_back(n);dfs(y+1,n,s+sz[n]);rows.pop_back();
 }
}
int main(int argc,char**argv){
 assert(argc==3);p=atoi(argv[1]);goal=atoi(argv[2]);assert(p<=23&&p>=3);limit=(1<<p)-1;
 int R=p/2;
 // Adjacent independent masks have 2a+b<=p and a+2b<=p.
 for(int start=0;start<=R;start++){
  for(int a=0;a<=R;a++)cap[start][0][a]=(a<=start&&2*a+start<=p&&a+2*start<=p)?0:-10000;
  for(int l=1;l<p;l++)for(int a=0;a<=R;a++){
   cap[start][l][a]=-10000;
   if(a>start)continue;
   for(int b=0;b<=start;b++)if(2*a+b<=p&&a+2*b<=p)cap[start][l][a]=max(cap[start][l][a],b+cap[start][l-1][b]);
  }
 }
 int tmp[32][16];
 for(int a=0;a<=R;a++){
  for(int b=0;b<=R;b++)tmp[0][b]=(2*a+b<=p&&a+2*b<=p)?0:-10000;
  for(int l=1;l<=p-2;l++)for(int b=0;b<=R;b++){
   tmp[l][b]=-10000;for(int c=0;c<=R;c++)if(2*b+c<=p&&b+2*c<=p)tmp[l][b]=max(tmp[l][b],c+tmp[l-1][c]);
  }
  for(int b=0;b<=R;b++)allowed[a][b]=(2*a+b<=p&&a+2*b<=p&&a+b+tmp[p-2][b]>=goal);
 }
 idx.assign(limit+1,-1);
 for(int m=0;m<=limit;m++)if(!(m&((m<<1&limit)|(m>>(p-1))))){int a=popcount((unsigned)m);bool ok=false;for(int b=0;b<=R;b++)ok|=allowed[a][b];if(ok){idx[m]=M.size();M.push_back(m);sz.push_back(a);}}
 N=M.size();E.resize(N);cerr<<"masks "<<N<<endl;
 long long edges=0;
 for(int i=0;i<N;i++){
  int forbidden=M[i]|(M[i]>>1)|((M[i]&1)<<(p-1));
  int avail=limit^forbidden;
  for(int t=avail;;t=(t-1)&avail){
   if(idx[t]>=0&&allowed[sz[i]][sz[idx[t]]])E[i].push_back(idx[t]);
   if(!t)break;
  }
  sort(E[i].begin(),E[i].end());edges+=E[i].size();
 }
 cerr<<"adj ready "<<edges<<"\n";
 long long reps=0,attempt=0;
 for(first=0;first<N;first++){
  maxrow=sz[first];if(p*maxrow<goal||maxrow+cap[maxrow][p-1][maxrow]<goal)continue;
  int a=M[first],b=a,least=a;
  do{b=(b<<1&limit)|(b>>(p-1));least=min(least,b);}while(b!=a);
  if(least!=a)continue;
  attempt++;
  good.assign(p,vector<short>(N,-20000));bad.assign(p,vector<short>(N,20000));
  total=0;states=0;rows={first};dfs(1,first,sz[first]);all+=total;if(total)reps++;
  if(total||attempt%20==0)cerr<<"attempt="<<attempt<<" first="<<a<<" count="<<total<<" accumulated="<<all<<" states="<<states<<endl;
 }
 for(auto &entry:types){cout<<"M=";for(int x:entry.first)cout<<"("<<x%p<<","<<x/p<<")";cout<<" count="<<entry.second<<endl;}
 cout<<"EXHAUSTED p="<<p<<" k="<<goal<<" canonical rows="<<reps<<" sets="<<all<<endl;
 assert(types.size()==1);
 if(p==17&&goal==90)assert(reps==5&&all==1753);
 if(p==23&&goal==168)assert(reps==7&&all==4625);
}
