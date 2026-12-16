// Independent verifier for literal orbit-edge certificates.
#include <algorithm>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;using U=uint64_t;using Big=boost::multiprecision::cpp_int;
U chooseU(int n,int r){if(r<0||r>n)return 0;r=min(r,n-r);U z=1;for(int i=1;i<=r;i++){unsigned __int128 v=(unsigned __int128)z*(n-r+i);z=(U)(v/i);}return z;}
U rankContent(const vector<int>&x){U z=0;int c=0;for(int i=0;i+1<(int)x.size();i++){c+=x[i];z+=chooseU(c+i,i+1);}return z;}
struct DSU{vector<int>p;vector<unsigned char>rank;DSU(U n):p((size_t)n),rank((size_t)n){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x]){p[x]=p[p[x]];x=p[x];}return x;}void join(U a,U b){int x=root((int)a),y=root((int)b);if(x==y)return;if(rank[x]<rank[y])swap(x,y);p[y]=x;if(rank[x]==rank[y])++rank[x];}};
void sortedComps(int pos,int k,int rem,int lo,vector<int>&x,DSU&F,U W,bool&ok){if(!ok)return;if(pos==k-1){if(rem<lo)return;x[pos]=rem;U l=rankContent(x);if(F.root((int)l)!=F.root((int)(l+W)))ok=false;return;}for(int v=lo;v*(k-pos)<=rem;v++){x[pos]=v;sortedComps(pos+1,k,rem-v,v,x,F,W,ok);if(!ok)return;}}
int main(int argc,char**argv){if(argc!=2)return 2;int K=stoi(argv[1]);if(K<2||K>8)return 2;vector<vector<int>>perms;vector<int>pi(K);iota(pi.begin(),pi.end(),0);do{perms.push_back(pi);}while(next_permutation(pi.begin(),pi.end()));array<int,16>M;while(cin>>M[0]){for(int j=1;j<16;j++)if(!(cin>>M[j]))return 2;vector<pair<int,int>>ws;int N=0,R=0;for(int j=0;j<16;j++){if(M[j]<0)return 2;for(int z=0;z<M[j];z++){ws.emplace_back(j/4+1,j%4+1);N+=j/4+1;R+=j%4+1;}}if(N!=R)return 2;U W=chooseU(N+K-1,K-1);if(2*W>U(numeric_limits<int>::max()))return 2;DSU F(2*W);size_t count;if(!(cin>>count))return 2;bool ok=true;for(size_t h=0;h<count;h++){Big code;if(!(cin>>code))return 2;vector<int>x(K),y(K);for(auto [a,b]:ws){int i=(code%K).convert_to<int>();code/=K;x[i]+=a;y[i]+=b;}if(code!=0){ok=false;continue;}for(const auto&q:perms){vector<int>xx(K),yy(K);for(int i=0;i<K;i++){xx[i]=x[q[i]];yy[i]=y[q[i]];}F.join(rankContent(xx),rankContent(yy)+W);}}vector<int>x(K);sortedComps(0,K,N,0,x,F,W,ok);cout<<(ok?"true":"false")<<"\n"<<flush;}}
