#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <functional>
#include <chrono>
#include <omp.h>
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}int bit(U x){return __builtin_ctzll(x);}
std::vector<std::vector<int>> affreps(int n){
 std::vector<char> seen(1<<17);std::vector<std::vector<int>> reps;
 for(int m=0;m<1<<17;m++)if(__builtin_popcount((unsigned)m)==n&&!seen[m]){
  std::vector<int>a;for(int x=0;x<17;x++)if(m>>x&1)a.push_back(x);reps.push_back(a);
  for(int s=1;s<17;s++)for(int t=0;t<17;t++){int b=0;for(int x:a)b|=1<<((s*x+t)%17);seen[b]=1;}
 }return reps;
}
struct Dir{int u;U force=0;std::vector<U> clauses;};
struct Solver{
 int n,e,P;std::array<U,4> row{};std::vector<Dir> dirs;std::vector<U> clauses;U all=0;uint64_t nodes=0;U witness=0;int forcecases=0,capcases=0;
 Solver(const std::vector<int>&a,const std::vector<int>&k,int ee):n(k.size()),e(ee),P(e+4*n){
  int idx[4][17],z=0;bool neg[17]={};for(int x:k)neg[x]=true;
  for(int i=0;i<4;i++)for(int x=0;x<17;x++)if(neg[x])idx[i][x]=-1;else{idx[i][x]=z;row[i]|=1ull<<z++;}
  all=(1ull<<z)-1;
  for(int u=1;u<17;u++){
   Dir d;d.u=u;bool ok=true;
   for(int val=0;val<17;val++){
    U m=0;int negc=0;
    for(int i=0;i<4;i++){int x=(val-u*a[i]%17+17)%17;if(neg[x])negc++;else m|=1ull<<idx[i][x];}
    if(negc>2){ok=false;break;}
    if(negc==2)d.force|=m;else if(negc==1)d.clauses.push_back(m);
   }
   if(ok)dirs.push_back(std::move(d));
  }
 }
 bool dfs(U selected,int rem){
  ++nodes;int deficit=0;for(U r:row)deficit+=std::max(0,n-pc(selected&r));if(deficit>rem)return false;
  int score[64]={},cnt=0;U un[256];
  for(U c:clauses)if(!(c&selected)){un[cnt++]=c;for(U m=c;m;m&=m-1)score[bit(m)]++;}
  if(!cnt){witness=selected;return true;}if(rem<=0)return false;
  int hist[257]={};for(int i=0;i<64;i++)if(score[i])hist[score[i]]++;
  int cap=0,left=rem;for(int i=cnt;i>0&&left>0;i--){int take=std::min(hist[i],left);cap+=take*i;left-=take;}
  if(cap<cnt)return false;
  U used=0;int pack=0;
  for(int i=0;i<cnt;i++)if(!(un[i]&used)){used|=un[i];if(++pack>rem)return false;}
  int best=-1,bmax=1000,bsum=10000;
  for(int i=0;i<cnt;i++){int ma=0,s=0;for(U m=un[i];m;m&=m-1){int v=score[bit(m)];ma=std::max(ma,v);s+=v;}if(ma<bmax||(ma==bmax&&s<bsum)){best=i;bmax=ma;bsum=s;}}
  std::array<int,3> choices{};int j=0;for(U m=un[best];m;m&=m-1)choices[j++]=bit(m);assert(j==3);
  std::sort(choices.begin(),choices.end(),[&](int a,int b){return score[a]>score[b];});
  for(int i:choices)if(dfs(selected|(1ull<<i),rem-1))return true;
  return false;
 }
 bool casegood(const std::vector<int>&g){
  U forced=0;for(int i:g)forced|=dirs[i].force;if(pc(forced)>P)return false;forcecases++;
  clauses.clear();for(int i:g)for(U c:dirs[i].clauses)if(!(forced&c))clauses.push_back(c);
  std::sort(clauses.begin(),clauses.end());clauses.erase(std::unique(clauses.begin(),clauses.end()),clauses.end());
  uint64_t before=nodes;bool ok=dfs(forced,P-pc(forced));if(nodes>before+1)capcases++;return ok;
 }
};
int main(int argc,char**argv){
 int n=atoi(argv[1]),e=atoi(argv[2]),h=argc>3?atoi(argv[3]):e+3;auto A=affreps(4),K=affreps(n);long long cases=0,forcecases=0,capcases=0,ok=0;uint64_t nodes=0;auto start=std::chrono::steady_clock::now();
 #pragma omp parallel for reduction(+:cases,forcecases,capcases,ok,nodes) schedule(dynamic,1)
 for(int x=0;x<(int)(A.size()*K.size());x++){
  auto&a=A[x/K.size()];auto&k=K[x%K.size()];Solver s(a,k,e);std::vector<int> g;
  std::function<void(int)>rec=[&](int j){if((int)g.size()==h){cases++;if(s.casegood(g)){ok++;
     if(ok==1){
      #pragma omp critical
      {printf("WITNESS n=%d e=%d A=",n,e);for(int t:a)printf("%d,",t);printf(" K=");for(int t:k)printf("%d,",t);printf(" G=");for(int i:g)printf("%d,",s.dirs[i].u);printf(" mask=%llx\n",(unsigned long long)s.witness);fflush(stdout);}
     }}return;}
   for(int i=j;i+(h-(int)g.size())<=(int)s.dirs.size();i++){g.push_back(i);rec(i+1);g.pop_back();}};
  if(e+8*n<=68)rec(0);forcecases+=s.forcecases;capcases+=s.capcases;nodes+=s.nodes;
 }
 printf("n=%d e=%d h=%d cases=%lld forced_surv=%lld branch_cases=%lld found=%lld nodes=%llu sec=%.3f\n",n,e,h,cases,forcecases,capcases,ok,(unsigned long long)nodes,std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());
}
