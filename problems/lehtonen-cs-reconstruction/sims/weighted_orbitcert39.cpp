// Literal orbit-edge certificate generator for weighted pairings.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;using U=uint64_t;
struct DSU{vector<int> p;vector<unsigned char> rank;DSU(int n):p(n),rank(n){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x]){p[x]=p[p[x]];x=p[x];}return x;}bool join(int x,int y){x=root(x);y=root(y);if(x==y)return false;if(rank[x]<rank[y])swap(x,y);p[y]=x;if(rank[x]==rank[y])++rank[x];return true;}};
struct Alloc{vector<int> q;int l,r;U code;};
struct Group{int a,b,c;U off;vector<Alloc> alloc;};
U mul(U a,U b){if(b&&a>numeric_limits<U>::max()/b)throw runtime_error("slot-code overflow");return a*b;}
void genSorted(int left,int k,int pos,int lo,int code,const vector<int>&pow,vector<int>&out){if(pos==k-1){if(left>=lo)out.push_back(code);return;}for(int x=lo;x*(k-pos)<=left;x++)genSorted(left-x,k,pos+1,x,code+x*pow[pos],pow,out);}
void genAlloc(int left,int k,int pos,int code,int assigned,U digitcode,const vector<int>&pow,const vector<U>&pows,vector<int>&q,Group&g){
 if(pos==k-1){q[pos]=left;for(int j=assigned;j<g.c;j++)digitcode+=mul(pos,pows[j]);g.alloc.push_back({q,code*g.a,code*g.b,mul(digitcode,g.off)});return;}
 U acc=digitcode;
 for(int x=0;x<=left;x++){q[pos]=x;genAlloc(left-x,k,pos+1,code+x*pow[pos],assigned+x,acc,pow,pows,q,g);if(x<left)acc+=mul(pos,pows[assigned+x]);}
}
struct Test{
 int k,N,W;vector<int>pow,reps;vector<Group>groups;DSU d;vector<U>cert;U leaves=0;bool finished=false;
 Test(int K,const array<int,16>&mat):k(K),N(0),W(1),d(0){
  for(int j=0;j<16;j++)N+=(j/4+1)*mat[j];pow.resize(k);pow[0]=1;
  for(int i=1;i<k;i++){if((int64_t)pow[i-1]*(N+1)>100000000)throw runtime_error("content encoding too large");pow[i]=pow[i-1]*(N+1);}W=pow[k-1];d=DSU(2*W);genSorted(N,k,0,0,0,pow,reps);
  U off=1;
  for(int j=0;j<16;j++)if(mat[j]){Group g={j/4+1,j%4+1,mat[j],off,{}};vector<U>pows(g.c+1,1);vector<int>q(k);for(int i=1;i<=g.c;i++)pows[i]=mul(pows[i-1],k);genAlloc(g.c,k,0,0,0,0,pow,pows,q,g);off=mul(off,pows[g.c]);groups.push_back(move(g));}
  stable_sort(groups.begin(),groups.end(),[](auto&a,auto&b){return a.alloc.size()>b.alloc.size();});
 }
 bool all(){for(int x:reps)if(d.root(x)!=d.root(x+W))return false;return true;}
 void addOrbit(int l,int r,U code){
  // Invariance of DSU under all alphabet relabelings implies that if this edge
  // joins no components, no permuted copy joins components either.
  if(d.root(l)==d.root(r+W))return;
  vector<pair<int,int>> counts(k);int sl=0,sr=0;
  for(int i=0;i<k-1;i++){counts[i]={l/pow[i]%(N+1),r/pow[i]%(N+1)};sl+=counts[i].first;sr+=counts[i].second;}
  counts[k-1]={N-sl,N-sr};sort(counts.begin(),counts.end());
  do{int x=0,y=0;for(int i=0;i<k-1;i++){x+=counts[i].first*pow[i];y+=counts[i].second*pow[i];}d.join(x,y+W);}while(next_permutation(counts.begin(),counts.end()));
  cert.push_back(code);
 }
 void dfs(int i,int l,int r,U code,unsigned ties){
  if(finished)return;
  if(i==(int)groups.size()){addOrbit(l,r,code);++leaves;if(leaves%256==0&&all())finished=true;return;}
  for(auto &e:groups[i].alloc){unsigned nt=ties;bool ok=true;
   // Joint group-allocation rows are lexicographically nondecreasing.
   for(int j=0;j<k-1;j++)if(ties>>j&1){if(e.q[j]>e.q[j+1]){ok=false;break;}if(e.q[j]<e.q[j+1])nt&=~(1u<<j);}
   if(ok)dfs(i+1,l+e.l,r+e.r,code+e.code,nt);if(finished)return;
  }
 }
 void print(){dfs(0,0,0,0,(1u<<(k-1))-1);if(!all()){cout<<"null\n"<<flush;return;}
  cout<<"[";for(size_t i=0;i<cert.size();i++){if(i)cout<<",";cout<<cert[i];}cout<<"]\n"<<flush;
 }
};
int main(int argc,char**argv){if(argc!=2)return 2;int k=stoi(argv[1]);if(k<2||k>8)return 2;array<int,16>M;while(cin>>M[0]){for(int j=1;j<16;j++)if(!(cin>>M[j]))return 2;Test t(k,M);t.print();}}
