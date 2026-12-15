// Exact saturated 14-quadratic CSP. No evaluation-list grid search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using Mask=unsigned __int128;
constexpr int P=17,N=13,R=91;
int mod(int x){x%=P;return x<0?x+P:x;}
int pc(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
int pop(Mask &m){uint64_t x=(uint64_t)m;int k=x?__builtin_ctzll(x):64+__builtin_ctzll((uint64_t)(m>>64));m&=m-1;return k;}
Mask bit(int k){return (Mask)1<<k;}
struct Poly{int a,b,c;array<int,14> val;};
struct Solver{
 int q[14],A[N];Poly p[N][R];Mask eval[N][14][17]{},compat[N][R][N]{};
 int ct[14][17]{},distinct[14]{},chosen[N];
 uint64_t nodes=0,tries=0,ac_del=0,solutions=0;
 int maxdepth=0;
 Solver(int s,const array<int,3>&missing){
  int z=0;for(int t=0;t<P;t++)if(t!=0&&t!=1&&t!=s)q[z++]=t;assert(z==14);z=0;
  for(int a=1;a<P;a++)if(find(missing.begin(),missing.end(),a)==missing.end())A[z++]=a;assert(z==N);
  for(int i=0;i<N;i++){int k=0;for(int x=0;x<14;x++)for(int y=x+1;y<14;y++){
   auto &v=p[i][k];v.a=A[i];v.b=mod(-A[i]*(q[x]+q[y]));v.c=mod(A[i]*q[x]*q[y]);
   for(int t=0;t<14;t++){v.val[t]=mod(v.a*q[t]*q[t]+v.b*q[t]+v.c);eval[i][t][v.val[t]]|=bit(k);}k++;}assert(k==R);}
  for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int a=0;a<R;a++)for(int b=0;b<R;b++){
   int n=0;for(int t=0;t<14;t++)n+=p[i][a].val[t]==p[j][b].val[t];
   if(n==2){compat[i][a][j]|=bit(b);compat[j][b][i]|=bit(a);}
  }
  for(int t=0;t<14;t++){ct[t][0]=1;distinct[t]=1;}
  fill(chosen,chosen+N,-1);
 }
 bool add(int i,int a){for(int t=0;t<14;t++){int v=p[i][a].val[t];if(ct[t][v]>=3||(!ct[t][v]&&distinct[t]>=5))return false;}
  for(int t=0;t<14;t++){int v=p[i][a].val[t];if(!ct[t][v]++)distinct[t]++;}return true;}
 void undo(int i,int a){for(int t=0;t<14;t++){int v=p[i][a].val[t];if(!--ct[t][v])distinct[t]--;}}
 bool revise(array<Mask,N>&D,int live){
  bool changed=true;while(changed){changed=false;
   for(int i=0;i<N;i++)if(live>>i&1)for(int j=0;j<N;j++)if(i!=j&&(live>>j&1)){
    Mask d=D[i],m=d;while(m){int a=pop(m);if(!(compat[i][a][j]&D[j]))d&=~bit(a);}
    if(!d)return false;if(d!=D[i]){ac_del+=pc(D[i]^d);D[i]=d;changed=true;}
   }
  }return true;
 }
 bool dfs(array<Mask,N> D,int live,int dep){
  nodes++;maxdepth=max(maxdepth,dep);
  if(!live){solutions++;printf("WITNESS");for(int i=0;i<N;i++){auto v=p[i][chosen[i]];printf(" (%d,%d,%d)",v.a,v.b,v.c);}printf("\n");return true;}
  if(dep>=2&&!revise(D,live))return false;
  int i=-1,best=R+1;for(int j=0;j<N;j++)if(live>>j&1){int n=pc(D[j]);if(n<best){best=n;i=j;}}assert(i>=0&&best>0);
  Mask m=D[i];while(m){int a=pop(m);tries++;if(!add(i,a))continue;
   chosen[i]=a;auto DD=D;int ll=live^(1<<i);bool ok=true;
   for(int j=0;j<N;j++)if(ll>>j&1){Mask v=DD[j]&compat[i][a][j];
    // Only the assigned value can newly reach count3 or create a fifth value.
    for(int t=0;t<14&&v;t++){int x=p[i][a].val[t];if(ct[t][x]==3)v&=~eval[j][t][x];
     if(ct[t][x]==1&&distinct[t]==5){Mask allow=0;for(int z=0;z<P;z++)if(ct[t][z])allow|=eval[j][t][z];v&=allow;}
    }
    if(!v){ok=false;break;}DD[j]=v;
   }
   if(ok&&dfs(DD,ll,dep+1))return true;
   chosen[i]=-1;undo(i,a);
  }return false;
 }
 bool solve(){array<Mask,N> D;D.fill((bit(R))-1);return dfs(D,(1<<N)-1,0);}
};
int main(int argc,char**argv){
 auto mask=[](array<int,3> a){return (1<<a[0])|(1<<a[1])|(1<<a[2]);};
 vector<array<int,3>> reps;bool seen[1<<17]={};
 for(int x=2;x<P;x++)for(int y=x+1;y<P;y++)for(int z=y+1;z<P;z++){
  array<int,3> a{x,y,z};if(seen[mask(a)])continue;reps.push_back(a);
  for(int s=1;s<P;s++)for(int t=0;t<P;t++){array<int,3>b{mod(s*x+t),mod(s*y+t),mod(s*z+t)};seen[mask(b)]=true;}
 }
 assert(reps.size()==3);for(int x=0;x<P;x++)for(int y=x+1;y<P;y++)for(int z=y+1;z<P;z++)assert(seen[(1<<x)|(1<<y)|(1<<z)]);
 int ss[]={2,3,4};for(int si=0;si<3;si++)for(int mi=0;mi<3;mi++){
  if(argc>1&&atoi(argv[1])!=3*si+mi)continue;Solver s(ss[si],reps[mi]);auto a=reps[mi];bool ok=s.solve();printf("s=%d missing=%d,%d,%d nodes=%llu tries=%llu acdel=%llu maxdepth=%d found=%d\n",ss[si],a[0],a[1],a[2],(unsigned long long)s.nodes,(unsigned long long)s.tries,(unsigned long long)s.ac_del,s.maxdepth,ok);fflush(stdout);if(ok)return 1;
 }
}
