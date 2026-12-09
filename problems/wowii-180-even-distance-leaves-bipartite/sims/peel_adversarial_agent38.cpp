// Build: g++ -O3 -std=c++17 peel_adversarial_agent38.cpp -o peel_adversarial
// Run: ./peel_adversarial 7 3 10000
#include <bits/stdc++.h>
using namespace std;using M=uint64_t;
int m,n,f; vector<M> reps,need;vector<int> by[40];M adj[40];
int alpha(M s){if(!s)return 0;int x=__builtin_ctzll(s),d=-1;M z=s;while(z){int i=__builtin_ctzll(z);z&=z-1;int dd=__builtin_popcountll(adj[i]&s);if(dd>d)x=i,d=dd;}if(d==0)return __builtin_popcountll(s);return max(alpha(s&~(1ull<<x)),1+alpha(s&~((1ull<<x)|adj[x])));}
void gen(int i,M r,M a){if(i==m){if(!r)return;int ix=reps.size();reps.push_back(r);need.push_back(a&~r);while(r){int x=__builtin_ctzll(r);r&=r-1;by[x].push_back(ix);}return;}gen(i+1,r,a);for(int j=0;j<f;j++)gen(i+1,r|(1ull<<(i*f+j)),a|(((1ull<<f)-1)<<(i*f)));}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):7;f=argc>2?atoi(argv[2]):3;int trials=argc>3?atoi(argv[3]):1000;n=m*f;assert(n<=40);gen(0,0,0);vector<pair<int,int>>edges;for(int x=0;x<n;x++)for(int y=0;y<x;y++)edges.push_back({x,y});mt19937_64 rng(38180);int best=n;for(int t=0;t<trials;t++){shuffle(edges.begin(),edges.end(),rng);vector<M> und=need;fill(adj,adj+n,0);for(auto [x,y]:edges){M a=1ull<<x,b=1ull<<y;bool ok=true;for(int i:by[x])if(und[i]==b){ok=false;break;}if(!ok)continue;for(int i:by[y])if(und[i]==a){ok=false;break;}if(!ok)continue;for(int i:by[x])und[i]&=~b;for(int i:by[y])und[i]&=~a;adj[x]|=b;adj[y]|=a;}
 int al=alpha((1ull<<n)-1);if(al<best){best=al;cout<<"best "<<t<<" alpha="<<al<<" m="<<m<<" f="<<f<<"\n";for(int i=0;i<n;i++)cout<<i<<" "<<adj[i]<<"\n";cout<<flush;}if(al<m){cout<<"COUNTEREXAMPLE\n";return 0;}if(t%100==0)cerr<<t<<" "<<best<<"\n";}cout<<"PASS "<<trials<<" best="<<best<<"\n";}
