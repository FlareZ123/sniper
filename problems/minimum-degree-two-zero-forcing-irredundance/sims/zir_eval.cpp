// g++ -O3 -std=c++17 zir_eval.cpp -o zir_eval
// stdin successive n m lines then m zero-indexed edge pairs; stdout n ZIR witness-mask.
#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int n,m;while(cin>>n>>m){if(n<0||n>25)return 2;vector<unsigned>A(n);for(int j=0,u,v;j<m;j++){cin>>u>>v;A[u]|=1u<<v;A[v]|=1u<<u;}unsigned full=(1u<<n)-1;vector<unsigned>C(1u<<n);C[full]=full;for(int mask=int(full)-1;mask>=0;--mask){unsigned blue=mask,white=full^mask;C[mask]=mask;while(blue){int v=__builtin_ctz(blue);blue&=blue-1;unsigned w=A[v]&white;if(w&&!(w&(w-1))){C[mask]=C[mask|w];break;}}}int best=0;unsigned wit=0;for(unsigned s=0;s<=full;++s){int k=__builtin_popcount(s);if(k<=best)continue;unsigned t=s;bool ok=true;while(t){unsigned b=t&(-t);t^=b;if(C[s^b]&b){ok=false;break;}}if(ok){best=k;wit=s;}}cout<<n<<" "<<best<<" "<<wit<<"\n";}}
