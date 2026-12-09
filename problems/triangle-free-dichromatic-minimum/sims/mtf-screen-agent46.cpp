// Read triangleramsey multicode; report necessary candidates for a smallest 3-dicritical orientation.
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <array>
#include <algorithm>
using namespace std; using M=uint32_t;
int n;M full;array<M,32>N;uint64_t nodes;
int pc(M a){return __builtin_popcount(a);} int bit(M a){return __builtin_ctz(a);}
M core(M s){while(s){M kill=0;for(M q=s;q;q&=q-1){int v=bit(q);if(pc(N[v]&s)<2)kill|=1u<<v;}if(!kill)return s;s^=kill;}return 0;}
bool bip(M s){M seen=0,R=0,B=0;while(s&~seen){M q=(s&~seen)&-(s&~seen);R|=q;seen|=q;while(q){M b=q&-q;q^=b;int v=bit(b);M nb=N[v]&s;if(b&R){if(nb&R)return false;M fresh=nb&~seen;B|=fresh;seen|=fresh;q|=fresh;}else{if(nb&B)return false;M fresh=nb&~seen;R|=fresh;seen|=fresh;q|=fresh;}}}return true;}
bool addok(M s,int v){M q=N[v]&s;while(q&(q-1)){M b=q&-q,vis=b,todo=b;while(todo){M z=todo&-todo;todo^=z;M fresh=N[bit(z)]&s&~vis;if(fresh&(q^b))return false;vis|=fresh;todo|=fresh;}q^=b;}return true;}
bool twoforest(M A,M B){++nodes;M rest=full&~(A|B);if(!rest)return true;int v=-1,score=-1;for(M q=rest;q;q&=q-1){int u=bit(q);bool a=addok(A,u),b=addok(B,u);if(!a&&!b)return false;if(!a)return twoforest(A,B|(1u<<u));if(!b)return twoforest(A|(1u<<u),B);int w=8*pc(N[u]&(A|B))+pc(N[u]);if(w>score){score=w;v=u;}}
 M b=1u<<v; if(pc(N[v]&A)<pc(N[v]&B))return twoforest(A|b,B)||twoforest(A,B|b);return twoforest(A,B|b)||twoforest(A|b,B);
}
bool small_residual(){for(int u=0;u<n;u++){M Y=N[u],X=0;for(int v=0;v<n;v++)if(!(N[v]&~Y))X|=1u<<v;assert(!(X&Y));M Z=core(full&~(X|Y));int k=pc(Z);if(k<=7)return true; // Lemmas 25 and 26 of Aboulker et al.
 if(k==8&&!bip(Z))return true; // Lemma 27; all listed triangle-free exceptions bipartite
 for(M q=Z;q;q&=q-1){int a=bit(q);M rem=Z&~(1u<<a);if(!core(rem))return true;for(M r=N[a]&rem;r;r&=r-1)if(!core(rem&~(1u<<bit(r))))return true;}
 }return false;}
int main(int argc,char**argv){int expect=argc>1?atoi(argv[1]):0;uint64_t total=0,degree=0,bipartite=0,residual=0,forest=0,unresolved=0;int x;while((x=getchar())!=EOF){n=x;assert(n>=3&&n<32);full=(1u<<n)-1;N.fill(0);for(int u=0;u<n-1;u++){while((x=getchar())!=0){assert(x>u+1&&x<=n);int v=x-1;assert(!(N[u]>>v&1));N[u]|=1u<<v;N[v]|=1u<<u;}}if(expect&&n!=expect)continue;++total;
 int mn=n,mx=0;for(int u=0;u<n;u++){mn=min(mn,pc(N[u]));mx=max(mx,pc(N[u]));for(M q=N[u];q;q&=q-1)assert(!(N[u]&N[bit(q)]));}
 if(mn<4||mx<=5){++degree;continue;} // smallest 3-dicritical orientation: min degree >=4; directed Brooks bound for max <=5
 if(bip(full)){++bipartite;continue;}
 if(small_residual()){++residual;continue;}
 int v=0;for(int u=1;u<n;u++)if(pc(N[u])>pc(N[v]))v=u;
 nodes=0;if(twoforest(1u<<v,0)){++forest;continue;}
 ++unresolved;cout<<n;for(int u=0;u<n;u++)cout<<' '<<N[u];cout<<'\n';
 }
 cerr<<"n="<<expect<<" total="<<total<<" degree="<<degree<<" bipartite="<<bipartite<<" residual="<<residual<<" twoforest="<<forest<<" unresolved="<<unresolved<<"\n";
 if(expect==18)assert(total==1337848);if(expect==19)assert(total==13734745);
}
