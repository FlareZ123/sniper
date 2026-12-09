// Exact Algorithm X with dancing links. No timeout or search cutoff.
#include <fstream>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
vector<int> L,R,U,D,C,S,row,sol;
long long nodes=0;
void cover(int c){
 L[R[c]]=L[c];R[L[c]]=R[c];
 for(int i=D[c];i!=c;i=D[i])for(int j=R[i];j!=i;j=R[j]){
  U[D[j]]=U[j];D[U[j]]=D[j];--S[C[j]];
 }
}
void uncover(int c){
 for(int i=U[c];i!=c;i=U[i])for(int j=L[i];j!=i;j=L[j]){
  ++S[C[j]];D[U[j]]=j;U[D[j]]=j;
 }
 L[R[c]]=c;R[L[c]]=c;
}
bool dfs(){
 ++nodes;
 if(R[0]==0)return true;
 int c=R[0];
 for(int j=R[c];j!=0;j=R[j])if(S[j]<S[c]){c=j;if(S[c]<=1)break;}
 if(!S[c])return false;
 cover(c);
 for(int i=D[c];i!=c;i=D[i]){
  sol.push_back(row[i]);
  for(int j=R[i];j!=i;j=R[j])cover(C[j]);
  if(dfs())return true;
  for(int j=L[i];j!=i;j=L[j])uncover(C[j]);
  sol.pop_back();
 }
 uncover(c);return false;
}
int main(int argc,char**argv){
 if(argc!=2)return 1;
 ifstream in(argv[1]);int nc,nr;in>>nc>>nr;assert(in&&nc>0&&nr>=0);
 L.resize(nc+1);R.resize(nc+1);U.resize(nc+1);D.resize(nc+1);
 C.resize(nc+1);S.resize(nc+1);row.resize(nc+1,-1);
 for(int i=0;i<=nc;i++){L[i]=i?i-1:nc;R[i]=i==nc?0:i+1;U[i]=D[i]=C[i]=i;}
 for(int id=0;id<nr;id++){
  int z;in>>z;assert(in&&z>0);int first=-1,last=-1;vector<bool>seen(nc,false);
  while(z--){
   int col;in>>col;assert(in&&col>=0&&col<nc&&!seen[col]);seen[col]=true;
   int c=col+1,j=L.size();
   L.push_back(last);R.push_back(-1);U.push_back(U[c]);D.push_back(c);C.push_back(c);
   row.push_back(id);S.push_back(0);D[U[c]]=j;U[c]=j;++S[c];
   if(first<0)first=j;else R[last]=j;last=j;
  }
  L[first]=last;R[last]=first;
 }
 bool ok=dfs();cout<<(ok?"SAT":"UNSAT")<<" nodes "<<nodes<<"\n";
 if(ok){for(int i:sol)cout<<i<<" ";cout<<"\n";return 10;}return 20;
}
