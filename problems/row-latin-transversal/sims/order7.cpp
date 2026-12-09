#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <chrono>
#include <numeric>
#include <omp.h>
using namespace std;
constexpr int N=7, F=(1<<N)-1, M=5040;
using P=array<uint8_t,N>;
vector<P> perms,invs;
int ids[1<<21], cycles[M], type[M], rep[15];
uint8_t rel[M][M];
int orbit[15][M];
vector<int> orbreps[15];
uint64_t rect[128][128], cell[7][7];
uint8_t pop[128];
int lowbit[128], target_good=4;
int enc(P const&p){int x=0;for(int i=0;i<N;i++)x|=int(p[i])<<(3*i);return x;}
int id(P const&p){return ids[enc(p)];}
int cycode(P const&p){int seen=0;int freq[8]={};for(int i=0;i<N;i++)if(!(seen>>i&1)){int j=i,len=0;do{seen|=1<<j;j=p[j];len++;}while(j!=i);freq[len]++;}int code=0;for(int i=1;i<=N;i++)code=8*code+freq[i];return -code;}
P compose(P const&a,P const&b){P p;for(int i=0;i<N;i++)p[i]=a[b[i]];return p;}
P conjugate(int p,int g){return compose(compose(perms[g],perms[p]),invs[g]);}
struct Task{int t,p,q;};
vector<Task> tasks;
void init(){
 P p; iota(p.begin(),p.end(),0);do{ids[enc(p)]=perms.size();perms.push_back(p);}while(next_permutation(p.begin(),p.end()));assert(perms.size()==M);
 vector<int> types;
 for(int i=0;i<M;i++){P inv;for(int j=0;j<N;j++)inv[perms[i][j]]=j;invs.push_back(inv);cycles[i]=cycode(perms[i]);types.push_back(cycles[i]);}
 sort(types.begin(),types.end());types.erase(unique(types.begin(),types.end()),types.end());assert(types.size()==15);
 fill(rep,rep+15,-1);for(int i=0;i<M;i++){type[i]=lower_bound(types.begin(),types.end(),cycles[i])-types.begin();if(rep[type[i]]==-1)rep[type[i]]=i;}
 #pragma omp parallel for schedule(static)
 for(int i=0;i<M;i++)for(int j=0;j<M;j++)rel[i][j]=type[id(compose(invs[i],perms[j]))];
 for(int t=0;t<15;t++){
   vector<int> group;for(int g=0;g<M;g++)if(id(conjugate(rep[t],g))==rep[t])group.push_back(g);
   fill(orbit[t],orbit[t]+M,-1);
   for(int p=0;p<M;p++)if(orbit[t][p]<0){orbreps[t].push_back(p);for(int g:group)orbit[t][id(conjugate(p,g))]=p;}
   for(int p:orbreps[t]){if(type[p]<t||rel[rep[t]][p]<t)continue;for(int q=0;q<M;q++){
     if(orbit[t][q]<p||type[q]<t||rel[rep[t]][q]<t||rel[p][q]<t)continue;
     tasks.push_back({t,p,q});
   }}
   cerr<<"type "<<t<<" rep "<<rep[t]<<" centralizer "<<group.size()<<" orbits "<<orbreps[t].size()<<" cumulative tasks "<<tasks.size()<<"\n";
 }
 for(int c=0;c<=F;c++)for(int s=0;s<=F;s++){uint64_t v=0;for(int i=0;i<N;i++)if(c>>i&1)v|=uint64_t(s)<<(N*i);rect[c][s]=v;}
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)cell[i][j]=1ULL<<(i*N+j);
 for(int i=1;i<=F;i++){pop[i]=__builtin_popcount(i);lowbit[i]=__builtin_ctz(i);}
}
struct Transition {uint8_t e[9];uint64_t f[9];};
Transition transition[128][128];
int tripleid[128];
struct Solver{
 uint64_t T[49]={}; uint64_t seen[128]={};
 P const* row[4];
 uint64_t G=0; int stage=0; uint64_t permtest=0;
 int t,p,q;
 void leaf(int c,int s){
   uint64_t b=1ULL<<tripleid[s];if(seen[c]&b)return;seen[c]|=b;
   const auto &tr=transition[c][s];
   for(int a=0;a<9;a++)T[tr.e[a]]|=tr.f[a];
 }
 template<int d>void dfs(int c,int s){
   if constexpr(d==4){leaf(F^c,F^s);}
   else{for(int a=F^c;a;a&=a-1){int i=lowbit[a],b=1<<(*row[d])[i];if(!(s&b))dfs<d+1>(c|(1<<i),s|b);}}
 }
 // Return true iff complement of E has a matching of at least threshold edges.
 bool match(uint64_t E,P* witness=nullptr,int threshold=N){
   uint8_t nb[N];int order[N], deg[N];
   for(int i=0;i<N;i++){nb[i]=F^((E>>(N*i))&F);deg[i]=pop[nb[i]];if(!deg[i]&&threshold==N)return false;order[i]=i;}
   for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(threshold==N&&pop[nb[i]|nb[j]]<2)return false;
   for(int i=1;i<N;i++){int j=i,v=order[i];while(j&&deg[order[j-1]]>deg[v]){order[j]=order[j-1];j--;}order[j]=v;}
   int mate[N];fill(mate,mate+N,-1);
   int matched=0;
   for(int k=0;k<N;k++){
     int used=0;auto aug=[&](auto&&self,int i)->bool{for(int a=nb[i]&~used;a;a&=a-1){int j=lowbit[a],b=1<<j;if(used&b)continue;used|=b;if(mate[j]==-1||self(self,mate[j])){mate[j]=i;return true;}}return false;};
     if(aug(aug,order[k])){if(++matched>=threshold)break;}else if(threshold==N)return false;
   }
   if(matched<threshold)return false;
   if(witness){int used=0,left=0;for(int j=0;j<N;j++)if(mate[j]!=-1){(*witness)[mate[j]]=j;used|=1<<mate[j];}else left|=1<<j;for(int i=0;i<N;i++)if(!(used>>i&1)){int j=lowbit[left];(*witness)[i]=j;left^=1<<j;}}
   return true;
 }
 bool checkP(int c,int syms,uint64_t U,P &Prow){
   if(c==N){++permtest;P Qrow;if(!match(U,&Qrow,N-target_good+1))return true;
    #pragma omp critical
    {cerr<<"COUNTEREXAMPLE task "<<t<<","<<p<<","<<q<<" rows ";for(int d=0;d<4;d++){for(auto x:*row[d])cerr<<int(x);cerr<<" ";}for(auto x:Prow)cerr<<int(x);cerr<<" ";for(auto x:Qrow)cerr<<int(x);cerr<<"\n";}
    return false;
   }
   if(c>=2&&!match(U,nullptr,N-target_good+1))return true;
   int choices=(F^syms)&(F^((G>>(N*c))&F));
   for(int a=choices;a;a&=a-1){int j=lowbit[a];Prow[c]=j;if(!checkP(c+1,syms|(1<<j),U|T[N*c+j],Prow))return false;}
   return true;
 }
 bool solve(Task task){
   t=task.t;p=task.p;q=task.q;row[0]=&perms[0];row[1]=&perms[rep[t]];row[2]=&perms[p];row[3]=&perms[q];
   dfs<0>(0,0);
   for(int c=0;c<N;c++){
     for(int s=0;s<N;s++){
       int e=N*c+s, cnt=0, target=F^(1<<s);uint64_t v=T[e];
       for(int r=0;r<N;r++)if(((v>>(N*r))&F)==target)++cnt;
       if(cnt>=target_good+1)G|=cell[c][s];
     }
     if(((G>>(N*c))&F)==F){stage=0;return true;}
   }
   if(!match(G)){stage=1;return true;}
   for(int e=0;e<N*N;e++)if(!(G>>e&1)&&!match(T[e],nullptr,N-target_good+1))G|=1ULL<<e;
   if(!match(G)){stage=2;return true;}
   stage=3;P Prow;return checkP(0,0,0,Prow);
 }
};
int main(int argc,char**argv){if(argc>2)target_good=atoi(argv[2]);init();
 int rank=0;for(int s=0;s<=F;s++)if(pop[s]==3)tripleid[s]=rank++;
 for(int c=0;c<=F;c++)if(pop[c]==3)for(int s=0;s<=F;s++)if(pop[s]==3){auto &tr=transition[c][s];int idx=0;for(int a=c;a;a&=a-1)for(int b=s;b;b&=b-1){int i=lowbit[a],j=lowbit[b];tr.e[idx]=N*i+j;tr.f[idx++]=rect[c^(1<<i)][s^(1<<j)];}}
 long long count[4]={},fail=0,permtest=0;int limit=argc>1?min(int(tasks.size()),atoi(argv[1])):int(tasks.size());
 auto start=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,256) reduction(+:count[:4],fail,permtest)
 for(int i=0;i<limit;i++){
   Solver s;bool ok=s.solve(tasks[i]);++count[s.stage];fail+=!ok;permtest+=s.permtest;
 }
 cout<<"tasks="<<limit<<" stages="<<count[0]<<","<<count[1]<<","<<count[2]<<","<<count[3]<<" permtest="<<permtest<<" target_good="<<target_good<<" fail="<<fail<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 return fail?1:0;
}
