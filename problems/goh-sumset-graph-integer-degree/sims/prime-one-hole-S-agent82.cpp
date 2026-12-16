// Exact small-prime equality test with a prescribed one-hole sumset.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
using U=uint64_t;
int p,b,d,s; U mask,D,S,allow[64],adj[64],doubleOK;
uint64_t nodes=0,leaves=0,cores=0;
int pop(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
U rot(U x,int i){return ((x<<i)|(x>>(p-i)))&mask;}
U core(U V){for(;;){U W=V;for(U w=V;w;w&=w-1){int x=first(w);if(pop(adj[x]&V)<d)W&=~(1ULL<<x);}if(W==V)return V;V=W;}}
void dfs(U B,U P,U R,int need){
 ++nodes;
 if(pop(P)<b+d+1||pop(R)<need)return;
 if(need==0){++leaves;U C=core(P&~B);if(C){++cores;std::cout<<"WITNESS "<<p<<" "<<b<<" "<<d<<" "<<s<<" "<<B<<" "<<C<<" "<<D<<"\n";}return;}
 while(pop(R)>=need){int x=first(R);U bit=1ULL<<x;R^=bit;U P2=P&allow[x];dfs(B|bit,P2,R&P2,need-1);}
}
int main(){for(int pp:{29,31,37}){p=pp;mask=(1ULL<<p)-1;int m=(p+1)/2;int fn=0,fd=1;for(int e=1;e<=m/3;e++){int n=e*(m-2*e),den=p-2*e;if(n*fd>fn*den){fn=n;fd=den;}}
 int profiles=0,shapes=0;uint64_t n0=nodes,l0=leaves,c0=cores;
 for(b=3;b<=m;b++)for(d=3;d<=m;d++){if(b*d*fd%fn)continue;s=b*d*fd/fn;if(s<m||s>p-2*d+2||s<2*b+d)continue;++profiles;int u=p-s;
  // D0=[0,u-2], singleton outlier h in [u,p-2]. Translation of
  // sums is induced by translation of both colors (2 invertible).
  for(int h=u;h<=p-2;h++){++shapes;D=((1ULL<<(u-1))-1)|(1ULL<<h);S=mask^D;doubleOK=0;
   for(int x=0;x<p;x++){allow[x]=rot(S,(p-x)%p);adj[x]=rot(D,(p-x)%p)&~(1ULL<<x);if(S&(1ULL<<((2*x)%p)))doubleOK|=1ULL<<x;}
   dfs(0,mask,doubleOK,b);
  }
 }
 std::cout<<p<<" profiles "<<profiles<<" shapes "<<shapes<<" nodes "<<nodes-n0<<" leaves "<<leaves-l0<<" cores "<<cores-c0<<"\n";
}assert(cores==0);}
