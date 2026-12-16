#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int N,K,c[64],target; U adj[64],cm[16],all;
uint64_t visited=0,nodes[65],solutions[65]; bool stopone=false;
bool pairdfs(int a,int b,int b0,U seen){
 if(adj[a]&(1ULL<<b0))return true;
 U aa=adj[a]&all&~seen,bb=adj[b]&all&~seen;
 while(aa){int u=__builtin_ctzll(aa);aa&=aa-1;U cand=bb&cm[c[u]]&~(1ULL<<u);
  while(cand){int v=__builtin_ctzll(cand);cand&=cand-1;
   if(pairdfs(u,v,b0,seen|(1ULL<<u)|(1ULL<<v)))return true;}}
 return false;
}
bool bad(int n){all=(1ULL<<n)-1;for(int a=0;a<n;a++){
 U q=cm[c[a]]&~(1ULL<<a);
 while(q){int b=__builtin_ctzll(q);q&=q-1;
  if(pairdfs(a,b,b,(1ULL<<a)|(1ULL<<b)))return true;}}return false;}
bool search(int v,int used){
 nodes[v]++;
 if(v>target){target=v;cerr<<"reach "<<v<<" nodes "<<visited<<" colors ";
  for(int i=0;i<v;i++)cerr<<c[i];cerr<<"\n";}
 if(v==N){solutions[v]++;return stopone;}
 U forbidden=0,p=adj[v]&((1ULL<<v)-1);
 while(p){int x=__builtin_ctzll(p);p&=p-1;forbidden|=1ULL<<c[x];}
 for(int a=0;a<min(K,used+1);a++)if(!(forbidden&(1ULL<<a))){
  c[v]=a;cm[a]|=1ULL<<v;visited++;
  if(!bad(v+1)&&search(v+1,max(used,a+1)))return true;
  cm[a]^=1ULL<<v;
 }
 return false;
}
int main(int argc,char**argv){
 assert(argc>=3);N=atoi(argv[1]);K=atoi(argv[2]);assert(N>0&&N<64&&K>0&&K<16);
 stopone=argc>3;
 for(int v=0;v<N;v++){if((v^1)<N)adj[v]|=1ULL<<(v^1);if(v>=2)adj[v]|=1ULL<<(v-2);if(v+2<N)adj[v]|=1ULL<<(v+2);}
 search(0,0);
 cout<<"N="<<N<<" K="<<K<<" yes="<<(solutions[N]>0)<<" visited="<<visited<<" solutions="<<solutions[N]<<"\n";
 for(int v=0;v<=N;v++)cout<<v<<":"<<nodes[v]<<" ";cout<<"\n";
}
