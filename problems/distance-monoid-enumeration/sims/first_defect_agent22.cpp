// Independent monotone triangular enumeration and first-defect reconstruction.
// g++ -O3 -std=c++17 first_defect_agent22.cpp -o check; ./check 10
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using Vec=vector<int>;using Tab=vector<Vec>;
int n; Tab A; uint64_t total,cube,arch4,arch1,arch1generic,arch1flat,arch1gap,arch1prefix,arch2,arch2generic,arch2nonempty,highdef;
set<Vec> codes1,codes2,constructed;
int arch(const Tab& T){
 int k=1;for(int t=1;t<=n;t++){
  Vec D(n+1,-1);D[0]=0;
  for(int s=0;s<n;s++) if(D[s]>=0)for(int x=t;x<=n;x++){
   int r=T[s][x];if(T[t][r]>r){assert(r>s);D[r]=max(D[r],D[s]+1);k=max(k,D[r]+1);}
  }
 }return k;
}
Vec flatten(const Tab&T){Vec v;for(int i=1;i<=n;i++)for(int j=i;j<=n;j++)v.push_back(T[i][j]);return v;}
void inspect(){
 total++; int k=arch(A);arch4+=(k==4);bool cz=A[1][A[1][1]]==n;cube+=cz;if(cz)return;
 int e=1;while(A[1][e]>e)e=A[1][e];Vec F,B,P,Q,R;
 for(int x=1;x<=n;x++)if(A[e][x]==x)F.push_back(x);else{
  bool decom=false;for(int a=1;a<x&&!decom;a++)for(int b=a;b<x;b++)if(A[a][b]==x){decom=true;break;}
  if(!decom)B.push_back(x);
 }
 for(int x=1;x<=n;x++)if(!binary_search(F.begin(),F.end(),x)&&!binary_search(B.begin(),B.end(),x)){
  bool pair=false;for(int a:B)for(int b:B)if(A[a][b]==x)pair=true;
  (pair?P:Q).push_back(x);
 }
 R=P;R.insert(R.end(),F.begin(),F.end());sort(R.begin(),R.end());
 auto row=[&](int x){Vec v;for(int b:B)v.push_back(A[x][b]);return v;};
 Vec cuts;int v=0,s=0;map<pair<int,int>,int> flats;int d=0;
 for(int i=0;i+1<(int)R.size();i++)if(row(R[i])!=row(R[i+1])){
  cuts.push_back(R[i]);v+=binary_search(P.begin(),P.end(),R[i]);
 }
 for(int x:B){auto it=upper_bound(R.begin(),R.end(),x);if(it!=R.begin()&&it!=R.end()&&row(it[-1])==row(*it)){
   int block=lower_bound(cuts.begin(),cuts.end(),x)-cuts.begin();if(++flats[{block,A[e][x]}]>1)d++;
 }}
 int D=F.size()-1+Q.size()+d+v;
 if(D!=1){highdef++;return;}
 int g=B.size(),p=P.size();
 if(F.size()==1){
  arch1++;assert(Q.empty()&&d==0&&v==1&&k==4&&cuts.size()==1);
  int r=cuts[0],c=A[r][B[0]],a=0;assert(r<c&&c<n&&binary_search(P.begin(),P.end(),c));
  while(a<g&&A[r][B[a]]==c)a++;assert(a>0);
  for(int z:R)for(int i=0;i<g;i++)assert(A[z][B[i]]==((z<=r&&i<a)?c:n));
  for(int z:R)for(int w:R)assert(A[z][w]==n);
  int j=lower_bound(P.begin(),P.end(),r)-P.begin();int H=p-1;
  Tab W(g,Vec(g));for(int i=0;i<g;i++)for(int l=0;l<g;l++){
   int t=A[B[i]][B[l]];assert((t<=r)==(i<a&&l<a));
   int z=lower_bound(P.begin(),P.end(),t)-P.begin();W[i][l]=z-(z>j);assert(0<=W[i][l]&&W[i][l]<=H);
  }
  assert(W[a-1][a-1]==j);
  bool generic=g>0;for(int i=0;i<g;i++){set<int> vals(W[i].begin(),W[i].end());if(vals.size()<=2)generic=false;}
  Vec code={g,a,j,(int)(lower_bound(P.begin(),P.end(),c)-P.begin())};for(int i=0;i<g;i++)for(int l=i;l<g;l++)code.push_back(W[i][l]);
  if(generic){
   arch1generic++;assert(flats.empty());int l=lower_bound(B.begin(),B.end(),R[0])-B.begin();assert(l>=a);
   for(int i=l;i<g;i++){assert(B[i]>r&&B[i]<*upper_bound(R.begin(),R.end(),r));}
   assert(A[B[a-1]][B[l-1]]<=c);if(l<g){assert(A[B[0]][B[l]]>=c);assert(A[B[a]][B[l]]==n);arch1gap++;}
   else arch1prefix++;
   assert(codes1.insert(code).second);
  }else if(!flats.empty())arch1flat++;
 }else{
  arch2++;assert(F.size()==2&&Q.empty()&&d==0&&v==0&&k<=3);
  Tab V(g,Vec(g));for(int i=0;i<g;i++)for(int j=0;j<g;j++)V[i][j]=lower_bound(P.begin(),P.end(),A[B[i]][B[j]])-P.begin();
  bool generic=g>0;for(int i=0;i<g;i++){set<int> vals(V[i].begin(),V[i].end());if(vals.size()<=2)generic=false;}
  if(generic){
   arch2generic++;assert(flats.empty());int a=lower_bound(B.begin(),B.end(),e)-B.begin(),j=lower_bound(P.begin(),P.end(),e)-P.begin();
   assert(a>=1);if(a<g){arch2nonempty++;assert(V[a-1][a-1]<=j&&j<=V[0][a]&&V[a][a]==p);}else assert(j==p);
   Vec code={g,a,j};for(int i=0;i<g;i++)for(int l=i;l<g;l++)code.push_back(V[i][l]);assert(codes2.insert(code).second);
  }
 }
}
void go(int i,int j){
 if(i==0){inspect();return;}
 if(j<i){go(i-1,n-1);return;}
 int hi=A[i][j+1];if(i<j)hi=min(hi,A[i+1][j]);
 for(int x=j;x<=hi;x++){
  A[i][j]=A[j][i]=x;bool ok=true;
  for(int z=j;z<=n;z++){
   int u=A[A[i][j]][z],v=A[A[i][z]][j],w=A[i][A[j][z]];if(u!=v||u!=w){ok=false;break;}
  }
  if(ok)go(i,j-1);
 }
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):9;for(n=1;n<=N;n++){
 A=Tab(n+1,Vec(n+1));for(int i=0;i<=n;i++){A[0][i]=A[i][0]=i;A[n][i]=A[i][n]=n;}
 total=cube=arch4=arch1=arch1generic=arch1flat=arch1gap=arch1prefix=arch2=arch2generic=arch2nonempty=highdef=0;codes1.clear();codes2.clear();
 go(n-1,n-1);cout<<n<<" total="<<total<<" cube="<<cube<<" arch4="<<arch4<<" D1arch="<<arch1<<" generic="<<arch1generic<<" flat="<<arch1flat<<" gap="<<arch1gap<<" prefix="<<arch1prefix<<" D1f2="<<arch2<<" generic="<<arch2generic<<" highB="<<arch2nonempty<<" D>=2="<<highdef<<endl;
 }}
