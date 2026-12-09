// Exact disabled-forcer closure / irredundance diagnostic.
// g++ -O3 -std=c++17 leaky_zir_agent22.cpp -o leaky_zir
// ./leaky_zir 8 2500 (also n=10,12,14).
#include <bits/stdc++.h>
using namespace std;
mt19937_64 rng(20261202);
int n;unsigned full;vector<unsigned>C;vector<int> pc;
int eval(const vector<unsigned>&A,unsigned E){C[full]=full;for(int mask=int(full)-1;mask>=0;--mask){unsigned blue=mask&~E,white=full^mask;C[mask]=mask;while(blue){int v=__builtin_ctz(blue);blue&=blue-1;unsigned w=A[v]&white;if(w&&!(w&(w-1))){C[mask]=C[mask|w];break;}}}int best=0;for(unsigned s=0;s<=full;++s){if(s&E)continue;int k=pc[s];if(k<=best)continue;unsigned t=s;bool ok=true;while(t){unsigned b=t&(-t);t^=b;if(C[s^b]&b){ok=false;break;}}if(ok)best=k;}return best;}
int main(int argc,char**argv){if(argc!=3)return 2;n=atoi(argv[1]);int N=atoi(argv[2]);if(n<1||n>25)return 2;full=(1u<<n)-1;C.resize(full+1);pc.resize(full+1);for(unsigned i=1;i<=full;i++)pc[i]=pc[i/2]+(i&1);int maxgap=0;for(int it=0;it<N;++it){vector<unsigned>A(n);int p=10+rng()%70;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(rng()%100<p){A[u]|=1u<<v;A[v]|=1u<<u;}int a=eval(A,0);for(int k=0;k<5;k++){unsigned E=1u<<(rng()%n);if(k>=3)E|=1u<<(rng()%n);int b=eval(A,E);if(b-a>maxgap){maxgap=b-a;cerr<<"n="<<n<<" gap="<<maxgap<<" E="<<E<<" a="<<a<<" b="<<b<<" edges=";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(A[u]>>v&1)cerr<<u<<","<<v<<";";cerr<<"\n";}if(b-a>pc[E])return 1;}}cerr<<"n="<<n<<" passed="<<N<<" maxgap="<<maxgap<<"\n";}
