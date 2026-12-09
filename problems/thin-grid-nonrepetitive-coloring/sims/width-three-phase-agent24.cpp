// Exact finite witnesses and lower bound for P3 square Pn.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int N,K,c[64]; U adj[64],cm[16],all; uint64_t nodes[65],attempts;
void graph(int n){N=n;assert(n>0&&n<64);fill(adj,adj+64,0);fill(cm,cm+16,0);
 for(int v=0;v<n;v++){if(v%3)adj[v]|=1ULL<<(v-1);if(v%3<2&&v+1<n)adj[v]|=1ULL<<(v+1);if(v>=3)adj[v]|=1ULL<<(v-3);if(v+3<n)adj[v]|=1ULL<<(v+3);}}
bool dfs(int a,int b,int b0,U seen){
 if(adj[a]&(1ULL<<b0))return true;
 U aa=adj[a]&all&~seen,bb=adj[b]&all&~seen;
 while(aa){int u=__builtin_ctzll(aa);aa&=aa-1;U vv=bb&cm[c[u]]&~(1ULL<<u);
  while(vv){int v=__builtin_ctzll(vv);vv&=vv-1;if(dfs(u,v,b0,seen|(1ULL<<u)|(1ULL<<v)))return true;}}
 return false;}
bool pathbad(int n){all=(1ULL<<n)-1;for(int a=0;a<n;a++){U q=cm[c[a]]&~(1ULL<<a);
 while(q){int b=__builtin_ctzll(q);q&=q-1;if(dfs(a,b,b,(1ULL<<a)|(1ULL<<b)))return true;}}return false;}
bool strollbad(int n){all=(1ULL<<n)-1;bool seen[4096]={};int stack[4096];
 for(int a=0;a<n;a++){U q=cm[c[a]]&~(1ULL<<a);while(q){int b=__builtin_ctzll(q);q&=q-1;int root=64*a+b;if(seen[root])continue;int top=0;stack[top++]=root;seen[root]=true;U right=0,neighbors=0;
 while(top){int t=stack[--top],x=t/64,y=t%64;right|=1ULL<<y;neighbors|=adj[x]&all;if(neighbors&right)return true;
 U aa=adj[x]&all,bb=adj[y]&all;while(aa){int u=__builtin_ctzll(aa);aa&=aa-1;U vv=bb&cm[c[u]]&~(1ULL<<u);while(vv){int v=__builtin_ctzll(vv);vv&=vv-1;int z=64*u+v;if(!seen[z]){seen[z]=true;stack[top++]=z;}}}}}}return false;}
void lower(int v,int used){nodes[v]++;if(v==N)return;
 U p=adj[v]&((1ULL<<v)-1),forbid=0;while(p){int x=__builtin_ctzll(p);p&=p-1;forbid|=1ULL<<c[x];}
 for(int a=0;a<min(K,used+1);a++)if(!(forbid&(1ULL<<a))){c[v]=a;cm[a]|=1ULL<<v;attempts++;if(!pathbad(v+1))lower(v+1,max(used,a+1));cm[a]^=1ULL<<v;}}
void load(string s){graph(s.size());for(int i=0;i<N;i++){c[i]=s[i]-'0';assert(c[i]>=0&&c[i]<5);cm[c[i]]|=1ULL<<i;}}
int main(){
 graph(12);K=4;lower(0,0);uint64_t expected[]={1,1,1,2,4,7,8,18,13,4,6,2,0};assert(attempts==161);for(int i=0;i<=12;i++)assert(nodes[i]==expected[i]);
 load("010232101");assert(!pathbad(N));cout<<"3x4 lower and 3x3 upper PASS\n";
 load("010203040121034313202124230043121043214032410342104323010324101");assert(N==63&&!pathbad(N));cout<<"3x21 path witness PASS\n";
 load("010203040121034313240012230343101232404313032240012131404212303");assert(N==63&&!strollbad(N));cout<<"3x21 stroll witness PASS\n";
}
