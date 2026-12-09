// Exact extremal rooted-profile DP for gamma_d^p on trees.
// Usage: rooted-profile-dp d p N. Byte 255 denotes an unattainable state.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
struct State{int a,b;};
struct Hash{
 size_t operator()(const string&s)const noexcept{
  size_t h=1469598103934665603ULL;
  for(unsigned char c:s)h=(h^c)*1099511628211ULL;
  return h;
 }
};
int main(int argc,char**argv){
 const int d=argc>1?atoi(argv[1]):3,p=argc>2?atoi(argv[2]):3,N=argc>3?atoi(argv[3]):30;
 assert(3<=p&&p<=d&&1<=N&&N<255);
 // a=nearest selected distance from root, capped d+1;
 // b=deepest internally undominated depth, or -1 if none.
 vector<State> st;vector<vector<int>> ix(d+2,vector<int>(d+1,-1));
 for(int a=0;a<=d+1;a++)for(int b=-1;b<d;b++)
  if((b==-1&&a<=d)||(b>=0&&a+b>d)){ix[a][b+1]=st.size();st.push_back({a,b});}
 const int K=st.size();
 // Child distances shift by one; cross-packing and domination use nearest
 // centers and deepest undominated vertices. Paths pass through the root.
 vector<vector<int>> tr(K,vector<int>(K,-1));
 for(int i=0;i<K;i++)for(int j=0;j<K;j++){
  int a=st[i].a,b=st[i].b,u=min(d+1,st[j].a+1);
  int z=st[j].b<0?-1:st[j].b+1;
  if(a+u<=p)continue;
  if(b>=0&&b+u<=d)b=-1;
  if(z>=0&&z+a<=d)z=-1;
  int m=min(a,u),r=max(b,z);
  if(r<d){assert((r==-1&&m<=d)||(r>=0&&m+r>d));tr[i][j]=ix[m][r+1];assert(tr[i][j]>=0);}
 }
 string one(K,(char)255);one[ix[0][0]]=1;one[ix[d+1][1]]=0;
 vector<vector<string>> all(N+1);all[1]={one};
 cout<<"n=1 profiles=1 max_gamma=1 ceil_bound=1\n";
 for(int n=2;n<=N;n++){
  unordered_set<string,Hash> next;uint64_t pairs=0;
  for(int l=1;l<n;l++){
   const auto&A=all[l];const auto&B=all[n-l];pairs+=(uint64_t)A.size()*B.size();
   for(const string&x:A)for(const string&y:B){
    string z(K,(char)255);
    for(int i=0;i<K;i++){unsigned char xi=x[i];if(xi==255)continue;
     for(int j=0;j<K;j++){unsigned char yj=y[j];int k=tr[i][j];if(yj==255||k<0)continue;
      z[k]=(char)min((unsigned char)z[k],(unsigned char)(xi+yj));
     }
    }
    next.insert(move(z));
   }
  }
  all[n].assign(next.begin(),next.end());int maxg=0;
  for(const string&x:all[n]){
   int g=255;for(int i=0;i<K;i++)if(st[i].b==-1)g=min(g,(int)(unsigned char)x[i]);
   assert(g!=255);maxg=max(maxg,g);
  }
  long long t=(long long)n+d+1LL-(long long)d*maxg;
  bool violation=t<0||t*t<4LL*n;
  cout<<"n="<<n<<" profiles="<<next.size()<<" pairs="<<pairs<<" max_gamma="<<maxg
      <<" dgamma_le_n="<<((long long)d*maxg<=n)
      <<" gamma_le_ceil="<<(maxg<=(n+d-1)/d)
      <<" conjecture_violation="<<violation<<"\n";
 }
 if(d==3&&p==3&&N>=27){
  assert(all[27].size()==115272);int g27=0;
  for(const string&x:all[27]){int g=255;for(int i=0;i<K;i++)if(st[i].b==-1)g=min(g,(int)(unsigned char)x[i]);g27=max(g27,g);}
  assert(g27==7);
 }
}
