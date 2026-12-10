// Independent literal square-street witness verifier. No marker automaton.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;using U=uint32_t;using W=uint64_t;
int n;U ALL;vector<int>a,r;W paths=0,checks=0,minima=0;
int low(U x){return __builtin_ctz(x);}int high(U x){return 31-__builtin_clz(x);}
U bit(int x){return U(1)<<x;}
bool park(){U H=ALL;for(int i=0;i<n;++i){assert(r[i]>=0&&r[i]<=i);int p=a[i],b=max(0,p-r[i]);U L=H&(bit(p+1)-bit(b));if(L)H^=bit(high(L));else{U R=H&~(bit(p+1)-1);if(!R)return false;H^=bit(low(R));}}return H==0;}
void dfs(U H,int i){if(!H){assert(i==n&&park());++paths;bool good=true;for(int j=0;j<n;++j)if(r[j]){--r[j];++checks;if(park())good=false;++r[j];}if(good)++minima;return;}int p=a[i];U B=bit(p);if(H&B){r[i]=0;dfs(H^B,i+1);return;}U L=H&(B-1),R=H&~(B-1);if(L){int z=high(L);r[i]=p-z;assert(r[i]<=i);dfs(H^bit(z),i+1);}if(R){r[i]=0;dfs(H^bit(low(R)),i+1);}}
int main(int argc,char**argv){assert(argc==2);string s=argv[1];size_t p=0;while(p<s.size()){size_t q=s.find(',',p);a.push_back(stoi(s.substr(p,q==string::npos?q:q-p))-1);if(q==string::npos)break;p=q+1;}n=a.size();assert(n>0&&n<=30);for(int x:a)assert(0<=x&&x<n);ALL=bit(n)-1;r.resize(n);dfs(ALL,0);cout<<"n="<<n<<" canonical="<<paths<<" minimal="<<minima<<" literal_positive_decrements="<<checks<<"\n";return 0;}
